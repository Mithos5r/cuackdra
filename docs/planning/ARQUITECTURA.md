# Arquitectura de `presentation/`

Reglas de estructura de la capa de presentación. Se verifican automáticamente
en `test/architecture_test.dart` y con `dart run tool/check_presentation_structure.dart`.

## Reglas

1. **Una carpeta por vista**: cada subcarpeta de `presentation/` es una vista
   (home, search, pdp, cart, favorites, orders, order_detail, profile).

2. **`<vista>/<vista>_content.dart` solo contiene la pantalla**: el archivo raíz
   (`*_content.dart`) declara únicamente el widget principal de la pantalla.
   No admite widgets privados (`class _X`). Los widgets independientes se
   extraen.

3. **Widgets propios → `<vista>/section/widgets/`**: todo widget reutilizable
   dentro de una sección vive en su carpeta `section/widgets/` (p. ej.
   `favorites/section/widgets/favorite_card.dart`). El resto de la lógica de
   estado de la sección va en `<vista>/riverpod/`.

4. **Widgets compartidos → `presentation/commons/widgets/`**: cuando el mismo
   widget se necesita en varias secciones (p. ej. `FavoriteButton`,
   `SelectablePill`, `ErrorState`, `EmptyState`, `SummaryRow`), se extrae a
   commons una sola vez y se usa desde ahí. No se copia entre secciones.

5. **Metadatos compartidos → `presentation/commons/`**: helpers y modelos de
   presentación comunes (p. ej. `order_status_meta.dart`) también viven en
   `presentation/commons/`.

6. **Un nombre de clase único por sección**: un mismo nombre de clase no puede
   definirse en dos secciones distintas. Si aparece, es una copia evitable de
   un widget compartido.

7. **Código que consumen dos aplicaciones del workspace → paquete, no
   commons**: `cuackdra_viewer/` es el visor 3D, y tanto el storefront como el
   panel de administración lo usan. La regla de commons es para el mismo
   paquete; entre aplicaciones distintas la extracción es un paquete del
   workspace, y el wrapper de cada app se queda con el tema y los textos. La
   razón de fondo es la misma que la de commons: una copia del visor en dos
   sitios se desincroniza. El paquete no sabe de Cuackdra: no conoce
   `AppColors` ni l10n, recibe un `SceneLoader` y los textos que necesite.

## Checklist para una nueva vista

- [ ] Crear `<vista>/<vista>_content.dart` con solo el widget de la pantalla.
- [ ] Mover cada widget independiente a `<vista>/section/widgets/`.
- [ ] Antes de crear un widget, buscar en `presentation/commons/widgets/` si ya
      existe uno equivalente (`FavoriteButton`, `ErrorState`, `EmptyState`,
      `SelectablePill`, `SummaryRow`...).
- [ ] Si el widget lo va a usar también el admin, va a `cuackdra_viewer/` y no
      a `presentation/`.
- [ ] `dart run tool/check_presentation_structure.dart` devuelve `OK`.
- [ ] `flutter analyze` sin issues y `flutter test` en verde.

## Verificación

```sh
dart run tool/check_presentation_structure.dart
flutter analyze
flutter test
```