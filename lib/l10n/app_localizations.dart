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

  /// No description provided for @wishlist.
  ///
  /// In es, this message translates to:
  /// **'Favoritos'**
  String get wishlist;

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// No description provided for @buyNow.
  ///
  /// In es, this message translates to:
  /// **'Comprar ahora'**
  String get buyNow;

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

  /// No description provided for @filterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos ({count})'**
  String filterAll(int count);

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
  /// **'ENVÍO GRATIS +\$20'**
  String get freeShipping;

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

  /// No description provided for @goToCheckout.
  ///
  /// In es, this message translates to:
  /// **'Enviando a la pasarela de pago...'**
  String get goToCheckout;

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

  /// No description provided for @reviewsCount.
  ///
  /// In es, this message translates to:
  /// **'· {count} reseñas'**
  String reviewsCount(int count);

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

  /// No description provided for @continueWithGoogle.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get continueWithGoogle;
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
