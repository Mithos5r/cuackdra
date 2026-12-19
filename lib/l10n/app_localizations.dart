// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// Título de la aplicación
  ///
  /// In es, this message translates to:
  /// **'Cuackdra'**
  String get appTitle;

  /// No description provided for @tabHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get tabHome;

  /// No description provided for @tabCatalog.
  ///
  /// In es, this message translates to:
  /// **'Catálogo'**
  String get tabCatalog;

  /// No description provided for @tabProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get tabProfile;

  /// No description provided for @navNovedades.
  ///
  /// In es, this message translates to:
  /// **'Novedades'**
  String get navNovedades;

  /// No description provided for @navMasVendidos.
  ///
  /// In es, this message translates to:
  /// **'Más vendidos'**
  String get navMasVendidos;

  /// No description provided for @navCuackticias.
  ///
  /// In es, this message translates to:
  /// **'Cuackticias'**
  String get navCuackticias;

  /// No description provided for @cuackPoints.
  ///
  /// In es, this message translates to:
  /// **'Cuacks'**
  String get cuackPoints;

  /// No description provided for @productPoints.
  ///
  /// In es, this message translates to:
  /// **'+{points} Cuacks'**
  String productPoints(int points);

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// No description provided for @buyNowWithPrice.
  ///
  /// In es, this message translates to:
  /// **'Comprar ahora · {price}'**
  String buyNowWithPrice(String price);

  /// No description provided for @quantity.
  ///
  /// In es, this message translates to:
  /// **'Cantidad'**
  String get quantity;

  /// No description provided for @searchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar patitos...'**
  String get searchHint;

  /// No description provided for @searchResults.
  ///
  /// In es, this message translates to:
  /// **'Mostrando {count} patitos listos para nadar'**
  String searchResults(int count);

  /// No description provided for @searchResultsFor.
  ///
  /// In es, this message translates to:
  /// **'{count} resultados para \"{query}\"'**
  String searchResultsFor(int count, String query);

  /// No description provided for @searchIdleTitle.
  ///
  /// In es, this message translates to:
  /// **'Encuentra a tu patito ideal'**
  String get searchIdleTitle;

  /// No description provided for @searchIdleSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Escribe en el buscador o elige una categoría para explorar la laguna.'**
  String get searchIdleSubtitle;

  /// No description provided for @searchNoResultsTitle.
  ///
  /// In es, this message translates to:
  /// **'No encontramos patitos con esa búsqueda'**
  String get searchNoResultsTitle;

  /// No description provided for @searchNoResultsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Prueba con otras palabras o quita el filtro de categoría.'**
  String get searchNoResultsSubtitle;

  /// No description provided for @searchClearFilters.
  ///
  /// In es, this message translates to:
  /// **'Limpiar búsqueda'**
  String get searchClearFilters;

  /// No description provided for @filterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos ({count})'**
  String filterAll(int count);

  /// No description provided for @filterAllPlain.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get filterAllPlain;

  /// No description provided for @filterClasicos.
  ///
  /// In es, this message translates to:
  /// **'Clásicos'**
  String get filterClasicos;

  /// No description provided for @filterProfesiones.
  ///
  /// In es, this message translates to:
  /// **'Profesiones'**
  String get filterProfesiones;

  /// No description provided for @filterFantasia.
  ///
  /// In es, this message translates to:
  /// **'Fantasía'**
  String get filterFantasia;

  /// No description provided for @filterCine.
  ///
  /// In es, this message translates to:
  /// **'Cine & Series'**
  String get filterCine;

  /// No description provided for @filterOro.
  ///
  /// In es, this message translates to:
  /// **'Edición Oro'**
  String get filterOro;

  /// No description provided for @freeShipping.
  ///
  /// In es, this message translates to:
  /// **'ENVÍO GRATIS +{amount}'**
  String freeShipping(String amount);

  /// No description provided for @heroModelsCount.
  ///
  /// In es, this message translates to:
  /// **'+{count} modelos'**
  String heroModelsCount(int count);

  /// No description provided for @welcome.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a\nCuackdra! 🦆'**
  String get welcome;

  /// No description provided for @heroSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Los patitos de goma más adorables\ndel estanque.'**
  String get heroSubtitle;

  /// No description provided for @exploreLagoon.
  ///
  /// In es, this message translates to:
  /// **'Explorar laguna'**
  String get exploreLagoon;

  /// No description provided for @clubCuackdra.
  ///
  /// In es, this message translates to:
  /// **'Club Cuackdra'**
  String get clubCuackdra;

  /// No description provided for @clubDescription.
  ///
  /// In es, this message translates to:
  /// **'+12,000 coleccionistas ya acumulan Cuacks.'**
  String get clubDescription;

  /// No description provided for @profile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  /// No description provided for @myAccount.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta'**
  String get myAccount;

  /// No description provided for @profileData.
  ///
  /// In es, this message translates to:
  /// **'Datos de Perfil'**
  String get profileData;

  /// No description provided for @myOrders.
  ///
  /// In es, this message translates to:
  /// **'Mis Pedidos'**
  String get myOrders;

  /// No description provided for @ordersSummary.
  ///
  /// In es, this message translates to:
  /// **'{count} pedidos, {inTransit} en camino'**
  String ordersSummary(int count, int inTransit);

  /// No description provided for @myCart.
  ///
  /// In es, this message translates to:
  /// **'Mi Carrito'**
  String get myCart;

  /// No description provided for @cartItems.
  ///
  /// In es, this message translates to:
  /// **'{count} items'**
  String cartItems(int count);

  /// No description provided for @myCuacks.
  ///
  /// In es, this message translates to:
  /// **'Mis Cuacks y Recompensas'**
  String get myCuacks;

  /// No description provided for @favoriteDucks.
  ///
  /// In es, this message translates to:
  /// **'Patitos Favoritos'**
  String get favoriteDucks;

  /// No description provided for @favoriteCount.
  ///
  /// In es, this message translates to:
  /// **'{count} favoritos'**
  String favoriteCount(int count);

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes y Alertas de Drops'**
  String get settings;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar Sesión Segura'**
  String get logout;

  /// No description provided for @loginRegister.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión / Registrarse'**
  String get loginRegister;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @comingSoon.
  ///
  /// In es, this message translates to:
  /// **'¡Próximamente!'**
  String get comingSoon;

  /// No description provided for @productUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Producto no disponible.'**
  String get productUnavailable;

  /// No description provided for @view360Title.
  ///
  /// In es, this message translates to:
  /// **'Vista 360°'**
  String get view360Title;

  /// No description provided for @viewer360Label.
  ///
  /// In es, this message translates to:
  /// **'360 Interactivo'**
  String get viewer360Label;

  /// No description provided for @editionLimited.
  ///
  /// In es, this message translates to:
  /// **'Edición Limitada Coleccionable'**
  String get editionLimited;

  /// No description provided for @serialBadge.
  ///
  /// In es, this message translates to:
  /// **'#{serial} / {total}'**
  String serialBadge(String serial, int total);

  /// No description provided for @addedToCart.
  ///
  /// In es, this message translates to:
  /// **'Patito añadido al carrito 🦆'**
  String get addedToCart;

  /// No description provided for @descripcionTab.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get descripcionTab;

  /// No description provided for @especificacionesTab.
  ///
  /// In es, this message translates to:
  /// **'Especificaciones'**
  String get especificacionesTab;

  /// No description provided for @cuidadosTab.
  ///
  /// In es, this message translates to:
  /// **'Cuidados'**
  String get cuidadosTab;

  /// No description provided for @productDescription.
  ///
  /// In es, this message translates to:
  /// **'{description}\n\nColecciónala junto a sus compañeras de la {series} y haz crecer tu estanque. Cada patito es único, por eso lleva su número de serie grabado.'**
  String productDescription(String description, String series);

  /// No description provided for @communityReview.
  ///
  /// In es, this message translates to:
  /// **'Reseña de la comunidad'**
  String get communityReview;

  /// No description provided for @reviewCount.
  ///
  /// In es, this message translates to:
  /// **'({count})'**
  String reviewCount(int count);

  /// No description provided for @reviewQuote.
  ///
  /// In es, this message translates to:
  /// **'\"{comment}\"'**
  String reviewQuote(String comment);

  /// No description provided for @reviewAuthor.
  ///
  /// In es, this message translates to:
  /// **'— {author}'**
  String reviewAuthor(String author);

  /// No description provided for @viewerHint.
  ///
  /// In es, this message translates to:
  /// **'Gira y haz zoom en 3D'**
  String get viewerHint;

  /// No description provided for @viewerUnavailable.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar la vista 3D.'**
  String get viewerUnavailable;

  /// No description provided for @viewerPause.
  ///
  /// In es, this message translates to:
  /// **'Pausar rotación'**
  String get viewerPause;

  /// No description provided for @viewerPlay.
  ///
  /// In es, this message translates to:
  /// **'Reanudar rotación'**
  String get viewerPlay;

  /// No description provided for @viewerReset.
  ///
  /// In es, this message translates to:
  /// **'Restablecer vista'**
  String get viewerReset;

  /// No description provided for @vipLabel.
  ///
  /// In es, this message translates to:
  /// **'Coleccionista VIP'**
  String get vipLabel;

  /// No description provided for @welcomeUser.
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}!'**
  String welcomeUser(String name);

  /// No description provided for @ducksHome.
  ///
  /// In es, this message translates to:
  /// **'Patos en Casa'**
  String get ducksHome;

  /// No description provided for @cuacksClub.
  ///
  /// In es, this message translates to:
  /// **'Cuacks Club'**
  String get cuacksClub;

  /// No description provided for @ordersMade.
  ///
  /// In es, this message translates to:
  /// **'Pedidos Hechos'**
  String get ordersMade;

  /// No description provided for @loyaltyTitle.
  ///
  /// In es, this message translates to:
  /// **'Mis Cuacks'**
  String get loyaltyTitle;

  /// No description provided for @cuacksAvailable.
  ///
  /// In es, this message translates to:
  /// **'Cuacks Disponibles'**
  String get cuacksAvailable;

  /// No description provided for @loyaltyProgress.
  ///
  /// In es, this message translates to:
  /// **'{percent}% hacia tu recompensa: {reward}'**
  String loyaltyProgress(int percent, String reward);

  /// No description provided for @redeemPoints.
  ///
  /// In es, this message translates to:
  /// **'Canjear Cuacks'**
  String get redeemPoints;

  /// No description provided for @activeOrder.
  ///
  /// In es, this message translates to:
  /// **'Pedido en curso'**
  String get activeOrder;

  /// No description provided for @trackOrder.
  ///
  /// In es, this message translates to:
  /// **'Rastrear'**
  String get trackOrder;

  /// No description provided for @orderDelivery.
  ///
  /// In es, this message translates to:
  /// **'Cuack Delivery · {eta}'**
  String orderDelivery(String eta);

  /// No description provided for @footerVersion.
  ///
  /// In es, this message translates to:
  /// **'Cuackdra App v2.4.0 · Hecho con duck para coleccionistas'**
  String get footerVersion;

  /// No description provided for @patobot.
  ///
  /// In es, this message translates to:
  /// **'Patobot'**
  String get patobot;

  /// No description provided for @patobotSupport.
  ///
  /// In es, this message translates to:
  /// **'Soporte 24/7 · Respondemos al instante'**
  String get patobotSupport;

  /// No description provided for @patobotMini.
  ///
  /// In es, this message translates to:
  /// **'Patobot: soporte 24/7'**
  String get patobotMini;

  /// No description provided for @clubCuackBadge.
  ///
  /// In es, this message translates to:
  /// **'Club Cuack'**
  String get clubCuackBadge;

  /// No description provided for @keepYourPond.
  ///
  /// In es, this message translates to:
  /// **'No pierdas tu estanque!'**
  String get keepYourPond;

  /// No description provided for @syncText.
  ///
  /// In es, this message translates to:
  /// **'Sincroniza tu colección en todos tus\ndispositivos y no pierdas tus Cuacks.'**
  String get syncText;

  /// No description provided for @share.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get share;

  /// No description provided for @favoriteAdd.
  ///
  /// In es, this message translates to:
  /// **'Agregar a favoritos'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar de favoritos'**
  String get favoriteRemove;

  /// No description provided for @loading.
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get loading;

  /// No description provided for @loadingContent.
  ///
  /// In es, this message translates to:
  /// **'Cargando contenido...'**
  String get loadingContent;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @errorLoadingContent.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el contenido. Revisa tu conexión e inténtalo de nuevo.'**
  String get errorLoadingContent;

  /// No description provided for @loginRequired.
  ///
  /// In es, this message translates to:
  /// **'Necesitas iniciar sesión para continuar.'**
  String get loginRequired;

  /// No description provided for @forgotPassword.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu correo y te enviaremos un código para restablecer tu contraseña.'**
  String get forgotPasswordDescription;

  /// No description provided for @sendCode.
  ///
  /// In es, this message translates to:
  /// **'Enviar código'**
  String get sendCode;

  /// No description provided for @verificationCodeSent.
  ///
  /// In es, this message translates to:
  /// **'Código enviado. Revisa tu correo.'**
  String get verificationCodeSent;

  /// No description provided for @verificationCode.
  ///
  /// In es, this message translates to:
  /// **'Código de verificación'**
  String get verificationCode;

  /// No description provided for @newPassword.
  ///
  /// In es, this message translates to:
  /// **'Nueva contraseña'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In es, this message translates to:
  /// **'Confirmar contraseña'**
  String get confirmPassword;

  /// No description provided for @passwordsMismatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden.'**
  String get passwordsMismatch;

  /// No description provided for @resetPasswordButton.
  ///
  /// In es, this message translates to:
  /// **'Restablecer contraseña'**
  String get resetPasswordButton;

  /// No description provided for @passwordResetSuccess.
  ///
  /// In es, this message translates to:
  /// **'Tu contraseña se restableció correctamente.'**
  String get passwordResetSuccess;

  /// No description provided for @backToProfile.
  ///
  /// In es, this message translates to:
  /// **'Volver al perfil'**
  String get backToProfile;

  /// No description provided for @cartEmpty.
  ///
  /// In es, this message translates to:
  /// **'Tu carrito está vacío.'**
  String get cartEmpty;

  /// No description provided for @email.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get email;

  /// No description provided for @orderHistorySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Historial del Estanque'**
  String get orderHistorySubtitle;

  /// No description provided for @ordersRegistered.
  ///
  /// In es, this message translates to:
  /// **'{count} Pedidos Registrados'**
  String ordersRegistered(int count);

  /// No description provided for @ordersInTransit.
  ///
  /// In es, this message translates to:
  /// **'{count} en camino nadando hacia tu puerta 🚚'**
  String ordersInTransit(int count);

  /// No description provided for @cuacksEarnedOrders.
  ///
  /// In es, this message translates to:
  /// **'+{count} Cuacks acumulados'**
  String cuacksEarnedOrders(int count);

  /// No description provided for @statusInTransit.
  ///
  /// In es, this message translates to:
  /// **'En camino ({count})'**
  String statusInTransit(int count);

  /// No description provided for @statusLabelInTransit.
  ///
  /// In es, this message translates to:
  /// **'En camino'**
  String get statusLabelInTransit;

  /// No description provided for @statusLabelPreparing.
  ///
  /// In es, this message translates to:
  /// **'Preparando'**
  String get statusLabelPreparing;

  /// No description provided for @statusLabelDelivered.
  ///
  /// In es, this message translates to:
  /// **'Entregado'**
  String get statusLabelDelivered;

  /// No description provided for @statusLabelCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get statusLabelCancelled;

  /// No description provided for @statusPreparing.
  ///
  /// In es, this message translates to:
  /// **'Preparando ({count})'**
  String statusPreparing(int count);

  /// No description provided for @statusDelivered.
  ///
  /// In es, this message translates to:
  /// **'Entregados ({count})'**
  String statusDelivered(int count);

  /// No description provided for @statusCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelados ({count})'**
  String statusCancelled(int count);

  /// No description provided for @orderCardLabel.
  ///
  /// In es, this message translates to:
  /// **'Pedido {label}'**
  String orderCardLabel(String label);

  /// No description provided for @trackingBanner.
  ///
  /// In es, this message translates to:
  /// **'En reparto hacia tu estanque'**
  String get trackingBanner;

  /// No description provided for @arrives.
  ///
  /// In es, this message translates to:
  /// **'Llega {eta}'**
  String arrives(String eta);

  /// No description provided for @itemsInPackage.
  ///
  /// In es, this message translates to:
  /// **'{count} patitos en el paquete'**
  String itemsInPackage(int count);

  /// No description provided for @viewDetail.
  ///
  /// In es, this message translates to:
  /// **'Ver Detalle'**
  String get viewDetail;

  /// No description provided for @orderRebuy.
  ///
  /// In es, this message translates to:
  /// **'Pedir de nuevo'**
  String get orderRebuy;

  /// No description provided for @refundProcessed.
  ///
  /// In es, this message translates to:
  /// **'Reembolso procesado ({amount})'**
  String refundProcessed(String amount);

  /// No description provided for @ordersPageInfo.
  ///
  /// In es, this message translates to:
  /// **'Página {page} de {pages} · {shown} de {total} pedidos'**
  String ordersPageInfo(int page, int pages, int shown, int total);

  /// No description provided for @noOrdersTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes pedidos'**
  String get noOrdersTitle;

  /// No description provided for @noOrdersSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cuando realices tu primer pedido, lo encontrarás aquí.'**
  String get noOrdersSubtitle;

  /// No description provided for @orderReady.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get orderReady;

  /// No description provided for @orderInDelivery.
  ///
  /// In es, this message translates to:
  /// **'En reparto'**
  String get orderInDelivery;

  /// No description provided for @orderAtNest.
  ///
  /// In es, this message translates to:
  /// **'En nido'**
  String get orderAtNest;

  /// No description provided for @orderDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Detalle de Pedido'**
  String get orderDetailTitle;

  /// No description provided for @orderCreated.
  ///
  /// In es, this message translates to:
  /// **'Creado: {date}'**
  String orderCreated(String date);

  /// No description provided for @estimatedArrival.
  ///
  /// In es, this message translates to:
  /// **'Llegada estimada'**
  String get estimatedArrival;

  /// No description provided for @articlesInPackage.
  ///
  /// In es, this message translates to:
  /// **'Artículos en el paquete'**
  String get articlesInPackage;

  /// No description provided for @packagesCount.
  ///
  /// In es, this message translates to:
  /// **'{count} patitos'**
  String packagesCount(int count);

  /// No description provided for @cantLabel.
  ///
  /// In es, this message translates to:
  /// **'Cant: {count} unid.'**
  String cantLabel(int count);

  /// No description provided for @productFallbackName.
  ///
  /// In es, this message translates to:
  /// **'Producto {id}'**
  String productFallbackName(int id);

  /// No description provided for @cuacksAccumulatedTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Cuacks Acumulados!'**
  String get cuacksAccumulatedTitle;

  /// No description provided for @cuacksAccumulatedSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Se añadirán a tu cuenta al recibir el paquete'**
  String get cuacksAccumulatedSubtitle;

  /// No description provided for @shippingExpress.
  ///
  /// In es, this message translates to:
  /// **'Envío Express Cuack'**
  String get shippingExpress;

  /// No description provided for @shippingFree.
  ///
  /// In es, this message translates to:
  /// **'GRATIS'**
  String get shippingFree;

  /// No description provided for @paymentSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen de pago'**
  String get paymentSummary;

  /// No description provided for @subtotalArticles.
  ///
  /// In es, this message translates to:
  /// **'Subtotal ({count} artículos)'**
  String subtotalArticles(int count);

  /// No description provided for @totalPaid.
  ///
  /// In es, this message translates to:
  /// **'Total Pagado'**
  String get totalPaid;

  /// No description provided for @taxesIncluded.
  ///
  /// In es, this message translates to:
  /// **'Incluye IVA y tasas ecológicas'**
  String get taxesIncluded;

  /// No description provided for @expressShipping.
  ///
  /// In es, this message translates to:
  /// **'Envío Express'**
  String get expressShipping;

  /// No description provided for @supportCuack.
  ///
  /// In es, this message translates to:
  /// **'Soporte'**
  String get supportCuack;

  /// No description provided for @trackLiveNow.
  ///
  /// In es, this message translates to:
  /// **'Rastrear en Vivo'**
  String get trackLiveNow;

  /// No description provided for @receiptShare.
  ///
  /// In es, this message translates to:
  /// **'Compartir o descargar recibo'**
  String get receiptShare;

  /// No description provided for @helpTitle.
  ///
  /// In es, this message translates to:
  /// **'Ayuda'**
  String get helpTitle;

  /// No description provided for @helpContactSupport.
  ///
  /// In es, this message translates to:
  /// **'Contacta con Soporte Cuack para cualquier duda.'**
  String get helpContactSupport;

  /// No description provided for @shoppingPond.
  ///
  /// In es, this message translates to:
  /// **'Estanque de compras'**
  String get shoppingPond;

  /// No description provided for @clearCart.
  ///
  /// In es, this message translates to:
  /// **'Vaciar carrito'**
  String get clearCart;

  /// No description provided for @confirmClearCart.
  ///
  /// In es, this message translates to:
  /// **'¿Vaciar todos los patitos del carrito?'**
  String get confirmClearCart;

  /// No description provided for @freeShippingAchieved.
  ///
  /// In es, this message translates to:
  /// **'¡Tienes Envío Express Gratis! 🦆'**
  String get freeShippingAchieved;

  /// No description provided for @shippingReached.
  ///
  /// In es, this message translates to:
  /// **'Alcanzado'**
  String get shippingReached;

  /// No description provided for @freeShippingCaption.
  ///
  /// In es, this message translates to:
  /// **'Tu pedido supera los {amount}. Recibirás tu caja hermética perfumada sin costo de envío.'**
  String freeShippingCaption(String amount);

  /// No description provided for @selectedArticles.
  ///
  /// In es, this message translates to:
  /// **'Artículos seleccionados'**
  String get selectedArticles;

  /// No description provided for @orderSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen de la orden'**
  String get orderSummary;

  /// No description provided for @subtotalProducts.
  ///
  /// In es, this message translates to:
  /// **'Subtotal ({count} productos)'**
  String subtotalProducts(int count);

  /// No description provided for @estimatedTotal.
  ///
  /// In es, this message translates to:
  /// **'Total estimado'**
  String get estimatedTotal;

  /// No description provided for @estimatedTotalCaption.
  ///
  /// In es, this message translates to:
  /// **'Impuestos y tasas ecológicas incluidas'**
  String get estimatedTotalCaption;

  /// No description provided for @cuacksToEarnLabel.
  ///
  /// In es, this message translates to:
  /// **'Puntos que sumarás a tu cuenta:'**
  String get cuacksToEarnLabel;

  /// No description provided for @cuacksPlus.
  ///
  /// In es, this message translates to:
  /// **'+{count} Cuacks'**
  String cuacksPlus(int count);

  /// No description provided for @trustSsl.
  ///
  /// In es, this message translates to:
  /// **'Pago Seguro SSL'**
  String get trustSsl;

  /// No description provided for @trustEcoBox.
  ///
  /// In es, this message translates to:
  /// **'Caja Hermética Eco'**
  String get trustEcoBox;

  /// No description provided for @trustWarranty.
  ///
  /// In es, this message translates to:
  /// **'30 Días Garantía'**
  String get trustWarranty;

  /// No description provided for @totalToPay.
  ///
  /// In es, this message translates to:
  /// **'Total a pagar'**
  String get totalToPay;

  /// No description provided for @processOrder.
  ///
  /// In es, this message translates to:
  /// **'Tramitar Pedido'**
  String get processOrder;

  /// No description provided for @createAccount.
  ///
  /// In es, this message translates to:
  /// **'Ir a crear cuenta'**
  String get createAccount;

  /// No description provided for @cartEmptySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Explora la laguna y añade tus patitos favoritos.'**
  String get cartEmptySubtitle;

  /// No description provided for @removeItem.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get removeItem;

  /// No description provided for @nestPlatonic.
  ///
  /// In es, this message translates to:
  /// **'Estanque Platónico'**
  String get nestPlatonic;

  /// No description provided for @itemsSaved.
  ///
  /// In es, this message translates to:
  /// **'{count} patitos guardados'**
  String itemsSaved(int count);

  /// No description provided for @totalEstimatedLabel.
  ///
  /// In es, this message translates to:
  /// **'Total estimado'**
  String get totalEstimatedLabel;

  /// No description provided for @addAllToBag.
  ///
  /// In es, this message translates to:
  /// **'Añadir todos a la bolsa ({amount})'**
  String addAllToBag(String amount);

  /// No description provided for @stockDisclaimer.
  ///
  /// In es, this message translates to:
  /// **'Los patitos no reservan stock de series limitadas.'**
  String get stockDisclaimer;

  /// No description provided for @noFavoritesTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Tu estanque está vacío!'**
  String get noFavoritesTitle;

  /// No description provided for @noFavoritesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Explora el catálogo y dale al corazón para nadar con tus patitos predilectos.'**
  String get noFavoritesSubtitle;

  /// No description provided for @discoverDucks.
  ///
  /// In es, this message translates to:
  /// **'Descubrir Patitos'**
  String get discoverDucks;

  /// No description provided for @amorPatonico.
  ///
  /// In es, this message translates to:
  /// **'Amor Patónico 🦆'**
  String get amorPatonico;

  /// No description provided for @inspiredByYou.
  ///
  /// In es, this message translates to:
  /// **'INSPIRADOS EN TI'**
  String get inspiredByYou;

  /// No description provided for @addPlus.
  ///
  /// In es, this message translates to:
  /// **'+ Añadir'**
  String get addPlus;

  /// No description provided for @filterSeriesDev.
  ///
  /// In es, this message translates to:
  /// **'Serie Dev'**
  String get filterSeriesDev;

  /// No description provided for @filterLimitedEdition.
  ///
  /// In es, this message translates to:
  /// **'Edición Limitada'**
  String get filterLimitedEdition;

  /// No description provided for @filterOnSale.
  ///
  /// In es, this message translates to:
  /// **'En Oferta'**
  String get filterOnSale;

  /// No description provided for @filterGlow.
  ///
  /// In es, this message translates to:
  /// **'Glow in the Dark'**
  String get filterGlow;

  /// No description provided for @matchBadge.
  ///
  /// In es, this message translates to:
  /// **'Coinciden'**
  String get matchBadge;

  /// No description provided for @password.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In es, this message translates to:
  /// **'Mostrar contraseña'**
  String get showPassword;

  /// No description provided for @strengthTitle.
  ///
  /// In es, this message translates to:
  /// **'Fortaleza del Nido'**
  String get strengthTitle;

  /// No description provided for @strengthEmpty.
  ///
  /// In es, this message translates to:
  /// **'Sin escribir'**
  String get strengthEmpty;

  /// No description provided for @strengthWeak.
  ///
  /// In es, this message translates to:
  /// **'Débil'**
  String get strengthWeak;

  /// No description provided for @strengthMedium.
  ///
  /// In es, this message translates to:
  /// **'Media'**
  String get strengthMedium;

  /// No description provided for @strengthStrongRecommended.
  ///
  /// In es, this message translates to:
  /// **'Fuerte (Recomendada)'**
  String get strengthStrongRecommended;

  /// No description provided for @strengthStrongRegister.
  ///
  /// In es, this message translates to:
  /// **'¡Fuerte y Segura! 🐣'**
  String get strengthStrongRegister;

  /// No description provided for @reqMinLength.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 8 caracteres'**
  String get reqMinLength;

  /// No description provided for @reqUppercase.
  ///
  /// In es, this message translates to:
  /// **'Al menos una letra mayúscula'**
  String get reqUppercase;

  /// No description provided for @reqNumberSymbol.
  ///
  /// In es, this message translates to:
  /// **'Al menos un número o símbolo'**
  String get reqNumberSymbol;

  /// No description provided for @reqDifferentCurrent.
  ///
  /// In es, this message translates to:
  /// **'Diferente a la contraseña actual'**
  String get reqDifferentCurrent;

  /// No description provided for @reqSecureNest.
  ///
  /// In es, this message translates to:
  /// **'Segura para tu nido'**
  String get reqSecureNest;

  /// No description provided for @authTitleRegister.
  ///
  /// In es, this message translates to:
  /// **'¡Únete al Club Cuackdra! 🐣'**
  String get authTitleRegister;

  /// No description provided for @authSubtitleRegister.
  ///
  /// In es, this message translates to:
  /// **'Registra tu estanque para coleccionar patos únicos y desbloquear premios.'**
  String get authSubtitleRegister;

  /// No description provided for @authTitleLogin.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido al Estanque! 🦆'**
  String get authTitleLogin;

  /// No description provided for @authSubtitleLogin.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para sincronizar tus patitos, canjear recompensas y consultar tus pedidos.'**
  String get authSubtitleLogin;

  /// No description provided for @authTabLogin.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión'**
  String get authTabLogin;

  /// No description provided for @authTabRegister.
  ///
  /// In es, this message translates to:
  /// **'Crear Cuenta'**
  String get authTabRegister;

  /// No description provided for @authGoogleRegister.
  ///
  /// In es, this message translates to:
  /// **'Registrarse con Google'**
  String get authGoogleRegister;

  /// No description provided for @authGoogleLogin.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get authGoogleLogin;

  /// No description provided for @authOrEmail.
  ///
  /// In es, this message translates to:
  /// **'o con tu correo'**
  String get authOrEmail;

  /// No description provided for @authCollectorName.
  ///
  /// In es, this message translates to:
  /// **'Tu Nombre Coleccionista'**
  String get authCollectorName;

  /// No description provided for @authRepeatPassword.
  ///
  /// In es, this message translates to:
  /// **'Repetir Contraseña'**
  String get authRepeatPassword;

  /// No description provided for @loginSubmit.
  ///
  /// In es, this message translates to:
  /// **'Entrar a mi Estanque'**
  String get loginSubmit;

  /// No description provided for @registerSubmit.
  ///
  /// In es, this message translates to:
  /// **'Crear mi Cuenta'**
  String get registerSubmit;

  /// No description provided for @errCheckFields.
  ///
  /// In es, this message translates to:
  /// **'Revisa los campos señalados antes de continuar 🐣'**
  String get errCheckFields;

  /// No description provided for @bootstrapErrorTitle.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar la aplicación'**
  String get bootstrapErrorTitle;

  /// No description provided for @bootstrapErrorBody.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu conexión e inténtalo de nuevo.'**
  String get bootstrapErrorBody;

  /// No description provided for @errNetwork.
  ///
  /// In es, this message translates to:
  /// **'No se pudo conectar con el servidor. Revisa tu conexión e inténtalo de nuevo.'**
  String get errNetwork;

  /// No description provided for @errServer.
  ///
  /// In es, this message translates to:
  /// **'El servidor no está disponible en este momento. Inténtalo de nuevo en unos minutos.'**
  String get errServer;

  /// No description provided for @errTooManyAttempts.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Espera unos minutos antes de volver a intentarlo.'**
  String get errTooManyAttempts;

  /// No description provided for @errEmailInUse.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta con ese correo.'**
  String get errEmailInUse;

  /// No description provided for @errPasswordPolicy.
  ///
  /// In es, this message translates to:
  /// **'La contraseña no cumple la política de seguridad.'**
  String get errPasswordPolicy;

  /// No description provided for @errNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos el contenido solicitado.'**
  String get errNotFound;

  /// No description provided for @errValidation.
  ///
  /// In es, this message translates to:
  /// **'Algunos datos no son válidos. Revísalos e inténtalo de nuevo.'**
  String get errValidation;

  /// No description provided for @errActionFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la acción. Inténtalo de nuevo.'**
  String get errActionFailed;

  /// No description provided for @loginInvalid.
  ///
  /// In es, this message translates to:
  /// **'Correo o contraseña incorrectos.'**
  String get loginInvalid;

  /// No description provided for @authSecureFooter.
  ///
  /// In es, this message translates to:
  /// **'Conexión 100% segura • Tus datos están protegidos en el nido de Cuackdra'**
  String get authSecureFooter;

  /// No description provided for @continueAsGuest.
  ///
  /// In es, this message translates to:
  /// **'Continuar como Invitado'**
  String get continueAsGuest;

  /// No description provided for @welcomeBackToast.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido de nuevo, coleccionista! 🦆'**
  String get welcomeBackToast;

  /// No description provided for @accountCreatedToast.
  ///
  /// In es, this message translates to:
  /// **'¡Cuenta creada con éxito!'**
  String get accountCreatedToast;

  /// No description provided for @authTagline.
  ///
  /// In es, this message translates to:
  /// **'Cuack, Cuack, Cuack!'**
  String get authTagline;

  /// No description provided for @verifyTitle.
  ///
  /// In es, this message translates to:
  /// **'Verificar Código'**
  String get verifyTitle;

  /// No description provided for @verifyCodeSent.
  ///
  /// In es, this message translates to:
  /// **'Código de 8 dígitos enviado'**
  String get verifyCodeSent;

  /// No description provided for @verifyCheckEmail.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu correo'**
  String get verifyCheckEmail;

  /// No description provided for @verifyEditEmail.
  ///
  /// In es, this message translates to:
  /// **'¿Correo incorrecto? Modificar'**
  String get verifyEditEmail;

  /// No description provided for @verifyIncomplete.
  ///
  /// In es, this message translates to:
  /// **'Completa los 8 dígitos para validar'**
  String get verifyIncomplete;

  /// No description provided for @verifyReady.
  ///
  /// In es, this message translates to:
  /// **'¡Código listo para verificar!'**
  String get verifyReady;

  /// No description provided for @verifyExpiresIn.
  ///
  /// In es, this message translates to:
  /// **'El código expira en {countdown}'**
  String verifyExpiresIn(String countdown);

  /// No description provided for @verifyNotReceived.
  ///
  /// In es, this message translates to:
  /// **'¿No recibiste el correo?'**
  String get verifyNotReceived;

  /// No description provided for @verifyResend.
  ///
  /// In es, this message translates to:
  /// **'Reenviar código'**
  String get verifyResend;

  /// No description provided for @verifySpamHint.
  ///
  /// In es, this message translates to:
  /// **'Revisa también tu carpeta de spam o promociones'**
  String get verifySpamHint;

  /// No description provided for @verifySubmit.
  ///
  /// In es, this message translates to:
  /// **'Verificar y Entrar al Club'**
  String get verifySubmit;

  /// No description provided for @verifyCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar y volver al registro'**
  String get verifyCancel;

  /// No description provided for @verifySuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido al Club Cuackdra!'**
  String get verifySuccess;

  /// No description provided for @verifyCodeInvalid.
  ///
  /// In es, this message translates to:
  /// **'El código no es válido. Revisa e inténtalo de nuevo.'**
  String get verifyCodeInvalid;

  /// No description provided for @verifyCodeExpired.
  ///
  /// In es, this message translates to:
  /// **'El código ha caducado. Solicita uno nuevo.'**
  String get verifyCodeExpired;

  /// No description provided for @verifyResendSuccess.
  ///
  /// In es, this message translates to:
  /// **'Te hemos enviado un código nuevo.'**
  String get verifyResendSuccess;

  /// No description provided for @verifyResendError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo reenviar el código. Inténtalo de nuevo.'**
  String get verifyResendError;

  /// No description provided for @pdSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de Cuenta'**
  String get pdSubtitle;

  /// No description provided for @securityAndPayments.
  ///
  /// In es, this message translates to:
  /// **'Seguridad y Contraseña'**
  String get securityAndPayments;

  /// No description provided for @pdVerificado.
  ///
  /// In es, this message translates to:
  /// **'Verificado'**
  String get pdVerificado;

  /// No description provided for @pdSectionCollector.
  ///
  /// In es, this message translates to:
  /// **'Información de Coleccionista'**
  String get pdSectionCollector;

  /// No description provided for @pdCollectorName.
  ///
  /// In es, this message translates to:
  /// **'Nombre de Coleccionista'**
  String get pdCollectorName;

  /// No description provided for @pdEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo Electrónico'**
  String get pdEmail;

  /// No description provided for @pdRangeLabel.
  ///
  /// In es, this message translates to:
  /// **'Rango Cuackdra'**
  String get pdRangeLabel;

  /// No description provided for @pdSecuritySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Última actualización hace 2 meses'**
  String get pdSecuritySubtitle;

  /// No description provided for @pdLevelProgress.
  ///
  /// In es, this message translates to:
  /// **'{current} / {target} Cuacks ({percent}%)'**
  String pdLevelProgress(int current, int target, int percent);

  /// No description provided for @pdLevelRemaining.
  ///
  /// In es, this message translates to:
  /// **'¡Faltan {remaining} Cuacks para desbloquear el rango {rank}!'**
  String pdLevelRemaining(int remaining, String rank);

  /// No description provided for @pdSectionPreferences.
  ///
  /// In es, this message translates to:
  /// **'Preferencias del Estanque'**
  String get pdSectionPreferences;

  /// No description provided for @pdNotifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get pdNotifications;

  /// No description provided for @pdNotificationsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos push de drops exclusivos, lanzamientos y actividad'**
  String get pdNotificationsSubtitle;

  /// No description provided for @pdEmails.
  ///
  /// In es, this message translates to:
  /// **'Correos'**
  String get pdEmails;

  /// No description provided for @pdEmailsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Boletines semanales, novedades del Club Cuackdra y pedidos'**
  String get pdEmailsSubtitle;

  /// No description provided for @pdSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar Cambios'**
  String get pdSaveChanges;

  /// No description provided for @pdLogoutPond.
  ///
  /// In es, this message translates to:
  /// **'Cerrar Sesión del Estanque'**
  String get pdLogoutPond;

  /// No description provided for @pdDeleteAccount.
  ///
  /// In es, this message translates to:
  /// **'Eliminar cuenta de coleccionista'**
  String get pdDeleteAccount;

  /// No description provided for @cpHeroTitle.
  ///
  /// In es, this message translates to:
  /// **'Actualizar Contraseña'**
  String get cpHeroTitle;

  /// No description provided for @cpAppBarSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Mantén tu estanque seguro'**
  String get cpAppBarSubtitle;

  /// No description provided for @cpHeroSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Mantén tu estanque y tus patitos coleccionables a salvo creando una llave única y difícil de adivinar.'**
  String get cpHeroSubtitle;

  /// No description provided for @cpCurrentPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña actual'**
  String get cpCurrentPassword;

  /// No description provided for @cpNewPassword.
  ///
  /// In es, this message translates to:
  /// **'Nueva contraseña'**
  String get cpNewPassword;

  /// No description provided for @cpRepeatPassword.
  ///
  /// In es, this message translates to:
  /// **'Repetir nueva contraseña'**
  String get cpRepeatPassword;

  /// No description provided for @cpMatchFeedbackKo.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas aún no coinciden.'**
  String get cpMatchFeedbackKo;

  /// No description provided for @cpSessionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de sesiones activas'**
  String get cpSessionsTitle;

  /// No description provided for @cpSessionsText.
  ///
  /// In es, this message translates to:
  /// **'Al actualizar tu contraseña, se cerrarán automáticamente todas las sesiones abiertas en otros dispositivos y navegadores para proteger tu colección, manteniendo activa únicamente esta sesión actual.'**
  String get cpSessionsText;

  /// No description provided for @cpSubmit.
  ///
  /// In es, this message translates to:
  /// **'Guardar Nueva Contraseña'**
  String get cpSubmit;

  /// No description provided for @cpCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar y volver al perfil'**
  String get cpCancel;

  /// No description provided for @cpCurrentRequired.
  ///
  /// In es, this message translates to:
  /// **'Por favor, ingresa tu contraseña actual.'**
  String get cpCurrentRequired;

  /// No description provided for @cpSuccessTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Contraseña actualizada con éxito!'**
  String get cpSuccessTitle;

  /// No description provided for @cpSuccessSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Se han cerrado todas las demás sesiones activas. Tu colección de patitos está a salvo.'**
  String get cpSuccessSubtitle;

  /// No description provided for @cpErrorCurrentInvalid.
  ///
  /// In es, this message translates to:
  /// **'La contraseña actual es incorrecta.'**
  String get cpErrorCurrentInvalid;

  /// No description provided for @cpErrorPolicy.
  ///
  /// In es, this message translates to:
  /// **'La nueva contraseña no cumple la política requerida.'**
  String get cpErrorPolicy;

  /// No description provided for @cpErrorGeneric.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar la contraseña. Inténtalo de nuevo.'**
  String get cpErrorGeneric;

  /// No description provided for @coAppBarTitle.
  ///
  /// In es, this message translates to:
  /// **'Tramitar Pedido'**
  String get coAppBarTitle;

  /// No description provided for @coAppBarSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Paso 2 de 2 • Pago 100% Seguro'**
  String get coAppBarSubtitle;

  /// No description provided for @coItemsBadge.
  ///
  /// In es, this message translates to:
  /// **'{count} patitos'**
  String coItemsBadge(int count);

  /// No description provided for @coClubTitle.
  ///
  /// In es, this message translates to:
  /// **'Club Cuackdra VIP'**
  String get coClubTitle;

  /// No description provided for @coClubEarn.
  ///
  /// In es, this message translates to:
  /// **'Acumularás +{points} Cuacks con este pedido'**
  String coClubEarn(int points);

  /// No description provided for @coShippingTitle.
  ///
  /// In es, this message translates to:
  /// **'1. Dirección de Entrega'**
  String get coShippingTitle;

  /// No description provided for @coShippingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'¿A qué estanque enviamos tus patos?'**
  String get coShippingSubtitle;

  /// No description provided for @coFreeShippingTag.
  ///
  /// In es, this message translates to:
  /// **'Envío Gratis'**
  String get coFreeShippingTag;

  /// No description provided for @coFullNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre y Apellidos'**
  String get coFullNameLabel;

  /// No description provided for @coFullNameHint.
  ///
  /// In es, this message translates to:
  /// **'Tu nombre completo'**
  String get coFullNameHint;

  /// No description provided for @coFullNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del receptor.'**
  String get coFullNameRequired;

  /// No description provided for @coStreetLabel.
  ///
  /// In es, this message translates to:
  /// **'Calle, número y piso'**
  String get coStreetLabel;

  /// No description provided for @coStreetHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Calle Mayor 12, 1ºA'**
  String get coStreetHint;

  /// No description provided for @coStreetRequired.
  ///
  /// In es, this message translates to:
  /// **'Indica la dirección de entrega.'**
  String get coStreetRequired;

  /// No description provided for @coPostalCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'Código Postal'**
  String get coPostalCodeLabel;

  /// No description provided for @coPostalCodeHint.
  ///
  /// In es, this message translates to:
  /// **'28001'**
  String get coPostalCodeHint;

  /// No description provided for @coPostalCodeInvalid.
  ///
  /// In es, this message translates to:
  /// **'Código postal no válido.'**
  String get coPostalCodeInvalid;

  /// No description provided for @coCityLabel.
  ///
  /// In es, this message translates to:
  /// **'Ciudad'**
  String get coCityLabel;

  /// No description provided for @coCityHint.
  ///
  /// In es, this message translates to:
  /// **'Madrid'**
  String get coCityHint;

  /// No description provided for @coCityRequired.
  ///
  /// In es, this message translates to:
  /// **'Indica la ciudad.'**
  String get coCityRequired;

  /// No description provided for @coPhoneLabel.
  ///
  /// In es, this message translates to:
  /// **'Teléfono para entrega'**
  String get coPhoneLabel;

  /// No description provided for @coPhoneHint.
  ///
  /// In es, this message translates to:
  /// **'+34 600 000 000'**
  String get coPhoneHint;

  /// No description provided for @coPhoneInvalid.
  ///
  /// In es, this message translates to:
  /// **'Teléfono no válido.'**
  String get coPhoneInvalid;

  /// No description provided for @coBillingTitle.
  ///
  /// In es, this message translates to:
  /// **'2. Datos de Facturación'**
  String get coBillingTitle;

  /// No description provided for @coBillingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Factura simplificada o con CIF/NIF'**
  String get coBillingSubtitle;

  /// No description provided for @coSameAddressToggle.
  ///
  /// In es, this message translates to:
  /// **'Usar la misma dirección que el envío'**
  String get coSameAddressToggle;

  /// No description provided for @coSameAddressHint.
  ///
  /// In es, this message translates to:
  /// **'Se emitirá la factura a nombre de {name}'**
  String coSameAddressHint(String name);

  /// No description provided for @coBillingNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Razón Social o Nombre Factura'**
  String get coBillingNameLabel;

  /// No description provided for @coBillingNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Lucas Duckman S.L.'**
  String get coBillingNameHint;

  /// No description provided for @coBillingTaxIdLabel.
  ///
  /// In es, this message translates to:
  /// **'NIF / CIF / DNI'**
  String get coBillingTaxIdLabel;

  /// No description provided for @coBillingTaxIdHint.
  ///
  /// In es, this message translates to:
  /// **'12345678Z'**
  String get coBillingTaxIdHint;

  /// No description provided for @coBillingPostalLabel.
  ///
  /// In es, this message translates to:
  /// **'CP Fiscal'**
  String get coBillingPostalLabel;

  /// No description provided for @coBillingPostalHint.
  ///
  /// In es, this message translates to:
  /// **'28014'**
  String get coBillingPostalHint;

  /// No description provided for @coBillingAddressLabel.
  ///
  /// In es, this message translates to:
  /// **'Dirección Fiscal Completa'**
  String get coBillingAddressLabel;

  /// No description provided for @coBillingAddressHint.
  ///
  /// In es, this message translates to:
  /// **'Calle, número, piso y ciudad fiscal'**
  String get coBillingAddressHint;

  /// No description provided for @coBillingNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe la razón social o nombre de facturación.'**
  String get coBillingNameRequired;

  /// No description provided for @coBillingTaxIdRequired.
  ///
  /// In es, this message translates to:
  /// **'Indica el NIF, CIF o DNI de facturación.'**
  String get coBillingTaxIdRequired;

  /// No description provided for @coBillingPostalInvalid.
  ///
  /// In es, this message translates to:
  /// **'El código postal fiscal no es válido.'**
  String get coBillingPostalInvalid;

  /// No description provided for @coBillingAddressRequired.
  ///
  /// In es, this message translates to:
  /// **'Indica la dirección fiscal completa.'**
  String get coBillingAddressRequired;

  /// No description provided for @coPaymentTitle.
  ///
  /// In es, this message translates to:
  /// **'3. Método de Pago'**
  String get coPaymentTitle;

  /// No description provided for @coPaymentSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona cómo deseas abonar tu compra'**
  String get coPaymentSubtitle;

  /// No description provided for @coPayCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta / Pasarela'**
  String get coPayCard;

  /// No description provided for @coPayTransfer.
  ///
  /// In es, this message translates to:
  /// **'Transferencia IBAN'**
  String get coPayTransfer;

  /// No description provided for @coPayCardUnavailable.
  ///
  /// In es, this message translates to:
  /// **'El pago con tarjeta todavía no está disponible. Usa la transferencia IBAN para completar tu pedido.'**
  String get coPayCardUnavailable;

  /// No description provided for @coPaymentSubtitleTransfer.
  ///
  /// In es, this message translates to:
  /// **'Transferencia bancaria IBAN (pago con tarjeta próximamente)'**
  String get coPaymentSubtitleTransfer;

  /// No description provided for @coCardSecure.
  ///
  /// In es, this message translates to:
  /// **'Pasarela encriptada SSL 256-bit (Stripe / Redsys)'**
  String get coCardSecure;

  /// No description provided for @coCardProtectionBadge.
  ///
  /// In es, this message translates to:
  /// **'Protegida'**
  String get coCardProtectionBadge;

  /// No description provided for @coCardNumberLabel.
  ///
  /// In es, this message translates to:
  /// **'Número de Tarjeta'**
  String get coCardNumberLabel;

  /// No description provided for @coCardNumberHint.
  ///
  /// In es, this message translates to:
  /// **'4532 •••• •••• 8921'**
  String get coCardNumberHint;

  /// No description provided for @coCardNumberInvalid.
  ///
  /// In es, this message translates to:
  /// **'El número de tarjeta no es válido.'**
  String get coCardNumberInvalid;

  /// No description provided for @coExpiryLabel.
  ///
  /// In es, this message translates to:
  /// **'Caducidad'**
  String get coExpiryLabel;

  /// No description provided for @coExpiryHint.
  ///
  /// In es, this message translates to:
  /// **'MM/AA'**
  String get coExpiryHint;

  /// No description provided for @coExpiryInvalid.
  ///
  /// In es, this message translates to:
  /// **'Caducidad no válida.'**
  String get coExpiryInvalid;

  /// No description provided for @coCvvLabel.
  ///
  /// In es, this message translates to:
  /// **'CVV / CVC'**
  String get coCvvLabel;

  /// No description provided for @coCvvHint.
  ///
  /// In es, this message translates to:
  /// **'123'**
  String get coCvvHint;

  /// No description provided for @coCvvInvalid.
  ///
  /// In es, this message translates to:
  /// **'CVV no válido.'**
  String get coCvvInvalid;

  /// No description provided for @coCardHolderLabel.
  ///
  /// In es, this message translates to:
  /// **'Titular de la tarjeta'**
  String get coCardHolderLabel;

  /// No description provided for @coCardHolderHint.
  ///
  /// In es, this message translates to:
  /// **'Nombre como aparece en la tarjeta'**
  String get coCardHolderHint;

  /// No description provided for @coCardHolderRequired.
  ///
  /// In es, this message translates to:
  /// **'Introduce el titular de la tarjeta.'**
  String get coCardHolderRequired;

  /// No description provided for @coTransferTitle.
  ///
  /// In es, this message translates to:
  /// **'Instrucciones para la transferencia:'**
  String get coTransferTitle;

  /// No description provided for @coTransferBody.
  ///
  /// In es, this message translates to:
  /// **'Realiza la transferencia desde tu banco habitual. Tus patitos quedarán reservados durante 48h hasta recibir la confirmación del pago.'**
  String get coTransferBody;

  /// No description provided for @coIbanLabel.
  ///
  /// In es, this message translates to:
  /// **'IBAN de Cuackdra Laguna S.L.'**
  String get coIbanLabel;

  /// No description provided for @coIbanCode.
  ///
  /// In es, this message translates to:
  /// **'ES44 0081 7210 9900 1234 5678'**
  String get coIbanCode;

  /// No description provided for @coIbanBank.
  ///
  /// In es, this message translates to:
  /// **'Banco: Banco del Estanque (BIC: ESTQESMM)'**
  String get coIbanBank;

  /// No description provided for @coIbanCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar IBAN'**
  String get coIbanCopy;

  /// No description provided for @coIbanCopied.
  ///
  /// In es, this message translates to:
  /// **'¡IBAN copiado al portapapeles!'**
  String get coIbanCopied;

  /// No description provided for @coConceptLabel.
  ///
  /// In es, this message translates to:
  /// **'Concepto obligatorio'**
  String get coConceptLabel;

  /// No description provided for @coConceptBadge.
  ///
  /// In es, this message translates to:
  /// **'Imprescindible'**
  String get coConceptBadge;

  /// No description provided for @coConceptValue.
  ///
  /// In es, this message translates to:
  /// **'PEDIDO-CQ-XXXX ({name})'**
  String coConceptValue(String name);

  /// No description provided for @coConceptPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de confirmar'**
  String get coConceptPending;

  /// No description provided for @coConceptCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar concepto'**
  String get coConceptCopy;

  /// No description provided for @coConceptCopied.
  ///
  /// In es, this message translates to:
  /// **'¡Concepto copiado al portapapeles!'**
  String get coConceptCopied;

  /// No description provided for @cartFabTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ver carrito'**
  String get cartFabTooltip;

  /// No description provided for @coTransferEmailNote.
  ///
  /// In es, this message translates to:
  /// **'Te enviaremos estos datos bancarios al correo con el pedido generado.'**
  String get coTransferEmailNote;

  /// No description provided for @coSummaryTitle.
  ///
  /// In es, this message translates to:
  /// **'4. Resumen del Pedido'**
  String get coSummaryTitle;

  /// No description provided for @coEditCart.
  ///
  /// In es, this message translates to:
  /// **'Editar carrito'**
  String get coEditCart;

  /// No description provided for @coItemLineMeta.
  ///
  /// In es, this message translates to:
  /// **'Cant: {qty} • {series}'**
  String coItemLineMeta(int qty, String series);

  /// No description provided for @coSubtotal.
  ///
  /// In es, this message translates to:
  /// **'Subtotal artículos ({count})'**
  String coSubtotal(int count);

  /// No description provided for @coShippingCost.
  ///
  /// In es, this message translates to:
  /// **'Gastos de envío (Pond Express)'**
  String get coShippingCost;

  /// No description provided for @coShippingFree.
  ///
  /// In es, this message translates to:
  /// **'GRATIS'**
  String get coShippingFree;

  /// No description provided for @coVatIncluded.
  ///
  /// In es, this message translates to:
  /// **'IVA incluido (21%)'**
  String get coVatIncluded;

  /// No description provided for @coTotalLabel.
  ///
  /// In es, this message translates to:
  /// **'Total a Pagar'**
  String get coTotalLabel;

  /// No description provided for @coCuacksClubBadge.
  ///
  /// In es, this message translates to:
  /// **'+{points} Cuacks Club'**
  String coCuacksClubBadge(int points);

  /// No description provided for @coGuarantee.
  ///
  /// In es, this message translates to:
  /// **'Garantía de 30 días contra pinchazos y fugas de flotación'**
  String get coGuarantee;

  /// No description provided for @coTotalWithShipping.
  ///
  /// In es, this message translates to:
  /// **'Total con Envío'**
  String get coTotalWithShipping;

  /// No description provided for @coPayNowCard.
  ///
  /// In es, this message translates to:
  /// **'Pagar con Tarjeta ({total})'**
  String coPayNowCard(String total);

  /// No description provided for @coConfirmTransfer.
  ///
  /// In es, this message translates to:
  /// **'Confirmar y Ver Instrucciones IBAN'**
  String get coConfirmTransfer;

  /// No description provided for @coProcessing.
  ///
  /// In es, this message translates to:
  /// **'Conectando con la pasarela bancaria segura…'**
  String get coProcessing;

  /// No description provided for @coSuccessTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Gracias por tu compra!'**
  String get coSuccessTitle;

  /// No description provided for @coSuccessSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu pedido {label} está en la laguna de preparación. ¡Te avisaremos del primer envío!'**
  String coSuccessSubtitle(String label);

  /// No description provided for @coSuccessSubtitlePending.
  ///
  /// In es, this message translates to:
  /// **'Tu pedido {label} queda reservado en la laguna hasta que valides la transferencia. ¡Te avisaremos en cuanto se confirme!'**
  String coSuccessSubtitlePending(String label);

  /// No description provided for @coConfirmationTitle.
  ///
  /// In es, this message translates to:
  /// **'Pedido confirmado'**
  String get coConfirmationTitle;

  /// No description provided for @coConfirmationSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Resumen de tu compra'**
  String get coConfirmationSubtitle;

  /// No description provided for @coSuccessDelivery.
  ///
  /// In es, this message translates to:
  /// **'Envío a {city}'**
  String coSuccessDelivery(String city);

  /// No description provided for @coSuccessCuacks.
  ///
  /// In es, this message translates to:
  /// **'+{points} Cuacks para tu bandeja'**
  String coSuccessCuacks(int points);

  /// No description provided for @coPaymentCardSuccess.
  ///
  /// In es, this message translates to:
  /// **'Pago completado con éxito 🦆'**
  String get coPaymentCardSuccess;

  /// No description provided for @coPaymentTransferTitle.
  ///
  /// In es, this message translates to:
  /// **'Pedido reservado · Esperando transferencia'**
  String get coPaymentTransferTitle;

  /// No description provided for @coPaymentTransferBody.
  ///
  /// In es, this message translates to:
  /// **'Para completar tu pedido {label}, realiza una transferencia de {total} al IBAN de Cuackdra Laguna S.L. con este concepto:'**
  String coPaymentTransferBody(String label, String total);

  /// No description provided for @coViewOrders.
  ///
  /// In es, this message translates to:
  /// **'Ver mis pedidos'**
  String get coViewOrders;

  /// No description provided for @coBackHome.
  ///
  /// In es, this message translates to:
  /// **'Volver al inicio'**
  String get coBackHome;

  /// No description provided for @coSubmitEmptyCart.
  ///
  /// In es, this message translates to:
  /// **'Tu carrito está vacío.'**
  String get coSubmitEmptyCart;

  /// No description provided for @coSubmitError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar el pedido. Revisa tu conexión e inténtalo de nuevo.'**
  String get coSubmitError;

  /// No description provided for @coOrderNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos el detalle de este pedido.'**
  String get coOrderNotFound;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
