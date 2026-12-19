/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cuackdra_server/src/generated/catalog/category.dart'
    as _ij4xr0v3;
import 'package:cuackdra_server/src/generated/home/news_article.dart'
    as _ihc7d5mr;
import 'package:cuackdra_server/src/generated/home/top_seller.dart'
    as _isrw8jic;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'auth/pending_registration.dart' as _ioitm4ew;
import 'cart/cart.dart' as _insii4vc;
import 'cart/cart_item.dart' as _i21y2lxm;
import 'cart/cart_item_view.dart' as _ibvkp5p4;
import 'cart/cart_view.dart' as _iw34nn53;
import 'catalog/care_tip.dart' as _iob2lx66;
import 'catalog/care_tip_row.dart' as _iemj6g5w;
import 'catalog/category.dart' as _i3vicioi;
import 'catalog/product.dart' as _ixeznjic;
import 'catalog/product_content.dart' as _i4zg1zv4;
import 'catalog/product_detail.dart' as _i20ee3gj;
import 'catalog/product_feature.dart' as _i2n8sxvl;
import 'catalog/product_page.dart' as _ifn227yg;
import 'catalog/product_spec.dart' as _iv3mb4gd;
import 'catalog/product_spec_row.dart' as _ivb5ar3f;
import 'catalog/review.dart' as _i4juua4c;
import 'favorites/favorite.dart' as _iqtwqzrd;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'home/curated_shelf.dart' as _i1v90y9p;
import 'home/curated_shelf_item.dart' as _i5r2xs7h;
import 'home/home_dto.dart' as _inznidu0;
import 'home/news_article.dart' as _i5izjrcw;
import 'home/top_seller.dart' as _i1tnai6n;
import 'orders/order.dart' as _ia2sbmwd;
import 'orders/order_detail.dart' as _ivx8wz2i;
import 'orders/order_item.dart' as _is46w9g4;
import 'orders/order_page.dart' as _irydtguo;
import 'orders/order_status.dart' as _ishke5og;
import 'orders/order_view.dart' as _iivf83xl;
import 'profile/loyalty_reward.dart' as _ifv2j2bb;
import 'profile/loyalty_summary.dart' as _igbbs82f;
import 'profile/profile_dto.dart' as _icoea5aa;
import 'profile/profile_user.dart' as _ik47rfwj;
import 'profile/server_user.dart' as _is257gdf;
import 'shared/errors.dart' as _iz2s1ed8;
import 'shared/store_update.dart' as _idjnwonv;
import 'shared/store_update_kind.dart' as _iof9twu6;
export 'auth/pending_registration.dart';
export 'cart/cart.dart';
export 'cart/cart_item.dart';
export 'cart/cart_item_view.dart';
export 'cart/cart_view.dart';
export 'catalog/care_tip.dart';
export 'catalog/care_tip_row.dart';
export 'catalog/category.dart';
export 'catalog/product.dart';
export 'catalog/product_content.dart';
export 'catalog/product_detail.dart';
export 'catalog/product_feature.dart';
export 'catalog/product_page.dart';
export 'catalog/product_spec.dart';
export 'catalog/product_spec_row.dart';
export 'catalog/review.dart';
export 'favorites/favorite.dart';
export 'greetings/greeting.dart';
export 'home/curated_shelf.dart';
export 'home/curated_shelf_item.dart';
export 'home/home_dto.dart';
export 'home/news_article.dart';
export 'home/top_seller.dart';
export 'orders/order.dart';
export 'orders/order_detail.dart';
export 'orders/order_item.dart';
export 'orders/order_page.dart';
export 'orders/order_status.dart';
export 'orders/order_view.dart';
export 'profile/loyalty_reward.dart';
export 'profile/loyalty_summary.dart';
export 'profile/profile_dto.dart';
export 'profile/profile_user.dart';
export 'profile/server_user.dart';
export 'shared/errors.dart';
export 'shared/store_update.dart';
export 'shared/store_update_kind.dart';

