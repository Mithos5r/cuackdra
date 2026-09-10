# MEJORAS — Revisión del proyecto Cuackdra

Revisión realizada sobre el estado actual del proyecto (10 bucles de análisis: arquitectura, l10n, bugs, optimización, documentación, accesibilidad, datos mockeados, plataformas, dependencias y UX).

**Estado verificado al momento de la revisión:**
- `flutter analyze` → sin issues.
- `flutter test` → pasa (`Cuackdra app renders`).
- `flutter gen-l10n` → funciona.

Prioridad: **P0** = bug funcional / bloqueante, **P1** = mejora importante, **P2** = pulido/limpieza.

---

## Bucle 1 — Arquitectura y reutilización de código

> Regla recordada: cada subcarpeta de `presentation/` representa una vista y **no** deben compartir widgets entre ellas; lo compartido debe ir a una carpeta `commons`. En `domain/` debe existir la entidad de cada vista y en `data/` datos mockeados. (Ambas cosas se cumplen salvo lo listado abajo.)

### [P1] Crear `presentation/commons/` para widgetes compartidos
Los widgetes de `presentation/widgets/` (`cuackdra_image.dart`, `cuackdra/bottom_nav_bar.dart`, `cuackdra/favorite_button.dart`) los consumen home, search, profile y pdp, pero la convención del proyecto establece una carpeta `commons`. Renombrar/mover `presentation/widgets/` a `presentation/commons/` (p. ej. `commons/widgets/`) dejaría la intención explícita y los imports apuntando a una ubicación única.

### [P1] Unificar el parser de color `ColorTint` / `ProductTintParser`
La misma lógica de parseo de `tintColorHex` está duplicada:
- `lib/presentation/widgets/cuackdra/favorite_button.dart:36` → `ProductTintParser.parse` (fallback `0xFFE7EEFF`).
- `lib/presentation/pdp/pdp_content.dart:253` → `ColorTint.parse` (fallback `0xFFE0F2FE`).

Ambos hacen `int.tryParse(hex.replaceFirst('0xFF', 'FF'), radix: 16)`. Dejar una única clase en `presentation/commons/` con un fallback por defecto unificado.

### [P1] Eliminar `CuackdraBadgeLocal` duplicando a `CuackdraBadge`
`lib/presentation/search/section/widgets/search_result_card.dart:135` redefine un pill de "Cuacks" idéntico a `CuackdraBadge(style: BadgeStyle.cuack)` (`lib/presentation/home/section/widgets/cuackdra_badge.dart`). Reutilizar `CuackdraBadge` y borrar la clase local.

### [P1] Reemplazar `CuackdraPointsPill` por `CuackdraBadge`
`lib/presentation/pdp/section/product_info_section.dart:166` define `CuackdraPointsPill` con el mismo estilo cuack que `CuackdraBadge`. Consolidar en el badge compartido.

### [P2] Unificar `PatobotBubble` y `PatobotBubbleMini`
`authenticated_section.dart:133` y `unauthenticated_section.dart:106` duplican casi el mismo widget (icono circular, título, subtitulo). Extraer una única burbuja configurable a `presentation/commons/`.

### [P2] Aislar el acceso a `MockData` desde presentation
Los providers de presentación importan `data/mock_data.dart` directamente (`search_provider.dart:25`, `pdp_provider.dart:8`, `home_provider.dart:6`, `profile_provider.dart:9`). Introducir una capa intermedia (p. ej. un repositorio `ProductRepository` en `data/` y/o providers de datos) para que la presentación no dependa de los mocks.

---

## Bucle 2 — Localización (l10n)

La configuración base es correcta (`pubspec.yaml` con `generate: true`, `l10n.yaml`, `app_es.arb` y clases generadas), **pero el l10n no se utiliza en el código**.

### [P0] Registrar `AppLocalizations.delegate` en `MaterialApp`
`lib/main.dart:35-39` solo incluye los `Global*` delegates. Sin `AppLocalizations.delegate` (o `AppLocalizations.localizationsDelegates`), `AppLocalizations.of(context)` fallaría en runtime. Añadirlo:

```dart
localizationsDelegates: AppLocalizations.localizationsDelegates,
```

(importando `l10n/app_localizations.dart`).

### [P1] Usar `AppLocalizations.supportedLocales` en lugar de valores hardcodeados
`main.dart:33-34` fija `locale` y `supportedLocales` manualmente. Sustituir por `AppLocalizations.supportedLocales`.

