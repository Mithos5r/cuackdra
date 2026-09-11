// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Cuackdra';

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabCatalog => 'Catálogo';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get navNovedades => 'Novedades';

  @override
  String get navMasVendidos => 'Más vendidos';

  @override
  String get navCuackticias => 'Cuackticias';

  @override
  String get cuackPoints => 'Cuacks';

  @override
  String productPoints(int points) {
    return '+$points Cuacks';
  }

  @override
  String get wishlist => 'Favoritos';

  @override
  String get add => 'Añadir';

  @override
  String get buyNow => 'Comprar ahora';

  @override
  String buyNowWithPrice(String price) {
    return 'Comprar ahora · $price';
  }

  @override
  String get quantity => 'Cantidad';

  @override
  String get searchHint => 'Buscar patitos...';

  @override
  String searchResults(int count) {
    return 'Mostrando $count patitos listos para nadar';
  }

  @override
  String searchResultsFor(int count, String query) {
    return '$count resultados para \"$query\"';
  }

  @override
  String filterAll(int count) {
    return 'Todos ($count)';
  }

  @override
  String get filterClasicos => 'Clásicos';

  @override
  String get filterProfesiones => 'Profesiones';

  @override
  String get filterFantasia => 'Fantasía';

  @override
  String get filterCine => 'Cine & Series';

  @override
  String get filterOro => 'Edición Oro';

  @override
  String get freeShipping => 'ENVÍO GRATIS +\$20';

  @override
  String heroModelsCount(int count) {
    return '+$count modelos';
  }

  @override
  String get welcome => 'Bienvenido a\nCuackdra! 🦆';

  @override
  String get heroSubtitle => 'Los patitos de goma más adorables\ndel estanque.';

  @override
  String get exploreLagoon => 'Explorar laguna';

  @override
  String get clubCuackdra => 'Club Cuackdra';

  @override
  String get clubDescription => '+12,000 coleccionistas ya acumulan Cuacks.';

  @override
  String get profile => 'Perfil';

  @override
  String get myAccount => 'Tu cuenta';

  @override
  String get profileData => 'Datos de Perfil';

  @override
  String get myOrders => 'Mis Pedidos';

  @override
  String ordersSummary(int count, int inTransit) {
    return '$count pedidos, $inTransit en camino';
  }

  @override
  String get myCart => 'Mi Carrito';

  @override
  String cartItems(int count) {
    return '$count items';
  }

  @override
  String get myCuacks => 'Mis Cuacks y Recompensas';

  @override
  String get favoriteDucks => 'Patitos Favoritos';

  @override
  String favoriteCount(int count) {
    return '$count favoritos';
  }

  @override
  String get settings => 'Ajustes y Alertas de Drops';

  @override
  String get logout => 'Cerrar Sesión Segura';

  @override
  String get loginRegister => 'Iniciar Sesión / Registrarse';

  @override
  String get cancel => 'Cancelar';

  @override
  String get comingSoon => '¡Próximamente!';

  @override
  String get productUnavailable => 'Producto no disponible.';

  @override
  String get view360Title => 'Vista 360°';

  @override
  String get viewer360Label => '360 Interactivo';

  @override
  String get editionLimited => 'Edición Limitada Coleccionable';

  @override
  String serialBadge(String serial, int total) {
    return '#$serial / $total';
  }

  @override
  String get addedToCart => 'Patito añadido al carrito 🦆';

  @override
  String get goToCheckout => 'Enviando a la pasarela de pago...';

  @override
  String get descripcionTab => 'Descripción';

  @override
  String get especificacionesTab => 'Especificaciones';

  @override
  String get cuidadosTab => 'Cuidados';

  @override
  String productDescription(String description, String series) {
    return '$description\n\nColecciónala junto a sus compañeras de la $series y haz crecer tu estanque. Cada patito es único, por eso lleva su número de serie grabado.';
  }

  @override
  String get communityReview => 'Reseña de la comunidad';

  @override
  String reviewsCount(int count) {
    return '· $count reseñas';
  }

  @override
  String reviewQuote(String comment) {
    return '\"$comment\"';
  }

  @override
  String reviewAuthor(String author) {
    return '— $author';
  }

  @override
  String get viewerHint => 'Gira y haz zoom en 3D';

  @override
  String get viewerUnavailable => 'No se pudo cargar la vista 3D.';

  @override
  String get vipLabel => 'Coleccionista VIP';

  @override
  String welcomeUser(String name) {
    return 'Hola, $name!';
  }

  @override
  String get ducksHome => 'Patos en Casa';

  @override
  String get cuacksClub => 'Cuacks Club';

  @override
  String get ordersMade => 'Pedidos Hechos';

  @override
  String get loyaltyTitle => 'Mis Cuacks';

  @override
  String get cuacksAvailable => 'Cuacks Disponibles';

  @override
  String loyaltyProgress(int percent, String reward) {
    return '$percent% hacia tu recompensa: $reward';
  }

  @override
  String get redeemPoints => 'Canjear Cuacks';

  @override
  String get activeOrder => 'Pedido en curso';

  @override
  String get trackOrder => 'Rastrear';

  @override
  String orderDelivery(String eta) {
    return 'Cuack Delivery · $eta';
  }

  @override
  String get footerVersion =>
      'Cuackdra App v2.4.0 · Hecho con duck para coleccionistas';

  @override
  String get patobot => 'Patobot';

  @override
  String get patobotSupport => 'Soporte 24/7 · Respondemos al instante';

  @override
  String get patobotMini => 'Patobot: soporte 24/7';

  @override
  String get clubCuackBadge => 'Club Cuack';

  @override
  String get keepYourPond => 'No pierdas tu estanque!';

  @override
  String get syncText =>
      'Sincroniza tu colección en todos tus\ndispositivos y no pierdas tus Cuacks.';

  @override
  String get share => 'Compartir';

  @override
  String get favoriteAdd => 'Agregar a favoritos';

  @override
  String get favoriteRemove => 'Quitar de favoritos';

  @override
  String get loading => 'Cargando...';

  @override
  String get retry => 'Reintentar';

  @override
  String get errorLoadingContent =>
      'No se pudo cargar el contenido. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get loginRequired => 'Necesitas iniciar sesión para continuar.';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordDescription =>
      'Ingresa tu correo y te enviaremos un código para restablecer tu contraseña.';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get verificationCodeSent => 'Código enviado. Revisa tu correo.';

  @override
  String get verificationCode => 'Código de verificación';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get passwordsMismatch => 'Las contraseñas no coinciden.';

  @override
  String get resetPasswordButton => 'Restablecer contraseña';

  @override
  String get passwordResetSuccess =>
      'Tu contraseña se restableció correctamente.';

  @override
  String get backToProfile => 'Volver al perfil';

  @override
  String get cartEmpty => 'Tu carrito está vacío.';

  @override
  String get email => 'Correo electrónico';

  @override
  String get continueWithGoogle => 'Continuar con Google';
}
