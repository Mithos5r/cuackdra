import 'dart:math' as math;

import 'package:flutter_scene/scene.dart' hide Material;
import 'package:vector_math/vector_math.dart' as vm;

/// Campo de visión vertical por defecto, el mismo que usa `PerspectiveCamera`.
const double defaultFovRadiansY = 45 * math.pi / 180;

/// Dirección de vista por defecto: ligeramente elevada, mirando al frente.
///
/// Reproduce el encuadre que tenía el visor hardcodeado (posición
/// `(0, 1.2, 5.0)` sobre el origen) — unos 13° por encima del horizonte —, que
/// es el ángulo que mejor lee la silueta de un pato visto de perfil.
final vm.Vector3 defaultViewDirection = vm.Vector3(0, 0.24, -1).normalized();

/// Calcula la cámara que encuadra [node] en la vista.
///
/// Devuelve `null` si el nodo todavía no tiene límites utilizables, para que el
/// llamante pueda reintentar tras el siguiente frame en vez de fijar una
/// distancia a ciegas. Un modelo recién cargado puede reportar `null` si su
/// geometría aún no está realizada.
PerspectiveCamera? cameraFramingNode(
  Node node, {
  double margin = 1.25,
  vm.Vector3? direction,
}) {
  final bounds = node.combinedWorldBounds;
  if (bounds == null) return null;
  return cameraFramingBounds(bounds, margin: margin, direction: direction);
}

/// Igual que [cameraFramingNode] pero a partir de unas límites explícitas.
PerspectiveCamera cameraFramingBounds(
  vm.Aabb3 bounds, {
  double margin = 1.25,
  vm.Vector3? direction,
  double fovRadiansY = defaultFovRadiansY,
}) {
  return PerspectiveCamera.framing(
    bounds,
    direction: direction ?? defaultViewDirection,
    margin: margin,
    fovRadiansY: fovRadiansY,
  );
}
