# Cuackdra 🦆

Aplicación de ejemplo en Flutter para **Cuackdra**, una tienda de patitos de goma coleccionables. Incluye home con carruseles, buscador con filtros, perfil de usuario, detalle de producto (PDP) y un **viewer 3D** de los modelos usando [`flutter_scene`](https://pub.dev/packages/flutter_scene).

> Proyecto enfocado a practicar Clean Architecture con datos mockeados, renderizado 3D y localización.

## Stack

| Área | Tecnología |
|---|---|
| Lenguaje / SDK | Dart `^3.13.0`, Flutter `3.47+` |
| Arquitectura | Clean Architecture (core / domain / data / presentation) |
| Estado | [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) `^2.5.1` |
| Navegación | [go_router](https://pub.dev/packages/go_router) `^18.0.1` (StatefulShellRoute) |
| 3D | [flutter_scene](https://pub.dev/packages/flutter_scene) `^0.23.0` + `vector_math` |
| Imágenes | [cached_network_image](https://pub.dev/packages/cached_network_image) |
| Tipografía | [google_fonts](https://pub.dev/packages/google_fonts) (Plus Jakarta Sans) |
| Localización | `flutter_localizations` + `flutter gen-l10n` |

## Requisitos

- Flutter **3.47** o superior (estable), con soporte para **Flutter GPU**:

| Plataforma | Configuración |
|---|---|
| iOS | `FLTEnableFlutterGPU = true` en `ios/Runner/Info.plist` |
| Android | `io.flutter.embedding.android.EnableFlutterGPU` en `AndroidManifest.xml` |
| macOS | `FLTEnableFlutterGPU = true` en `macos/Runner/Info.plist` |
| Web | No requiere nada (usa WebGL2) |

## Estructura de carpetas

```
lib/
├── core/                 → Infraestructura transversal
│   ├── router/           → GoRouter (rutas + navegación)
│   └── theme/            → AppTheme y paleta AppColors
├── data/                 → Datos mockeados (mock_data.dart)
├── domain/               → Entidades de dominio por vista
│   ├── product.dart      → Modelo base compartido
│   ├── home_domain.dart
│   ├── search_domain.dart
│   ├── profile_domain.dart
│   └── pdp_domain.dart
├── presentation/         → Capa de UI, una subcarpeta por vista
│   ├── main_screen.dart  → Scaffold con bottom navigation
│   ├── home/             → Vistas: Novedades, Más vendidos, Cuackticias
│   ├── search/           → Buscador con filtros
│   ├── profile/          → Perfil (logueado / invitado)
│   ├── pdp/              → Detalle de producto + viewer 3D
│   └── widgets/          → Widgets compartidos entre vistas
└── l10n/                 → app_es.arb + clases generadas por gen-l10n
```

Cada vista de `presentation/` contiene su propio `riverpod/` (providers) y `section/` (secciones + widgets de bajo nivel). Lo que comparten varias vistas se mantiene en `presentation/widgets/`.

`assets/` incluye el modelo 3D de demostración (`flutter_duck.glb`) y la carpeta `cuackdra/` con referencias de UI/UX.

El workspace tiene además `cuackdra_server/`, `cuackdra_client/` (generado, no editar), `cuackdra_viewer/` (visor 3D compartido) y `admin/` (panel de administración).

## Instalación

```bash
flutter pub get
```

## Ejecutar

Desde un editor (VS Code, `Run and Debug`) o por terminal:

```bash
flutter run --enable-flutter-gpu   # iOS / Android / macOS
flutter run -d chrome              # web
```

## Tests y análisis

```bash
flutter analyze
flutter test
```

## Localización (l10n)

El proyecto usa el generador de localización de Flutter:

- `l10n.yaml` → configuración (directorio `lib/l10n`, template `app_es.arb`).
- `pubspec.yaml` → `flutter: generate: true`.
- Los textos viven en `lib/l10n/app_es.arb`.

Regenerar las clases tras editar el ARB:

```bash
flutter gen-l10n
```

## Modelo 3D y viewer

El viewer 3D vive en el paquete `cuackdra_viewer/`, que comparten el storefront y el panel de administración. `lib/presentation/pdp/section/viewer_3d_section.dart` es solo un wrapper que aporta el tema y los textos.

- **De dónde sale el modelo**: un `SceneLoader`. `AssetSceneLoader` para el asset del bundle (modo mock), `CachedUrlSceneLoader` para el `.fsceneb` que sirve la API en `/models/**`.
- **Caché**: `SceneByteCache` (en el mismo paquete) retiene los bytes con LRU y un tope por defecto de 32 MB. Cachea bytes, no el `Node`: un `Node` ya tiene padre y compartirlo entre dos escenas deja a la segunda colgando de la primera.
- **En el modo mock** todos los patos comparten `assets/models/flutter_duck.glb`, definido como `kMockModel` en `lib/data/mock_data.dart`. En producción cada pato tiene el suyo o ninguno, y sin modelo la PDP no ofrece 3D.
- **Cómo se sube un modelo**: en el admin, sección *Modelo 3D* del formulario de producto. Convierte el `.glb` en el navegador, previsualiza, y `Subir modelo` lo envía a `staff.uploadProductModel`. Tope: 4 MB ya convertido. Detalle en `SERVERSIDE.md` §18.
- El hook `hook/build.dart` (pipeline de `flutter_scene`) sigue convertir `.glb` → `.fsceneb` al compilar, generando la salida en `flutter_scene_generated/` (no editar).
- Los controles del viewer: rotación automática, girar manualmente manteniendo pulsado, y reset de vista.

## Demo: flujo de compra simulado (checkout)

El checkout (2 pasos) crea un pedido real end-to-end y muestra una pantalla de
confirmación dependiendo del método de pago.

**En modo mock** (`MOCK=true`, el valor por defecto) todo corre en memoria:

1. `flutter run --enable-flutter-gpu` y abre el simulador/emulador.
2. Entra en **Perfil → Iniciar sesión como demo** (guest «al vuelo»).
3. Añade productos al carrito desde novedades o detalle de producto (icono lazo/bag).
4. **Carrito → Tramitar Pedido**: completa dirección de entrega (ej. recibidor y CP 5 dígitos), facturación (opcional, desmarca el toggle), método de pago y pagas.
   - **Tarjeta / Pasarela**: cualquier número de 16 dígitos, caducidad `MM/AA`, CVV y titular (pago simulado).
   - **Transferencia IBAN**: el pedido queda «reservado» y la confirmación muestra el IBAN + concepto obligatorio con el nombre del receptor.
5. Confirmación: **Ver mis pedidos** para consultar el pedido (etiqueta `CQ-<id>`).

> Las imágenes de los productos se cargan por red; conecta el dispositivo al
> internet o usa el proxy de tu `launch.json`.

**En modo servidor** (`MOCK=false`), `order.create` persiste dirección de
entrega, facturación y método de pago en los campos nuevos de `Order` (etiqueta
`ORD-<id>`):

```bash
cd cuackdra_server
serverpod run --apply-migrations   # aplica la migración 20260916123634237
```

> La migración **dropea y recrea la tabla `order`** (CASCADE con `order_item`) para
> añadir los campos de checkout. Es destructiva sobre datos demo; se aceptó a
> propósito (arranca ya sobre una BD vacía, por lo que es inocua).

**Repoblación de datos dev** (tras resetear la BD): con el servidor en marcha,
```
dart run tool/smoke_remote.dart   # ← task "dev: seed": llama a admin.seed()
```
Siembra catálogo (17-18 productos publicados + features/specs/tips/reseñas),
3 cuackticias y el cuenta demo **`duck@maspato.es` / `CuackDemo!2026`**
(la misma `DemoAccount` que la app usa en modo real para "Invitado"). Es
idempotente: re-ejecutable sin duplicar filas.

Credenciales de demo por modo:
- **Mock** (`MOCK=true`): `socio@cuackdra.test` / `cuackdra123`, OTP `12345678`.
- **Servidor real** (`MOCK=false`): cuenta sembrada `duck@maspato.es` /
  `CuackDemo!2026`; el código OTP de registro se imprime en el log del
  servidor (`/tmp/cuackdra_server.log`).

## Documentación útil

- [flutter_scene en pub.dev](https://pub.dev/packages/flutter_scene)
- [Documentación oficial de Scene](https://fscene.dev)
- [Referencia de diseño "Cuackdra"](cuackdra/README.md)