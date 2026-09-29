import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart' hide Order;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

import '../generated/protocol.dart';
import '../shared/store_channels.dart';

/// Staff endpoints for the admin web console. Every method requires a
/// signed-in user whose profile email is on the allowlist configured via the
/// `adminEmails` password (or the `CUACK_ADMIN_EMAILS` env var, comma
/// separated). Auth only: member management lives in the auth module, and the
/// staff table is deliberately untouched (`server_user.spy.yaml`).
class StaffEndpoint extends Endpoint {
  /// Returns a page of all products (published or not), optionally filtered
  /// by category slug and sorted by [sort] (`rating`, `priceAsc`, `priceDesc`;
  /// default `newest`).
  Future<ProductPage> listProducts(
    Session session, {
    required int page,
    required int pageSize,
    required bool includeUnpublished,
    String? categoryId,
    String? sort,
  }) async {
    await _requireAdmin(session);

    if (page < 0 || pageSize <= 0 || pageSize > 100) {
      throw CuackServerException(code: 'invalidPagination');
    }

    WhereExpressionBuilder<ProductTable> where = includeUnpublished
        ? (t) => t.id.notEquals(null)
        : (t) => t.published.equals(true);
    if (categoryId != null && categoryId.isNotEmpty) {
      final category = await Category.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(categoryId),
      );
      if (category == null) {
        where = (t) => t.published.equals(false);
      } else {
        final categoryIdValue = category.id!;
        where = (t) => includeUnpublished
            ? t.categoryId.equals(categoryIdValue)
            : t.published.equals(true) & t.categoryId.equals(categoryIdValue);
      }
    }

    final items = await Product.db.find(
      session,
      where: where,
      orderByList: _orderBy(sort),
      limit: pageSize,
      offset: page * pageSize,
    );
    final total = await Product.db.count(session, where: where);

