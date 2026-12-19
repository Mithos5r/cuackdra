import 'dart:async';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import '../../l10n/app_localizations.dart';

/// Clasificación estable de fallos para no convertir cualquier error en
/// "contraseña incorrecta" o "revisa los campos".
enum AppErrorKind {
  network,
  invalidCredentials,
  tooManyAttempts,
  invalidCode,
  policyViolation,
  emailInUse,
  emptyCart,
  unauthorized,
  validation,
  notFound,
  server,
  unknown,
}

/// Traduce excepciones de red, HTTP, de autenticación y de dominio a una
/// categoría que la UI pueda explicar sin filtrar detalles técnicos.
AppErrorKind classifyAppError(Object error) {
  if (error is cuackdra.ServerpodClientNetworkException ||
      error is TimeoutException) {
    return AppErrorKind.network;
  }
  if (error is cuackdra.ServerpodClientHttpException) {
    final status = error.statusCode;
    if (status >= 500) return AppErrorKind.server;
    if (status == 401 || status == 403) return AppErrorKind.unauthorized;
    if (status == 404) return AppErrorKind.notFound;
    if (status >= 400) return AppErrorKind.validation;
  }
  if (error is cuackdra.ServerpodClientUnknownException) {
    return AppErrorKind.server;
  }
  if (error is cuackdra.CuackServerException) {
    switch (error.code) {
      case 'emptyCart':
        return AppErrorKind.emptyCart;
      case 'authRequired':
      case 'notAdmin':
      case 'adminNotConfigured':
      case 'loginRequired':
      case 'invalidRegistrationToken':
        return AppErrorKind.unauthorized;
      case 'invalidCredentials':
        return AppErrorKind.invalidCredentials;
      case 'tooManyRequests':
      case 'tooManyAttempts':
        return AppErrorKind.tooManyAttempts;
      case 'productNotFound':
      case 'orderNotFound':
      case 'newsNotFound':
      case 'profileNotFound':
      case 'cartItemNotFound':
      case 'unknownProduct':
      case 'unknownShelf':
        return AppErrorKind.notFound;
      case 'network':
        return AppErrorKind.network;
      case 'demoNotConfigured':
      case 'webServerDisabled':
        return AppErrorKind.server;
      default:
        return AppErrorKind.validation;
    }
  }
  if (error is EmailAccountLoginException) {
    switch (error.reason) {
      case EmailAccountLoginExceptionReason.invalidCredentials:
        return AppErrorKind.invalidCredentials;
      case EmailAccountLoginExceptionReason.tooManyAttempts:
        return AppErrorKind.tooManyAttempts;
      case EmailAccountLoginExceptionReason.unknown:
        return AppErrorKind.server;
    }
  }
  if (error is EmailAccountRequestException) {
    switch (error.reason) {
      case EmailAccountRequestExceptionReason.invalid:
      case EmailAccountRequestExceptionReason.expired:
        return AppErrorKind.invalidCode;
      case EmailAccountRequestExceptionReason.policyViolation:
        return AppErrorKind.policyViolation;
      case EmailAccountRequestExceptionReason.tooManyAttempts:
        return AppErrorKind.tooManyAttempts;
      case EmailAccountRequestExceptionReason.unknown:
        return AppErrorKind.server;
    }
  }
  if (error is EmailAccountPasswordResetException) {
    switch (error.reason) {
      case EmailAccountPasswordResetExceptionReason.invalid:
      case EmailAccountPasswordResetExceptionReason.expired:
        return AppErrorKind.invalidCode;
      case EmailAccountPasswordResetExceptionReason.policyViolation:
        return AppErrorKind.policyViolation;
      case EmailAccountPasswordResetExceptionReason.tooManyAttempts:
        return AppErrorKind.tooManyAttempts;
      case EmailAccountPasswordResetExceptionReason.unknown:
        return AppErrorKind.server;
    }
  }
  if (error is StateError) {
    final message = error.message.toLowerCase();
    if (message.contains('ya está registrada') ||
        message.contains('already registered')) {
      return AppErrorKind.emailInUse;
    }
    if (message.contains('código de verificación inválido') ||
        message.contains('invalid verification')) {
      return AppErrorKind.invalidCode;
    }
    if (message.contains('cuenta demo no disponible') ||
        message.contains('invitado no está configurado')) {
      return AppErrorKind.server;
    }
    if (message.contains('carrito vacío') || message.contains('empty cart')) {
      return AppErrorKind.emptyCart;
    }
  }
  return AppErrorKind.unknown;
}

/// Mensaje localizado y accionable para un error de red/servidor.
String appErrorUserMessage(AppLocalizations l10n, Object? error) {
  if (error == null) return l10n.errActionFailed;
  switch (classifyAppError(error)) {
    case AppErrorKind.network:
      return l10n.errNetwork;
    case AppErrorKind.invalidCredentials:
      return l10n.loginInvalid;
    case AppErrorKind.tooManyAttempts:
      return l10n.errTooManyAttempts;
    case AppErrorKind.invalidCode:
      return l10n.verifyCodeInvalid;
    case AppErrorKind.policyViolation:
      return l10n.errPasswordPolicy;
    case AppErrorKind.emailInUse:
      return l10n.errEmailInUse;
    case AppErrorKind.emptyCart:
      return l10n.coSubmitEmptyCart;
    case AppErrorKind.unauthorized:
      return l10n.loginRequired;
    case AppErrorKind.validation:
      return l10n.errValidation;
    case AppErrorKind.notFound:
      return l10n.errNotFound;
    case AppErrorKind.server:
    case AppErrorKind.unknown:
      return l10n.errServer;
  }
}
