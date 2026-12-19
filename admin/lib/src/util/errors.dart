import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    show EmailAccountLoginException, EmailAccountLoginExceptionReason;

/// Traduce los errores que devuelve el servidor (o la red) a un mensaje en
/// español apto para mostrar en la consola, sin filtrar trazas ni detalles
/// técnicos del backend.
String adminErrorMessage(Object? error) {
  if (error == null) return 'Ha ocurrido un error inesperado.';

  if (error is cuackdra.CuackServerException) {
    return switch (error.code) {
      'authRequired' => 'Tu sesión ha caducado. Vuelve a iniciar sesión.',
      'notAdmin' => 'Tu cuenta no tiene permisos de administración.',
      'adminNotConfigured' =>
        'El acceso de administrador no está configurado en este entorno.',
      'tooManyRequests' || 'tooManyAttempts' =>
        'Demasiados intentos. Espera unos minutos antes de volver a intentarlo.',
      'invalidImage' =>
        'La imagen no es válida o supera el tamaño máximo permitido.',
      'modelEmpty' => 'El archivo del modelo está vacío.',
      'modelNotFsceneb' =>
        'El archivo del modelo no tiene un formato válido. Debe ser un .glb.',
      'modelTooLarge' => 'El modelo supera el tamaño máximo permitido.',
      'invalidProduct' => 'Los datos del pato no son válidos.',
      'invalidPrice' => 'El precio no es válido.',
      'productNotFound' => 'El pato ya no existe.',
      'unknownProduct' => 'Uno de los patos seleccionados no existe.',
      'specsRequired' => 'Añade al menos una especificación.',
      'specsInvalid' =>
        'Alguna especificación tiene una etiqueta o un valor no válidos.',
      'tooManySpecs' => 'Hay demasiadas especificaciones.',
      'careTipsRequired' => 'Añade al menos un cuidado.',
      'careTipsInvalid' => 'Algún cuidado no es válido.',
      'tooManyCareTips' => 'Hay demasiados cuidados.',
      'newsNotFound' => 'La cuacktia ya no existe.',
      'newsHiddenNotOrderable' =>
        'No se puede guardar un orden que incluya cuacktias ocultas.',
      'newsOrderEmpty' => 'El orden de cuacktias está vacío.',
      'invalidPagination' => 'La paginación solicitada no es válida.',
      'invalidLimit' => 'El límite solicitado no es válido.',
      'seedOnlyInDevelopment' =>
        'Solo se pueden sembrar datos en el entorno de desarrollo.',
      'orderNotFound' => 'El pedido ya no existe.',
      'demoNotConfigured' =>
        'La cuenta demo no está configurada en este entorno.',
      'webServerDisabled' => 'El servidor web está desactivado.',
      'unknownShelf' => 'La lista curada no existe.',
      'invalidRegistration' ||
      'invalidRegistrationToken' =>
        'El enlace de verificación no es válido o ha caducado.',
      'invalidPaymentMethod' => 'El método de pago no es válido.',
      'invalidShipping' => 'Los datos de envío no son válidos.',
      'invalidBilling' => 'Los datos de facturación no son válidos.',
      'invalidQuantity' => 'La cantidad no es válida.',
      'emptyCart' => 'El carrito está vacío.',
      'cartItemNotFound' => 'El artículo ya no está en el carrito.',
      'invalidIdempotencyKey' =>
        'No se pudo procesar el pedido. Inténtalo de nuevo.',
      'queryTooLong' => 'La búsqueda es demasiado larga.',
      'invalidCredentials' => 'Email o contraseña incorrectos.',
      'loginRequired' => 'Debes iniciar sesión.',
      'profileNotFound' => 'El perfil no existe.',
      _ => 'No se pudo completar la operación.',
    };
  }

  if (error is EmailAccountLoginException) {
    return switch (error.reason) {
      EmailAccountLoginExceptionReason.invalidCredentials =>
        'Email o contraseña incorrectos.',
      EmailAccountLoginExceptionReason.tooManyAttempts =>
        'Demasiados intentos fallidos. Prueba más tarde.',
      EmailAccountLoginExceptionReason.unknown =>
        'No se pudo iniciar sesión. Inténtalo de nuevo.',
    };
  }

  if (error is cuackdra.ServerpodClientNetworkException) {
    return 'No se pudo conectar con el servidor. Comprueba tu conexión.';
  }

  if (error is cuackdra.ServerpodClientHttpException) {
    final status = error.statusCode;
    if (status == 401 || status == 403) {
      return 'Tu sesión ha caducado o no tienes permisos.';
    }
    if (status == 404) return 'El recurso solicitado no existe.';
    if (status >= 500) {
      return 'El servidor no está disponible. Inténtalo de nuevo más tarde.';
    }
    return 'La petición no es válida.';
  }

  if (error is cuackdra.ServerpodClientException) {
    return 'No se pudo completar la operación.';
  }

  if (error is StateError) return error.message;

  return 'No se pudo completar la operación.';
}