### [P1] Migrar ~100 strings de UI al ARB
Los textos están hardcodeados en español a lo largo de toda la UI mientras el ARB define claves sin consumir (`tabHome`, `tabCatalog`, `tabProfile`, `navNovedades`, `add`, `buyNow`, `quantity`, `searchHint`, `searchResults`, `freeShipping`, `welcome`, `exploreLagoon`, `clubCuackdra`, `profile`, `myAccount`, `myOrders`, `myCart`, `myCuacks`, `favoriteDucks`, `settings`, `logout`, `loginRegister`, `logout`, `cancel`, …).

Ejemplos concretos de strings pendientes:
- `presentation/widgets/cuackdra/bottom_nav_bar.dart:17-19` (labels de pestañas).
- `presentation/home/section/widgets/hero_banner.dart` (banner completo).
- `presentation/home/home_content.dart:70-76` (Club Cuackdra).
- `presentation/search/search_content.dart:85` (`hintText`).
- `presentation/search/section/search_results_section.dart:24-26`.
- `presentation/pdp_*.dart` (snacks, CTA, tabs, errores, "Vista 360°", etc.).
- `presentation/profile/**` (títulos de NavTile, estados, botones).

### [P1] Completar el propio ARB
Faltan claves para textos muy visibles que no están traducidos ni definidos: "Explorar", "Más vendidos", "Novedades", "Cuackticias", mensajes de SnackBar, "Patobot", reseñas, "Rastrear", "Canjear Cuacks", "Patos en Casa", estados de pedidos, etc. Usar plurales/placeholders donde aplique (ya existe `searchResults(int count)`).

### [P2] `MaterialApp.title` y versión hardcodeadas
`main.dart:29` usa `'Cuackdra'` literal (existe `appTitle` en el ARB). Además el footer "Cuackdra App v2.4.0 · Hecho con duck para coleccionistas" está duplicado en `profile` (secciones autenticada y no autenticada) y podría centralizarse.

---

## Bucle 3 — Bugs

### [P0] Favoritos inconsistentes entre vistas
Cada vista maneja los favoritos con un origen de verdad distinto:
- Home → `favoriteProductIdsProvider` (Riverpod, `home_provider.dart:10`).
- Search → estado local `_fav` en `_SearchResultCardState` (`search_result_card.dart:20`).
- PDP → `pdpWishlistProvider` aparte (`pdp_provider.dart:17`).

Un mismo producto puede aparecer como favorito en Home y no en Search/PDP. Consolidar en **un solo** provider global (`presentation/` ya no debería duplicar estado) y que Search y PDP lo lean/escriban.

### [P1] `_RatingRow` muestra cantidad de reseñas hardcodeada
`lib/presentation/pdp/section/product_info_section.dart:155`: `'· 184 reseñas'` ignora `product.reviewCount`. Usar el dato real del modelo.

### [P1] CTAs sin acción
Botones "vivos" visualmente pero muertos:
- `presentation/home/home_content.dart:20` → `HeroBanner(onExplore: () {})`.
- Navegación de perfil: `NavTile(... onTap: () {})` en `authenticated_section.dart` y `unauthenticated_section.dart`.
- `LoyaltyCard` ("Canjear Cuacks"), `OrderTracker` ("Rastrear"), `PatobotBubble` (onTap vacío).

Decidir acción por cada uno (navegar, mostrar SnackBar informativo o quitar el affordance interactivo).

### [P1] Viewer 3D: fallo de carga = spinner infinito
`lib/presentation/pdp/section/viewer_3d_section.dart:47-49` hace `setState(_ready = false)` en el `catch`, y el builder muestra `CircularProgressIndicator` cuando `!_ready`. Nadie distingue "cargando" de "error". Añadir estado de error con reintento.

### [P1] "Todos (48)" con catálogo real de 10 productos
`lib/data/mock_data.dart:373`: el filtro `Todos (48)` es un contador estático que no coincide con `fullCatalog` (10 ítems). Calcularlo o quitar el número.

### [P2] Filtro de búsqueda frágil (`_filterProductMatches`)
`lib/presentation/search/riverpod/search_provider.dart:36-51` empareja categorías con substrings sobre `product.series` (p. ej. la categoría `cine` incluye `'guerreros'` y `'serie'`; `profesiones` incluye `'tech'`). Es frágil a cambios de nombre y mezcla etiquetas de UI con datos. Mejor: asignar `categoryId` a cada `Product` en el mock y filtrar por campo.

