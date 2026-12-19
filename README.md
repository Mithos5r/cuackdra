# Cuackdra 🦆

Aplicación de ejemplo en Flutter para **Cuackdra**, una tienda de patitos de goma coleccionables. Incluye home con carruseles, buscador con filtros, perfil de usuario, detalle de producto (PDP) y un **viewer 3D** de los modelos usando [`flutter_scene`](https://pub.dev/packages/flutter_scene).

> Proyecto enfocado a practicar Clean Architecture con datos mockeados, renderizado 3D y localización.

# Estado del proyecto (dashboard de contexto — no re-leer los docs)

Última revisión de este dashboard: **2026-11-03**, compilado desde `PENDIENTES.md` (bitácora viva), `SERVERSIDE.md` (spec técnica viva), `DEMO_PLAN.md`/`RELEASE.md` (2026-09-18), `ARQUITECTURA.md`, `docs/Security.md`, `docs/Code_improve.md` (auditorías 2026-09-27) y los manifests reales. **Las versiones de todos los paquetes salen de los `pubspec.yaml`, no de la documentación antigua.**

## Qué es

E-commerce de patitos de goma coleccionables (prototipo de práctica, no producción). Flujo principal: **home curada → búsqueda con filtros → PDP con viewer 3D → carrito (invitado con merge al login) → checkout de 2 pasos → pedidos con transacción atómica + lealtad ("Cuacks")**, con catálogo y pedidos actualizados en vivo vía eventos del servidor. Público objetivo: coleccionistas (compra visual, se compra por serie/edición); la demo se valida con un panel de merchandising aparte. Workspace de 5 paquetes:

| Paquete | Rol |
|---|---|
| raíz (`cuackdra_ecommerce`) | Storefront Flutter (`lib/`) |
| `cuackdra_server/` | Backend Serverpod 4.0.0 (Postgres, auth, storage, web server) |
| `cuackdra_client/` | Cliente Serverpod **generado, no editar** |
| `admin/` | Consola web Flutter (solo web, para merchandising) |
| `cuackdra_viewer/` | Visor 3D compartido storefront ↔ admin (no conoce Cuackdra) |

## Estado por fases

**Backend Serverpod (SERVERSIDE.md §9):**
- ✅ Fase 0-1 (bootstrap, catálogo/home/search + seed): verificadas. Migración `20260907123859105`.
- ✅ Fase 2 (auth email/Google, perfil, favoritos): verificada, con tests de integración.
- ✅ Fase 3 (carrito, pedidos, transacción de `create`): verificada. Migración `20260909190000533`.
- ✅ Fase 4 (wiring de la app: repos `Mock`/`Remote`, providers async): verificada + smoke E2E en verde (`tool/smoke_remote.dart`).
- ✅ Fase 5 (hardening, 2026-09-10/11): JWT refresh, tope 99 unidades, pantalla reset password, CI (`ci.yml`), Dockerfile, despliegue documentado. Quedan: Google IDP login UI (fuera de v1) y email real (hoy log-only).
- ✅ Checkout end-to-end (2 pasos, mock y servidor): implementado, tests en verde. Migración `20260916123634237` (drop/recreate de `order`, asumida por BD demo vacía).
- ✅ Streaming en vivo §15, curaduría §17 (migración `20260926094503426`), imágenes §16.
- ✅ Pipeline de modelos 3D §18 (2026-09-29/30, git log `bc2c407`…`48a88e0`): converter en admin, upload, ruta pública y visor con modelo por producto.
- ⏳ **Pendiente de prueba real**: checkout con `MOCK=false` tras `serverpod run --apply-migrations`; merge de carrito, refresco post-logout y OTP con servidor real (PENDIENTES.md).

**Demo NAS + Play (DEMO_PLAN.md F1-F5):** en curso. F1/F2 (staff endpoints + consola admin) hechas y validables en local; F3 (despliegue NAS + Cloudflare Tunnel + SMTP2GO) y F4/F5 (builds Play + web) dependen del checklist operativo de `RELEASE.md` — nada de ello está confirmado en ningún doc.

**Auditorías 2026-09-27 (`docs/`):** remediación ejecutada el **2026-12-18** en fases
(WIP estabilizado → bugs críticos → UX/accesibilidad/rendimiento → toolchain → tests/CI/docs).
El estado por hallazgo está en `docs/Security.md` §0 y `docs/Code_improve.md` §0; quedan
abiertos el envío real de email, la rotación de secretos expuestos y el rate limiting/CSP del
borde (ver Deuda).

## Paquetes reales por feature (del manifest)

- **3D (PDP + admin)**: `flutter_scene` **0.23.0** — pin exacto sin `^` en `cuackdra_viewer/` y `admin/` porque ambos consumen APIs internas de `src/` (`importGlbToFscenebBytes`, `src/importer/in_memory_import.dart`); un `pub upgrade` rompe el build. Versión raíz: `^0.23.0`. Acompañado de `vector_math ^2.4.2` y `http ^1.2.0` (viewer, para el `.fsceneb` por URL).
- **Navegación**: `go_router ^18.0.1` (StatefulShellRoute).
- **Estado**: `flutter_riverpod ^2.5.1` (AsyncNotifier + invalidación por eventos).
- **Backend**: `serverpod_flutter` / `serverpod` / `serverpod_client` / `serverpod_cloud_storage` **4.0.0** (pin exacto exigido); auth = módulo `serverpod_auth_idp` + `serverpod_auth_core_*` (server/client/flutter) 4.0.0. La raíz y `admin/` dependen del client por path.
- **Login Google**: `firebase_core ^4.14.0` + `google_sign_in ^7.2.0` (raíz).
- **Imágenes de red**: `cached_network_image ^3.4.1`. **Tipografía**: `google_fonts ^6.2.1` (Plus Jakarta Sans). **Localización**: `flutter_localizations` + `gen-l10n` (solo `es`).
- **Pipeline de build del modelo demo**: `hooks ^2.0.2` (`hook/build.dart` de `flutter_scene`: `.glb` → `flutter_scene_generated/`).
- **Admin**: `file_selector ^1.0.3` (subida de archivos en web) y `web ^1.1.1` (DOM para el Web Worker del converter).
- **Sesión/carrito invitado**: `shared_preferences ^2.3.0`, `uuid ^4.5.1` (raíz; `^4.5.3` en server), `intl ^0.20.0`.
- **Branding**: `flutter_native_splash 2.4.8` + `launcher_icons 0.15.0` (pinned a propósito: muy reciente y volátil, un upgrade no debe regenerar los assets).
- **Spec original desactualizada**: `cuackdra/README.md` pide `sliver_tools` y `duck.3dsvg` — no están en el manifest, no existen.

## Infraestructura clave

- **Postgres**: dev/test contra el NAS `192.168.1.100:7190` (`config/development.yaml`); `docker-compose.yaml` solo como alternativa local (Postgres 7090, Redis 8091). Test de integración usa Postgres embebido vía socket (`.serverpod/test/pgdata`).
- **Storage**: `DatabaseCloudStorage` (fotos y modelos 3D guardados en Postgres, UUID por archivo), servidos por el **web server en 8082** con las rutas públicas `/images/**` y `/models/**`, `Cache-Control: immutable`. `maxRequestSize` = 10 MB.
- **Auth**: JWT + refresh (`CuackRefreshJwtTokensEndpoint`), token de registro **opaco** (la contraseña nunca viaja en él). Códigos de 8 dígitos solo en logs de **dev/test**; en producción no se registran. El envío real por SMTP2GO sigue pendiente y bloquea registro/reset (SEC-08).
- **Puertos**: API 8080 · Insights 8081 · web server 8082.
- **Docker + CI**: `cuackdra_server/Dockerfile` multi-etapa; `.github/workflows/ci.yml` (app + admin: analyze/test · servidor: analyze + tests con Postgres 16 efímero y secretos aleatorios). `cuackdra_server/.env.example` documenta los passwords requeridos por `docker-compose.yaml`.

## Arquitectura y reglas de trabajo vigentes

- **Clean Architecture** en el storefront: `core/` (router GoRouter, tema, config transversal p. ej. `freeShippingThresholdCents = 2500`), `data/` (repos `Mock`/`Remote` + `mock_data.dart`), `domain/` (entidades por vista), `presentation/` (una carpeta por vista con `riverpod/` y `section/`).
- **Reglas de `presentation/`** (`ARQUITECTURA.md`, verificadas por `test/architecture_test.dart` y `dart run tool/check_presentation_structure.dart`): `<vista>/<vista>_content.dart` solo la pantalla; widgets propios en `<vista>/section/widgets/`; compartidos en `presentation/commons/`; **código que consumen dos apps del workspace → paquete** (por eso `cuackdra_viewer/`, que no conoce `AppColors` ni l10n).
- **Reglas de bitácora**: los clientes generados de Serverpod no se editan; pins exactos documentados en los pubspec; el paquete compartido evita copias que se desincronizan.

## Flujo end-to-end (demo)

1. `flutter run --enable-flutter-gpu` (debug usa mocks por defecto) o `--dart-define=MOCK=false` con el servidor en marcha (`serverpod run --apply-migrations`; repoblado con `task "dev: seed"` → `dart run tool/smoke_remote.dart`, idempotente). En release/profile, `MOCK=true` aborta el arranque.
2. Perfil → "Iniciar sesión como demo" (mock: `socio@cuackdra.test` / `cuackdra123`, OTP `12345678`). En modo real las credenciales ya **no van en el bundle**: se pasan con `--dart-define=DEMO_EMAIL=... --dart-define=DEMO_PASSWORD=...` y el servidor las lee de `passwords.yaml`/`CUACK_DEMO_*` (en `test` usa un par de fixture).
3. Añadir al carrito → Tramitar pedido: envío, facturación opcional y **transferencia IBAN** con concepto obligatorio. El formulario de tarjeta se retiró: no se recogen datos de pago que luego se descartan; el servidor aún acepta `card` solo para compatibilidad con tests de integración.
4. Confirmación → "Ver mis pedidos" (etiqueta `CQ-<id>` en mock, `ORD-<id>` en servidor). Delivered → "Pedir de nuevo".
5. El panel admin (`admin/`) edita catálogo, listas curadas, cuackticias y estados de pedido; cada mutación emite un evento que la app refleja sin refresh.

## Mapa de docs (qué consultar para qué)

| Doc | Para qué |
|---|---|
| `PENDIENTES.md` | **Bitácora viva**: inventario ✅/⏳ por área y root-causes recientes |
| `SERVERSIDE.md` | Spec técnica del backend: modelos, endpoints, auth, fases, streaming (§15), imágenes (§16), curaduría (§17), modelos 3D (§18) |
| `DEMO_PLAN.md` / `RELEASE.md` | Plan técnico de la demo (F1-F5) / checklist operativo dependiente del usuario |
| `ARQUITECTURA.md` | Reglas de estructura de `presentation/` + checklist de nueva vista |
| `docs/Security.md` | Auditoría de seguridad SEC-01..23 + controles que sí funcionan |
| `docs/Code_improve.md` | Auditoría de bugs silenciosos CODE-A-xx y mejoras CODE-B-xx |
| `PITCH.md` / `COPY.md` / `VIDEO_PLAN.md` (EN) | Posicionamiento, copy y storyboard del vídeo |
| `cuackdra/README.md` | **Spec original del prototipo, desactualizada** (solo como historia) |

## Deuda / pendientes de verificación

**Seguridad abierta (`docs/Security.md` §0):** **SEC-08** entrega real de email bloqueada por SMTP2GO (registro y reset inservibles en producción), rotación/purgado de secretos ya versionados (**SEC-01/03/04**), dominios reales y CSP/HSTS/rate limiting en el borde (**SEC-13/14/16**) y build web de release con `MOCK=false` enforceado en CI. Resueltos en código: token de registro opaco, `MOCK` no-debug con guarda, seed admin autenticado, `adminNotConfigured`, categoría desconocida, `nosniff`, contadores de pedidos, `endpointRefLookup` y cabeceras de seguridad.

**Bugs silenciosos (`docs/Code_improve.md` §0):** corregidos arranque con pantalla reintentable, errores de auth clasificados, idempotencia de pedidos/favoritos, validaciones del servidor y mensajes accionables. Sigue abierto el stream de eventos sin resuscripción/backoff ni indicador "sin conexión" (`CODE-A-11`); el resto de casos pendientes están marcados en el §0 del documento.

**Verificación pendiente:** checkout real con servidor (`--apply-migrations` + compra `MOCK=false`); despliegue demo F3-F5 sin confirmar; cifras de tests divergen entre docs (app `34/34` en PENDIENTES, `51/51` en SERVERSIDE §15) — la batería actual está en `docs/Code_improve.md` §0; email sender real; canjear Cuacks (`loyalty.redeem`) y rastreo real sin proveedor; dark mode (splash oscuro ya existe, la UI no); empaquetar fuentes o fijar `allowRuntimeFetching = false`; migraciones de dependencias mayores (fase 4, en curso); el script de estructura solo recorre `lib/presentation`, no el panel.

## Features en detalle

### 1. Home de la tienda
- **Qué hace**: carruseles de Novedades, Más vendidos, Favoritos ("Amor Patónico") y Cuackticias, con contadores y badge de carrito.
- **Cómo lo hace**: `CustomScrollView` + slivers en `presentation/home/`, riverpod async (`homeContentProvider` → `home.feed`), imágenes con `cached_network_image`.
- **Lo interesante**: cada lista cae a fallback si la curaduría está vacía — borrar una lista en el admin no rompe la home (SERVERSIDE §17.3).

### 2. Búsqueda con filtros
- **Qué hace**: búsqueda por texto + categoría, paginada.
- **Cómo lo hace**: endpoint server-side `search.search` (`name | descriptionShort | descriptionFull | series`, limit/offset con `hasMore`); la lógica de filtrado local desapareció con el wiring.
- **Lo interesante**: paginación limit/offset con orden estable siempre (convención documentada en SERVERSIDE §6); mejora futura: `tsvector`/pg_trgm.

### 3. PDP: ficha de producto
- **Qué hace**: detalle con galería, badges, precio con descuento, edición (serial/total), features/specs/care tips/reseñas, "Comprar ahora" y añadir al carrito.
- **Cómo lo hace**: `catalog.getProduct` devuelve `ProductDetail` agregado (DTO sin tabla); `FutureProvider.family` por id; tinte `0xAARRGGBB` conservado del mock (`ProductTint`).
- **Lo interesante**: sin modelo 3D disponible la PDP **no ofrece** la sección 3D (ni badge ni tap): no hay placeholder que engañe (SERVERSIDE §18.1).

### 4. Visor 3D en la PDP
- **Qué hace**: rotación automática (8°/s), orbit manual por arrastre (matemática de cuaterniones, radio fijo), highlight del mesh en naranja manteniendo pulsado, play/pause y reset; estados de carga y "viewer no disponible" localizados.
- **Cómo lo hace**: paquete `cuackdra_viewer/` (`flutter_scene 0.23.0` + `vector_math`): `SceneLoader` (asset en mock, `CachedUrlSceneLoader` para el `.fsceneb` de `/models/**`), `lib/presentation/pdp/section/viewer_3d_section.dart` solo aporta tema y textos.
- **Lo interesante**: `SceneByteCache` (LRU, tope 32 MB) cachea **los bytes, no el `Node`** — un `Node` ya tiene padre y meterlo en dos escenas deja a la segunda colgando de la primera; además comparte descargas en vuelo (root-cause en PENDIENTES.md).

### 5. Pipeline de modelos 3D (admin → storefront)
- **Qué hace**: en el admin se elige un `.glb`, se convierte y previsualiza, y al subir el pato lo ve con su modelo en la app. Tope: 4 MB **ya convertido** (un `.glb` de 3 MB puede pasarse al convertir).
- **Cómo lo hace**: converter `admin/lib/src/converters/` con el mismo `flutter_scene` pinneado, sin tocar disco; la conversión corre fuera del hilo principal: **Web Worker** en web (`web/glb_worker.dart.js`, regenerable con `sh tool/build_worker.sh`) e isolate vía `compute` en VM; núcleo común `glb_convert_pure.dart`. `staff.uploadProductModel` valida magia `FSCB` v2 (no se fía de la extensión), guarda `models/<uuid>.fsceneb`, escribe `modelUrl`/`modelBytes`/`modelAutoRotate`; `PublicModelsRoute` lo sirve con `immutable` + `nosniff`.
- **Lo interesante**: el worker existe porque `compute()` en web **corre en el hilo principal** (SERVERSIDE §18.1); si el binario no carga, el orquestador cae de forma degradada a la conversión en el hilo principal (funciona, pero congela la vista). El borrado del modelo anterior ocurre **después** del swap del puntero: el peor caso es un huérfano, nunca un pato apuntando a un archivo inexistente. El pato demo (`flutter_duck.glb`, 4,83 MB → 8,59 MB convertido) queda por encima del tope: sirve de ejemplo del aviso, no de modelo subible (§18.3).

### 6. Imágenes de producto
- **Qué hace**: subida de foto principal y galería desde el admin con aviso de proporción (1200×1200 para patos, 1200×600 para cuackticias), y serving público de las imágenes.
- **Cómo lo hace**: `staff.uploadProductImage` con allowlist de extensiones, `ByteData` (base64 ×1,33), guardado en storage con UUID; URL **absoluta** del web server devuelta; `checkImageDimensions`/`measureImageBytes` solo miden los archivos recién subidos.
- **Lo interesante**: se cambió de `List<int>` a `ByteData` porque el array JSON se infla ×3,4 y el antiguo tope de 512 KB dejaba el real en ~150 KB por imagen (root-cause SERVERSIDE §16.2). El cliente de seed (`picsum.photos`) y las subidas conviven porque las URLs absolutas no se tocan (§16.3).

### 7. Cuenta: registro, login, recuperación y Google
- **Qué hace**: registro en 3 pasos (datos → código de 8 dígitos con reenvío y countdown → confirmación), login email/password, recuperación de contraseña (código + token transitorio + nueva contraseña), cambio de contraseña con revocación de otras sesiones, y "Continuar con Google" (web y nativo).
- **Cómo lo hace**: módulo `serverpod_auth_idp` (Email + Google IDP) con JWT + refresh; en la app, `_authSyncProvider` (main.dart) traduce `authStateChanges` en invalidaciones de providers; `FlutterAuthSessionManager` restaura la sesión al arrancar.
- **Lo interesante**: `IDP` no expone reenvío de código: el server re-invoca el callback `sendRegistrationVerificationCode` sobre los requests pendientes (SERVERSIDE §4.2). Rate limits heredados: 5 intentos/5 min en login, 3/hora en reset, códigos de 15 min y 3 intentos.

### 8. Carrito del servidor (con invitado y merge)
- **Qué hace**: carrito real 1:1 con el usuario; invitados compran con `anonymousId`, y al iniciar sesión el carrito se migra y nadie pierde nada. Tope 99 unidades/línea.
- **Cómo lo hace**: `CartEndpoint` (get/add/update/remove/clear, `CartView` con totales), identidad derivada de `session.authenticated` (el cliente jamás manda userId — verificado en Security §1).
- **Lo interesante**: el orden del merge es delicado: la señal de "autenticado" se emite **después** de migrar el carrito (`_flushAuthEmit`) y el UUID del invitado se renueva **antes** de `signOutDevice()`, para que el carrito del invitado no se arrastre a la siguiente cuenta (PENDIENTES.md).

### 9. Favoritos y "Amor Patónico"
- **Qué hace**: corazones sincronizados con el servidor, y una recomendación "Amor Patónico" que solo ofrece patos no marcados todavía.
- **Cómo lo hace**: `favorite` (unique por usuario+producto), `FavoriteIdsNotifier` (AsyncNotifier) que se vacía al logout; `favorites.toggle` única llamada de escritura.
- **Lo interesante**: el toggle espera a que la carga inicial termine antes de escribir (evita pisar el estado con `{}`), y la lista curada `favoritos` del admin vive en esta sección (SERVERSIDE §17.3).

### 10. Checkout de 2 pasos
- **Qué hace**: dirección de envío (con autorrelleno del último pedido), facturación opcional (toggle), método de pago y resumen; confirmación distinta por método: "Pago completado" (tarjeta simulada: 16 dígitos/MM/AA/CVV) o "Pedido reservado" con IBAN y concepto obligatorio (transferencia).
- **Cómo lo hace**: fiel al diseño `cuackdra/v4/confirmation_checkout`; `order.create` persiste envío/facturación/método en `Order`; tras pagar se invalidan carrito/pedidos/perfil y se navega a `/checkout/confirmation` con el `OrderDetailDomain`.
- **Lo interesante**: la migración que añade los campos de checkout **dropea y recrea** `order` (CASCADE con `order_item`); se aceptó a propósito porque el entorno arranca sobre BD vacía (README sección Demo). Los datos de tarjeta se validan pero **no se envían**: no hay pasarela todavía (riesgo de PCI en CODE-B-03).

### 11. Pedidos y lealtad (Cuacks)
- **Qué hace**: pedido etiquetado `ORD-<id>`, historial filtrable por estado, detalle con ETA e ítems, "Pedir de nuevo", y saldo de Cuacks con progreso hacia la recompensa.
- **Cómo lo hace**: `order.create` en **una transacción**: snapshot de precios de la BD, inserción de `order`+`order_item`, vaciado del carrito, `ordersMade++` y `cuacksClub += puntos`; los precios nunca vienen del cliente.
- **Lo interesante**: el estado `in_transit` que la app "deriva" lo decide el servidor vía functor y viaja en el DTO; `activeOrderCount` excluye entregados **y** cancelados (SEC-20 resuelto).

### 12. Tienda en vivo (streaming)
- **Qué hace**: cambios de catálogo, estado de pedidos, favoritos y curaduría que la app (y el admin) reflejan al momento, sin pull-to-refresh.
- **Cómo lo hace**: Serverpod Message Central con 3 canales (`cuack_catalog` público, `cuack_staff` admin, `cuack_user_<id>`): cada mutación publica un `StoreUpdate` tipado; en la app `storeEventsSyncProvider` invalida providers vía la función pura `storeUpdateTargets`; en el admin el `ShellScreen` escucha `watchStaff()` y recarga.
- **Lo interesante**: los nombres de canal viven en `shared/store_channels.dart` (única fuente de verdad, nunca inline) y en modo mock el stream es `Stream.empty()`. Tras un error el listener se cancela sin resuscribirse ni avisar: sigue pendiente (`CODE-A-11`).

### 13. Curaduría de la home (listas y cuackticias)
- **Qué hace**: el admin ordena qué patos salen en Novedades/Más vendidos/Favoritos (drag & drop, buscador, "Precargar con ventas" desde datos reales de pedidos) y gestiona las cuackticias (alta/edición/borrados, visibilidad, orden, borradores).
- **Cómo lo hace**: tablas `curated_shelf`/`curated_shelf_item` + `NewsArticle.published/position`; `CurationEndpoint` con `requireAdmin` y publicación de `homeContentChanged`; `HomeFeedBuilder` sirve el feed público con fallbacks.
- **Lo interesante**: el re-seed respeta el trabajo del admin vía snapshot `_CatalogOverrides` (fotos, `published`, curaduría) — la identidad de una noticia es su **fecha**, no su título, para no duplicar noticias renombradas (SERVERSIDE §8.1).

### 14. Consola de administración
- **Qué hace**: productos (crear/editar/publicar/soft-delete, foto y modelo 3D con preview), pedidos (paginación y cambio de estado), login staff.
- **Cómo lo hace**: app Flutter web (`admin/`) que consume `cuackdra_client` + endpoints staff/curation con `requireAdmin` → allowlist de emails (`adminEmails` / `CUACK_ADMIN_EMAILS`, fail-closed: sin config, nadie es admin).
- **Lo interesante**: el borrado de producto es **soft** (`published=false`): el borrado duro chocaría con las FK de `order_item` (DEMO_PLAN F1). Los ensayos de smoke (`admin/tool/admin_smoke.dart`) suben un PNG real de 2,4 MB para validar el serving end-to-end (§16.5).

### 15. Seed idempotente y cuenta demo
- **Qué hace**: repoblar catálogo (17-18 patos), 3 cuackticias, contenido PDP y la cuenta demo sin duplicar filas ni destruir el trabajo del admin; auto-seed al arrancar en dev/test solo si faltan datos (`--reseed` para forzar).
- **Cómo lo hace**: `admin.seed` + `AdminEndpoint.seed`/`seedDemoUser` (limitado a `runMode` development/test; sin auth — SEC-10 Info), `tool/smoke_remote.dart`.
- **Lo interesante**: el contenido del catálogo sí se resiembra siempre (precios, descripciones, ratings, contenido PDP), pero lo editado en el admin nunca se pierde ni los pedidos se borran en un re-seed: solo la migración destructiva documentada toca `order`. El arranque loguea que no se resiembra (SERVERSIDE §8.2).

### 16. Modo dual mock/remote
- **Qué hace**: `MOCK=true` (default) corre todo en memoria sin servidor (ideal para desarrollo offline y tests); `MOCK=false` usa el backend real. Mismo flujo de app, credenciales distintas.
- **Cómo lo hace**: repositorios `Mock`/`Remote` bajo una interfaz `AppRepository`, seleccionados por `--dart-define` en `main.dart`.
- **Lo interesante**: `MOCK` usa `kDebugMode` como valor por defecto y una build release/profile con `MOCK=true` aborta el arranque (SEC-09 resuelto en código); en CI queda por añadir un build web que lo enforcee.

### 17. Localización y branding
- **Qué hace**: solo español (`app_es.arb`) con claves de carga/error/estado (loading, retry, loginRequired…), formatos de precio centralizados, splash nativo y iconos del launcher en ambas apps con variante oscura.
- **Cómo lo hace**: `gen-l10n` (template `app_es.arb`), `google_fonts` (Plus Jakarta Sans), `flutter_native_splash 2.4.8` + `launcher_icons 0.15.0` pinned.
- **Lo interesante**: 38 claves muertas eliminadas del ARB tras una pasada de limpieza (PENDIENTES.md); el splash oscuro ya sigue al sistema pero la UI no — falta `darkTheme` (deuda documentada con el lugar exacto donde tocarla).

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

**En modo mock** (`MOCK=true`, valor por defecto solo en debug) todo corre en memoria:

1. `flutter run --enable-flutter-gpu` y abre el simulador/emulador.
2. Entra en **Perfil → Iniciar sesión como demo** (guest «al vuelo»).
3. Añade productos al carrito desde novedades o detalle de producto (icono lazo/bag).
4. **Carrito → Tramitar Pedido**: completa dirección de entrega (ej. recibidor y CP 5 dígitos), facturación (opcional, desmarca el toggle) y método de pago.
   - **Transferencia IBAN**: el pedido queda «reservado» y la confirmación muestra el IBAN + concepto obligatorio con el nombre del receptor. Es el único método que ofrece la app; no se piden datos de tarjeta que no se cobran.
   - El botón de pago usa una clave de idempotencia por intento, así que un doble toque no crea dos pedidos.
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
3 cuackticias y la cuenta demo configurada en `passwords.yaml` (`demoEmail` /
`demoPassword`) o en `CUACK_DEMO_EMAIL` / `CUACK_DEMO_PASSWORD`. Es idempotente:
re-ejecutable sin duplicar filas. En modo `test` se usa un par fijo de fixture;
en producción/desarrollo **hay que definir credenciales propias y rotarlas tras la demo**.

Credenciales de demo por modo:
- **Mock** (`MOCK=true` en debug): `socio@cuackdra.test` / `cuackdra123`, OTP `12345678`.
- **Servidor real** (`MOCK=false`): se inyectan con `--dart-define=DEMO_EMAIL=...
  --dart-define=DEMO_PASSWORD=...`; ya no hay credenciales compiladas en el bundle. El código
  OTP solo se imprime en logs de dev/test; en producción el registro y el reset por email
  siguen bloqueados hasta integrar SMTP2GO (`docs/Security.md` §0, SEC-08).

## Documentación útil

- [flutter_scene en pub.dev](https://pub.dev/packages/flutter_scene)
- [Documentación oficial de Scene](https://fscene.dev)
- [Referencia de diseño "Cuackdra"](cuackdra/README.md)