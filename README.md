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

`assets/` incluye el modelo 3D (`flutter_duck.glb`) y la carpeta `cuackdra/` con referencias de UI/UX.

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

El viewer 3D vive en `lib/presentation/pdp/section/viewer_3d_section.dart` y carga el modelo desde `assets/models/flutter_duck.glb` mediante `loadScene(...)`.

- El hook `hook/build.dart` (pipeline de `flutter_scene`) convierte `.glb` **→ `.fsceneb`** al compilar, generando la salida en `flutter_scene_generated/` (no editar).
- Los controles del viewer: rotación automática, girar manualmente manteniendo pulsado, y reset de vista.
- Para usar otro modelo, sustituye el `.glb` en `assets/models/` y actualiza la ruta en `viewer_3d_section.dart`.

## Documentación útil

- [flutter_scene en pub.dev](https://pub.dev/packages/flutter_scene)
- [Documentación oficial de Scene](https://fscene.dev)
- [Referencia de diseño "Cuackdra"](cuackdra/README.md)