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
import 'package:cuackdra_client/src/protocol/catalog/category.dart'
    as _ijm9jt69;
import 'package:cuackdra_client/src/protocol/home/news_article.dart'
    as _ii9n1av3;
import 'package:cuackdra_client/src/protocol/home/top_seller.dart' as _if90a3qw;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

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
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_ioitm4ew.PendingRegistration?>()) {
      return (data != null
              ? _ioitm4ew.PendingRegistration.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_insii4vc.Cart?>()) {
      return (data != null ? _insii4vc.Cart.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i21y2lxm.CartItem?>()) {
      return (data != null ? _i21y2lxm.CartItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibvkp5p4.CartItemView?>()) {
      return (data != null ? _ibvkp5p4.CartItemView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw34nn53.CartView?>()) {
      return (data != null ? _iw34nn53.CartView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iob2lx66.CareTip?>()) {
      return (data != null ? _iob2lx66.CareTip.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iemj6g5w.CareTipRow?>()) {
      return (data != null ? _iemj6g5w.CareTipRow.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3vicioi.Category?>()) {
      return (data != null ? _i3vicioi.Category.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixeznjic.Product?>()) {
      return (data != null ? _ixeznjic.Product.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4zg1zv4.ProductContent?>()) {
      return (data != null ? _i4zg1zv4.ProductContent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i20ee3gj.ProductDetail?>()) {
      return (data != null ? _i20ee3gj.ProductDetail.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2n8sxvl.ProductFeature?>()) {
      return (data != null ? _i2n8sxvl.ProductFeature.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifn227yg.ProductPage?>()) {
      return (data != null ? _ifn227yg.ProductPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv3mb4gd.ProductSpec?>()) {
      return (data != null ? _iv3mb4gd.ProductSpec.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivb5ar3f.ProductSpecRow?>()) {
      return (data != null ? _ivb5ar3f.ProductSpecRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4juua4c.Review?>()) {
      return (data != null ? _i4juua4c.Review.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqtwqzrd.Favorite?>()) {
      return (data != null ? _iqtwqzrd.Favorite.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1v90y9p.CuratedShelf?>()) {
      return (data != null ? _i1v90y9p.CuratedShelf.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5r2xs7h.CuratedShelfItem?>()) {
      return (data != null ? _i5r2xs7h.CuratedShelfItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_inznidu0.HomeFeed?>()) {
      return (data != null ? _inznidu0.HomeFeed.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5izjrcw.NewsArticle?>()) {
      return (data != null ? _i5izjrcw.NewsArticle.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1tnai6n.TopSeller?>()) {
      return (data != null ? _i1tnai6n.TopSeller.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia2sbmwd.Order?>()) {
      return (data != null ? _ia2sbmwd.Order.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivx8wz2i.OrderDetail?>()) {
      return (data != null ? _ivx8wz2i.OrderDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is46w9g4.OrderItem?>()) {
      return (data != null ? _is46w9g4.OrderItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irydtguo.OrderPage?>()) {
      return (data != null ? _irydtguo.OrderPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ishke5og.OrderStatus?>()) {
      return (data != null ? _ishke5og.OrderStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iivf83xl.OrderView?>()) {
      return (data != null ? _iivf83xl.OrderView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifv2j2bb.LoyaltyReward?>()) {
      return (data != null ? _ifv2j2bb.LoyaltyReward.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igbbs82f.LoyaltySummary?>()) {
      return (data != null ? _igbbs82f.LoyaltySummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icoea5aa.Profile?>()) {
      return (data != null ? _icoea5aa.Profile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ik47rfwj.ProfileUser?>()) {
      return (data != null ? _ik47rfwj.ProfileUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is257gdf.ServerUser?>()) {
      return (data != null ? _is257gdf.ServerUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iz2s1ed8.CuackServerException?>()) {
      return (data != null
              ? _iz2s1ed8.CuackServerException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idjnwonv.StoreUpdate?>()) {
      return (data != null ? _idjnwonv.StoreUpdate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iof9twu6.StoreUpdateKind?>()) {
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
    if (t == List<_if90a3qw.TopSeller>) {
      return (data as List)
              .map((e) => deserialize<_if90a3qw.TopSeller>(e))
              .toList()
          as T;
    }
    if (t == List<_ii9n1av3.NewsArticle>) {
      return (data as List)
              .map((e) => deserialize<_ii9n1av3.NewsArticle>(e))
              .toList()
          as T;
    }
    if (t == List<_ijm9jt69.Category>) {
      return (data as List)
              .map((e) => deserialize<_ijm9jt69.Category>(e))
              .toList()
          as T;
    }
    try {
      return _iaic.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iacc.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacc.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('cuackdra', this);
    _iacc.Protocol().registerHostProtocol('cuackdra', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