class Protocol extends _is.DatabaseSerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    _isp.TableDefinition(
      name: 'care_tip',
      dartName: 'CareTip',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tip',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'care_tip_fk_0',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'cart',
      dartName: 'Cart',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'serverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'anonymousId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'cart_fk_0',
          columns: ['serverUserId'],
          referenceTable: 'server_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cart_server_user_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'serverUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cart_anonymous_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'anonymousId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'cart_item',
      dartName: 'CartItem',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cartId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'quantity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'cart_item_fk_0',
          columns: ['cartId'],
          referenceTable: 'cart',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'cart_item_fk_1',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cart_item_cart_product_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cartId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'productId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'category',
      dartName: 'Category',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'category_slug_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'curated_shelf',
      dartName: 'CuratedShelf',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'curated_shelf_slug_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'curated_shelf_item',
      dartName: 'CuratedShelfItem',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'shelfId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'position',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'curated_shelf_item_fk_0',
          columns: ['shelfId'],
          referenceTable: 'curated_shelf',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'curated_shelf_item_fk_1',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'curated_shelf_item_position_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'shelfId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'position',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'curated_shelf_item_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'shelfId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'productId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'favorite',
      dartName: 'Favorite',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'serverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'favorite_fk_0',
          columns: ['serverUserId'],
          referenceTable: 'server_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'favorite_fk_1',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'favorite_user_product_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'serverUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'productId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'loyalty_reward',
      dartName: 'LoyaltyReward',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'cuacksCost',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'news_article',
      dartName: 'NewsArticle',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'excerpt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'date',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'published',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'position',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'news_article_position_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'position',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'order',
      dartName: 'Order',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'serverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrderStatus',
        ),
        _isp.ColumnDefinition(
          name: 'totalCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eta',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'receiverName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'shippingAddress',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'shippingPostalCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'shippingCity',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'shippingPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'paymentMethod',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'billingSameAsShipping',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'billingName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'billingTaxId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'billingPostalCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'billingAddress',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'idempotencyKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'order_fk_0',
          columns: ['serverUserId'],
          referenceTable: 'server_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'order_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'serverUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'order_user_idempotency_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'serverUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'idempotencyKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'order_item',
      dartName: 'OrderItem',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'orderId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'quantity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'unitPriceCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'cuackPointsEarned',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'order_item_fk_0',
          columns: ['orderId'],
          referenceTable: 'order',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'order_item_fk_1',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'pending_registration',
      dartName: 'PendingRegistration',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'token',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'accountRequestId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'password',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'pending_registration_token_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'token',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'product',
      dartName: 'Product',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'descriptionShort',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'descriptionFull',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'series',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'priceCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'originalPriceCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'ratingScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'reviewCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'cuackPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'gallery',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'badges',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'modelUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'modelBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'modelAutoRotate',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'tintColorHex',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'serialNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'totalEdition',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'published',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'categoryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'product_fk_0',
          columns: ['categoryId'],
          referenceTable: 'category',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'product_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'categoryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'product_rating_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ratingScore',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'product_feature',
      dartName: 'ProductFeature',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'label',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'icon',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'product_feature_fk_0',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'product_spec',
      dartName: 'ProductSpec',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'label',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'value',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'product_spec_fk_0',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'review',
      dartName: 'Review',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'author',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rating',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'comment',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'review_fk_0',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'server_user',
      dartName: 'ServerUser',
      schema: 'public',
      module: 'cuackdra',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'level',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'levelLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ducksInHome',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'cuacksClub',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ordersMade',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'server_user_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'server_user_auth_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._iais.Protocol.targetTableDefinitions,
    ..._iacs.Protocol.targetTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ioitm4ew.PendingRegistration) {
      return _ioitm4ew.PendingRegistration.fromJson(data) as T;
    }
    if (t == _insii4vc.Cart) {
      return _insii4vc.Cart.fromJson(data) as T;
    }
    if (t == _i21y2lxm.CartItem) {
      return _i21y2lxm.CartItem.fromJson(data) as T;
    }
    if (t == _ibvkp5p4.CartItemView) {
      return _ibvkp5p4.CartItemView.fromJson(data) as T;
    }
    if (t == _iw34nn53.CartView) {
      return _iw34nn53.CartView.fromJson(data) as T;
    }
    if (t == _iob2lx66.CareTip) {
      return _iob2lx66.CareTip.fromJson(data) as T;
    }
    if (t == _iemj6g5w.CareTipRow) {
      return _iemj6g5w.CareTipRow.fromJson(data) as T;
    }
    if (t == _i3vicioi.Category) {
      return _i3vicioi.Category.fromJson(data) as T;
    }
    if (t == _ixeznjic.Product) {
      return _ixeznjic.Product.fromJson(data) as T;
    }
    if (t == _i4zg1zv4.ProductContent) {
      return _i4zg1zv4.ProductContent.fromJson(data) as T;
    }
    if (t == _i20ee3gj.ProductDetail) {
      return _i20ee3gj.ProductDetail.fromJson(data) as T;
    }
    if (t == _i2n8sxvl.ProductFeature) {
      return _i2n8sxvl.ProductFeature.fromJson(data) as T;
    }
    if (t == _ifn227yg.ProductPage) {
      return _ifn227yg.ProductPage.fromJson(data) as T;
    }
    if (t == _iv3mb4gd.ProductSpec) {
      return _iv3mb4gd.ProductSpec.fromJson(data) as T;
    }
    if (t == _ivb5ar3f.ProductSpecRow) {
      return _ivb5ar3f.ProductSpecRow.fromJson(data) as T;
    }
    if (t == _i4juua4c.Review) {
      return _i4juua4c.Review.fromJson(data) as T;
    }
    if (t == _iqtwqzrd.Favorite) {
      return _iqtwqzrd.Favorite.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i1v90y9p.CuratedShelf) {
      return _i1v90y9p.CuratedShelf.fromJson(data) as T;
    }
    if (t == _i5r2xs7h.CuratedShelfItem) {
      return _i5r2xs7h.CuratedShelfItem.fromJson(data) as T;
    }
    if (t == _inznidu0.HomeFeed) {
      return _inznidu0.HomeFeed.fromJson(data) as T;
    }
    if (t == _i5izjrcw.NewsArticle) {
      return _i5izjrcw.NewsArticle.fromJson(data) as T;
    }
    if (t == _i1tnai6n.TopSeller) {
      return _i1tnai6n.TopSeller.fromJson(data) as T;
    }
    if (t == _ia2sbmwd.Order) {
      return _ia2sbmwd.Order.fromJson(data) as T;
    }
    if (t == _ivx8wz2i.OrderDetail) {
      return _ivx8wz2i.OrderDetail.fromJson(data) as T;
    }
    if (t == _is46w9g4.OrderItem) {
      return _is46w9g4.OrderItem.fromJson(data) as T;
    }
    if (t == _irydtguo.OrderPage) {
      return _irydtguo.OrderPage.fromJson(data) as T;
    }
    if (t == _ishke5og.OrderStatus) {
      return _ishke5og.OrderStatus.fromJson(data) as T;
    }
    if (t == _iivf83xl.OrderView) {
      return _iivf83xl.OrderView.fromJson(data) as T;
    }
    if (t == _ifv2j2bb.LoyaltyReward) {
      return _ifv2j2bb.LoyaltyReward.fromJson(data) as T;
    }
    if (t == _igbbs82f.LoyaltySummary) {
      return _igbbs82f.LoyaltySummary.fromJson(data) as T;
    }
    if (t == _icoea5aa.Profile) {
      return _icoea5aa.Profile.fromJson(data) as T;
    }
    if (t == _ik47rfwj.ProfileUser) {
      return _ik47rfwj.ProfileUser.fromJson(data) as T;
    }
    if (t == _is257gdf.ServerUser) {
      return _is257gdf.ServerUser.fromJson(data) as T;
    }
    if (t == _iz2s1ed8.CuackServerException) {
      return _iz2s1ed8.CuackServerException.fromJson(data) as T;
    }
    if (t == _idjnwonv.StoreUpdate) {
      return _idjnwonv.StoreUpdate.fromJson(data) as T;
    }
    if (t == _iof9twu6.StoreUpdateKind) {
      return _iof9twu6.StoreUpdateKind.fromJson(data) as T;
    }
    if (t == _is.getType<_ioitm4ew.PendingRegistration?>()) {
      return (data != null
              ? _ioitm4ew.PendingRegistration.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_insii4vc.Cart?>()) {
      return (data != null ? _insii4vc.Cart.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i21y2lxm.CartItem?>()) {
      return (data != null ? _i21y2lxm.CartItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibvkp5p4.CartItemView?>()) {
      return (data != null ? _ibvkp5p4.CartItemView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw34nn53.CartView?>()) {
      return (data != null ? _iw34nn53.CartView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iob2lx66.CareTip?>()) {
      return (data != null ? _iob2lx66.CareTip.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iemj6g5w.CareTipRow?>()) {
      return (data != null ? _iemj6g5w.CareTipRow.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3vicioi.Category?>()) {
      return (data != null ? _i3vicioi.Category.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixeznjic.Product?>()) {
      return (data != null ? _ixeznjic.Product.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4zg1zv4.ProductContent?>()) {
      return (data != null ? _i4zg1zv4.ProductContent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i20ee3gj.ProductDetail?>()) {
      return (data != null ? _i20ee3gj.ProductDetail.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2n8sxvl.ProductFeature?>()) {
      return (data != null ? _i2n8sxvl.ProductFeature.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifn227yg.ProductPage?>()) {
      return (data != null ? _ifn227yg.ProductPage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv3mb4gd.ProductSpec?>()) {
      return (data != null ? _iv3mb4gd.ProductSpec.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivb5ar3f.ProductSpecRow?>()) {
      return (data != null ? _ivb5ar3f.ProductSpecRow.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4juua4c.Review?>()) {
      return (data != null ? _i4juua4c.Review.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqtwqzrd.Favorite?>()) {
      return (data != null ? _iqtwqzrd.Favorite.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1v90y9p.CuratedShelf?>()) {
      return (data != null ? _i1v90y9p.CuratedShelf.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5r2xs7h.CuratedShelfItem?>()) {
      return (data != null ? _i5r2xs7h.CuratedShelfItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_inznidu0.HomeFeed?>()) {
      return (data != null ? _inznidu0.HomeFeed.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5izjrcw.NewsArticle?>()) {
      return (data != null ? _i5izjrcw.NewsArticle.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1tnai6n.TopSeller?>()) {
      return (data != null ? _i1tnai6n.TopSeller.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ia2sbmwd.Order?>()) {
      return (data != null ? _ia2sbmwd.Order.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivx8wz2i.OrderDetail?>()) {
      return (data != null ? _ivx8wz2i.OrderDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_is46w9g4.OrderItem?>()) {
      return (data != null ? _is46w9g4.OrderItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irydtguo.OrderPage?>()) {
      return (data != null ? _irydtguo.OrderPage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ishke5og.OrderStatus?>()) {
      return (data != null ? _ishke5og.OrderStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iivf83xl.OrderView?>()) {
      return (data != null ? _iivf83xl.OrderView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifv2j2bb.LoyaltyReward?>()) {
      return (data != null ? _ifv2j2bb.LoyaltyReward.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igbbs82f.LoyaltySummary?>()) {
      return (data != null ? _igbbs82f.LoyaltySummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icoea5aa.Profile?>()) {
      return (data != null ? _icoea5aa.Profile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ik47rfwj.ProfileUser?>()) {
      return (data != null ? _ik47rfwj.ProfileUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_is257gdf.ServerUser?>()) {
      return (data != null ? _is257gdf.ServerUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iz2s1ed8.CuackServerException?>()) {
      return (data != null
              ? _iz2s1ed8.CuackServerException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idjnwonv.StoreUpdate?>()) {
      return (data != null ? _idjnwonv.StoreUpdate.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iof9twu6.StoreUpdateKind?>()) {
      return (data != null ? _iof9twu6.StoreUpdateKind.fromJson(data) : null)
          as T;
    }
    if (t == List<_ibvkp5p4.CartItemView>) {
      return (data as List)
              .map((e) => deserialize<_ibvkp5p4.CartItemView>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ivb5ar3f.ProductSpecRow>) {
      return (data as List)
              .map((e) => deserialize<_ivb5ar3f.ProductSpecRow>(e))
              .toList()
          as T;
    }
    if (t == List<_iemj6g5w.CareTipRow>) {
      return (data as List)
              .map((e) => deserialize<_iemj6g5w.CareTipRow>(e))
              .toList()
          as T;
    }
    if (t == List<_i2n8sxvl.ProductFeature>) {
      return (data as List)
              .map((e) => deserialize<_i2n8sxvl.ProductFeature>(e))
              .toList()
          as T;
    }
    if (t == List<_iv3mb4gd.ProductSpec>) {
      return (data as List)
              .map((e) => deserialize<_iv3mb4gd.ProductSpec>(e))
              .toList()
          as T;
    }
    if (t == List<_i4juua4c.Review>) {
      return (data as List)
              .map((e) => deserialize<_i4juua4c.Review>(e))
              .toList()
          as T;
    }
    if (t == List<_ixeznjic.Product>) {
      return (data as List)
              .map((e) => deserialize<_ixeznjic.Product>(e))
              .toList()
          as T;
    }
    if (t == List<_i5izjrcw.NewsArticle>) {
      return (data as List)
              .map((e) => deserialize<_i5izjrcw.NewsArticle>(e))
              .toList()
          as T;
    }
    if (t == List<_is46w9g4.OrderItem>) {
      return (data as List)
              .map((e) => deserialize<_is46w9g4.OrderItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iivf83xl.OrderView>) {
      return (data as List)
              .map((e) => deserialize<_iivf83xl.OrderView>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_isrw8jic.TopSeller>) {
      return (data as List)
              .map((e) => deserialize<_isrw8jic.TopSeller>(e))
              .toList()
          as T;
    }
    if (t == List<_ihc7d5mr.NewsArticle>) {
      return (data as List)
              .map((e) => deserialize<_ihc7d5mr.NewsArticle>(e))
              .toList()
          as T;
    }
    if (t == List<_ij4xr0v3.Category>) {
      return (data as List)
              .map((e) => deserialize<_ij4xr0v3.Category>(e))
              .toList()
          as T;
    }
    try {
      return _iais.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iacs.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _isp.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ioitm4ew.PendingRegistration => 'PendingRegistration',
      _insii4vc.Cart => 'Cart',
      _i21y2lxm.CartItem => 'CartItem',
      _ibvkp5p4.CartItemView => 'CartItemView',
      _iw34nn53.CartView => 'CartView',
      _iob2lx66.CareTip => 'CareTip',
      _iemj6g5w.CareTipRow => 'CareTipRow',
      _i3vicioi.Category => 'Category',
      _ixeznjic.Product => 'Product',
      _i4zg1zv4.ProductContent => 'ProductContent',
      _i20ee3gj.ProductDetail => 'ProductDetail',
      _i2n8sxvl.ProductFeature => 'ProductFeature',
      _ifn227yg.ProductPage => 'ProductPage',
      _iv3mb4gd.ProductSpec => 'ProductSpec',
      _ivb5ar3f.ProductSpecRow => 'ProductSpecRow',
      _i4juua4c.Review => 'Review',
      _iqtwqzrd.Favorite => 'Favorite',
      _izw8z7ou.Greeting => 'Greeting',
      _i1v90y9p.CuratedShelf => 'CuratedShelf',
      _i5r2xs7h.CuratedShelfItem => 'CuratedShelfItem',
      _inznidu0.HomeFeed => 'HomeFeed',
      _i5izjrcw.NewsArticle => 'NewsArticle',
      _i1tnai6n.TopSeller => 'TopSeller',
      _ia2sbmwd.Order => 'Order',
      _ivx8wz2i.OrderDetail => 'OrderDetail',
      _is46w9g4.OrderItem => 'OrderItem',
      _irydtguo.OrderPage => 'OrderPage',
      _ishke5og.OrderStatus => 'OrderStatus',
      _iivf83xl.OrderView => 'OrderView',
      _ifv2j2bb.LoyaltyReward => 'LoyaltyReward',
      _igbbs82f.LoyaltySummary => 'LoyaltySummary',
      _icoea5aa.Profile => 'Profile',
      _ik47rfwj.ProfileUser => 'ProfileUser',
      _is257gdf.ServerUser => 'ServerUser',
      _iz2s1ed8.CuackServerException => 'CuackServerException',
      _idjnwonv.StoreUpdate => 'StoreUpdate',
      _iof9twu6.StoreUpdateKind => 'StoreUpdateKind',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('cuackdra.', '');
    }

    switch (data) {
      case _ioitm4ew.PendingRegistration():
        return 'PendingRegistration';
      case _insii4vc.Cart():
        return 'Cart';
      case _i21y2lxm.CartItem():
        return 'CartItem';
      case _ibvkp5p4.CartItemView():
        return 'CartItemView';
      case _iw34nn53.CartView():
        return 'CartView';
      case _iob2lx66.CareTip():
        return 'CareTip';
      case _iemj6g5w.CareTipRow():
        return 'CareTipRow';
      case _i3vicioi.Category():
        return 'Category';
      case _ixeznjic.Product():
        return 'Product';
      case _i4zg1zv4.ProductContent():
        return 'ProductContent';
      case _i20ee3gj.ProductDetail():
        return 'ProductDetail';
      case _i2n8sxvl.ProductFeature():
        return 'ProductFeature';
      case _ifn227yg.ProductPage():
        return 'ProductPage';
      case _iv3mb4gd.ProductSpec():
        return 'ProductSpec';
      case _ivb5ar3f.ProductSpecRow():
        return 'ProductSpecRow';
      case _i4juua4c.Review():
        return 'Review';
      case _iqtwqzrd.Favorite():
        return 'Favorite';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i1v90y9p.CuratedShelf():
        return 'CuratedShelf';
      case _i5r2xs7h.CuratedShelfItem():
        return 'CuratedShelfItem';
      case _inznidu0.HomeFeed():
        return 'HomeFeed';
      case _i5izjrcw.NewsArticle():
        return 'NewsArticle';
      case _i1tnai6n.TopSeller():
        return 'TopSeller';
      case _ia2sbmwd.Order():
        return 'Order';
      case _ivx8wz2i.OrderDetail():
        return 'OrderDetail';
      case _is46w9g4.OrderItem():
        return 'OrderItem';
      case _irydtguo.OrderPage():
        return 'OrderPage';
      case _ishke5og.OrderStatus():
        return 'OrderStatus';
      case _iivf83xl.OrderView():
        return 'OrderView';
      case _ifv2j2bb.LoyaltyReward():
        return 'LoyaltyReward';
      case _igbbs82f.LoyaltySummary():
        return 'LoyaltySummary';
      case _icoea5aa.Profile():
        return 'Profile';
      case _ik47rfwj.ProfileUser():
        return 'ProfileUser';
      case _is257gdf.ServerUser():
        return 'ServerUser';
      case _iz2s1ed8.CuackServerException():
        return 'CuackServerException';
      case _idjnwonv.StoreUpdate():
        return 'StoreUpdate';
      case _iof9twu6.StoreUpdateKind():
        return 'StoreUpdateKind';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'PendingRegistration') {
      return deserialize<_ioitm4ew.PendingRegistration>(data['data']);
    }
    if (dataClassName == 'Cart') {
      return deserialize<_insii4vc.Cart>(data['data']);
    }
    if (dataClassName == 'CartItem') {
      return deserialize<_i21y2lxm.CartItem>(data['data']);
    }
    if (dataClassName == 'CartItemView') {
      return deserialize<_ibvkp5p4.CartItemView>(data['data']);
    }
    if (dataClassName == 'CartView') {
      return deserialize<_iw34nn53.CartView>(data['data']);
    }
    if (dataClassName == 'CareTip') {
      return deserialize<_iob2lx66.CareTip>(data['data']);
    }
    if (dataClassName == 'CareTipRow') {
      return deserialize<_iemj6g5w.CareTipRow>(data['data']);
    }
    if (dataClassName == 'Category') {
      return deserialize<_i3vicioi.Category>(data['data']);
    }
    if (dataClassName == 'Product') {
      return deserialize<_ixeznjic.Product>(data['data']);
    }
    if (dataClassName == 'ProductContent') {
      return deserialize<_i4zg1zv4.ProductContent>(data['data']);
    }
    if (dataClassName == 'ProductDetail') {
      return deserialize<_i20ee3gj.ProductDetail>(data['data']);
    }
    if (dataClassName == 'ProductFeature') {
      return deserialize<_i2n8sxvl.ProductFeature>(data['data']);
    }
    if (dataClassName == 'ProductPage') {
      return deserialize<_ifn227yg.ProductPage>(data['data']);
    }
    if (dataClassName == 'ProductSpec') {
      return deserialize<_iv3mb4gd.ProductSpec>(data['data']);
    }
    if (dataClassName == 'ProductSpecRow') {
      return deserialize<_ivb5ar3f.ProductSpecRow>(data['data']);
    }
    if (dataClassName == 'Review') {
      return deserialize<_i4juua4c.Review>(data['data']);
    }
    if (dataClassName == 'Favorite') {
      return deserialize<_iqtwqzrd.Favorite>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'CuratedShelf') {
      return deserialize<_i1v90y9p.CuratedShelf>(data['data']);
    }
    if (dataClassName == 'CuratedShelfItem') {
      return deserialize<_i5r2xs7h.CuratedShelfItem>(data['data']);
    }
    if (dataClassName == 'HomeFeed') {
      return deserialize<_inznidu0.HomeFeed>(data['data']);
    }
    if (dataClassName == 'NewsArticle') {
      return deserialize<_i5izjrcw.NewsArticle>(data['data']);
    }
    if (dataClassName == 'TopSeller') {
      return deserialize<_i1tnai6n.TopSeller>(data['data']);
    }
    if (dataClassName == 'Order') {
      return deserialize<_ia2sbmwd.Order>(data['data']);
    }
    if (dataClassName == 'OrderDetail') {
      return deserialize<_ivx8wz2i.OrderDetail>(data['data']);
    }
    if (dataClassName == 'OrderItem') {
      return deserialize<_is46w9g4.OrderItem>(data['data']);
    }
    if (dataClassName == 'OrderPage') {
      return deserialize<_irydtguo.OrderPage>(data['data']);
    }
    if (dataClassName == 'OrderStatus') {
      return deserialize<_ishke5og.OrderStatus>(data['data']);
    }
    if (dataClassName == 'OrderView') {
      return deserialize<_iivf83xl.OrderView>(data['data']);
    }
    if (dataClassName == 'LoyaltyReward') {
      return deserialize<_ifv2j2bb.LoyaltyReward>(data['data']);
    }
    if (dataClassName == 'LoyaltySummary') {
      return deserialize<_igbbs82f.LoyaltySummary>(data['data']);
    }
    if (dataClassName == 'Profile') {
      return deserialize<_icoea5aa.Profile>(data['data']);
    }
    if (dataClassName == 'ProfileUser') {
      return deserialize<_ik47rfwj.ProfileUser>(data['data']);
    }
    if (dataClassName == 'ServerUser') {
      return deserialize<_is257gdf.ServerUser>(data['data']);
    }
    if (dataClassName == 'CuackServerException') {
      return deserialize<_iz2s1ed8.CuackServerException>(data['data']);
    }
    if (dataClassName == 'StoreUpdate') {
      return deserialize<_idjnwonv.StoreUpdate>(data['data']);
    }
    if (dataClassName == 'StoreUpdateKind') {
      return deserialize<_iof9twu6.StoreUpdateKind>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _iais.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacs.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _isp.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('cuackdra', this);
    _iacs.Protocol().registerHostProtocol('cuackdra', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ioitm4ew.PendingRegistration:
        return _ioitm4ew.PendingRegistration.t;
      case _insii4vc.Cart:
        return _insii4vc.Cart.t;
      case _i21y2lxm.CartItem:
        return _i21y2lxm.CartItem.t;
      case _iob2lx66.CareTip:
        return _iob2lx66.CareTip.t;
      case _i3vicioi.Category:
        return _i3vicioi.Category.t;
      case _ixeznjic.Product:
        return _ixeznjic.Product.t;
      case _i2n8sxvl.ProductFeature:
        return _i2n8sxvl.ProductFeature.t;
      case _iv3mb4gd.ProductSpec:
        return _iv3mb4gd.ProductSpec.t;
      case _i4juua4c.Review:
        return _i4juua4c.Review.t;
      case _iqtwqzrd.Favorite:
        return _iqtwqzrd.Favorite.t;
      case _i1v90y9p.CuratedShelf:
        return _i1v90y9p.CuratedShelf.t;
      case _i5r2xs7h.CuratedShelfItem:
        return _i5r2xs7h.CuratedShelfItem.t;
      case _i5izjrcw.NewsArticle:
        return _i5izjrcw.NewsArticle.t;
      case _ia2sbmwd.Order:
        return _ia2sbmwd.Order.t;
      case _is46w9g4.OrderItem:
        return _is46w9g4.OrderItem.t;
      case _ifv2j2bb.LoyaltyReward:
        return _ifv2j2bb.LoyaltyReward.t;
      case _is257gdf.ServerUser:
        return _is257gdf.ServerUser.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'cuackdra';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