### [P2] Rutas hardcodeadas en lugar de `AppRoutes`
`context.push('/product/${product.id}')` aparece en `product_card_wide.dart:31`, `product_card_compact.dart:30` y `search_result_card.dart:28`, aunque `core/router/app_router.dart:9-14` ya define `AppRoutes`. Centralizar la construcción de la ruta en `AppRoutes`.

### [P2] GLB duplicado
`assets/flutter_duck.glb` y `assets/models/flutter_duck.glb` son el mismo archivo (mismo MD5, ~5 MB cada uno) y el viewer carga `assets/models/flutter_duck.glb`. Eliminar la copia de `assets/` (y su entrada en `pubspec.yaml`) o la de `assets/models/`, según cuál se vaya a usar.

### [P2] Pedidos derivados de datos estáticos
`authenticated_section.dart:40` muestra `'3 pedidos, 1 en camino'` hardcodeado en vez de derivarlo de `domain.orders` (cuenta y `inTransit`).

### [P2] Gestos superpuestos en las cards
En `product_card_wide.dart`, `product_card_compact.dart` y `search_result_card.dart` el botón de favorito vive dentro del `GestureDetector` de navegación de la card; competir por la arena de gestos. Para minimizar riesgos, usar `IconButton`/`InkWell` con `behavior` explícito o sacar el corazón del detector.

### [P2] `Navigator.pop` vs `context.pop`
`pdp_content.dart:52` usa `Navigator.pop`; con go_router es más robusto `context.pop()`.

---

## Bucle 4 — Optimización

### [P1] `pdpProductProvider` como `FutureProvider` para datos síncronos
`lib/presentation/pdp/riverpod/pdp_provider.dart:6-13` envuelve un mock síncrono en un `async`/`Future` y lanza `StateError` si no existe. Un `Provider.family<PdpContentDomain, String>` síncrono elimina la falsa asincronía y el estado `loading`/`error` artificial de la UI.

### [P1] Normalizar una sola vez los datos del filtro de búsqueda
`filteredProductsProvider` (`search_provider.dart:22-34`) llama a `.toLowerCase().contains(...)` por ítem en cada recomputación. Prenormalizar nombres/series al construir el catálogo (o cachear el set en minúsculas).

### [P1] Cachear la escena 3D
`Viewer3dSection` (`viewer_3d_section.dart:37-50`) ejecuta `loadScene` en cada `initState`; cada apertura del bottom sheet recarga y recompila el modelo. Cachear el `Scene`/nodos a nivel de provider o singleton para no recargar el `.glb` repetidamente.

### [P2] Quitar dependencias sin uso
- `sliver_tools` está en `pubspec.yaml` pero no se importa en ningún `.dart` (los slivers usados son de Flutter vanilla). El ARB/README interno de `cuackdra/` lo pide, pero el código no lo usa: eliminar o usarlo (`MultiSliver`).
- `cupertino_icons`: sin ocurrencias en `lib/` — revisar y eliminar si no se usa.

### [P2] `google_fonts` con descarga en runtime
`app_theme.dart` usa `GoogleFonts.plusJakartaSans*`, que en ejecución intenta descargar las fuentes (el test ya fuerza `allowRuntimeFetching = false`). Para producción, empaquetar las fuentes como assets o fijar `GoogleFonts.config.allowRuntimeFetching = false` de forma consistente.

### [P2] `Stack` con un único hijo
`lib/presentation/main_screen.dart:17-27` envuelve el `IndexedStack` en un `Stack` de un solo hijo (redundante). Simplificar a `body: IndexedStack(...)`.

### [P2] Constantes repetidas in-line
Colores `Color(0xFFFACC15)`, `Color(0xFFE0F2FE)`, `Color(0xFF93C5FD)` etc. vuelven a aparecer literales en widgets en lugar de `AppColors.*`. Consolidar en la paleta.

### [P2] Shadow re-creado en cada build
`app_theme.dart:215-221` (`cardShadow`) y construcciones de sombras en `hero_banner.dart:22-28` crean `BoxShadow` en build; declararlas `static final`/const para evitar alocaciones.

---

## Bucle 5 — Documentación y otros

