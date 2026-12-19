import 'dart:typed_data';

import 'package:serverpod/serverpod.dart' hide Order;

import '../catalog/model_storage.dart';
import '../generated/protocol.dart';
import '../shared/admin_guard.dart';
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
    await requireAdmin(session);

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
        return ProductPage(
          items: const [],
          totalCount: 0,
          page: page,
          pageSize: pageSize,
          hasMore: false,
        );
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
    await requireAdmin(session);
    return Category.db.find(session, orderByList: (t) => [t.id.asc()]);
  }

  /// Returns the specs and care tips of a product, for the admin form to edit.
  ///
  /// Both lists come back as plain rows instead of table objects because the
  /// form rewrites them wholesale: the ids of the previous rows are not needed,
  /// and asking the admin to keep them would mean diffing two lists to find out
  /// which row is new.
  Future<ProductContent> getProductContent(
    Session session, {
    required int productId,
  }) async {
    await requireAdmin(session);

    final product = await Product.db.findById(session, productId);
    if (product == null) {
      throw CuackServerException(code: 'productNotFound');
    }

    final specs = await ProductSpec.db.find(
      session,
      where: (t) => t.productId.equals(productId),
      orderByList: (t) => [t.id.asc()],
    );
    final careTips = await CareTip.db.find(
      session,
      where: (t) => t.productId.equals(productId),
      orderByList: (t) => [t.id.asc()],
    );

    return ProductContent(
      product: product,
      specs: specs
          .map((s) => ProductSpecRow(label: s.label, value: s.value))
          .toList(growable: false),
      careTips: careTips
          .map((c) => CareTipRow(tip: c.tip))
          .toList(growable: false),
    );
  }

  /// Replaces the specs and care tips of a product with [content].
  ///
  /// Both lists are required and neither may be empty nor hold blank entries: a
  /// product without them leaves the PDP with two empty sections, so the form
  /// asks for both before saving and the server rejects the half-filled cases
  /// that could arrive from another client. Rows are deleted and rewritten
  /// rather than diffed, so the saved order is the order the admin typed.
  Future<void> saveProductContent(
    Session session, {
    required int productId,
    required ProductContent content,
  }) async {
    await requireAdmin(session);

    final product = await Product.db.findById(session, productId);
    if (product == null) {
      throw CuackServerException(code: 'productNotFound');
    }

    _validateContent(content);

    await session.db.transaction((tx) async {
      await ProductSpec.db.deleteWhere(
        session,
        where: (t) => t.productId.equals(productId),
        transaction: tx,
      );
      for (final spec in content.specs) {
        await ProductSpec.db.insertRow(
          session,
          ProductSpec(
            label: spec.label.trim(),
            value: spec.value.trim(),
            productId: productId,
          ),
          transaction: tx,
        );
      }

      await CareTip.db.deleteWhere(
        session,
        where: (t) => t.productId.equals(productId),
        transaction: tx,
      );
      for (final tip in content.careTips) {
        await CareTip.db.insertRow(
          session,
          CareTip(tip: tip.tip.trim(), productId: productId),
          transaction: tx,
        );
      }
    });

    await _publishCatalogChanged(session, productId);
  }

  static const int _maxContentRows = 30;
  static const int _maxSpecLabelLength = 60;
  static const int _maxSpecValueLength = 200;
  static const int _maxCareTipLength = 200;

  /// Rejects content the PDP could not render or that would bloat the row:
  /// no specs, no care tips, empty/whitespace rows, too many rows or strings
  /// longer than the admin form allows.
  void _validateContent(ProductContent content) {
    if (content.specs.isEmpty) {
      throw CuackServerException(code: 'specsRequired');
    }
    if (content.specs.length > _maxContentRows) {
      throw CuackServerException(code: 'tooManySpecs');
    }
    if (content.specs.any(
      (s) =>
          s.label.trim().isEmpty ||
          s.value.trim().isEmpty ||
          s.label.trim().length > _maxSpecLabelLength ||
          s.value.trim().length > _maxSpecValueLength,
    )) {
      throw CuackServerException(code: 'specsInvalid');
    }
    if (content.careTips.isEmpty) {
      throw CuackServerException(code: 'careTipsRequired');
    }
    if (content.careTips.length > _maxContentRows) {
      throw CuackServerException(code: 'tooManyCareTips');
    }
    if (content.careTips.any(
      (c) => c.tip.trim().isEmpty || c.tip.trim().length > _maxCareTipLength,
    )) {
      throw CuackServerException(code: 'careTipsInvalid');
    }
  }

  /// Creates a new product row and returns it with its assigned [Product.id].
  Future<Product> createProduct(Session session, Product product) async {
    await requireAdmin(session);
    _validateProduct(product);

    final saved = await Product.db.insertRow(
      session,
      product.copyWith(id: null),
    );
    await session.messages.postMessage(
      StoreChannels.catalog,
      StoreUpdate(
        kind: StoreUpdateKind.catalogChanged,
        productId: saved.id?.toString(),
      ),
    );
    await session.messages.postMessage(
      StoreChannels.staff,
      StoreUpdate(
        kind: StoreUpdateKind.catalogChanged,
        productId: saved.id?.toString(),
      ),
    );
    return saved;
  }

  /// Updates an existing product row (identified by [Product.id]) and returns
  /// the updated row.
  Future<Product> updateProduct(Session session, Product product) async {
    await requireAdmin(session);
    final id = product.id;
    if (id == null) {
      throw CuackServerException(code: 'productNotFound');
    }
    final existing = await Product.db.findById(session, id);
    if (existing == null) {
      throw CuackServerException(code: 'productNotFound');
    }
    _validateProduct(product);
    // Se conservan los campos que gestiona la subida de modelo (no vienen del
    // formulario) para no pisarlos si otro admin acaba de subir uno.
    final updated = await Product.db.updateRow(
      session,
      Product(
        id: existing.id,
        name: product.name.trim(),
        descriptionShort: product.descriptionShort.trim(),
        descriptionFull: product.descriptionFull.trim(),
        series: product.series.trim(),
        priceCents: product.priceCents,
        originalPriceCents: product.originalPriceCents,
        ratingScore: product.ratingScore,
        reviewCount: product.reviewCount,
        cuackPoints: product.cuackPoints,
        imageUrl: product.imageUrl.trim(),
        gallery: List<String>.from(product.gallery),
        badges: List<String>.from(product.badges),
        modelUrl: existing.modelUrl,
        modelBytes: existing.modelBytes,
        modelAutoRotate: existing.modelAutoRotate,
        tintColorHex: product.tintColorHex,
        serialNumber: product.serialNumber,
        totalEdition: product.totalEdition,
        published: product.published,
        categoryId: product.categoryId,
        category: product.category,
      ),
    );
    await session.messages.postMessage(
      StoreChannels.catalog,
      StoreUpdate(
        kind: StoreUpdateKind.catalogChanged,
        productId: updated.id?.toString(),
      ),
    );
    await session.messages.postMessage(
      StoreChannels.staff,
      StoreUpdate(
        kind: StoreUpdateKind.catalogChanged,
        productId: updated.id?.toString(),
      ),
    );
    return updated;
  }

  /// Valida los campos editables del producto en el servidor: el formulario
  /// del panel no es la única frontera de confianza.
  void _validateProduct(Product product) {
    final name = product.name.trim();
    final short = product.descriptionShort.trim();
    final full = product.descriptionFull.trim();
    final series = product.series.trim();
    if (name.isEmpty ||
        name.length > 120 ||
        short.isEmpty ||
        short.length > 300 ||
        full.isEmpty ||
        full.length > 5000 ||
        series.isEmpty ||
        series.length > 100) {
      throw CuackServerException(code: 'invalidProduct');
    }
    if (product.priceCents < 0 || product.priceCents > 100000000) {
      throw CuackServerException(code: 'invalidPrice');
    }
    if (product.originalPriceCents != null &&
        (product.originalPriceCents! < 0 ||
            product.originalPriceCents! > 100000000)) {
      throw CuackServerException(code: 'invalidPrice');
    }
    if (product.reviewCount < 0 ||
        product.cuackPoints < 0 ||
        product.cuackPoints > 100000 ||
        product.ratingScore < 0 ||
        product.ratingScore > 5) {
      throw CuackServerException(code: 'invalidProduct');
    }
    if (product.gallery.length > 20 ||
        product.gallery.any((g) => g.length > 500) ||
        product.imageUrl.length > 500 ||
        product.badges.length > 20 ||
        product.badges.any((b) => b.length > 60)) {
      throw CuackServerException(code: 'invalidProduct');
    }
  }

  /// Soft-deletes a product (`published=false`) so historical order items keep
  /// their foreign key references intact.
  Future<void> deleteProduct(Session session, int id) async {
    await requireAdmin(session);
    final product = await Product.db.findById(session, id);
    if (product == null) {
      throw CuackServerException(code: 'productNotFound');
    }
    await Product.db.updateRow(session, product.copyWith(published: false));
    await _publishCatalogChanged(session, id);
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
  static const int _maxImageUploadBytes = 8 * 1024 * 1024;

  Future<String> uploadProductImage(
    Session session,
    ByteData bytes,
    String extension, {
    String? productId,
  }) async {
    await requireAdmin(session);

    final ext = extension.toLowerCase().replaceFirst('.', '');
    final contentType = _imageContentTypes[ext];
    if (contentType == null ||
        bytes.lengthInBytes == 0 ||
        bytes.lengthInBytes > _maxImageUploadBytes) {
      throw CuackServerException(code: 'invalidImage');
    }

    final payload = bytes.buffer.asUint8List(
      bytes.offsetInBytes,
      bytes.lengthInBytes,
    );
    if (!_matchesImageMagic(payload, ext)) {
      throw CuackServerException(code: 'invalidImage');
    }

    int? parsedProductId;
    Product? product;
    if (productId != null && productId.trim().isNotEmpty) {
      parsedProductId = int.tryParse(productId.trim());
      if (parsedProductId == null) {
        throw CuackServerException(code: 'productNotFound');
      }
      product = await Product.db.findById(session, parsedProductId);
      if (product == null) {
        throw CuackServerException(code: 'productNotFound');
      }
    }

    final path = 'images/${const Uuid().v4()}.$ext';
    await session.storage.storeFile(
      storageId: 'public',
      path: path,
      byteData: bytes,
      options: StoreFileOptions(
        metadata: FileMetadata(
          contentType: contentType,
          cacheControl: 'public, max-age=86400',
        ),
      ),
    );

    String url;
    if (session.server.serverpod.storage['public'] is! DatabaseCloudStorage) {
      url = (await session.storage.publicDownloadUrl(
        storageId: 'public',
        path: path,
      )).toString();
    } else {
      url = _publicImagesUrl(session, path);
    }

    if (product != null) {
      final previousUrl = product.imageUrl;
      final updated = await Product.db.updateRow(
        session,
        product.copyWith(imageUrl: url),
      );
      if (previousUrl.isNotEmpty && previousUrl != url) {
        await _deleteStoredImage(session, previousUrl);
      }
      await _publishCatalogChanged(session, updated.id!);
    }
    return url;
  }

  /// Comprueba la cabecera real del archivo contra la extensión declarada y
  /// el tipo MIME con el que se servirá.
  bool _matchesImageMagic(List<int> bytes, String ext) {
    bool startsWith(List<int> magic) {
      if (bytes.length < magic.length) return false;
      for (var i = 0; i < magic.length; i++) {
        if (bytes[i] != magic[i]) return false;
      }
      return true;
    }

    switch (ext) {
      case 'png':
        return startsWith([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]);
      case 'jpg':
      case 'jpeg':
        return startsWith([0xFF, 0xD8, 0xFF]);
      case 'gif':
        return startsWith([0x47, 0x49, 0x46, 0x38, 0x37, 0x61]) ||
            startsWith([0x47, 0x49, 0x46, 0x38, 0x39, 0x61]);
      case 'webp':
        return bytes.length >= 12 &&
            startsWith([0x52, 0x49, 0x46, 0x46]) &&
            bytes[8] == 0x57 &&
            bytes[9] == 0x45 &&
            bytes[10] == 0x42 &&
            bytes[11] == 0x50;
      default:
        return false;
    }
  }

  /// Borra una imagen anterior del storage público si es una subida propia
  /// (`images/<uuid>.<ext>`), ignorando si ya no existe.
  Future<void> _deleteStoredImage(Session session, String previousUrl) async {
    String? storagePath;
    if (previousUrl.startsWith('images/')) {
      storagePath = previousUrl;
    } else {
      final uri = Uri.tryParse(previousUrl);
      final path = uri?.path ?? '';
      if (path.startsWith('/images/')) {
        storagePath = path.substring(1);
      }
    }
    if (storagePath == null || !storagePath.startsWith('images/')) return;
    try {
      await session.storage.deleteFile(storageId: 'public', path: storagePath);
    } on CloudStorageFileNotFoundException {
      // Ya no existe: la fila apunta a la nueva.
    }
  }

  /// Uploads the 3D model of a product and returns the path it is served at.
  ///
  /// The admin converts the `.glb` to `.fsceneb` in the browser and sends the
  /// converted bytes, so the server never needs an importer and never stores a
  /// `.glb` that a client could not render.
  ///
  /// [autoRotate] is stored alongside the URL instead of being baked into the
  /// file: it is a presentation choice the admin can change without reuploading
  /// 4 MB, so `null` means "leave it as it was".
  Future<String> uploadProductModel(
    Session session,
    ByteData bytes, {
    required int productId,
    bool? autoRotate,
  }) async {
    await requireAdmin(session);

    final product = await Product.db.findById(session, productId);
    if (product == null) {
      throw CuackServerException(code: 'productNotFound');
    }
    if (bytes.lengthInBytes == 0) {
      throw CuackServerException(code: 'modelEmpty');
    }
    if (bytes.lengthInBytes > kMaxModelUploadBytes) {
      throw CuackServerException(code: 'modelTooLarge');
    }

    final payload = bytes.buffer.asUint8List(
      bytes.offsetInBytes,
      bytes.lengthInBytes,
    );
    if (!hasFscenebMagicBytes(payload)) {
      throw CuackServerException(code: 'modelNotFsceneb');
    }

    final path = 'models/${const Uuid().v4()}.fsceneb';
    await session.storage.storeFile(
      storageId: 'public',
      path: path,
      byteData: bytes,
      options: StoreFileOptions(
        metadata: FileMetadata(
          contentType: 'application/octet-stream',
          // A fresh UUID per upload means the bytes at this path never change.
          cacheControl: 'public, max-age=31536000, immutable',
        ),
      ),
    );

    final previousUrl = product.modelUrl;
    await Product.db.updateRow(
      session,
      product.copyWith(
        modelUrl: path,
        modelBytes: bytes.lengthInBytes,
        modelAutoRotate: autoRotate ?? product.modelAutoRotate,
      ),
    );

    // Only after the row points at the new file: if the delete fails, the worst
    // case is an orphan object in storage, never a product pointing at a model
    // that is not there.
    if (previousUrl != null && previousUrl.isNotEmpty) {
      await _deleteStoredModel(session, previousUrl);
    }

    await _publishCatalogChanged(session, productId);

    if (session.server.serverpod.storage['public'] is! DatabaseCloudStorage) {
      return path;
    }
    return _publicModelsUrl(session, path);
  }

  /// Removes the 3D model of a product, after clearing the fields that point at
  /// it. Returns `true` when the product had one.
  Future<bool> deleteProductModel(
    Session session, {
    required int productId,
  }) async {
    await requireAdmin(session);

    final product = await Product.db.findById(session, productId);
    if (product == null) {
      throw CuackServerException(code: 'productNotFound');
    }

    final previousUrl = product.modelUrl;
    await Product.db.updateRow(
      session,
      product.copyWith(
        modelUrl: null,
        modelBytes: null,
        modelAutoRotate: null,
      ),
    );
    if (previousUrl != null && previousUrl.isNotEmpty) {
      await _deleteStoredModel(session, previousUrl);
    }
    await _publishCatalogChanged(session, productId);
    return previousUrl != null && previousUrl.isNotEmpty;
  }

  /// Deletes a stored model, ignoring the case where it is already gone.
  Future<void> _deleteStoredModel(Session session, String path) async {
    if (!path.startsWith(kModelStoragePrefix)) return;
    try {
      await session.storage.deleteFile(storageId: 'public', path: path);
    } on CloudStorageFileNotFoundException {
      // Already deleted, or a seed value that was never uploaded. Either way
      // the row no longer points at it.
    }
  }

  /// Tells every client that the catalog changed, on the public and staff
  /// channels.
  Future<void> _publishCatalogChanged(Session session, int productId) async {
    await session.messages.postMessage(
      StoreChannels.catalog,
      StoreUpdate(
        kind: StoreUpdateKind.catalogChanged,
        productId: productId.toString(),
      ),
    );
    await session.messages.postMessage(
      StoreChannels.staff,
      StoreUpdate(
        kind: StoreUpdateKind.catalogChanged,
        productId: productId.toString(),
      ),
    );
  }

  /// Absolute URL of [path] in the public storage, as served by the web server.
  ///
  /// [path] already starts with `images/`, which is the prefix the
  /// `PublicImagesRoute` is mounted at, so it is only rooted here.
  String _publicImagesUrl(Session session, String path) =>
      _publicStorageUrl(session, path);

  /// Absolute URL of a 3D model in the public storage.
  ///
  /// Same scheme/host/port as the images: both are served by the same web server,
  /// just mounted at a different prefix.
  String _publicModelsUrl(Session session, String path) =>
      _publicStorageUrl(session, path);

  /// Absolute URL of [path] in the public storage, as served by the web server.
  ///
  /// [path] already includes the prefix the matching route is mounted at
  /// (`images/` or `models/`), so it is only rooted here.
  String _publicStorageUrl(Session session, String path) {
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
    await requireAdmin(session);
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
    await requireAdmin(session);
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
    await requireAdmin(session);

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
      return (t) => [t.ratingScore.desc(), t.id.asc()];
    case 'priceAsc':
      return (t) => [t.priceCents.asc(), t.id.asc()];
    case 'priceDesc':
      return (t) => [t.priceCents.desc(), t.id.asc()];
    default:
      return (t) => [t.id.desc()];
  }
}
