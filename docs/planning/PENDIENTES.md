# PENDIENTES — Cuackdra

Inventario de un vistazo por áreas. Leyenda: ✅ hecho · ⏳ pendiente.
Sustituye al histórico verboso de `MEJORAS.md` (obsoleta) y absorbe los pendientes de
`SERVERSIDE.md` (spec técnica viva, conservar).

---

## Sesión y cuenta

- ✅ Login/logout sin crash (sin escrituras de sesión tras `await`; `_authSyncProvider`).
- ✅ Carrito de invitado no se migra a la siguiente cuenta: `GuestCartId.reset()` renueva el UUID.
- ✅ `cartViewProvider` se recarga al cambiar la sesión (depende de `isAuthenticatedProvider`).
- ✅ Al cerrar sesión se invalidan también `favoriteProductIdsProvider`, `ordersAllProvider` y
  `profileContentProvider` (`_authSyncProvider`, `main.dart`).
- ✅ El login remoto emite la señal `true` **después** de migrar el carrito de invitado
  (`_flushAuthEmit`, `remote_repository.dart`), y renueva el UUID **antes** de `signOutDevice()`.
- ✅ Sesión expirada → mensaje de "necesitas iniciar sesión" (`SessionRequiredException` +
  `errorMessageFor`) en pedidos, detalle de pedido, perfil y datos de perfil.
- ⏳ Google IDP login completo (OAuth por plataforma + `googleClientSecret`). Fuera de v1.

## Carrito y favoritos

- ✅ Corazones hidratados desde el servidor: `FavoriteIdsNotifier` (AsyncNotifier), se vacía al logout.
- ✅ `toggle` espera a que la lista inicial termine de cargar (evita pisar estado con `{}`).
- ✅ Tile de perfil y badge de favoritos leen el vive el provider (no caché de perfil).
- ✅ Añadir favoritos deduplicado ("Amor Patónico" excluye los ya marcados).
- ✅ "Añadir todos a la bolsa"/"Pedir de nuevo" re-añade todos los ítems del pedido.

## Catálogo y PDP

- ✅ "Comprar ahora" en PDP añade al carrito (cantidad seleccionada) y navega al carrito.
- ✅ Carruseles del home con `IntrinsicHeight` + `crossAxisAlignment.stretch` (alturas iguales).
- ✅ Detalle de pedido: "Soporte" (icono `support_agent_outlined`), pedido entregado → "Pedir de
  nuevo", icono de ayuda → snackbar "Contacta con Soporte Cuack para cualquier duda."
- ✅ Precios formateados con `formatPrice`/`formatCents` (eliminados los `$` hardcodeados).
- ✅ `freeShippingThresholdCents = 2500` centralizado en `core/config/app_constants.dart`.
- ✅ Placeholder de producto sin nombre traducible (`productFallbackName`).

## Botones y CTAs

- ✅ Helper común `showSnack`/`showComingSoon` (`commons/widgets/snackbars.dart`).
- ✅ Los 5 CTAs sin acción ("Rastrear", "Canjear Cuacks", "Patobot", "Mis Cuacks y Recompensas",
  "Ajustes y Alertas de Drops") muestran snackbar "Próximamente".

## l10n / i18n

- ✅ ~38 claves muertas eliminadas de `app_es.arb` (incl. duplicates `shippingFree`, `clubCuackdra`).
- ✅ `freeShipping` parametrizada con `{amount}`; nuevas claves `authTagline`, `helpContactSupport`,
  `productFallbackName`, `loginRequired` (conservada y ahora usada).
- ⏳ Revisar env/es u otros locales si se incorporan (solo `es` hoy).

## Arquitectura y presentación

- ✅ AppBar común `CuackdraAppBar` (`commons/widgets/cuackdra/screen_app_bar.dart`) usado en 8
  pantallas (orders, cart, profile data, auth, verify, change password, order detail, reset password).
- ✅ Widgets inline extraídos a `<seccion>/section/widgets/` (13 ficheros: home, favorites, profile,
  auth, change_password). El build de cada `*_content.dart` quedó reducido.
- ✅ `tool/check_presentation_structure.dart` ampliado: veta clases widget públicas y helpers
  `Widget` > 60 líneas en `*_content.dart`; `dart run tool/...` → OK.
- ⏳ Aislar `MockData` de `presentation/` (los providers síncronos leen `data/mock_data.dart`).
- ⏳ `Navigator.pop` → `context.pop` pendiente de revisar en pantallas go_router (los usos que quedan
  son pop de bottom-sheet, correctos).