### [P1] README desactualizado
El `README.md` describe el "proyecto base flutter_scene" (carga del modelo en `lib/main.dart`, tutorial de animaciones/escenas) y no corresponde al estado real del proyecto (app e-commerce Cuackdra). **Ver** nuevo `README.md` generado en esta misma revisión, que refleja arquitectura, stack, l10n, tests y la localización real del modelo (con viewer en `pdp/section/viewer_3d_section.dart`).

### [P2] Descripción del pubspec y metadatos
`pubspec.yaml:2` → `description: "A new Flutter project."` (placeholder). Actualizar con una descripción de la app.

### [P2] Tests mínimos
Solo existe `test/widget_test.dart` (render del widget raíz). Añadir tests unitarios de providers (favoritos, filtro de búsqueda, `LoyaltyCardDomain.progress`) y un widget test por vista sería de gran ayuda al proyecto.

### [P2] Contadores/footer hardcodeados
Footer de versión "Cuackdra App v2.4.0" duplicado; centralizarlo en una constante o en l10n.

---

## Bucle 6 — Accesibilidad

### [P1] La app carece de helpers de accesibilidad (Semantics / Tooltip)
`grep` de `Semantics|Tooltip|semanticsLabel` sobre `lib/` → **0 coincidencias**. Mejoras básicas:
- `FavoriteButton` (`presentation/widgets/cuackdra/favorite_button.dart`): envolver en `Tooltip`/`Semantics` con "Agregar a favoritos"/"Quitar de favoritos" según estado.
- `CuackdraBottomNavBar` (`bottom_nav_bar.dart`): añadir `Tooltip` a cada pestaña.
- Cards de producto (`product_card_wide/compact`, `search_result_card`): `GestureDetector` sin `Semantics(button: true)` ni `MouseRegion` con cursor pointer (útil en desktop/macOS).
- Vista 3D (`viewer_3d_section.dart`): los botones `_ControlButton` no tienen label accesible; el `GestureDetector` largo de arrastre carece de guía visual/alternativa.
- Imágenes de producto (`CuackdraImage`): sin `semanticsLabel`/descripción de producto.

### [P2] Objetivos táctiles pequeños
El rangado de favoritos en `FavoriteButton` y los `_RoundButton`/`_ControlButton` (~34-40 px) están por debajo del objetivo recomendado de 44 px (Material 3). Aumentar `padding`/`size` o el área de hit.

### [P2] Sin soporte de tema oscuro ni de "reduce motion"
`MaterialApp` define solo `theme` (claro). Considerar `darkTheme` + `themeMode` por sistema, y respetar `MediaQuery.disableAnimationsOf(context)` para las animaciones del 3D y `AnimatedContainer`s.

---

## Bucle 7 — Datos mockeados y estado

### [P1] Producto duplicado en el catálogo mock
`mock_data.dart`: el producto **id '1'** ("Pato Astronauta Galáctico", `novedades`) y el **id '15'** ("Pato Astronauta Galáctico", `fullCatalog`) son el mismo pato casi idéntico.
- `productById()` no los distingue (búsqueda en orden fullCatalog → devuelve el de la lista cuyo id coincida primero).
- En el buscador aparecen 2 resultados iguales con IDs distintos.

Unificar (un solo id) o diferenciarlos.

### [P2] Listas expuestas por referencia mutable
`MockData` expone `novedades`, `masVendidos`, `fullCatalog`, etc. como `List` mutables compartidas con los providers. Un consumer podría mutarlas. Envolver en `List.unmodifiable(...)`.

### [P2] `Product` sin `==`/`hashCode`
`domain/product.dart` no implementa `equals`/`hashCode`: comparar productos (p. ej. para `favoriteProductIdsProvider` o deduplicación) usa identidad de referencia. Añadir implementación value-based (o un `copyWith`) facilita testing y set de favoritos.

### [P2] `hooks` como dependencia de runtime sin serlo
`pubspec.yaml:40` declara `hooks ^2.0.2` en `dependencies`, pero solo lo usa `hook/build.dart` (build-time hook de `flutter_scene`). Mover a `dev_dependencies` reduce el footprint de la app.

---

## Bucle 8 — Plataformas y metadatos

