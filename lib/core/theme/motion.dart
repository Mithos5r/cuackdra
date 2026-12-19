import 'package:flutter/widgets.dart';

/// Devuelve [duration] o [Duration.zero] según la preferencia del sistema de
/// reducir animaciones (`MediaQuery.disableAnimationsOf`). Centraliza la
/// comprobación para que todos los widgets animados respeten la accesibilidad.
Duration appMotionDuration(BuildContext context, Duration duration) {
  return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}