    return ProductPage(
      items: items,
      totalCount: total,
      page: page,
      pageSize: pageSize,
      hasMore: (page + 1) * pageSize < total,
    );
  }

  /// Returns every product category (needed by the admin product form).
  Future<List<Category>> listCategories(Session session) async {
    await _requireAdmin(session);
    return Category.db.find(session, orderByList: (t) => [t.id.asc()]);
  }

  /// Creates a new product row and returns it with its assigned [Product.id].
  Future<Product> createProduct(Session session, Product product) async {
    await _requireAdmin(session);

    final saved = await Product.db.insertRow(session, product.copyWith(id: null));
    await session.messages.postMessage(
      StoreChannels.catalog,
      StoreUpdate(kind: StoreUpdateKind.catalogChanged, productId: saved.id?.toString()),
    );
    await session.messages.postMessage(
      StoreChannels.staff,
      StoreUpdate(kind: StoreUpdateKind.catalogChanged, productId: saved.id?.toString()),
    );
    return saved;
  }
  /// Updates an existing product row (identified by [Product.id]) and returns
  /// the updated row.
  Future<Product> updateProduct(Session session, Product product) async {
    await _requireAdmin(session);
    final id = product.id;
    if (id == null) {
      throw CuackServerException(code: 'productNotFound');
    }
    final existing = await Product.db.findById(session, id);
    if (existing == null) {
      throw CuackServerException(code: 'productNotFound');
    }
    final updated = await Product.db.updateRow(session, product);
    await session.messages.postMessage(
      StoreChannels.catalog,
      StoreUpdate(kind: StoreUpdateKind.catalogChanged, productId: updated.id?.toString()),
    );
    await session.messages.postMessage(
      StoreChannels.staff,
      StoreUpdate(kind: StoreUpdateKind.catalogChanged, productId: updated.id?.toString()),
    );
    return updated;
  }

  /// Soft-deletes a product (`published=false`) so historical order items keep
  /// their foreign key references intact.
  Future<void> deleteProduct(Session session, int id) async {
    await _requireAdmin(session);
    final product = await Product.db.findById(session, id);
    if (product == null) {
      throw CuackServerException(code: 'productNotFound');
    }
    await Product.db.updateRow(session, product.copyWith(published: false));
  }

  /// Uploads a product image to the public cloud storage under
  /// `images/<uuid>.<extension>` using the [extension] (without dot, e.g.
  /// `png`) and returns the URL the clients can load it from.
  ///
  /// The bytes travel as [ByteData] (base64 on the wire) instead of a
  /// `List<int>`, which Serverpod would encode as a JSON array of numbers and
  /// inflate by roughly 3.4x before it even counts against
  /// `maxRequestSize`.
  ///
  /// The returned URL points at the web server (`PublicImagesRoute`), because
  /// that is the port the public storage is served from, not the API server the
  /// clients talk to. The host, scheme and port come from the `webServer`
  /// config, so it stays correct behind a proxy or in a deployed environment.
  /// With a real cloud bucket instead of the database-backed default, the
  /// provider URL is returned, since only the provider can serve it.
  Future<String> uploadProductImage(
    Session session,
    ByteData bytes,
    String extension, {
    String? productId,
  }) async {
    await _requireAdmin(session);

    final ext = extension.toLowerCase().replaceFirst('.', '');
    final contentType = _imageContentTypes[ext];
    if (contentType == null) {
      throw CuackServerException(code: 'invalidImage');
    }
    if (bytes.lengthInBytes == 0) {
      throw CuackServerException(code: 'invalidImage');
    }

    final path = 'images/${const Uuid().v4()}.$ext';
    await session.storage.storeFile(
      storageId: 'public',
      path: path,
      byteData: bytes,
      options: StoreFileOptions(
        metadata: FileMetadata(
          contentType: contentType,
          // The path contains a fresh UUID, so the bytes behind it never
          // change: they can be cached forever.
          cacheControl: 'public, max-age=31536000, immutable',
        ),
      ),
    );

    if (session.server.serverpod.storage['public'] is! DatabaseCloudStorage) {
      final url = await session.storage.publicDownloadUrl(
        storageId: 'public',
        path: path,
      );
      return url.toString();
    }
    return _publicImagesUrl(session, path);
  }

  /// Absolute URL of [path] in the public storage, as served by the web server.
  ///
  /// [path] already starts with `images/`, which is the prefix the
  /// `PublicImagesRoute` is mounted at, so it is only rooted here.
  String _publicImagesUrl(Session session, String path) {
    final webConfig = session.server.serverpod.config.webServer;
    if (webConfig == null) {
      throw CuackServerException(code: 'webServerDisabled');
    }
    final uri = Uri(
      scheme: webConfig.publicScheme,
      host: webConfig.publicHost,
      port: webConfig.publicPort,
      path: '/$path',
    );
    return uri.toString();
  }

  /// Content types accepted for product images, keyed by their extension.
  static const _imageContentTypes = {
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'png': 'image/png',
    'webp': 'image/webp',
    'gif': 'image/gif',
  };

  /// Sets a new [status] for the order identified by [orderId].
  Future<void> setOrderStatus(
    Session session,
    int orderId,
    OrderStatus status,
  ) async {
    await _requireAdmin(session);
    final order = await Order.db.findById(session, orderId);
    if (order == null) {
      throw CuackServerException(code: 'orderNotFound');
    }
    await Order.db.updateRow(session, order.copyWith(status: status));
    await session.messages.postMessage(
      StoreChannels.staff,
      StoreUpdate(
        kind: StoreUpdateKind.orderStatusChanged,
        orderId: orderId,
      ),
    );
    await session.messages.postMessage(
      StoreChannels.user(order.serverUserId),
      StoreUpdate(
        kind: StoreUpdateKind.orderStatusChanged,
        orderId: orderId,
      ),
    );
  }

  /// Returns the full detail (with items) of any order in the store, or `null`
  /// if it does not exist.
  Future<OrderDetail?> getOrderDetailAdmin(Session session, int id) async {
    await _requireAdmin(session);
    final order = await Order.db.findById(session, id);
    if (order == null) return null;

    final items = await OrderItem.db.find(
      session,
      where: (t) => t.orderId.equals(order.id),
      include: OrderItem.include(product: Product.include()),
    );
    final cuacksEarned = items.fold<int>(
      0,
      (sum, item) => sum + item.cuackPointsEarned,
    );
    final itemCount = items.fold<int>(0, (sum, item) => sum + item.quantity);
    return OrderDetail(
      order: _view(
        order,
        itemCount: itemCount,
        cuacksEarned: cuacksEarned,
      ),
      items: items,
      cuacksEarned: cuacksEarned,
      receiverName: order.receiverName,
      shippingAddress: order.shippingAddress,
      shippingPostalCode: order.shippingPostalCode,
      shippingCity: order.shippingCity,
      shippingPhone: order.shippingPhone,
      paymentMethod: order.paymentMethod,
      billingSameAsShipping: order.billingSameAsShipping,
      billingName: order.billingName,
      billingTaxId: order.billingTaxId,
      billingPostalCode: order.billingPostalCode,
      billingAddress: order.billingAddress,
    );
  }

  /// Paginated, newest-first list of every order in the store, optionally
  /// filtered by [status].
  Future<OrderPage> listOrdersAdmin(
    Session session, {
    OrderStatus? status,
    required int page,
    required int pageSize,
  }) async {
    await _requireAdmin(session);

    if (page < 0 || pageSize <= 0 || pageSize > 100) {
      throw CuackServerException(code: 'invalidPagination');
    }

    WhereExpressionBuilder<OrderTable> where = status == null
        ? (t) => t.id.notEquals(null)
        : (t) => t.status.equals(status);

    final orders = await Order.db.find(
      session,
      where: where,
      orderByList: (t) => [t.createdAt.desc()],
      limit: pageSize,
      offset: page * pageSize,
    );
    final items = <OrderView>[];
    if (orders.isNotEmpty) {
      final orderIds = orders.map((o) => o.id).nonNulls.toSet();
      final orderItems = await OrderItem.db.find(
        session,
        where: (o) => o.orderId.inSet(orderIds),
      );
      final itemCountByOrder = <int, int>{};
      final cuacksByOrder = <int, int>{};
      for (final o in orderItems) {
        itemCountByOrder.update(
          o.orderId,
          (v) => v + o.quantity,
          ifAbsent: () => o.quantity,
        );
        cuacksByOrder.update(
          o.orderId,
          (v) => v + o.cuackPointsEarned,
          ifAbsent: () => o.cuackPointsEarned,
        );
      }
      for (final order in orders) {
        items.add(
          _view(
            order,
            itemCount: itemCountByOrder[order.id] ?? 0,
            cuacksEarned: cuacksByOrder[order.id] ?? 0,
          ),
        );
      }
    }

    final totalCount = await Order.db.count(session, where: where);
    return OrderPage(
      items: items,
      totalCount: totalCount,
      page: page,
      pageSize: pageSize,
      hasMore: (page + 1) * pageSize < totalCount,
    );
  }

  /// Returns the list of admin emails from the `adminEmails` password, falling
  /// back to the `CUACK_ADMIN_EMAILS` environment variable. Both are CSV.
  List<String> _adminEmails(Session session) {
    final raw =
        session.serverpod.getPassword('adminEmails') ??
        Platform.environment['CUACK_ADMIN_EMAILS'];
    if (raw == null || raw.trim().isEmpty) return const [];
    return raw
        .split(',')
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();
  }

  /// Guards a staff call: requires a signed-in user whose profile email is in
  /// the admin allowlist. Throws [CuackServerException] otherwise.
  Future<void> _requireAdmin(Session session) async {
    if (!session.isUserSignedIn) {
      throw CuackServerException(code: 'authRequired');
    }

    final authUserId = session.authenticated!.authUserId;
    final profile = await AuthServices.instance.userProfiles
        .maybeFindUserProfileByUserId(session, authUserId);
    final email = profile?.email?.toLowerCase();
    if (email == null || !_adminEmails(session).contains(email)) {
      throw CuackServerException(code: 'notAdmin');
    }
  }

  OrderView _view(
    Order order, {
    required int itemCount,
    required int cuacksEarned,
  }) {
    return OrderView(
      id: order.id!,
      status: order.status,
      totalCents: order.totalCents,
      createdAt: order.createdAt,
      eta: order.eta,
      itemCount: itemCount,
      cuacksEarned: cuacksEarned,
      label: 'ORD-${order.id}',
      receiverName: order.receiverName,
      shippingCity: order.shippingCity,
      paymentMethod: order.paymentMethod,
    );
  }
}

OrderByListBuilder<ProductTable> _orderBy(String? sort) {
  switch (sort) {
    case 'rating':
      return (t) => [t.ratingScore.desc()];
    case 'priceAsc':
      return (t) => [t.priceCents.asc()];
    case 'priceDesc':
      return (t) => [t.priceCents.desc()];
    default:
      return (t) => [t.id.desc()];
  }
}