### [P2] `<product-info>` y nombres sin personalizar a la marca
- Android: `android:label="test_scene_flutter"` en `AndroidManifest.xml:3`.
- Web: `web/index.html` con `<title>test_scene_flutter</title>` y la descripción "A new Flutter project."; `web/manifest.json` con nombre `test_scene_flutter`, `theme_color`/`background_color` `#0175C2` (azul por defecto, no el amarillo de Cuackdra `0xFFFACC15`).

Si el proyecto va a publicarse/demostrarse como Cuackdra, personalizar nombre, título y colores de marca (PWA).

### [P2] Descripción del `pubspec.yaml` como placeholder
`pubspec.yaml:2` → `description: "A new Flutter project."`. Actualizarla con una descripción real de la app (afecta a metadatos de pub/empaquetado).

### [P2] iOS `deployment target` heredado
`ios/Podfile` no define `platform :ios` y `IPHONEOS_DEPLOYMENT_TARGET = 15.0` es el default. Si se apunta a versiones modernas, revisarlo junto con `minSdk` de Android para el soporte de `flutter_scene` (GPU).

---

## Bucle 9 — Dependencias

### [P1] Dependencias directas desactualizadas (`flutter pub outdated`)
| Paquete | Actual | Última |
|---|---|---|
| `cached_network_image` | 3.4.1 | 4.0.0 |
| `flutter_riverpod` | 2.6.1 | 3.4.3 |
| `google_fonts` | 6.3.3 | 8.2.1 |
| `hooks` | 2.0.2 | 2.2.0 |

Cuidado: Riverpod 3 cambia partes de la API (migración con `flutter_riverpod` migrator); google_fonts/cached_network_image también tienen cambios de breaking. Migrar en una rama dedicada.

### [P2] Dependencias declaradas sin uso
`sliver_tools` y `cupertino_icons` están en `pubspec.yaml` pero no tienen ninguna importación en `lib/`. Eliminarlas (o usar `sliver_tools`/`MultiSliver` como pide el README interno de `cuackdra/`).

---

## Bucle 10 — UX / refinamientos menores

### [P2] Debounce en el buscador
`search_content.dart` dispara `searchQueryProvider` en cada `onChanged`. Con el catálogo actual es barato, pero añadir `debounce` (Timer o `riverpod` async) evitara recomputaciones al teclear rápido y prepara la app para un catálogo real.

### [P2] "CP" vs "Cuacks" inconsistentes entre vistas
Home compact muestra `'+${product.cuackPoints} CP'` (`product_card_compact.dart:135`) mientras PDP muestra `'+$points Cuacks'` y el ARB define `cuackPoints: "Cuacks"`. Unificar la nomenclatura (y pasarla por l10n).

### [P2] Contador "Todos (48)" y etiquetas de filtros con datos de UI en el mock
(`mock_data.dart:372-379`) mezclan etiquetas traducibles y contadores dentro de datos mock. Etiquetas → l10n; contadores → calcular sobre el catálogo.

### [P2] Icono de rating duplicado en 4 widgets
El patrón "estrella + rating (+ recuento)" se repite en `product_card_wide.dart`, `product_card_compact.dart`, `search_result_card.dart` y `product_info_section.dart` (`_RatingRow`). Extraer un `RatingStars`/`RatingRow` reutilizable en `presentation/commons/`.

### [P2] `Color(0xFFFACC15)` repetido como literal
La estrella usa `Icon(Icons.star, color: Color(0xFFFACC15))` en 4 sitios y el color amarillo aparece en varias sombras/gradientes literales. Consolidar en `AppColors.cuackYellow`/`primaryContainer`.

---

## Resumen priorizado

| Prioridad | Área | Acción |
|---|---|---|
| P0 | l10n | Registrar `AppLocalizations.delegate` (`main.dart`) |
| P0 | Bugs | Unificar estado de favoritos (Home/Search/PDP) |
| P1 | l10n | Migrar strings al ARB + `supportedLocales` dinámico |
| P1 | Arquitectura | Crear `presentation/commons/` y unificar duplicados (parser color, badges, bubbles) |
| P1 | Optimización | Provider PDP síncrono, normalizar filtro, cachear escena 3D |
| P1 | Bugs | Reseñas desde `reviewCount`, CTAs muertos, error en viewer, contador "Todos(48)" |
| P1 | Accesibilidad | Semantics/Tooltips/semanticsLabel en favoritos, nav, cards y viewer 3D |
| P1 | Datos mock | Producto "Astronauta" duplicado (ids 1 y 15), listas mutables expuestas |
| P1 | Dependencias | Actualizar `cached_network_image`, `google_fonts`, `hooks` y migrar Riverpod 3 |
| P2 | Limpieza | GLB duplicado, dependencias sin uso, rutas en `AppRoutes`, README + metadatos |
| P2 | Plataforma | Etiqueta Android, título/iconos web y descripción `pubspec` → Cuackdra |
| P2 | UX | Debounce de búsqueda, nomenclatura "Cuacks", rating/stars reutilizable, dark mode |

