// ignore_for_file: deprecated_member_use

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
  String get add => 'Añadir';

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
  String get searchIdleTitle => 'Encuentra a tu patito ideal';

  @override
  String get searchIdleSubtitle =>
      'Escribe en el buscador o elige una categoría para explorar la laguna.';

  @override
  String get searchNoResultsTitle => 'No encontramos patitos con esa búsqueda';

  @override
  String get searchNoResultsSubtitle =>
      'Prueba con otras palabras o quita el filtro de categoría.';

  @override
  String get searchClearFilters => 'Limpiar búsqueda';

  @override
  String filterAll(int count) {
    return 'Todos ($count)';
  }

  @override
  String get filterAllPlain => 'Todos';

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
  String freeShipping(String amount) {
    return 'ENVÍO GRATIS +$amount';
  }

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
  String reviewCount(int count) {
    return '($count)';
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
  String get viewerPause => 'Pausar rotación';

  @override
  String get viewerPlay => 'Reanudar rotación';

  @override
  String get viewerReset => 'Restablecer vista';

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
  String get loadingContent => 'Cargando contenido...';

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
  String get orderHistorySubtitle => 'Historial del Estanque';

  @override
  String ordersRegistered(int count) {
    return '$count Pedidos Registrados';
  }

  @override
  String ordersInTransit(int count) {
    return '$count en camino nadando hacia tu puerta 🚚';
  }

  @override
  String cuacksEarnedOrders(int count) {
    return '+$count Cuacks acumulados';
  }

  @override
  String statusInTransit(int count) {
    return 'En camino ($count)';
  }

  @override
  String get statusLabelInTransit => 'En camino';

  @override
  String get statusLabelPreparing => 'Preparando';

  @override
  String get statusLabelDelivered => 'Entregado';

  @override
  String get statusLabelCancelled => 'Cancelado';

  @override
  String statusPreparing(int count) {
    return 'Preparando ($count)';
  }

  @override
  String statusDelivered(int count) {
    return 'Entregados ($count)';
  }

  @override
  String statusCancelled(int count) {
    return 'Cancelados ($count)';
  }

  @override
  String orderCardLabel(String label) {
    return 'Pedido $label';
  }

  @override
  String get trackingBanner => 'En reparto hacia tu estanque';

  @override
  String arrives(String eta) {
    return 'Llega $eta';
  }

  @override
  String itemsInPackage(int count) {
    return '$count patitos en el paquete';
  }

  @override
  String get viewDetail => 'Ver Detalle';

  @override
  String get orderRebuy => 'Pedir de nuevo';

  @override
  String refundProcessed(String amount) {
    return 'Reembolso procesado ($amount)';
  }

  @override
  String ordersPageInfo(int page, int pages, int shown, int total) {
    return 'Página $page de $pages · $shown de $total pedidos';
  }

  @override
  String get noOrdersTitle => 'Aún no tienes pedidos';

  @override
  String get noOrdersSubtitle =>
      'Cuando realices tu primer pedido, lo encontrarás aquí.';

  @override
  String get orderReady => 'Listo';

  @override
  String get orderInDelivery => 'En reparto';

  @override
  String get orderAtNest => 'En nido';

  @override
  String get orderDetailTitle => 'Detalle de Pedido';

  @override
  String orderCreated(String date) {
    return 'Creado: $date';
  }

  @override
  String get estimatedArrival => 'Llegada estimada';

  @override
  String get articlesInPackage => 'Artículos en el paquete';

  @override
  String packagesCount(int count) {
    return '$count patitos';
  }

  @override
  String cantLabel(int count) {
    return 'Cant: $count unid.';
  }

  @override
  String productFallbackName(int id) {
    return 'Producto $id';
  }

  @override
  String get cuacksAccumulatedTitle => '¡Cuacks Acumulados!';

  @override
  String get cuacksAccumulatedSubtitle =>
      'Se añadirán a tu cuenta al recibir el paquete';

  @override
  String get shippingExpress => 'Envío Express Cuack';

  @override
  String get shippingFree => 'GRATIS';

  @override
  String get paymentSummary => 'Resumen de pago';

  @override
  String subtotalArticles(int count) {
    return 'Subtotal ($count artículos)';
  }

  @override
  String get totalPaid => 'Total Pagado';

  @override
  String get taxesIncluded => 'Incluye IVA y tasas ecológicas';

  @override
  String get expressShipping => 'Envío Express';

  @override
  String get supportCuack => 'Soporte';

  @override
  String get trackLiveNow => 'Rastrear en Vivo';

  @override
  String get receiptShare => 'Compartir o descargar recibo';

  @override
  String get helpTitle => 'Ayuda';

  @override
  String get helpContactSupport =>
      'Contacta con Soporte Cuack para cualquier duda.';

  @override
  String get shoppingPond => 'Estanque de compras';

  @override
  String get clearCart => 'Vaciar carrito';

  @override
  String get confirmClearCart => '¿Vaciar todos los patitos del carrito?';

  @override
  String get freeShippingAchieved => '¡Tienes Envío Express Gratis! 🦆';

  @override
  String get shippingReached => 'Alcanzado';

  @override
  String freeShippingCaption(String amount) {
    return 'Tu pedido supera los $amount. Recibirás tu caja hermética perfumada sin costo de envío.';
  }

  @override
  String get selectedArticles => 'Artículos seleccionados';

  @override
  String get orderSummary => 'Resumen de la orden';

  @override
  String subtotalProducts(int count) {
    return 'Subtotal ($count productos)';
  }

  @override
  String get estimatedTotal => 'Total estimado';

  @override
  String get estimatedTotalCaption => 'Impuestos y tasas ecológicas incluidas';

  @override
  String get cuacksToEarnLabel => 'Puntos que sumarás a tu cuenta:';

  @override
  String cuacksPlus(int count) {
    return '+$count Cuacks';
  }

  @override
  String get trustSsl => 'Pago Seguro SSL';

  @override
  String get trustEcoBox => 'Caja Hermética Eco';

  @override
  String get trustWarranty => '30 Días Garantía';

  @override
  String get totalToPay => 'Total a pagar';

  @override
  String get processOrder => 'Tramitar Pedido';

  @override
  String get createAccount => 'Ir a crear cuenta';

  @override
  String get cartEmptySubtitle =>
      'Explora la laguna y añade tus patitos favoritos.';

  @override
  String get removeItem => 'Eliminar';

  @override
  String get nestPlatonic => 'Estanque Platónico';

  @override
  String itemsSaved(int count) {
    return '$count patitos guardados';
  }

  @override
  String get totalEstimatedLabel => 'Total estimado';

  @override
  String addAllToBag(String amount) {
    return 'Añadir todos a la bolsa ($amount)';
  }

  @override
  String get stockDisclaimer =>
      'Los patitos no reservan stock de series limitadas.';

  @override
  String get noFavoritesTitle => '¡Tu estanque está vacío!';

  @override
  String get noFavoritesSubtitle =>
      'Explora el catálogo y dale al corazón para nadar con tus patitos predilectos.';

  @override
  String get discoverDucks => 'Descubrir Patitos';

  @override
  String get amorPatonico => 'Amor Patónico 🦆';

  @override
  String get inspiredByYou => 'INSPIRADOS EN TI';

  @override
  String get addPlus => '+ Añadir';

  @override
  String get filterSeriesDev => 'Serie Dev';

  @override
  String get filterLimitedEdition => 'Edición Limitada';

  @override
  String get filterOnSale => 'En Oferta';

  @override
  String get filterGlow => 'Glow in the Dark';

  @override
  String get matchBadge => 'Coinciden';

  @override
  String get password => 'Contraseña';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get strengthTitle => 'Fortaleza del Nido';

  @override
  String get strengthEmpty => 'Sin escribir';

  @override
  String get strengthWeak => 'Débil';

  @override
  String get strengthMedium => 'Media';

  @override
  String get strengthStrongRecommended => 'Fuerte (Recomendada)';

  @override
  String get strengthStrongRegister => '¡Fuerte y Segura! 🐣';

  @override
  String get reqMinLength => 'Mínimo 8 caracteres';

  @override
  String get reqUppercase => 'Al menos una letra mayúscula';

  @override
  String get reqNumberSymbol => 'Al menos un número o símbolo';

  @override
  String get reqDifferentCurrent => 'Diferente a la contraseña actual';

  @override
  String get reqSecureNest => 'Segura para tu nido';

  @override
  String get authTitleRegister => '¡Únete al Club Cuackdra! 🐣';

  @override
  String get authSubtitleRegister =>
      'Registra tu estanque para coleccionar patos únicos y desbloquear premios.';

  @override
  String get authTitleLogin => '¡Bienvenido al Estanque! 🦆';

  @override
  String get authSubtitleLogin =>
      'Inicia sesión para sincronizar tus patitos, canjear recompensas y consultar tus pedidos.';

  @override
  String get authTabLogin => 'Iniciar Sesión';

  @override
  String get authTabRegister => 'Crear Cuenta';

  @override
  String get authGoogleRegister => 'Registrarse con Google';

  @override
  String get authGoogleLogin => 'Continuar con Google';

  @override
  String get authOrEmail => 'o con tu correo';

  @override
  String get authCollectorName => 'Tu Nombre Coleccionista';

  @override
  String get authRepeatPassword => 'Repetir Contraseña';

  @override
  String get loginSubmit => 'Entrar a mi Estanque';

  @override
  String get registerSubmit => 'Crear mi Cuenta';

  @override
  String get errCheckFields =>
      'Revisa los campos señalados antes de continuar 🐣';

  @override
  String get bootstrapErrorTitle => 'No se pudo iniciar la aplicación';

  @override
  String get bootstrapErrorBody => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get errNetwork =>
      'No se pudo conectar con el servidor. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get errServer =>
      'El servidor no está disponible en este momento. Inténtalo de nuevo en unos minutos.';

  @override
  String get errTooManyAttempts =>
      'Demasiados intentos. Espera unos minutos antes de volver a intentarlo.';

  @override
  String get errEmailInUse => 'Ya existe una cuenta con ese correo.';

  @override
  String get errPasswordPolicy =>
      'La contraseña no cumple la política de seguridad.';

  @override
  String get errNotFound => 'No encontramos el contenido solicitado.';

  @override
  String get errValidation =>
      'Algunos datos no son válidos. Revísalos e inténtalo de nuevo.';

  @override
  String get errActionFailed =>
      'No se pudo completar la acción. Inténtalo de nuevo.';

  @override
  String get loginInvalid => 'Correo o contraseña incorrectos.';

  @override
  String get authSecureFooter =>
      'Conexión 100% segura • Tus datos están protegidos en el nido de Cuackdra';

  @override
  String get continueAsGuest => 'Continuar como Invitado';

  @override
  String get welcomeBackToast => '¡Bienvenido de nuevo, coleccionista! 🦆';

  @override
  String get accountCreatedToast => '¡Cuenta creada con éxito!';

  @override
  String get authTagline => 'Cuack, Cuack, Cuack!';

  @override
  String get verifyTitle => 'Verificar Código';

  @override
  String get verifyCodeSent => 'Código de 8 dígitos enviado';

  @override
  String get verifyCheckEmail => 'Revisa tu correo';

  @override
  String get verifyEditEmail => '¿Correo incorrecto? Modificar';

  @override
  String get verifyIncomplete => 'Completa los 8 dígitos para validar';

  @override
  String get verifyReady => '¡Código listo para verificar!';

  @override
  String verifyExpiresIn(String countdown) {
    return 'El código expira en $countdown';
  }

  @override
  String get verifyNotReceived => '¿No recibiste el correo?';

  @override
  String get verifyResend => 'Reenviar código';

  @override
  String get verifySpamHint =>
      'Revisa también tu carpeta de spam o promociones';

  @override
  String get verifySubmit => 'Verificar y Entrar al Club';

  @override
  String get verifyCancel => 'Cancelar y volver al registro';

  @override
  String get verifySuccess => '¡Bienvenido al Club Cuackdra!';

  @override
  String get verifyCodeInvalid =>
      'El código no es válido. Revisa e inténtalo de nuevo.';

  @override
  String get verifyCodeExpired => 'El código ha caducado. Solicita uno nuevo.';

  @override
  String get verifyResendSuccess => 'Te hemos enviado un código nuevo.';

  @override
  String get verifyResendError =>
      'No se pudo reenviar el código. Inténtalo de nuevo.';

  @override
  String get pdSubtitle => 'Ajustes de Cuenta';

  @override
  String get securityAndPayments => 'Seguridad y Contraseña';

  @override
  String get pdVerificado => 'Verificado';

  @override
  String get pdSectionCollector => 'Información de Coleccionista';

  @override
  String get pdCollectorName => 'Nombre de Coleccionista';

  @override
  String get pdEmail => 'Correo Electrónico';

  @override
  String get pdRangeLabel => 'Rango Cuackdra';

  @override
  String get pdSecuritySubtitle => 'Última actualización hace 2 meses';

  @override
  String pdLevelProgress(int current, int target, int percent) {
    return '$current / $target Cuacks ($percent%)';
  }

  @override
  String pdLevelRemaining(int remaining, String rank) {
    return '¡Faltan $remaining Cuacks para desbloquear el rango $rank!';
  }

  @override
  String get pdSectionPreferences => 'Preferencias del Estanque';

  @override
  String get pdNotifications => 'Notificaciones';

  @override
  String get pdNotificationsSubtitle =>
      'Avisos push de drops exclusivos, lanzamientos y actividad';

  @override
  String get pdEmails => 'Correos';

  @override
  String get pdEmailsSubtitle =>
      'Boletines semanales, novedades del Club Cuackdra y pedidos';

  @override
  String get pdSaveChanges => 'Guardar Cambios';

  @override
  String get pdLogoutPond => 'Cerrar Sesión del Estanque';

  @override
  String get pdDeleteAccount => 'Eliminar cuenta de coleccionista';

  @override
  String get cpHeroTitle => 'Actualizar Contraseña';

  @override
  String get cpAppBarSubtitle => 'Mantén tu estanque seguro';

  @override
  String get cpHeroSubtitle =>
      'Mantén tu estanque y tus patitos coleccionables a salvo creando una llave única y difícil de adivinar.';

  @override
  String get cpCurrentPassword => 'Contraseña actual';

  @override
  String get cpNewPassword => 'Nueva contraseña';

  @override
  String get cpRepeatPassword => 'Repetir nueva contraseña';

  @override
  String get cpMatchFeedbackKo => 'Las contraseñas aún no coinciden.';

  @override
  String get cpSessionsTitle => 'Gestión de sesiones activas';

  @override
  String get cpSessionsText =>
      'Al actualizar tu contraseña, se cerrarán automáticamente todas las sesiones abiertas en otros dispositivos y navegadores para proteger tu colección, manteniendo activa únicamente esta sesión actual.';

  @override
  String get cpSubmit => 'Guardar Nueva Contraseña';

  @override
  String get cpCancel => 'Cancelar y volver al perfil';

  @override
  String get cpCurrentRequired => 'Por favor, ingresa tu contraseña actual.';

  @override
  String get cpSuccessTitle => '¡Contraseña actualizada con éxito!';

  @override
  String get cpSuccessSubtitle =>
      'Se han cerrado todas las demás sesiones activas. Tu colección de patitos está a salvo.';

  @override
  String get cpErrorCurrentInvalid => 'La contraseña actual es incorrecta.';

  @override
  String get cpErrorPolicy =>
      'La nueva contraseña no cumple la política requerida.';

  @override
  String get cpErrorGeneric =>
      'No se pudo actualizar la contraseña. Inténtalo de nuevo.';

  @override
  String get coAppBarTitle => 'Tramitar Pedido';

  @override
  String get coAppBarSubtitle => 'Paso 2 de 2 • Pago 100% Seguro';

  @override
  String coItemsBadge(int count) {
    return '$count patitos';
  }

  @override
  String get coClubTitle => 'Club Cuackdra VIP';

  @override
  String coClubEarn(int points) {
    return 'Acumularás +$points Cuacks con este pedido';
  }

  @override
  String get coShippingTitle => '1. Dirección de Entrega';

  @override
  String get coShippingSubtitle => '¿A qué estanque enviamos tus patos?';

  @override
  String get coFreeShippingTag => 'Envío Gratis';

  @override
  String get coFullNameLabel => 'Nombre y Apellidos';

  @override
  String get coFullNameHint => 'Tu nombre completo';

  @override
  String get coFullNameRequired => 'Escribe el nombre del receptor.';

  @override
  String get coStreetLabel => 'Calle, número y piso';

  @override
  String get coStreetHint => 'Ej. Calle Mayor 12, 1ºA';

  @override
  String get coStreetRequired => 'Indica la dirección de entrega.';

  @override
  String get coPostalCodeLabel => 'Código Postal';

  @override
  String get coPostalCodeHint => '28001';

  @override
  String get coPostalCodeInvalid => 'Código postal no válido.';

  @override
  String get coCityLabel => 'Ciudad';

  @override
  String get coCityHint => 'Madrid';

  @override
  String get coCityRequired => 'Indica la ciudad.';

  @override
  String get coPhoneLabel => 'Teléfono para entrega';

  @override
  String get coPhoneHint => '+34 600 000 000';

  @override
  String get coPhoneInvalid => 'Teléfono no válido.';

  @override
  String get coBillingTitle => '2. Datos de Facturación';

  @override
  String get coBillingSubtitle => 'Factura simplificada o con CIF/NIF';

  @override
  String get coSameAddressToggle => 'Usar la misma dirección que el envío';

  @override
  String coSameAddressHint(String name) {
    return 'Se emitirá la factura a nombre de $name';
  }

  @override
  String get coBillingNameLabel => 'Razón Social o Nombre Factura';

  @override
  String get coBillingNameHint => 'Ej. Lucas Duckman S.L.';

  @override
  String get coBillingTaxIdLabel => 'NIF / CIF / DNI';

  @override
  String get coBillingTaxIdHint => '12345678Z';

  @override
  String get coBillingPostalLabel => 'CP Fiscal';

  @override
  String get coBillingPostalHint => '28014';

  @override
  String get coBillingAddressLabel => 'Dirección Fiscal Completa';

  @override
  String get coBillingAddressHint => 'Calle, número, piso y ciudad fiscal';

  @override
  String get coBillingNameRequired =>
      'Escribe la razón social o nombre de facturación.';

  @override
  String get coBillingTaxIdRequired =>
      'Indica el NIF, CIF o DNI de facturación.';

  @override
  String get coBillingPostalInvalid => 'El código postal fiscal no es válido.';

  @override
  String get coBillingAddressRequired => 'Indica la dirección fiscal completa.';

  @override
  String get coPaymentTitle => '3. Método de Pago';

  @override
  String get coPaymentSubtitle => 'Selecciona cómo deseas abonar tu compra';

  @override
  String get coPayCard => 'Tarjeta / Pasarela';

  @override
  String get coPayTransfer => 'Transferencia IBAN';

  @override
  String get coPayCardUnavailable =>
      'El pago con tarjeta todavía no está disponible. Usa la transferencia IBAN para completar tu pedido.';

  @override
  String get coPaymentSubtitleTransfer =>
      'Transferencia bancaria IBAN (pago con tarjeta próximamente)';

  @override
  String get coCardSecure =>
      'Pasarela encriptada SSL 256-bit (Stripe / Redsys)';

  @override
  String get coCardProtectionBadge => 'Protegida';

  @override
  String get coCardNumberLabel => 'Número de Tarjeta';

  @override
  String get coCardNumberHint => '4532 •••• •••• 8921';

  @override
  String get coCardNumberInvalid => 'El número de tarjeta no es válido.';

  @override
  String get coExpiryLabel => 'Caducidad';

  @override
  String get coExpiryHint => 'MM/AA';

  @override
  String get coExpiryInvalid => 'Caducidad no válida.';

  @override
  String get coCvvLabel => 'CVV / CVC';

  @override
  String get coCvvHint => '123';

  @override
  String get coCvvInvalid => 'CVV no válido.';

  @override
  String get coCardHolderLabel => 'Titular de la tarjeta';

  @override
  String get coCardHolderHint => 'Nombre como aparece en la tarjeta';

  @override
  String get coCardHolderRequired => 'Introduce el titular de la tarjeta.';

  @override
  String get coTransferTitle => 'Instrucciones para la transferencia:';

  @override
  String get coTransferBody =>
      'Realiza la transferencia desde tu banco habitual. Tus patitos quedarán reservados durante 48h hasta recibir la confirmación del pago.';

  @override
  String get coIbanLabel => 'IBAN de Cuackdra Laguna S.L.';

  @override
  String get coIbanCode => 'ES44 0081 7210 9900 1234 5678';

  @override
  String get coIbanBank => 'Banco: Banco del Estanque (BIC: ESTQESMM)';

  @override
  String get coIbanCopy => 'Copiar IBAN';

  @override
  String get coIbanCopied => '¡IBAN copiado al portapapeles!';

  @override
  String get coConceptLabel => 'Concepto obligatorio';

  @override
  String get coConceptBadge => 'Imprescindible';

  @override
  String coConceptValue(String name) {
    return 'PEDIDO-CQ-XXXX ($name)';
  }

  @override
  String get coConceptPending => 'Pendiente de confirmar';

  @override
  String get coConceptCopy => 'Copiar concepto';

  @override
  String get coConceptCopied => '¡Concepto copiado al portapapeles!';

  @override
  String get cartFabTooltip => 'Ver carrito';

  @override
  String get coTransferEmailNote =>
      'Te enviaremos estos datos bancarios al correo con el pedido generado.';

  @override
  String get coSummaryTitle => '4. Resumen del Pedido';

  @override
  String get coEditCart => 'Editar carrito';

  @override
  String coItemLineMeta(int qty, String series) {
    return 'Cant: $qty • $series';
  }

  @override
  String coSubtotal(int count) {
    return 'Subtotal artículos ($count)';
  }

  @override
  String get coShippingCost => 'Gastos de envío (Pond Express)';

  @override
  String get coShippingFree => 'GRATIS';

  @override
  String get coVatIncluded => 'IVA incluido (21%)';

  @override
  String get coTotalLabel => 'Total a Pagar';

  @override
  String coCuacksClubBadge(int points) {
    return '+$points Cuacks Club';
  }

  @override
  String get coGuarantee =>
      'Garantía de 30 días contra pinchazos y fugas de flotación';

  @override
  String get coTotalWithShipping => 'Total con Envío';

  @override
  String coPayNowCard(String total) {
    return 'Pagar con Tarjeta ($total)';
  }

  @override
  String get coConfirmTransfer => 'Confirmar y Ver Instrucciones IBAN';

  @override
  String get coProcessing => 'Conectando con la pasarela bancaria segura…';

  @override
  String get coSuccessTitle => '¡Gracias por tu compra!';

  @override
  String coSuccessSubtitle(String label) {
    return 'Tu pedido $label está en la laguna de preparación. ¡Te avisaremos del primer envío!';
  }

  @override
  String coSuccessSubtitlePending(String label) {
    return 'Tu pedido $label queda reservado en la laguna hasta que valides la transferencia. ¡Te avisaremos en cuanto se confirme!';
  }

  @override
  String get coConfirmationTitle => 'Pedido confirmado';

  @override
  String get coConfirmationSubtitle => 'Resumen de tu compra';

  @override
  String coSuccessDelivery(String city) {
    return 'Envío a $city';
  }

  @override
  String coSuccessCuacks(int points) {
    return '+$points Cuacks para tu bandeja';
  }

  @override
  String get coPaymentCardSuccess => 'Pago completado con éxito 🦆';

  @override
  String get coPaymentTransferTitle =>
      'Pedido reservado · Esperando transferencia';

  @override
  String coPaymentTransferBody(String label, String total) {
    return 'Para completar tu pedido $label, realiza una transferencia de $total al IBAN de Cuackdra Laguna S.L. con este concepto:';
  }

  @override
  String get coViewOrders => 'Ver mis pedidos';

  @override
  String get coBackHome => 'Volver al inicio';

  @override
  String get coSubmitEmptyCart => 'Tu carrito está vacío.';

  @override
  String get coSubmitError =>
      'No se pudo completar el pedido. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get coOrderNotFound => 'No encontramos el detalle de este pedido.';
}