## Rendimiento, accesibilidad y plataforma

- ~~Cachear la escena 3D~~ → hecho: `SceneByteCache` en `cuackdra_viewer/` cachea los **bytes** con LRU
  por tope de bytes (32 MB por defecto) y comparte las descargas en vuelo. No se cachea el `Node`:
  un `Node` ya tiene padre y meterlo en dos escenas deja a la segunda colgando de la primera.
- ⏳ Empaquetar fuentes (`google_fonts`) o fijar `allowRuntimeFetching = false`.
- ⏳ Accesibilidad: `Semantics(button: true)` en cards + labels en controles del viewer 3D.
- ⏳ Dark mode / reduce motion (`darkTheme`, `themeMode`, `disableAnimationsOf`).
  Ojo: el splash y los iconos **ya** tienen variante oscura (`#0A1128`) y siguen al ajuste del sistema,
  pero la UI no: `lib/main.dart` solo declara `theme: AppTheme.light` y `AppTheme` solo construye
  `ColorScheme.light`. Mientras no haya `darkTheme`, un usuario en modo oscuro ve un splash oscuro
  seguido de una app clara. Al implementar `darkTheme`, tocar también `AppTheme.dark`.
- ⏳ `IPHONEOS_DEPLOYMENT_TARGET` / Android `minSdk` con `flutter_scene`.
- ⏳ Migración Riverpod 3 + `google_fonts` 8 + `cached_network_image` 4 (rama dedicada).

## Backend / servidor (Fase 5+)

- ✅ Streaming tiempo real (Serverpod Message Central): canales + `StoreUpdate` + `watchCatalog`/`watchMyUpdates`/`watchStaff` en el server,
  y wiring en la app (`storeEventsSyncProvider` → invalida home/favoritos/pedidos/perfil/PDP) y en el admin (staff → recarga Patos/Pedidos en vivo). VER SERVERSIDE §15.
- ⏳ Email sender real (SMTP/API) para callbacks de registro/reset (hoy solo loguea en dev).
- ⏳ Canjear Cuacks: endpoint `loyalty.redeem` (el CTA muestra snackbar "Próximamente").
- ⏳ Rastreo real de envíos (`eta`/`inTransit` modelados, sin proveedor).
- ⏳ Checklist despliegue: `SERVERPOD_PASSWORD_*`, CORS, cookie cross-subdomain, CI en verde.

## Checkout (compra simulada)

- ✅ Flujo completo de checkout en 2 pasos fiel al diseño `cuackdra/v4/confirmation_checkout`:
  dirección de entrega, facturación, método de pago (tarjeta/gateway y transferencia IBAN) y resumen.
- ✅ Pantalla de confirmación según método: "Pago completado" (tarjeta) o "Pedido reservado" + IBAN y
  concepto obligatorio (transferencia); botones "Ver mis pedidos"/"Volver al inicio".
- ✅ `placeOrder` en mock (etiqueta `CQ-<id>`, id 9923++) y en servidor (`EndpointOrder.create`,
  etiqueta `ORD-<id>`); dirección, facturación y método persistidos en `Order`.
- ✅ Migración `20260916123634237` (drop/recreate de `order`, asumida pérdida de datos demo),
  `--apply-migrations` documentada en README.
- ✅ CTA del carrito → `/checkout` (invitado sigue yendo a perfil); tras pagar se invalidan
  carrito/pedidos/perfil y se navega a `/checkout/confirmation` con el `OrderDetailDomain`.
- ✅ Test `placeOrder` (repo mock) + 2 widget tests de flujo (tarjeta y transferencia) → suite 34/34.
- ⏳ Confirmar el flujo real en servidor: `serverpod run --apply-migrations` y compra con `MOCK=false`.

## Verificación

- ✅ `flutter analyze` 0 issues · `flutter test` 34/34 · estructura OK · `cuackdra_server`: `dart analyze`
  0 issues e integración `dart test test/integration` 39/39 (DNS/IP local: el host del `test.yaml` no
  aplica, Serverpod usa el PostgreSQL embebido vía socket en `.serverpod/test/pgdata`).
- ⏳ Relanzar con `--dart-define=MOCK=false` y validar: merge de carrito al login, refresh de
  favoritos/pedidos tras logout, OTP 8 dígitos, comprar ahora → carrito, y checkout real con
  `serverpod run --apply-migrations` (aplica la migración de campos de `Order` al `cuackdra` de dev).- ⏳ Futuro: selector de direcciones guardadas (autorrelleno ahora usa el último pedido; se propone
  elegir entre direcciones del usuario).