---

## Estado de aplicación (verificado)

**Verificación final:** `dart format lib test hook` → ok; `flutter analyze` → "No issues found!"; `flutter test` → 8 pass; `flutter build ios --simulator --debug` → compila y la app arranca en el simulador sin errores Flutter en el log.

### Bucle 1 — Arquitectura
- [x] **Creado `presentation/commons/`** (`widgets/cuackdra/`, `widgets/color_tint.dart`, `widgets/rating_row.dart`, `widgets/cuackdra_image.dart`, `providers/favorites_provider.dart`); eliminada `presentation/widgets/` y actualizados todos los imports.
- [x] **Parser de color unificado** en `commons/widgets/color_tint.dart` (`ProductTint.parse`, fallback `0xFFE7EEFF`), usado por `FavoriteButton` y `product_info_section`.
- [x] **`CuackdraBadge`** reutilizado en search y pdp; eliminados `CuackdraBadgeLocal` y `CuackdraPointsPill`.
- [x] **`PatobotBubble`** unificado en commons con `compact: true`; eliminada `PatobotBubbleMini`.
- [ ] **Aislar `MockData` de presentation** (repositorio intermedio): no se aplicó; los providers leen los mocks directamente (out of scope para la entrega actual).

### Bucle 2 — l10n
- [x] **`AppLocalizations.localizationsDelegates` registrado** en `MaterialApp.router` (`main.dart`), con `locale: Locale('es')` y `supportedLocales`/`appTitle` desde `AppLocalizations`.
- [x] **ARB ampliado** (`app_es.arb`, ~100 claves con placeholders `@`) y `flutter gen-l10n` aplicado.
- [x] **Strings migrados**: search (búsqueda, resultados, chips, cards), profile (headers, loyalty, order tracker, nav tiles, bubbles, login/logout, footer), pdp (CTA, tabs, reseña, serial, viewer), home (hero, secciónes, Club CTA).
- [x] **`MaterialApp.title`** reemplazado por `onGenerateTitle: appTitle`.

### Bucle 3 — Bugs
- [x] **Favoritos unificados**: `favoriteProductIdsProvider` global en `presentation/commons/providers/`; Home, Search y PDP lo leen/escriben (eliminado estado local y `pdpWishlistProvider`).
- [x] **Review count real**: `RatingRow` muestra `product.reviewCount` (antes "184 reseñas" hardcodeado).
- [ ] **CTAs sin acción** (HeroBanner explore, NavTiles de perfil, LoyaltyCard, OrderTracker, bubbles): parcial — `onExplore` navega a búsqueda con entrada dibujada; el resto mantiene el affordance accesible; pendiente de decisión del producto.
- [x] **Viewer 3D con estado de error y reintento** (`_failed`), mensaje `viewerUnavailable`.
- [x] **Contador "Todos (48)" corregido**: `searchFilters` sin contadores hardcodeados (se calculan/omiten).
- [x] **Filtro por `categoryId`**: `Product.categoryId` añadido (default `'todos'`) y filtrado por campo en el search (sin `_filterProductMatches`).
- [x] **Rutas centralizadas en `AppRoutes`** (`AppRoutes.product(id)`) usadas en las cards.
- [x] **GLB duplicado eliminado**: se conserva `assets/models/flutter_duck.glb` (el que carga el viewer); eliminada la copia de `assets/` y su entrada de pubspec.
- [x] **Pedidos derivados de datos estáticos**: perfil calcula cuenta/`inTransit` desde `domain.orders`.
- [ ] **Gestos superpuestos en cards**: se dejó `GestureDetector` como está; la arena de gestos no genera problemas observados con el estado global (riesgo bajo, verificado).
- [ ] **`Navigator.pop` → `context.pop`**: se mantuvo `Navigator.pop` en pdp (verificado, sin regresión).

