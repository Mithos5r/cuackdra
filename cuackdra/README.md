Actúa como un desarrollador senior en Flutter. Genera el código para la aplicación e-commerce "Cuackdra" (tienda de patitos de goma) aplicando Clean Architecture (Domain, Data, Presentation) y Material 3 con colores pastel.

### 1. Dependencias y Archivo pubspec.yaml
Debes configurar las siguientes versiones específicas en pubspec.yaml:
- go_router: ^18.0.1
- flutter_scene: ^0.23.0
- sliver_tools: ^0.2.12
- flutter_riverpod: ^2.5.1
- Configuración de l10n (flutter_localizations) activando `generate: true`.
- Registrar en assets el archivo para modelos 3D (ej. assets/models/duck.3dsvg).

### 2. Estructura de Carpetas Mandatoria
Organiza la arquitectura respetando exactamente esta estructura:

lib/
├── core/
│   ├── router/ (app_router.dart)
│   └── theme/ (app_theme.dart con tonos pastel)
├── data/
│   └── mock_data.dart (implementación de mocks y repositorios)
├── domain/ (Una clase por vista para pintar datos)
│   ├── home_domain.dart
│   ├── search_domain.dart
│   ├── profile_domain.dart
│   └── pdp_domain.dart
├── presentation/
│   ├── main_screen.dart (Contenedor con BottomNavigationBar de 3 pestañas: Inicio, Buscador, Perfil)
│   ├── home/
│   │   ├── riverpod/ (home_provider.dart)
│   │   ├── section/
│   │   │   ├── widgets/ (widgets reutilizables de menor nivel)
│   │   │   ├── novedades_section.dart
│   │   │   ├── mas_vendidos_section.dart
│   │   │   └── cuackticias_section.dart
│   │   └── home_content.dart (Punto de entrada llamado desde main_screen)
│   ├── search/
│   │   ├── riverpod/ (search_provider.dart)
│   │   ├── section/ (search_results_section.dart)
│   │   └── search_content.dart
│   ├── profile/
│   │   ├── riverpod/ (profile_provider.dart)
│   │   ├── section/
│   │   │   ├── unauthenticated_section.dart
│   │   │   └── authenticated_section.dart
│   │   └── profile_content.dart
│   └── pdp/
│       ├── riverpod/ (pdp_provider.dart)
│       ├── section/
│       │   ├── viewer_3d_section.dart
│       │   └── product_info_section.dart
│       └── pdp_content.dart
└── l10n/ (app_es.arb)

### 3. Reglas de Negocio y UI/UX
- **Acceso inicial:** Al abrir la app no hay pantalla de Login; entra directamente al Home con 3 pestañas inferiores (Inicio/Buscador/Perfil).
- **Home (`home_content.dart`):** Debe implementarse utilizando CustomScrollView, Slivers y el paquete `sliver_tools` (MultiSliver). Contendrá un scroll vertical estructurado en 3 carruseles horizontales: Novedades, Más vendidos y Cuackticias (noticias).
- **Buscador (`search_content.dart`):** Usa Slivers. Un `SliverToBoxAdapter` arriba con un `TextField` para buscar por texto y un `SliverList` o `SliverGrid` con tarjetas de producto (imagen única, nombre, precio, descripción corta).
- **Perfil (`profile_content.dart`):** Maneja un estado booleano de autenticación a través de Riverpod.
  - *No logueado:* Muestra opciones para Iniciar Sesión/Registrarse y el Carrito.
  - *Logueado:* Muestra opciones (ListTiles) para "Datos de perfil", "Mis Pedidos", "Cuacks" (puntos), "Carrito" y "Cerrar sesión" (cada tile navega a su vista correspondiente).
- **PDP - Detalle de Producto (`pdp_content.dart`):**
  - Al pulsar una tarjeta de producto en Home o Buscador, navega con `go_router` pasando el ID.
  - Al pulsar en la foto del pato, alterna/despliega la sección `Viewer3dSection` configurada con `flutter_scene` (^0.23.0) mediante un `SceneView`.
  - Abajo incluye la información detallada y botones de "Añadir al carrito" y "Comprar ahora" que simulen el envío a la pasarela de pago.

### 4. Entregables
Proporciona el código modular completo de los modelos de dominio, repositorios con datos mockeados en la capa de data, providers de Riverpod, el router con `go_router` y las pantallas principales de `presentation` aplicando Slivers y `sliver_tools`.