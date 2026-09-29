import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:flutter_scene/scene.dart' show Node;
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math.dart' as vm;

void main() {
  group('cameraFramingBounds', () {
    test('mira al centro de los límites', () {
      final camera = cameraFramingBounds(
        vm.Aabb3.minMax(vm.Vector3(-1, 0, -1), vm.Vector3(1, 2, 1)),
      );

      expect(camera.target.x, closeTo(0, 1e-6));
      expect(camera.target.y, closeTo(1, 1e-6));
      expect(camera.target.z, closeTo(0, 1e-6));
    });

    test('se aleja más cuanto mayor es el modelo', () {
      final small = cameraFramingBounds(
        vm.Aabb3.minMax(
          vm.Vector3(-0.5, -0.5, -0.5),
          vm.Vector3(0.5, 0.5, 0.5),
        ),
      );
      final large = cameraFramingBounds(
        vm.Aabb3.minMax(vm.Vector3(-50, -50, -50), vm.Vector3(50, 50, 50)),
      );

      final smallDistance = small.position.length;
      final largeDistance = large.position.length;
      expect(largeDistance, greaterThan(smallDistance));
    });

    test('respeta el margen pedido', () {
      final bounds = vm.Aabb3.minMax(
        vm.Vector3(-1, -1, -1),
        vm.Vector3(1, 1, 1),
      );
      final tight = cameraFramingBounds(bounds, margin: 1.0);
      final padded = cameraFramingBounds(bounds, margin: 2.0);

      expect(padded.position.length, greaterThan(tight.position.length));
    });

    test('coloca el plano cercano antes de la cámara y el lejano detrás', () {
      // Este es el motivo de usar framing en vez de una distancia fija: un
      // modelo diminuto se quedaría detrás del near plane.
      final camera = cameraFramingBounds(
        vm.Aabb3.minMax(
          vm.Vector3(-0.05, -0.05, -0.05),
          vm.Vector3(0.05, 0.05, 0.05),
        ),
      );
      final distance = camera.position.length;

      expect(camera.fovNear, lessThan(distance));
      expect(camera.fovFar, greaterThan(distance));
    });
  });

  group('cameraFramingNode', () {
    test('devuelve null si el nodo no tiene límites', () {
      expect(cameraFramingNode(Node()), isNull);
    });
  });
}