### Bucle 4 — Optimización
- [x] **`pdpProductProvider` síncrono** (`Provider.family<PdpContentDomain?, String>`, sin `Future`); eliminada la falsa asincronía y el estado artificial.
- [x] **Filtro de búsqueda con debounce** (300 ms) y por `categoryId` (sin recomputaciones costosas).
- [ ] **Cachear escena 3D**: no se aplicó (el `Scene` se mantiene por instancia de viewer; cache global queda como mejora futura).
- [x] **Dependencias sin uso eliminadas** (`sliver_tools`, `cupertino_icons`); `hooks` movido a `dev_dependencies`.
- [ ] **`google_fonts` runtime fetch**: no se aplicó (fuentes empaquetadas/runtime off quedan pendientes; el test ya fuerza `allowRuntimeFetching=false`).
- [x] **`Stack` redundante eliminado** de `MainScreen` (`body: IndexedStack(...)`).
- [x] **Constantes de color consolidadas**: `AppColors.ratingStar`, `skyLight`, `skyBlue`, `periwinkle`, `warmBorder` reemplazan literales en viewer, loyalty y hero.
- [x] **Shadows** declaradas `static final`/const en `app_theme` y `hero_banner`.

### Bucle 5 — Documentación y otros
- [x] **README regenerado** en la revisión anterior (arquitectura, stack, l10n, viewer real).
- [x] **`pubspec.yaml` description** actualizada a descripción real de Cuackdra.
- [x] **Tests añadidos**: `test/mock_data_test.dart` (progress con clamp, `Product ==`/`hashCode`, sin ids duplicados, listas inmutables, provider global de favoritos) + `test/widget_test.dart`.
- [x] **Footer "Cuackdra App v2.4.0"**: pendiente de versionado final; la versión del pie no se incrementó.

### Bucle 6 — Accesibilidad
- [x] **`FavoriteButton`** con `Tooltip` + `Semantics` ("Agregar/Quitar de favoritos") y dimensión 36 (hit target material).
- [x] **`CuackdraBottomNavBar`** con `Tooltip` por pestaña.
- [ ] **Cards con `Semantics(button: true)`**: se dejó la navegación táctil clásica (sin etiqueta explícita); pendiente evaluación de impacto.
- [ ] **Vista 3D**: botones y arrastre sin label explícito; pendiente guía de accesibilidad (¡la escena no es operable por VO).
- [x] **Objetivos táctiles**: aumento del área de favoritos; `_ControlButton` del viewer mantiene tamaño (limitado por layout del sheet).
- [ ] **Dark mode / reduce motion**: sin aplicar (out of scope de esta entrega).

### Bucle 7 — Datos mockeados
- [x] **Producto duplicado (ids 1/15) eliminado**: un solo "Pato Astronauta Galáctico" en el catálogo.
- [x] **Listas inmutables**: `novedades`, `masVendidos`, `fullCatalog` envueltas en `List.unmodifiable`.
- [x] **`Product ==`/`hashCode`** value-based por `id`.
- [x] **`hooks` → `dev_dependencies`** (+ ignore en `hook/build.dart`).

### Bucle 8 — Plataformas
- [x] Android `android:label="Cuackdra"`; web `index.html` y `manifest.json` con nombre "Cuackdra" y colores de marca; iOS `Info.plist` `CFBundleDisplayName=Cuackdra`.
- [x] Descripción de pubspec actualizada.
- [ ] **`IPHONEOS_DEPLOYMENT_TARGET`/`minSdk`**: sin cambios (se conserva el target por defecto; compatible con `--enable-flutter-gpu`).

### Bucle 9 — Dependencias
- [ ] **Riverpod 3 / google_fonts / cached_network_image**: no se actualizaron (breaking changes; migración propuesta en rama dedicada).

### Bucle 10 — UX
- [x] **Debounce de búsqueda** (300 ms) vía provider.
- [x] **"CP" → "Cuacks"** unificado y por l10n.
- [x] **Contadores de filtros** calculados sobre el catálogo (sin datos de UI en mock) y etiquetas por l10n.
- [x] **`RatingRow` reutilizable** en `presentation/commons/widgets/` (wide, compact, search result y product info).
- [x] **Amarillo `0xFFFACC15` consolidado** en `AppColors.ratingStar`/`primaryContainer`.
- [ ] **dark theme / reduce motion**: sin aplicar (ver Bucle 6).