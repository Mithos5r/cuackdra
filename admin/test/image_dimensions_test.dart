import 'dart:convert';

import 'package:cuackdra_admin/src/util/assets.dart';
import 'package:flutter_test/flutter_test.dart';

/// PNG transparente de 1×1, el bytea mínimo válido para decodificar.
final _onePixelPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAE'
  'hQGAhKmMIQAAAABJRU5ErkJggg==',
);

void main() {
  group('checkImageDimensions', () {
    test('acepta un cuadrado para la foto de producto', () {
      final check = checkImageDimensions(
        width: 1200,
        height: 1200,
        recommended: kRecommendedProductImageSize,
      );
      expect(check.matches, isTrue);
      expect(check.ratio, 1.0);
      expect(check.targetRatio, 1.0);
      expect(check.sizeLabel, '1200×1200');
    });

    test('acepta una imagen 2:1 para la cuacktia', () {
      final check = checkImageDimensions(
        width: 1200,
        height: 600,
        recommended: kRecommendedNewsImageSize,
      );
      expect(check.matches, isTrue);
      expect(check.targetRatio, 2.0);
    });

    test('avisa si la foto de producto no es cuadrada', () {
      final check = checkImageDimensions(
        width: 1200,
        height: 600,
        recommended: kRecommendedProductImageSize,
      );
      expect(check.matches, isFalse);
    });

    test('avisa si la cuacktia no es apaisada', () {
      final check = checkImageDimensions(
        width: 1000,
        height: 1000,
        recommended: kRecommendedNewsImageSize,
      );
      expect(check.matches, isFalse);
    });

    test('tolera un 5 % de desviación', () {
      // 1210×1200 es un 0.83 % más ancha: entra.
      expect(
        checkImageDimensions(
          width: 1210,
          height: 1200,
          recommended: kRecommendedProductImageSize,
        ).matches,
        isTrue,
      );
      // 1400×1200 es un 16 % más ancha: avisa.
      expect(
        checkImageDimensions(
          width: 1400,
          height: 1200,
          recommended: kRecommendedProductImageSize,
        ).matches,
        isFalse,
      );
    });

    test('el tamaño en píxeles no importa, solo la proporción', () {
      expect(
        checkImageDimensions(
          width: 300,
          height: 300,
          recommended: kRecommendedProductImageSize,
        ).matches,
        isTrue,
      );
    });
  });

  group('measureImageBytes', () {
    test('lee las medidas reales de un PNG', () async {
      final check = await measureImageBytes(
        _onePixelPng,
        recommended: kRecommendedProductImageSize,
      );
      expect(check, isNotNull);
      expect(check!.width, 1);
      expect(check.height, 1);
      expect(check.matches, isTrue);
    });

    test('devuelve null si los bytes no son una imagen', () async {
      final check = await measureImageBytes(
        const [1, 2, 3, 4],
        recommended: kRecommendedProductImageSize,
      );
      expect(check, isNull);
    });
  });

  group('tamaños recomendados', () {
    test('son los acordados', () {
      expect(kRecommendedProductImageSize.width, 1200);
      expect(kRecommendedProductImageSize.height, 1200);
      expect(kRecommendedNewsImageSize.width, 1200);
      expect(kRecommendedNewsImageSize.height, 600);
    });
  });
}
