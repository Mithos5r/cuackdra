/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:cuackdra_server/src/generated/catalog/product.dart'
    as _igdnb3fw;
import 'package:cuackdra_server/src/generated/catalog/product_content.dart'
    as _i092zver;
import 'package:cuackdra_server/src/generated/home/news_article.dart'
    as _ihc7d5mr;
import 'package:cuackdra_server/src/generated/orders/order_status.dart'
    as _i3js6xsy;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../admin/admin_endpoint.dart' as _ido5l6pj;
import '../admin/curation_endpoint.dart' as _iov9zodo;
import '../admin/staff_endpoint.dart' as _i3j3qj51;
import '../auth/cuack_auth_endpoint.dart' as _i0zsmlb2;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/google_idp_endpoint.dart' as _i71axiz0;
import '../auth/refresh_jwt_token_endpoint.dart' as _iwnqml6c;
import '../cart/cart_endpoint.dart' as _i46xkdiw;
import '../catalog/catalog_endpoint.dart' as _i34yojlc;
import '../favorites/favorites_endpoint.dart' as _iur6orel;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../home/home_endpoint.dart' as _ia783v5s;
import '../orders/order_endpoint.dart' as _iuf1spo6;
import '../profile/profile_endpoint.dart' as _i6ky944g;
import '../search/search_endpoint.dart' as _i2f0v2ey;
import '../streams/store_events_endpoint.dart' as _ii4kj89q;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'admin': _ido5l6pj.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'curation': _iov9zodo.CurationEndpoint()
        ..initialize(
          server,
          'curation',
          null,
        ),
      'staff': _i3j3qj51.StaffEndpoint()
        ..initialize(
          server,
          'staff',
          null,
        ),
      'cuackAuth': _i0zsmlb2.CuackAuthEndpoint()
        ..initialize(
          server,
          'cuackAuth',
          null,
        ),
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'googleIdp': _i71axiz0.GoogleIdpEndpoint()
        ..initialize(
          server,
          'googleIdp',
          null,
        ),
      'cuackRefreshJwtTokens': _iwnqml6c.CuackRefreshJwtTokensEndpoint()
        ..initialize(
          server,
          'cuackRefreshJwtTokens',
          null,
        ),
      'cart': _i46xkdiw.CartEndpoint()
        ..initialize(
          server,
          'cart',
          null,
        ),
      'catalog': _i34yojlc.CatalogEndpoint()
        ..initialize(
          server,
          'catalog',
          null,
        ),
      'favorites': _iur6orel.FavoritesEndpoint()
        ..initialize(
          server,
          'favorites',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'home': _ia783v5s.HomeEndpoint()
        ..initialize(
          server,
          'home',
          null,
        ),
      'order': _iuf1spo6.OrderEndpoint()
        ..initialize(
          server,
          'order',
          null,
        ),
      'profile': _i6ky944g.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'search': _i2f0v2ey.SearchEndpoint()
        ..initialize(
          server,
          'search',
          null,
        ),
      'storeEvents': _ii4kj89q.StoreEventsEndpoint()
        ..initialize(
          server,
          'storeEvents',
          null,
        ),
    };
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'seed': _is.MethodConnector(
          name: 'seed',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ido5l6pj.AdminEndpoint).seed(session),
        ),
        'seedDemoUser': _is.MethodConnector(
          name: 'seedDemoUser',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ido5l6pj.AdminEndpoint)
                  .seedDemoUser(session),
        ),
      },
    );
    connectors['curation'] = _is.EndpointConnector(
      name: 'curation',
      endpoint: endpoints['curation']!,
      methodConnectors: {
        'listShelf': _is.MethodConnector(
          name: 'listShelf',
          params: {
            'slug': _is.ParameterDescription(
              name: 'slug',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'includeUnpublished': _is.ParameterDescription(
              name: 'includeUnpublished',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .listShelf(
                    session,
                    params['slug'],
                    includeUnpublished: params['includeUnpublished'],
                  ),
        ),
        'setShelf': _is.MethodConnector(
          name: 'setShelf',
          params: {
            'slug': _is.ParameterDescription(
              name: 'slug',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'productIds': _is.ParameterDescription(
              name: 'productIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .setShelf(
                    session,
                    params['slug'],
                    params['productIds'],
                  ),
        ),
        'topSellers': _is.MethodConnector(
          name: 'topSellers',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .topSellers(
                    session,
                    limit: params['limit'],
                  ),
        ),
        'listNews': _is.MethodConnector(
          name: 'listNews',
          params: {
            'includeHidden': _is.ParameterDescription(
              name: 'includeHidden',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .listNews(
                    session,
                    includeHidden: params['includeHidden'],
                  ),
        ),
        'createNews': _is.MethodConnector(
          name: 'createNews',
          params: {
            'article': _is.ParameterDescription(
              name: 'article',
              type: _is.getType<_ihc7d5mr.NewsArticle>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .createNews(
                    session,
                    params['article'],
                  ),
        ),
        'updateNews': _is.MethodConnector(
          name: 'updateNews',
          params: {
            'article': _is.ParameterDescription(
              name: 'article',
              type: _is.getType<_ihc7d5mr.NewsArticle>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .updateNews(
                    session,
                    params['article'],
                  ),
        ),
        'deleteNews': _is.MethodConnector(
          name: 'deleteNews',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .deleteNews(
                    session,
                    params['id'],
                  ),
        ),
        'setNewsOrder': _is.MethodConnector(
          name: 'setNewsOrder',
          params: {
            'ids': _is.ParameterDescription(
              name: 'ids',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .setNewsOrder(
                    session,
                    params['ids'],
                  ),
        ),
        'setNewsVisibility': _is.MethodConnector(
          name: 'setNewsVisibility',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'visible': _is.ParameterDescription(
              name: 'visible',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['curation'] as _iov9zodo.CurationEndpoint)
                  .setNewsVisibility(
                    session,
                    params['id'],
                    visible: params['visible'],
                  ),
        ),
      },
    );
    connectors['staff'] = _is.EndpointConnector(
      name: 'staff',
      endpoint: endpoints['staff']!,
      methodConnectors: {
        'listProducts': _is.MethodConnector(
          name: 'listProducts',
          params: {
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'includeUnpublished': _is.ParameterDescription(
              name: 'includeUnpublished',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sort': _is.ParameterDescription(
              name: 'sort',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _i3j3qj51.StaffEndpoint).listProducts(
                    session,
                    page: params['page'],
                    pageSize: params['pageSize'],
                    includeUnpublished: params['includeUnpublished'],
                    categoryId: params['categoryId'],
                    sort: params['sort'],
                  ),
        ),
        'listCategories': _is.MethodConnector(
          name: 'listCategories',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .listCategories(session),
        ),
        'getProductContent': _is.MethodConnector(
          name: 'getProductContent',
          params: {
            'productId': _is.ParameterDescription(
              name: 'productId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .getProductContent(
                    session,
                    productId: params['productId'],
                  ),
        ),
        'saveProductContent': _is.MethodConnector(
          name: 'saveProductContent',
          params: {
            'productId': _is.ParameterDescription(
              name: 'productId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<_i092zver.ProductContent>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .saveProductContent(
                    session,
                    productId: params['productId'],
                    content: params['content'],
                  ),
        ),
        'createProduct': _is.MethodConnector(
          name: 'createProduct',
          params: {
            'product': _is.ParameterDescription(
              name: 'product',
              type: _is.getType<_igdnb3fw.Product>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _i3j3qj51.StaffEndpoint).createProduct(
                    session,
                    params['product'],
                  ),
        ),
        'updateProduct': _is.MethodConnector(
          name: 'updateProduct',
          params: {
            'product': _is.ParameterDescription(
              name: 'product',
              type: _is.getType<_igdnb3fw.Product>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _i3j3qj51.StaffEndpoint).updateProduct(
                    session,
                    params['product'],
                  ),
        ),
        'deleteProduct': _is.MethodConnector(
          name: 'deleteProduct',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _i3j3qj51.StaffEndpoint).deleteProduct(
                    session,
                    params['id'],
                  ),
        ),
        'uploadProductImage': _is.MethodConnector(
          name: 'uploadProductImage',
          params: {
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'extension': _is.ParameterDescription(
              name: 'extension',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'productId': _is.ParameterDescription(
              name: 'productId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .uploadProductImage(
                    session,
                    params['bytes'],
                    params['extension'],
                    productId: params['productId'],
                  ),
        ),
        'uploadProductModel': _is.MethodConnector(
          name: 'uploadProductModel',
          params: {
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'productId': _is.ParameterDescription(
              name: 'productId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'autoRotate': _is.ParameterDescription(
              name: 'autoRotate',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .uploadProductModel(
                    session,
                    params['bytes'],
                    productId: params['productId'],
                    autoRotate: params['autoRotate'],
                  ),
        ),
        'deleteProductModel': _is.MethodConnector(
          name: 'deleteProductModel',
          params: {
            'productId': _is.ParameterDescription(
              name: 'productId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .deleteProductModel(
                    session,
                    productId: params['productId'],
                  ),
        ),
        'setOrderStatus': _is.MethodConnector(
          name: 'setOrderStatus',
          params: {
            'orderId': _is.ParameterDescription(
              name: 'orderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i3js6xsy.OrderStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .setOrderStatus(
                    session,
                    params['orderId'],
                    params['status'],
                  ),
        ),
        'getOrderDetailAdmin': _is.MethodConnector(
          name: 'getOrderDetailAdmin',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .getOrderDetailAdmin(
                    session,
                    params['id'],
                  ),
        ),
        'listOrdersAdmin': _is.MethodConnector(
          name: 'listOrdersAdmin',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i3js6xsy.OrderStatus?>(),
              nullable: true,
            ),
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _i3j3qj51.StaffEndpoint)
                  .listOrdersAdmin(
                    session,
                    status: params['status'],
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
      },
    );
    connectors['cuackAuth'] = _is.EndpointConnector(
      name: 'cuackAuth',
      endpoint: endpoints['cuackAuth']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .register(
                    session,
                    email: params['email'],
                    password: params['password'],
                    name: params['name'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'registerToken': _is.ParameterDescription(
              name: 'registerToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .verifyRegistrationCode(
                    session,
                    registerToken: params['registerToken'],
                    code: params['code'],
                  ),
        ),
        'completeRegistration': _is.MethodConnector(
          name: 'completeRegistration',
          params: {
            'registerToken': _is.ParameterDescription(
              name: 'registerToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'verificationToken': _is.ParameterDescription(
              name: 'verificationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .completeRegistration(
                    session,
                    registerToken: params['registerToken'],
                    verificationToken: params['verificationToken'],
                  ),
        ),
        'resendRegistrationCode': _is.MethodConnector(
          name: 'resendRegistrationCode',
          params: {
            'registerToken': _is.ParameterDescription(
              name: 'registerToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .resendRegistrationCode(
                    session,
                    registerToken: params['registerToken'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'initiatePasswordReset': _is.MethodConnector(
          name: 'initiatePasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .initiatePasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyResetCode': _is.MethodConnector(
          name: 'verifyResetCode',
          params: {
            'resetTokenId': _is.ParameterDescription(
              name: 'resetTokenId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .verifyResetCode(
                    session,
                    resetTokenId: params['resetTokenId'],
                    code: params['code'],
                  ),
        ),
        'resetPassword': _is.MethodConnector(
          name: 'resetPassword',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .resetPassword(
                    session,
                    token: params['token'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'changePassword': _is.MethodConnector(
          name: 'changePassword',
          params: {
            'currentPassword': _is.ParameterDescription(
              name: 'currentPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cuackAuth'] as _i0zsmlb2.CuackAuthEndpoint)
                  .changePassword(
                    session,
                    currentPassword: params['currentPassword'],
                    newPassword: params['newPassword'],
                  ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['googleIdp'] = _is.EndpointConnector(
      name: 'googleIdp',
      endpoint: endpoints['googleIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'idToken': _is.ParameterDescription(
              name: 'idToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'accessToken': _is.ParameterDescription(
              name: 'accessToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint).login(
                    session,
                    idToken: params['idToken'],
                    accessToken: params['accessToken'],
                  ),
        ),
        'loginWithCode': _is.MethodConnector(
          name: 'loginWithCode',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'codeVerifier': _is.ParameterDescription(
              name: 'codeVerifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'redirectUri': _is.ParameterDescription(
              name: 'redirectUri',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint)
                  .loginWithCode(
                    session,
                    code: params['code'],
                    codeVerifier: params['codeVerifier'],
                    redirectUri: params['redirectUri'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['cuackRefreshJwtTokens'] = _is.EndpointConnector(
      name: 'cuackRefreshJwtTokens',
      endpoint: endpoints['cuackRefreshJwtTokens']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cuackRefreshJwtTokens']
                          as _iwnqml6c.CuackRefreshJwtTokensEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['cart'] = _is.EndpointConnector(
      name: 'cart',
      endpoint: endpoints['cart']!,
      methodConnectors: {
        'getCart': _is.MethodConnector(
          name: 'getCart',
          params: {
            'anonymousId': _is.ParameterDescription(
              name: 'anonymousId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cart'] as _i46xkdiw.CartEndpoint).getCart(
                session,
                anonymousId: params['anonymousId'],
              ),
        ),
        'addItem': _is.MethodConnector(
          name: 'addItem',
          params: {
            'productId': _is.ParameterDescription(
              name: 'productId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'quantity': _is.ParameterDescription(
              name: 'quantity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'anonymousId': _is.ParameterDescription(
              name: 'anonymousId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cart'] as _i46xkdiw.CartEndpoint).addItem(
                session,
                productId: params['productId'],
                quantity: params['quantity'],
                anonymousId: params['anonymousId'],
              ),
        ),
        'updateQuantity': _is.MethodConnector(
          name: 'updateQuantity',
          params: {
            'cartItemId': _is.ParameterDescription(
              name: 'cartItemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'quantity': _is.ParameterDescription(
              name: 'quantity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'anonymousId': _is.ParameterDescription(
              name: 'anonymousId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cart'] as _i46xkdiw.CartEndpoint).updateQuantity(
                    session,
                    cartItemId: params['cartItemId'],
                    quantity: params['quantity'],
                    anonymousId: params['anonymousId'],
                  ),
        ),
        'removeItem': _is.MethodConnector(
          name: 'removeItem',
          params: {
            'cartItemId': _is.ParameterDescription(
              name: 'cartItemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'anonymousId': _is.ParameterDescription(
              name: 'anonymousId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cart'] as _i46xkdiw.CartEndpoint).removeItem(
                    session,
                    params['cartItemId'],
                    anonymousId: params['anonymousId'],
                  ),
        ),
        'clear': _is.MethodConnector(
          name: 'clear',
          params: {
            'anonymousId': _is.ParameterDescription(
              name: 'anonymousId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cart'] as _i46xkdiw.CartEndpoint).clear(
                session,
                anonymousId: params['anonymousId'],
              ),
        ),
        'mergeGuestCart': _is.MethodConnector(
          name: 'mergeGuestCart',
          params: {
            'anonymousId': _is.ParameterDescription(
              name: 'anonymousId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cart'] as _i46xkdiw.CartEndpoint).mergeGuestCart(
                    session,
                    anonymousId: params['anonymousId'],
                  ),
        ),
      },
    );
    connectors['catalog'] = _is.EndpointConnector(
      name: 'catalog',
      endpoint: endpoints['catalog']!,
      methodConnectors: {
        'listProducts': _is.MethodConnector(
          name: 'listProducts',
          params: {
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sort': _is.ParameterDescription(
              name: 'sort',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['catalog'] as _i34yojlc.CatalogEndpoint)
                  .listProducts(
                    session,
                    page: params['page'],
                    pageSize: params['pageSize'],
                    categoryId: params['categoryId'],
                    sort: params['sort'],
                  ),
        ),
        'getProduct': _is.MethodConnector(
          name: 'getProduct',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['catalog'] as _i34yojlc.CatalogEndpoint)
                  .getProduct(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['favorites'] = _is.EndpointConnector(
      name: 'favorites',
      endpoint: endpoints['favorites']!,
      methodConnectors: {
        'getIds': _is.MethodConnector(
          name: 'getIds',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['favorites'] as _iur6orel.FavoritesEndpoint)
                  .getIds(session),
        ),
        'setFavorite': _is.MethodConnector(
          name: 'setFavorite',
          params: {
            'productId': _is.ParameterDescription(
              name: 'productId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'favorite': _is.ParameterDescription(
              name: 'favorite',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['favorites'] as _iur6orel.FavoritesEndpoint)
                  .setFavorite(
                    session,
                    params['productId'],
                    params['favorite'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['home'] = _is.EndpointConnector(
      name: 'home',
      endpoint: endpoints['home']!,
      methodConnectors: {
        'feed': _is.MethodConnector(
          name: 'feed',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['home'] as _ia783v5s.HomeEndpoint).feed(session),
        ),
      },
    );
    connectors['order'] = _is.EndpointConnector(
      name: 'order',
      endpoint: endpoints['order']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'receiverName': _is.ParameterDescription(
              name: 'receiverName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'shippingAddress': _is.ParameterDescription(
              name: 'shippingAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'shippingPostalCode': _is.ParameterDescription(
              name: 'shippingPostalCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'shippingCity': _is.ParameterDescription(
              name: 'shippingCity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'shippingPhone': _is.ParameterDescription(
              name: 'shippingPhone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'paymentMethod': _is.ParameterDescription(
              name: 'paymentMethod',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'billingSameAsShipping': _is.ParameterDescription(
              name: 'billingSameAsShipping',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'billingName': _is.ParameterDescription(
              name: 'billingName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'billingTaxId': _is.ParameterDescription(
              name: 'billingTaxId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'billingPostalCode': _is.ParameterDescription(
              name: 'billingPostalCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'billingAddress': _is.ParameterDescription(
              name: 'billingAddress',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'idempotencyKey': _is.ParameterDescription(
              name: 'idempotencyKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['order'] as _iuf1spo6.OrderEndpoint).create(
                session,
                receiverName: params['receiverName'],
                shippingAddress: params['shippingAddress'],
                shippingPostalCode: params['shippingPostalCode'],
                shippingCity: params['shippingCity'],
                shippingPhone: params['shippingPhone'],
                paymentMethod: params['paymentMethod'],
                billingSameAsShipping: params['billingSameAsShipping'],
                billingName: params['billingName'],
                billingTaxId: params['billingTaxId'],
                billingPostalCode: params['billingPostalCode'],
                billingAddress: params['billingAddress'],
                idempotencyKey: params['idempotencyKey'],
              ),
        ),
        'get': _is.MethodConnector(
          name: 'get',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['order'] as _iuf1spo6.OrderEndpoint).get(
                session,
                params['id'],
              ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i3js6xsy.OrderStatus?>(),
              nullable: true,
            ),
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['order'] as _iuf1spo6.OrderEndpoint).list(
                session,
                status: params['status'],
                page: params['page'],
                pageSize: params['pageSize'],
              ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'get': _is.MethodConnector(
          name: 'get',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i6ky944g.ProfileEndpoint)
                  .get(session),
        ),
      },
    );
    connectors['search'] = _is.EndpointConnector(
      name: 'search',
      endpoint: endpoints['search']!,
      methodConnectors: {
        'search': _is.MethodConnector(
          name: 'search',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['search'] as _i2f0v2ey.SearchEndpoint).search(
                    session,
                    query: params['query'],
                    categoryId: params['categoryId'],
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
      },
    );
    connectors['storeEvents'] = _is.EndpointConnector(
      name: 'storeEvents',
      endpoint: endpoints['storeEvents']!,
      methodConnectors: {
        'watchCatalog': _is.MethodStreamConnector(
          name: 'watchCatalog',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['storeEvents'] as _ii4kj89q.StoreEventsEndpoint)
                  .watchCatalog(session),
        ),
        'watchMyUpdates': _is.MethodStreamConnector(
          name: 'watchMyUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['storeEvents'] as _ii4kj89q.StoreEventsEndpoint)
                  .watchMyUpdates(session),
        ),
        'watchStaff': _is.MethodStreamConnector(
          name: 'watchStaff',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['storeEvents'] as _ii4kj89q.StoreEventsEndpoint)
                  .watchStaff(session),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeEndpoints(server);
  }
}
