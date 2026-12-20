# Auditoría de código

Revisión estática del repositorio `<REPO_ROOT>`
(storefront `lib/`, panel de administración `admin/`, servidor Serverpod `cuackdra_server/`).

- **Fecha de la auditoría:** 2026-09-27.
- **Estado de remediación verificado:** 2026-12-18 (sección 0). El resto del documento se
  conserva como registro histórico; **la sección 0 manda sobre el estado actual**.
- **Método original:** lectura de código y búsquedas. No se ejecutó la app en modo remoto ni se
  midieron latencias. No se modificó ningún archivo.
- **Método de la remediación:** lectura del código resultante y ejecución de las baterías
  locales indicadas abajo. Los cambios siguen **sin commitear**.
- **Organización:** la **Parte A** recoge bugs silenciosos, es decir, fallos que no aparecen en
  un test verde porque el error se traga o el estado se degrada sin avisar. La **Parte B**
  recoge mejoras que el usuario nota: esqueletos de carga, pantallas de servidor caído,
  estados vacíos, recuperación, accesibilidad y rendimiento percibido.
- **Convención:** cada hallazgo lleva ID estable (`CODE-A-nn` o `CODE-B-nn`), severidad,
  `archivo:línea`, evidencia, **qué nota el usuario** y corrección propuesta. Se marca lo
  **verificado**, lo **por verificar** y lo **descartado como falso positivo**.

Severidades: **Crítica** · **Alta** · **Media** · **Baja**.

Documento relacionado: los hallazgos de secretos, autorización y configuración de despliegue
están en [`Security.md`](./Security.md). Los que aparecen en ambos se documentan aquí solo si
aportan una consecuencia de código distinta, y se referencia el documento canónico.

---

## 0. Estado de remediación (2026-12-18)

Batería verificada en el árbol de trabajo:

| Paquete | Comando | Resultado |
| --- | --- | --- |
| raíz | `flutter analyze --no-pub` · `flutter test` | sin errores ni warnings, 135 infos (todas `deprecated_member_use`, ver fase 4) · **84/84** |
| `admin/` | `flutter analyze --no-pub` · `flutter test` | sin errores ni warnings, 18 infos de deprecación · **50/50** |
| `cuackdra_server/` | `dart analyze --fatal-infos` · `dart test --exclude-tags integration` | sin issues · **17/17** |
| `cuackdra_viewer/` | `dart analyze` · `flutter test` | 1 info de deprecación · **18/18** |
| integración | `SERVERPOD_DATABASE_HOST=192.168.1.100 dart test --tags integration` | **97/97** |
| builds web | `flutter build web --release` de raíz con `MOCK=false` y de `admin/` | ambos OK |

**Resueltos y verificados:**

- `CODE-A-01`, `A-02`, `A-03`, `A-04`, `A-05`: bootstrap con `runZonedGuarded` y pantalla de
  error reintentable; `classifyAppError` separa red/servidor/credenciales/límite; guest y Google
  esperan y muestran error; checkout distingue `emptyCart` de fallos de red.
- `CODE-A-06`: `idempotencyKey` UUID por intento en el cliente, validación y búsqueda previa
  en `order_endpoint.dart`, e índice único `(serverUserId, idempotencyKey)` en
  `order.spy.yaml`; la carrera de la restricción única se convierte en el pedido existente.
- `CODE-A-07`, `A-08`: historial paginado en `orders_provider.dart` (hasta 20 páginas de 50) y
  `ordersTabProvider` conserva `AsyncError/Loading` al filtrar.
- `CODE-A-10`, `B-02`: `CuackServerException` con `code` estable en el servidor;
  `appErrorUserMessage`/`adminErrorMessage` traducen los códigos en ambas apps.
- `CODE-A-13`, `A-14`, `A-15`: favoritos y carrito sin `requireValue` tras `await`, con guarda
  `_busy`, invalidación en `finally` y snackbars de error.
- `CODE-A-16`: `orders_screen.dart` usa generation counter y limpia paginación al recargar.
- `CODE-A-19`, `A-20`: verificación y reenvío de códigos esperan, clasifican errores y permiten
  reintentar (countdown reset).
- `CODE-A-21`, `A-30`, `A-31`: sign-out con `await` y `mounted`; controllers en `State` y
  dispuestos; `OtpField` tolera longitudes vacías.
- `CODE-A-23`, `A-24`, `A-26` (carrito/favoritos), `A-27`, `A-28`, `A-32` a `A-37`, `A-40`:
  validaciones de servidor (dirección, precios, imágenes, `LIKE` escapado, rating con criterio
  secundario, allowlist admin, cache busting), `ProductTint` y prefill con guardas.
- `CODE-A-38`: `setNewsOrder` rechaza ids ocultos y reordena en transacción.
- `CODE-A-42`: `resolveServerAsset` vive en `cuackdra_client` y se reexporta en app y admin.
- `CODE-B-03`: checkout solo ofrece transferencia; no se piden datos de tarjeta que se descartan.
- `CODE-B-09`, `B-14`, `B-25`, `B-26`: búsqueda con idle/vacío/error, sin fetch con query vacía;
  `MainScreen` no monta pestañas no visitadas.
- `CODE-B-15`, `B-17`, `B-19`, `B-20`, `B-21`, `B-22`, `B-23`, `B-24`, `B-27`, `B-28`,
  `B-29`, `B-30`: recomendaciones con estados diferenciados; skeletons con `liveRegion`;
  tipografía/contraste y tokens `AppSpacing`/`AppRadius`; colores raw en `AppColors`;
  `appMotionDuration` aplicado también al router y al scroll; `ListView.builder` en carrito y
  detalle de pedido; `memCacheWidth/Height`; `ListenableBuilder` en los tres formularios; sin
  `IntrinsicHeight`.
- `CODE-B-16`: pantallas de productos y pedidos del panel conservan datos al recargar, spinner
  solo en la primera carga, overlay de progreso y botón "Reintentar".

**Abiertos o parciales:**

| ID | Estado | Detalle |
| --- | --- | --- |
| `CODE-A-09` | parcial | El servidor ya no fabrica un perfil, pero algunos campos siguen con defaults (`Cuack Fan`, `''`) y la meta de Cuacks está fija. |
| `CODE-A-11` | resuelto | `store_events_sync_provider.dart` resuscribe con backoff exponencial ante error/`onDone` y la app muestra un banner discreto de “sin conexión en tiempo real”. |
| `CODE-A-12` | resuelto | La app usa `setFavorite`/add-remove idempotente; se eliminó el endpoint `toggle` (server+cliente generado) y sus usos. |
| `CODE-A-17`, `A-18` | parcial | Guardas `_busy` y snackbars, sin reversión optimista real en cambios de estado ni en add-from-order. |
| `CODE-A-22` | resuelto | `news_form.dart` comprueba `mounted` tras `showDatePicker` antes de `setState`. |
| `CODE-A-26` | resuelto | `remote_repository.dart` usa `int.tryParse` en `addToCart` (consistente con el resto). |
| `CODE-A-29` | parcial | `SegmentedControl` ya lanza `FlutterError` en vez de `assert`; revisar el resto de `assert(` de UI. |
| `CODE-A-41` | parcial | Distingue denegación (`notAdmin`/`adminNotConfigured`/`authRequired`/401/403) de error transitorio y muestra mensaje honesto/reintentable; en transitorio sigue cerrando la sesión local para que el `AuthGate` no entre a consola sin verificación (obliga a reintentar login). |
| `CODE-B-01`, `B-04`, `B-05`, `B-06`, `B-07`, `B-08`, `B-10`, `B-11`, `B-12`, `B-13` | parcial | Hay skeletons, `EmptyState`/`ErrorState` compartidos, `Semantics`, tooltips y objetivos de 44 px, pero la cobertura no es exhaustiva en todas las pantallas ni causas de error. |
| `CODE-B-02` | parcial | Códigos tipados y traducidos, sin middleware global de errores en el servidor ni política centralizada de reintento en mutaciones. |

Prioridad de cierre: `CODE-A-41` (quitar la expulsión en error transitorio manteniendo coherencia con `AuthGate`) → `CODE-A-17`/`A-18` → cobertura completa de accesibilidad y error/retry (`Parte B`).

---

## 1. Top 10 por impacto en lo que nota el usuario

> Estado actual de estos diez hallazgos: ver §0. `CODE-A-11` y `CODE-A-12` ya se corrigieron; `CODE-B-03` se resolvió retirando el formulario de tarjeta; el resto está corregido o mitigado salvo los parciales listados en §0.

| # | Hallazgo | Severidad | Qué nota el usuario |
| --- | --- | --- | --- |
| 1 | `CODE-A-01` Arranque sin red de seguridad | Crítica | Pantalla blanca permanente si Firebase, Google o el repositorio remoto fallan al arrancar |
| 2 | `CODE-A-02` + `CODE-A-03` Cualquier fallo de red se comunica como "contraseña incorrecta" | Crítica | Rectifica su contraseña tres veces y sigue sin poder entrar |
| 3 | `CODE-A-04` "Continuar como invitado" y Google fallan en silencio | Crítica | Pulsa el botón y no ocurre absolutamente nada |
| 4 | `CODE-A-05` El fallo de pago se reporta como "carrito vacío" | Alta | Vacia el carrito y lo vuelve a llenar, y acaba con dos pedidos |
| 5 | `CODE-B-01` No hay ni un esqueleto de carga en la app | Alta | Spinners y huecos en blanco mientras carga todo |
| 6 | `CODE-B-02` El stream de eventos muere para siempre al primer error | Alta | Compra contra precios desactualizados sin ningún aviso |
| 7 | `CODE-A-06` `create` de pedido no es idempotente | Alta | Doble toque y dos pedidos |
| 8 | `CODE-A-07` El historial de pedidos se trunca a 100 sin paginación | Alta | A partir del pedido 101, los pedidos desaparecen |
| 9 | `CODE-B-05` Las tarjetas de producto no son accesibles | Alta | Con TalkBack VoiceOver, el catálogo es inaccesible |
| 10 | `CODE-B-03` El checkout pide datos de tarjeta y los descarta | Alta | Cree que ha pagado con tarjeta y no se ha cobrado nada |

---

## Parte A — Bugs silenciosos

### A.1 Errores tragados y mensajes que mienten

#### CODE-A-01 · El arranque no tiene red de seguridad: pantalla blanca permanente — **Crítica**

- `lib/main.dart:24-42`

```dart
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
...
await signIn.initialize(serverClientId: _googleServerClientId);
...
final repository = await RemoteAppRepository.initialize();
runApp(CuackdraApp(overrides: overrides));
```

Todo se espera **antes** de `runApp`, sin `try/catch`, sin `FlutterError.onError` y sin pantalla
de arranque.

**Qué nota el usuario:** sin Firebase configurado en la plataforma objetivo, sin
`GOOGLE_SERVER_CLIENT_ID` en web o con un `SERVER_URL` mal formado
(`remote_repository.dart:70`), ve una pantalla blanca para siempre, sin mensaje, sin log y sin
reintento.

**Corrección:** envolver el bootstrap en `try/catch` que lance una `BootstrapErrorScreen` con
"Reintentar" y registre el error; añadir `runZonedGuarded`; no reutilizar el
`GOOGLE_SERVER_CLIENT_ID` hardcodeado de `lib/main.dart:19-22` (público, pero de otro proyecto)
como valor por defecto en web.

#### CODE-A-02 · Fallar la autenticación por red muestra "correo o contraseña incorrectos" — **Crítica**

- `lib/presentation/auth/riverpod/auth_provider.dart:65`
- `lib/presentation/auth/auth_content.dart:189-195`

```dart
} catch (_) {
  return const AuthState.failure(AuthFailure.loginInvalid);
}
```

**Qué nota el usuario:** con el servidor caído o sin red, el login muestra "correo o contraseña
incorrectos". El usuario rectifica su contraseña, sigue sin poder entrar y además se
acumulan intentos hasta bloquear la cuenta por `tooManyAttempts`.

**Corrección:** distinguir `invalid` de `network`/`server` en `AuthState` y añadir una clave
`errNetwork` al l10n. El mensaje de error nunca debe convertirse en la misma constante.

#### CODE-A-03 · El registro falla con "revisa los campos" — **Crítica**

- `lib/presentation/auth/riverpod/auth_provider.dart:86-89`
- `lib/presentation/auth/auth_content.dart:196-201`

Mismo patrón que `CODE-A-02`: cualquier excepción de `register` se traduce a `errCheckFields`.

**Qué nota el usuario:** si el registro falla por red, ve un mensaje que le hace creer que
escribió mal. Mismo bucle de soporte, con un mensaje todavía más engañoso.

**Corrección:** reutilizar el mismo discriminador de error por tipo de excepción.

#### CODE-A-04 · "Continuar como invitado" y Google no muestran nada si fallan — **Crítica**

- `lib/presentation/auth/auth_content.dart:171-179`
- `lib/presentation/auth/riverpod/auth_provider.dart:92-99` (solo `finally`, sin `catch`)
- `lib/data/repositories/remote/remote_repository.dart:154-163`

`signInAsGuest()` y `signInWithGoogle(ref)` se invocan sin `try/catch`, y el repositorio lanza
`StateError('Cuenta demo no disponible: ejecuta la tarea de seed…')`.

**Qué nota el usuario:** pulsa "Continuar como invitado" y no ocurre nada; la excepción se
pierde en la consola. Si alguien atrapa el error arriba, el usuario ve un mensaje interno de
desarrollo.

**Corrección:** envolver en `try/catch`, mapear a `errNetwork` y registrar el detalle técnico
solo en log.

#### CODE-A-05 · Cualquier error al pedir el pedido se reporta como "carrito vacío" — **Alta**

- `lib/presentation/checkout/checkout_content.dart:94-98`

```dart
} catch (_) {
  messenger.showSnackBar(SnackBar(content: Text(l10n.coSubmitEmptyCart)));
}
```

**Qué nota el usuario:** si el servidor cae justo después de enviar el pedido, ve "tu carrito
está vacío". Vacía el carrito, vuelve a añadir todo y acaba con dos pedidos. Es el flujo que
más dinero mueve, con el mensaje más engañoso posible.

**Corrección:** hacer `switch` sobre el tipo de excepción o sobre
`CuackServerException.code` (`emptyCart` frente al resto) y usar un mensaje de red genérico
para lo demás.

#### CODE-A-06 · `create` de pedido no es idempotente — **Alta**

- `cuackdra_server/lib/src/orders/order_endpoint.dart:17-43`

```dart
Future<OrderDetail> create(Session session, {
  required String receiverName, required String shippingAddress, ...
}) async {
```

No recibe clave de idempotencia. La transacción incluye el vaciado del carrito
(`:104`), pero dos peticiones paralelas crean **dos pedidos** y vacían el carrito dos veces.

**Qué nota el usuario:** doble toque en "Confirmar pedido" o un reintento por timeout
consigue dos pedidos, y desde la UI no hay forma de recuperar el segundo.

**Corrección:** aceptar una `idempotencyKey` única por sesión y rechazar duplicados dentro de
la misma transacción. Complementar en el cliente con una guarda `_submitting` (ver `CODE-B-07`).

#### CODE-A-07 · El historial de pedidos se trunca a 100 sin paginación — **Alta**

- `lib/presentation/orders/riverpod/orders_provider.dart:16`
- `lib/presentation/orders/orders_content.dart:98-103`

```dart
return ref.watch(appRepositoryProvider).getOrderList(page: 0, pageSize: 100);
```

La paginación se muestra como fija "1 / 1".

**Qué nota el usuario:** a partir del pedido 101, el resto **desaparece**, y los contadores y
badges de los tabs dejan de cuadrar.

**Corrección:** paginación real, como la que ya existe en el panel admin
(`admin/lib/src/screens/orders_screen.dart`).

#### CODE-A-08 · `ordersTabProvider` convierte un error de red en "sin pedidos" — **Media**

- `lib/presentation/orders/riverpod/orders_provider.dart:22-27`

```dart
final all = ref.watch(ordersAllProvider).valueOrNull;
if (all == null) return const <OrderListItemDomain>[];
```

Con `AsyncError`, `valueOrNull` es `null` y la lista queda vacía. Solo el banner superior de
error distingue el caso, y se pierde al cambiar de tab.

**Qué nota el usuario:** con la red caída ve "no tienes pedidos" en vez de un error.

**Corrección:** propagar el estado de error en vez de degradar a vacío.

#### CODE-A-09 · El perfil fabrica datos cuando falla la consulta — **Media**

- `cuackdra_server/lib/src/profile/profile_endpoint.dart:45-54`

```dart
name: userProfile?.userName ?? 'Cuack Fan',
email: userProfile?.email ?? '',
```

**Qué nota el usuario:** si el perfil no se encuentra, ve un nombre inventado y el email vacío,
sin ningún error. Además `cuacksTarget: 600` y `rewardName` están hardcodeados e ignoran la
tabla `LoyaltyReward`.

**Corrección:** devolver error explícito en lugar de un perfil sintético.

#### CODE-A-10 · Se muestra al usuario el texto crudo de la excepción — **Alta**

- `lib/presentation/profile/riverpod/reset_password_provider.dart:49-51`, `:69-71`
- `lib/presentation/profile/reset_password_content.dart:42-47`
- `admin/lib/src/screens/products_screen.dart:120-123`, `:155-161`
- `admin/lib/src/screens/orders_screen.dart:144-150`, `:337-340`

El cliente muestra `error: e.toString()` y el panel interpola `${snapshot.error}` en pantalla.

**Qué nota el usuario:** ve textos como `ServerpodClientException(statusCode: 500, message:…)`,
URLs de endpoint y códigos de sesión en lugar de una acción.

**Corrección:** mapear a claves de l10n, registrar el detalle con `log()` y mostrar un
componente de error con botón de reintento (ver `CODE-B-04`).

### A.2 Concurrencia, idempotencia y estado

#### CODE-A-11 · El stream de eventos muere para siempre al primer error — **Alta**

- `lib/presentation/commons/providers/store_events_sync_provider.dart:17-27`
- `lib/data/repositories/remote/remote_repository.dart:89-91`

```dart
final subscription = ref.watch(appRepositoryProvider).storeEvents.listen(
  (event) => _invalidateFor(ref, event),
  onError: (_) {
    // No rompemos la app si un stream muere (p. ej. sesión expirada); los
    // providers ya poblados siguen sirviendo datos.
  },
);
```

No hay reintento, ni `onDone`, ni resuscripción.

**Qué nota el usuario:** tras un corte de red, un 401 o un timeout, la app queda
**permanentemente** sin actualizaciones: precios, stock y estados de pedido desactualizados,
sin ninguna señal en la UI. El comentario normaliza el fallo como comportamiento deseable.

**Corrección:** `retry` con backoff exponencial, `onDone` que resuscriba, y un indicador
visible de "sin conexión en tiempo real". El panel admin tiene el mismo problema con un único
toast que desaparece (`admin/lib/src/screens/shell_screen.dart:36-48`), con la consola
congelada sin avisar.

#### CODE-A-12 · El toggle de favoritos no es idempotente — **Alta**

- `cuackdra_server/lib/src/favorites/favorites_endpoint.dart:21-47`

`toggle` es lectura-escritura sin bloqueo: dos toggles simultáneos (dos pestañas, o doble toque)
leen el mismo estado y escriben el mismo resultado.

**Qué nota el usuario:** pulsa añadir y quitar y el favorito no cambia, o se duplica la fila;
el botón de la app y el servidor discrepan.

**Corrección:** `setFavorite(productId, isFavorite)` con inserción/borrado explícito en lugar de
un toggle.

#### CODE-A-13 · `favoriteProductIdsProvider.toggle` puede lanzar `StateError` — **Alta**

- `lib/presentation/commons/providers/favorites_provider.dart`

Tras el `await` usa `state.requireValue`; si una invalidación concurrente dejó el estado en
`AsyncLoading`, `requireValue` lanza dentro del async y el error no llega a la UI.

**Qué nota el usuario:** el corazón falla sin feedback y la lista de favoritos se desincroniza
del botón.

**Corrección:** capturar el valor antes del `await` y aplicarlo solo si `ref.mounted`.

#### CODE-A-14 · Doble toque en "favorito" sin guarda de carga — **Alta**

- `lib/presentation/commons/widgets/cuackdra/favorite_button.dart:16-17`, `:30-34`

El widget lee `valueOrNull ?? false`, que oculta el estado de carga, y no deshabilita mientras
la mutación está en vuelo. Combinado con `CODE-A-12`, el resultado final es impredecible.

**Corrección:** guardar `_inFlight` y deshabilitar el botón durante la mutación.

#### CODE-A-15 · Las mutaciones del carrito no se esperan ni reportan — **Alta**

- `lib/presentation/cart/section/widgets/cart_item_card.dart:84`, `:136-140`
- `lib/presentation/cart/riverpod/cart_provider.dart:25-43`

```dart
removeCartItem(ref, ...);   // Future no esperado
```

**Qué nota el usuario:** un fallo de red al borrar un artículo deja la fila en pantalla sin
cambios y sin aviso, así que repite el toque. Los `+`/`-` rápidos pueden llegar al servidor
fuera de orden y el total final no corresponde a los toques.

**Corrección:** serializar por fila (cola o debounce), `await` con `try/catch` y snackbar, y
revertir el estado optimista si falla.

#### CODE-A-16 · `_reload` y `_loadMore` se pisan en el panel de pedidos — **Media**

- `admin/lib/src/screens/orders_screen.dart:42-52`, `:62-81`

Si se pulsa "Recargar" mientras `_loadMore` está en vuelo, `_extra` se vacía y la petición
antigua añade páginas del snapshot anterior: pedidos duplicados o fantasma.

**Corrección:** contador de generación que descarte respuestas obsoletas.

#### CODE-A-17 · El cambio de estado de pedido no tiene guarda ni reversión — **Media**

- `admin/lib/src/screens/orders_screen.dart:299-324`, `:355`, `:363`

Varias selecciones rápidas disparan varios `setOrderStatus`; el último que llegue gana y los
intermedios se pierden. Si el `setOrderStatus` falla y el re-fetch también, el
`DropdownButton(value: order.status)` queda con un valor que no está en `items`, lo que provoca
una aserción de Flutter en debug.

**Corrección:** `_saving` que deshabilite el control durante la llamada y reoptimista con
reversión explícita.

#### CODE-A-18 · El `addToCart` del detalle de pedido deja mutaciones parciales — **Media**

- `lib/presentation/order_detail/section/widgets/action_bar.dart:29-31`

Bucle secuencial: si la línea 3 de 5 falla, las dos primeras quedan añadidas sin rollback, con
un único mensaje genérico.

**Corrección:** endpoint de lote, o rollback explícito de lo ya añadido.

#### CODE-A-19 · El código de confirmación confunde caída de red con código incorrecto — **Alta**

- `lib/presentation/auth/verify_code_content.dart:78-80`
- `lib/presentation/auth/verify_code_content.dart:137`

```dart
future.then((_) { markSuccess(); }).catchError((_) { ...cInvalidCode... });
```

Dos problemas: se descarta el `bool` que devuelve `finishRegistration`, así que un `false` se
trata como registro correcto; y un 500 o un corte de red se comunican como "código inválido".
Ni `then` ni `catchError` comprueban `mounted`.

**Qué nota el usuario:** la app navega a "éxito" con un registro fallido, o reescribe un OTP que
era válido.

**Corrección:** `final ok = await finishRegistration(); if (!mounted || !ok) return;` y el
mismo discriminador de red de `CODE-A-02`.

#### CODE-A-20 · "Reenviar código" falla en silencio absoluto — **Alta**

- `lib/presentation/auth/verify_code_content.dart:112-113`

```dart
} catch (_) {
  // silenciar — el usuario puede reintentar
}
```

El countdown solo se reinicia en el caso de éxito, así que el usuario queda bloqueado 120 s
creyendo que no pasó nada.

**Corrección:** snackbar de error y permitir reintento sin esperar al countdown.

#### CODE-A-21 · `signOut` sin `await` en tres sitios, y el admin puede quedar atrapado — **Alta**

- `lib/presentation/profile/profile_data_content.dart:120-121`
- `lib/presentation/profile/section/authenticated_section.dart:133`
- `lib/presentation/change_password_content.dart:204`
- `admin/lib/main.dart:99-101`
- `admin/lib/src/screens/shell_screen.dart:89`

```dart
onLogout: () async { await widget.client.auth.signOutDevice(); },
...
onPressed: () => widget.onLogout(),   // Future descartado, sin guarda
```

No hay `try/catch`. Si `signOutDevice` falla, `isAuthenticated` sigue en `true`, la consola no
cambia y **no se muestra ningún error**: el botón de salir parece no hacer nada. En el cliente,
`profile_data_content.dart` navega antes de que termine la operación.

**Corrección:** capturar el error, limpiar la sesión local igualmente y avisar.

#### CODE-A-22 · `setState` tras `await` sin `mounted` — **Alta**

- `admin/lib/src/widgets/image_upload_field.dart:62-65` (tras `openFile`)
- `admin/lib/src/widgets/news_form.dart:87-94` (tras `showDatePicker`)
- `admin/lib/src/screens/shelf_editor_screen.dart:189-191` (el `!mounted` de la línea 197 solo
  cubre el `catch`)
- `admin/lib/src/screens/login_screen.dart:95-105` (en `_verifyAdminAccess`; además hay
  `setState` en los `catch` de `:59-77`)
- `admin/lib/src/screens/orders_screen.dart:93-94` (`_openDetail`)

**Qué nota el usuario:** si cierra la ventana o el diálogo durante cualquiera de esas
operaciones, revienta con `setState() called after dispose()`.

**Corrección:** `if (!mounted) return;` inmediatamente después de cada `await`.

### A.3 Validación

#### CODE-A-23 · El servidor no revalida ningún campo del envío — **Alta**

- `cuackdra_server/lib/src/orders/order_endpoint.dart:17-43`

La única validación de `receiverName`, dirección, código postal y teléfono ocurre en el cliente.

**Qué nota el usuario:** una llamada directa a la API crea pedidos con los campos vacíos, y la
consola del admin muestra `—` en todos ellos.

**Corrección:** validación de servidor obligatoria antes de abrir la transacción.

#### CODE-A-24 · La facturación separada no valida dirección ni código postal — **Media**

- `lib/presentation/checkout/section/widgets/billing_address_form.dart:60-66`

```dart
final valid = _nameCtrl.text.trim().isNotEmpty && _taxIdCtrl.text.trim().isNotEmpty;
```

`postalCtrl` y `addressCtrl` no se comprueban, y el servidor tampoco (ver `CODE-A-23`).

**Corrección:** validar los cuatro campos y repetir la validación en el endpoint.

#### CODE-A-25 · El código de tarjeta acepta `00/00` y fechas pasadas — **Media**

- `lib/presentation/checkout/section/widgets/payment_method_selector.dart:57-63`

Solo se valida el formato `^\d{2}/\d{2}$`, sin Luhn ni comparación con la fecha actual.
Secundario frente a `CODE-B-03`.

#### CODE-A-26 · `int.parse` sobre parámetros de ruta sin validar — **Alto**

- `lib/core/router/app_router.dart:172`, `:219`
- `lib/data/repositories/remote/remote_repository.dart:304`, `:317`, `:322`, `:327`, `:393`

```dart
final productId = state.pathParameters['id'] ?? '';
...
id: int.parse(productId)
```

Y en el detalle de pedido, `int.tryParse(raw) ?? 0` convierte un id malformado en una consulta
del pedido `0`.

**Qué nota el usuario:** un deep link roto lleva a una pantalla de error genérica, o a
"producto no disponible" cuando en realidad es un pedido inexistente.

**Corrección:** `int.tryParse` con una ruta de "no encontrado", y en pedido, volver a la lista.

#### CODE-A-27 · El color de 6 dígitos se vuelve invisible — **Media**

- `lib/presentation/commons/widgets/color_tint.dart:10-14`

```dart
final value = int.tryParse(hex.replaceFirst('0xFF', 'FF'), radix: 16);
return value == null ? fallback : Color(value);
```

Un hex de 6 dígitos produce `Color(0x00RRGGBB)`, totalmente transparente. Además no se acepta
hex en minúsculas.

**Qué nota el usuario:** el color de fondo de un pato desaparece en la ficha de producto.

**Corrección:** normalizar a 8 dígitos anteponiendo `FF` y aceptar minúsculas.

#### CODE-A-28 · Los comodines de `LIKE` no se escapan en la búsqueda — **Media**

- `cuackdra_server/lib/src/search/search_endpoint.dart:25`

```dart
final pattern = '%$q%';
```

`%` y `_` son comodines de `LIKE`.

**Qué nota el usuario:** busca `%` y le aparece el catálogo entero.

**Corrección:** escapar explícitamente o usar parámetros con `ILIKE`.

#### CODE-A-29 · Validaciones con `assert`, que desaparecen en release — **Baja**

- `lib/presentation/commons/widgets/segmented_control.dart:19-22`
- `lib/presentation/commons/widgets/screen_app_bar.dart:31-35`, `:42`

En release los `assert` no se evalúan: `labels[i]` lanza `RangeError` y `title!` un null-check,
en lugar del mensaje previsto.

**Corrección:** validar con una excepción explícita.

### A.4 Ciclo de vida de widgets

#### CODE-A-30 · `TextEditingController` creados dentro de `build` — **Media**

- `lib/presentation/profile/profile_data_content.dart:60`, `:74`

Los controllers se construyen en cada `build` y nunca se liberan: fuga de recursos, pérdida del
cursor y del texto enfocado en cada reconstrucción del provider.

**Corrección:** declararlos en el `State` y liberarlos en `dispose`.

#### CODE-A-31 · `OtpField` revienta con `length == 0` — **Media**

- `lib/presentation/commons/widgets/otp_field.dart:74`

```dart
_focusNodes.first.requestFocus();
```

`RangeError` en la primera pulsación si la longitud es cero.

**Corrección:** `if (_focusNodes.isEmpty) return;`

### A.5 El carrito y el checkout

#### CODE-A-32 · `prefill` de facturación sobrescribe siempre lo que escribió el usuario — **Media**

- `lib/presentation/checkout/section/widgets/billing_address_form.dart:31-45`
- `lib/presentation/checkout/section/widgets/shipping_address_form.dart:60-68`
- `lib/presentation/checkout/checkout_content.dart:130`

El formulario de envío **sí** comprueba si el usuario ya escribió:

```dart
void prefill(ShippingFormData data) {
  if (_nameCtrl.text.isNotEmpty || _addressCtrl.text.isNotEmpty) return;
```

El de facturación no tiene guarda y sobrescribe los cuatro campos siempre. El checkout lo llama
en un `addPostFrameCallback`.

**Qué nota el usuario:** escribe sus datos de facturación y desaparecen sin aviso, y la
dirección de facturación guardada del pedido anterior pisa lo nuevo.

**Corrección:** replicar la guarda del formulario de envío.

#### CODE-A-33 · `prefill` de envío deja errores de validación obsoletos — **Baja**

- `lib/presentation/checkout/section/widgets/shipping_address_form.dart:60-68`

Asignar `controller.text` no dispara `onChanged`, así que `_postalError`, `_cityError` y
`_phoneError` siguen visibles bajo campos ya rellenos.

**Corrección:** limpiar los errores dentro de `prefill` con un `setState`.

#### CODE-A-34 · `_scrollToTop` está vacío: el error de un campo inferior sale de pantalla — **Baja**

- `lib/presentation/checkout/checkout_content.dart:140-143`

```dart
void _scrollToTop() { }
```

Una validación fallida de un campo inferior no desplaza la vista al error.

**Corrección:** `ScrollController.animateTo` o `GlobalKey` + `Scrollable.ensureVisible`.

#### CODE-A-35 · El error de facturación muestra la etiqueta del campo — **Media**

- `lib/presentation/checkout/checkout_content.dart:59`

```dart
messenger.showSnackLocal(l10n.coBillingNameLabel);
```

Se muestra "Nombre de facturación" como si fuera el error, sin decir qué falla ni dónde.

**Corrección:** un mensaje que nombre el problema y la causa.

#### CODE-A-36 · `activeOrderCount` cuenta los cancelados como activos — **Baja**

- `cuackdra_server/lib/src/profile/profile_endpoint.dart:17-22`

Detalle y corrección en [`Security.md` → `SEC-20`](./Security.md).

#### CODE-A-37 · `cacheBustingConfig` depende del directorio de trabajo — **Media**

- `cuackdra_server/lib/src/cache_busting.dart:7-10`

```dart
fileSystemRoot: Directory(Uri(path: 'web/static').toFilePath())
```

Ruta relativa: si el proceso se lanza desde otro directorio (systemd, Docker, IDE), el
directorio no existe y el web serving falla.

**Corrección:** resolverla desde una ruta absoluta configurable en el arranque.

### A.6 Otros silencios

#### CODE-A-38 · `setNewsOrder` ignora en silencio las noticias ocultas incluidas en `ids` — **Media**

- `cuackdra_server/lib/src/admin/curation_endpoint.dart:209-251`

```dart
final nextPosition = {for (var i = 0; i < uniqueIds.length; i++) uniqueIds[i]: i};
var tail = uniqueIds.length;
for (final article in visible) { ... }
```

Solo itera `visible`. Una noticia oculta incluida en `ids` se valida, consume un índice y nunca
recibe esa posición; además `tail` arranca en `uniqueIds.length`, dejando huecos. El endpoint
devuelve éxito.

**Qué nota el usuario:** el admin reordena, ve el mensaje de éxito y el orden guardado no es el
que eligió.

**Corrección:** rechazar los ids ocultos o aplicarles posición e incluirlos en la reasignación.

#### CODE-A-39 · `updateNews` y `updateProduct` reemplazan la fila completa — **Media**

- `cuackdra_server/lib/src/admin/curation_endpoint.dart:180-193`
- `cuackdra_server/lib/src/admin/staff_endpoint.dart:102`

`db.updateRow` con el objeto enviado por el panel. Dos admins editando el mismo producto: el
último guardado revierte en silencio los cambios del primero.

**Corrección:** update por columnas o control de versión optimista.

#### CODE-A-40 · La ordenación por rating no tiene criterio secundario — **Baja**

- `cuackdra_server/lib/src/admin/staff_endpoint.dart:395-406`

`ORDER BY rating` sin `id`: paginación inestable, la misma página devuelve filas distintas en
dos llamadas.

**Corrección:** añadir `id` como criterio secundario.

#### CODE-A-41 · El panel admin confunde un 500 con "no tienes permisos" — **Media**

- `admin/lib/src/screens/login_screen.dart:90-108`

Tras un login correcto, cualquier `ServerpodClientException` de `listCategories` provoca
`signOutDevice` y `_AdminAccessDenied`.

**Qué nota el usuario:** un corte de red le expulsa de su propia cuenta y le dice que no tiene
permisos.

**Corrección:** comprobar `code` de la excepción antes de interpretarla como falta de permisos.
Detalle en [`Security.md` → `SEC-12`](./Security.md).

#### CODE-A-42 · `resolveServerAsset` duplicado en dos paquetes — **Baja**

- `lib/core/utils/server_asset.dart:11`
- `admin/lib/src/util/assets.dart:115-123`

Dos implementaciones de la misma resolución de rutas relativas. Si divergen, las imágenes
rompen en una sola de las dos apps, sin error de compilación.

**Corrección:** mover la función al paquete compartido.

---

## Parte B — Mejoras que nota el usuario

### B.1 Esqueletos de carga

#### CODE-B-01 · No existe ningún esqueleto de carga en toda la aplicación — **Alta**

Verificado: no hay `skeleton` ni `shimmer` en el proyecto.
`lib/presentation/commons/widgets/cuackdra_image.dart:26-53` solo pinta un bloque azul
estático con icono.

**Qué nota el usuario:** en home, PDP y listas largas ve un spinner vacío sobre un espacio en
blanco, sin silueta de contenido. En móvil la carga percibida es bastante peor.

**Corrección:** crear `lib/presentation/commons/widgets/skeleton/` con `SkeletonBox`,
`SkeletonList` y `SkeletonProductCard`, y reemplazar los `CircularProgressIndicator` a
pantalla completa por esqueletos que respeten la composición real de cada pantalla. Dejar el
spinner solo para reintentos cortos (menos de 300 ms) y para acciones de botón.

Pantallas con spinner a pantalla completa, que son las candidatas:

| Pantalla | Archivo | Esqueleto que falta |
| --- | --- | --- |
| Home | `lib/presentation/home/home_content.dart:16` | 2 filas horizontales de tarjetas + banner |
| PDP | `lib/presentation/pdp/pdp_content.dart:116` | Imagen cuadrada, título, precio y 3 filas de información |
| Detalle de pedido | `lib/presentation/order_detail/order_detail_content.dart:71` | Cabecera con importe y 2 filas de artículo |
| Carrito | `lib/presentation/cart/cart_content.dart:42-45` | 2 filas de artículo con stepper |
| Pedidos | `lib/presentation/orders/orders_content.dart:34-39` | 3 filas de pedido con chip de estado |
| Favoritos | `lib/presentation/favorites/section/widgets/favorites_body.dart:29-35` | Rejilla de 4 tarjetas |
| Resultados de búsqueda | `lib/presentation/search/section/search_results_section.dart:17-45` | Lista de 5 filas de resultado |
| Auth y verificación | `lib/presentation/auth/auth_content.dart`, `verify_code_content.dart:215-223` | Skeleton de formulario (menos crítico) |
| Panel: productos | `admin/lib/src/screens/products_screen.dart:152-153` | Filas de tabla con 4 columnas |
| Panel: pedidos | `admin/lib/src/screens/orders_screen.dart:141-142`, `:163`, `:334-335` | Filas de tabla con chip de estado |

El salto de spinner a contenido es más molesto en escritorio por el tamaño de pantalla: en el
panel conviene un esqueleto de filas al menos para productos y pedidos.

### B.2 Servidor caído y sin conexión

#### CODE-B-02 · El servidor no traduce fallos a nada: el cliente recibe un 500 opaco — **Alta**

- `cuackdra_server/lib/src/search/search_endpoint.dart`, `catalog_endpoint.dart`,
  `orders/order_endpoint.dart` (sin `try/catch`)
- `cuackdra_server/lib/server.dart:14-58` (sin middleware de errores)

**Qué nota el usuario:** cualquier fallo de base de datos llega al móvil como un 500 sin
significado, y el cliente no puede distinguir "no hay red" de "el servidor está roto" de "el
pedido falló".

**Corrección:** middleware global en el servidor que registre la excepción y devuelva un `code`
estable; el cliente mapea `code` a mensaje.

#### CODE-B-03 · El checkout pide datos de tarjeta y los descarta — **Alta**

- `lib/presentation/checkout/section/widgets/payment_method_selector.dart:46-79`
- `lib/presentation/checkout/checkout_content.dart:79-81`

```dart
paymentMethod: switch (method) { ... 'card' ... 'transfer' ... },
```

El selector valida número (15-19 dígitos), caducidad, CVV y titular, y **esos datos nunca se
envían**. No hay integración de pago, y la pantalla de confirmación muestra "pago realizado".

**Qué nota el usuario:** cree que ha pagado con tarjeta cuando no se ha cobrado nada. Además,
pedir datos de tarjeta sin pasarlos a una pasarela de pago es un riesgo de cumplimiento de PCI.

**Corrección:** integrar una pasarela (payment sheet de Stripe o similar) o eliminar el
formulario y mostrar "pendiente de pago".

#### CODE-B-04 · No hay recuperación en las mutaciones — **Alta**

- `ref.invalidate` solo aparece tras operaciones exitosas y como botón "Reintentar"; no hay
  ningún `invalidate` en un `catch`

**Qué nota el usuario:** si una escritura falla, no hay reintento ni reversión optimista: el
botón parece no hacer nada y toca repetir a ciegas.

**Corrección:** centralizar la política de reintento en un helper y aplicarla a lecturas y a
escrituras, con reversión optimista del estado local cuando la mutación falla.

#### CODE-B-05 · Las tarjetas de producto no son accesibles para el lector de pantalla — **Alta**

- `lib/presentation/home/section/widgets/product_card_compact.dart:31-32`
- `lib/presentation/home/section/widgets/product_card_wide.dart:30-31`
- `lib/presentation/search/section/widgets/search_result_card.dart:27-28`
- `lib/presentation/pdp/section/widgets/pdp_hero_sliver.dart:30-31`

Usan `GestureDetector` sin `Semantics(button: true)`, sin `onTap` semántico y sin etiqueta.

**Qué nota el usuario:** con TalkBack o VoiceOver, la navegación por el catálogo, que es el
flujo principal de la app, es inaccesible: el lector anuncia "imagen" sin decir qué es ni qué
hace.

**Corrección:** migrar a `InkWell` o `Card` con
`Semantics(button: true, label: '${product.name}, ${formatPrice(...)}')`.

#### CODE-B-06 · Seis controles táctiles por debajo de 44×44 — **Alta**

| Control | Tamaño | Archivo |
| --- | --- | --- |
| Quitar favorito | 36 px | `lib/presentation/commons/widgets/cuackdra/favorite_button.dart:41-42` |
| Eliminar del carrito | 26 px | `lib/presentation/cart/section/widgets/cart_item_card.dart:83-94` |
| Mostrar contraseña | 40 px | `lib/presentation/commons/widgets/validated_field.dart:226-231` |
| Stepper de cantidad | 34 px | `lib/presentation/commons/widgets/quantity_stepper.dart` |
| Controles 3D | 40 px | `lib/presentation/pdp/section/viewer_3d_section.dart:229-231` |
| `SelectablePill` | ~32 px | `lib/presentation/commons/widgets/selectable_pill.dart:25-53` |

**Qué nota el usuario:** le cuesta acertar el toque y borra artículos o quita favoritos sin
querer.

**Corrección:** `constraints: BoxConstraints(minWidth: 44, minHeight: 44)` en cada control,
con el icono centrado y `visualDensity` colapsado para no alterar la maqueta.

#### CODE-B-07 · Botones de acción sin guarda contra el doble toque — **Alta**

- `lib/presentation/checkout/checkout_content.dart` (enviar pedido)
- `admin/lib/src/screens/login_screen.dart:180` (`onFieldSubmitted` no consulta `_submitting`)
- `lib/presentation/auth/auth_content.dart:171-179` (`_submitGoogle` no marca loading)
- `lib/presentation/commons/widgets/cuackdra/favorite_button.dart`

Varios botones deshabilitan mientras la operación corre, pero no todos, y el teclado o el doble
toque se saltan la guarda.

**Qué nota el usuario:** Double toque y se envían dos peticiones; en el login, varios envíos
seguidos acaban en `tooManyAttempts` con la cuenta bloqueada.

**Corrección:** guarda `_submitting` en el propio manejador del teclado, no solo en el botón.

#### CODE-B-08 · Iconos interactivos sin etiqueta — **Alta**

- `lib/presentation/commons/widgets/screen_app_bar.dart:46-49` (volver atrás)
- `lib/presentation/favorites/favorites_content.dart:24-27`
- `lib/presentation/search/section/widgets/search_header.dart:32-36` (limpiar búsqueda)
- `lib/presentation/cart/section/widgets/cart_item_card.dart:86-93` (borrar artículo)

**Qué nota el usuario:** el lector de pantalla anuncia "botón" sin decir qué hace.

**Corrección:** añadir `tooltip` en todos y `Semantics(label: ...)` donde el icono no lo
exprese.

### B.3 Estados vacíos

#### CODE-B-09 · La búsqueda no tiene estado vacío — **Alta**

- `lib/presentation/search/section/search_results_section.dart:17-45`

La rama de datos no contempla `results.isEmpty`, y no existe cadena localizada de "sin
resultados" en `app_es.arb:230-232`.

**Qué nota el usuario:** el área queda en blanco; concluye que la app falló y reescribe la
consulta.

**Corrección:** `EmptyState` con icono, título y acción de limpiar filtros, reutilizando
`lib/presentation/commons/widgets/empty_state.dart`.

#### CODE-B-10 · Estados vacíos duplicados o improvisados — **Media**

- `lib/presentation/favorites/section/widgets/empty_state.dart:9-51` reimplementa el
  `EmptyState` común.
- `lib/presentation/orders/order_detail_content.dart:76-82` muestra copy de producto
  (`l10n.productUnavailable`) para un pedido, sin reintento ni volver atrás.
- `admin/lib/src/screens/products_screen.dart:163-165` y `orders_screen.dart:152-154` usan
  `Text` plano ("No hay productos.", "No hay pedidos.") sin icono, explicación ni acción.
- `lib/presentation/home/section/novedades_section.dart:21-34`, `mas_vendidos_section.dart:20-32`
  y `cuackticias_section.dart:19-32` dejan el título de sección sobre un hueco vacío si la lista
  no llega.

**Qué nota el usuario:** mensajes que no encajan con la pantalla, y secciones con un hueco sin
explicación debajo del título.

**Corrección:** un único `EmptyState` parametrizado; ocultar la sección completa cuando la lista
viene vacía; copy propio para pedido inexistente con acción de volver.

Carrito, pedidos, PDP y PDP vacío sí están bien cubiertos.

### B.4 Estados de carga y error consistentes

#### CODE-B-11 · Tres implementaciones duplicadas del estado de error — **Media**

- `lib/presentation/search/section/search_results_section.dart:17-45`
- `lib/presentation/profile/section/authenticated_section.dart:27-51`
- `lib/presentation/profile/section/unauthenticated_section.dart:21-45`

Reimplementan spinner, mensaje y botón en vez de usar
`lib/presentation/commons/widgets/error_state.dart:17-47`.

**Qué nota el usuario:** copy y comportamiento de reintento inconsistentes según la pantalla.

**Corrección:** eliminar las tres copias y usar `ErrorState` con el mensaje como parámetro.

#### CODE-B-12 · `ErrorState` no diferencia causas — **Media**

- `lib/presentation/commons/widgets/error_state.dart:9-13`

```dart
return error is SessionRequiredException ? ... : ...;
```

Offline, 500, timeout y error de parseo comparten mensaje.

**Qué nota el usuario:** no sabe si debe esperar, reconectar o reportar el problema.

**Corrección:** añadir `NetworkUnavailable`, `ServerError` y `Timeout` al mapa.

#### CODE-B-13 · Perfil sin reintento y contadores que sustituyen a los datos reales — **Media**

- `lib/presentation/profile/profile_data_content.dart:43` (texto de error sin acción)
- `lib/presentation/profile/section/authenticated_section.dart:88-90`, `:109-111`

Si la carga del carrito o de favoritos falla, se muestra el `cartItemCount` o `favoriteCount` del
perfil, potencialmente desactualizado, sin aviso. El badge y la lista afirman cosas distintas.

**Corrección:** envolver con `ErrorState(onRetry: ...)` y no sustituir datos por contadores
cuando la consulta falla.

#### CODE-B-14 · "0 resultados" durante la carga y el error — **Baja**

- `lib/presentation/search/search_content.dart:21`

```dart
value?.totalCount ?? 0
```

Muestra "0 resultados" mientras carga y también cuando hay error.

**Corrección:** estado idle explícito mientras no hay consulta resuelta.

#### CODE-B-15 · Recomendaciones de favoritos: carga, error y vacío son indistinguibles — **Baja**

- `lib/presentation/favorites/section/widgets/recommendations.dart:23-37`

`valueOrNull` + `SizedBox.shrink()` hacen que los tres estados colapsen en nada, y dispara la
carga desde el `build`.

**Qué nota el usuario:** un fallo de red de las recomendaciones se ve como "no hay
recomendaciones".

**Corrección:** distinguir los tres estados y mover el disparo de la carga al `initState`.

#### CODE-B-16 · Los `FutureBuilder` del panel parpadean a pantalla completa — **Baja**

- `admin/lib/src/screens/orders_screen.dart:141`, `:334`

Cada `setState` que reemplaza `_detail` u `_orders` devuelve el `FutureBuilder` a
`ConnectionState.waiting`, sustituyendo la lista entera por un spinner y perdiendo la posición
de scroll.

**Corrección:** estados de carga y de datos separados, conservando la lista mientras se recarga.

#### CODE-B-17 · Spinners sin rótulo accesible — **Media**

- Las 9 pantallas del punto `CODE-B-01`

**Qué nota el usuario:** TalkBack no anuncia nada; no sabe si la app está trabajando.

**Corrección:** envolver en `Semantics(label: l10n.loadingContent, liveRegion: true)` o usar
`LinearProgressIndicator` con `semanticsLabel`.

### B.5 Accesibilidad y diseño

#### CODE-B-18 · Estado comunicado solo por color — **Media**

- `lib/presentation/commons/widgets/selectable_pill.dart:23-48`

Un filtro sin resultados se atenúa (`AppColors.textMuted`) sin texto, sin
`Semantics(enabled: false)` y sin `onTap` nulo.

**Qué nota el usuario:** con daltonismo no distingue "sin resultados" de "seleccionado".

**Corrección:** añadir `Semantics(enabled: enabled)` y un sufijo textual o un icono.

#### CODE-B-19 · Tipografía por debajo de lo recomendable — **Media**

- `lib/core/theme/app_theme.dart:126` (`labelSmall` global de 10 sp)
- Valores explícitos de 10-11 sp en `checkout_content.dart:190`,
  `shipping_address_form.dart:270`, `:288` y `payment_method_selector.dart` (6 sitios)

**Qué nota el usuario:** le cuesta leer el checkout con baja visión.

**Corrección:** subir el mínimo a 12 sp y eliminar tamaños directos en favor del tema.

#### CODE-B-20 · Contraste insuficiente en varios tokens — **Media**

Calculado sobre los tokens reales de `lib/core/theme/app_colors.dart`:

| Combinación | Ratio | Uso |
| --- | --- | --- |
| `emeraldText` sobre `emeraldSoft` | 3.58:1 | `validated_field.dart:136-151`, además a 10 sp (exige 4.5:1) |
| `outline` sobre superficie | 4.29:1 | `checkout_bottom_bar.dart:50-54`, a 10 sp |
| `textMuted` sobre `surfaceContainer` | 4.10:1 | Varios |

**Corrección:** oscurecer `emeraldText` y `outline`, o subir el tamaño de fuente.

#### CODE-B-21 · `disableAnimations` se respeta en un solo sitio — **Media**

- `lib/presentation/main_screen.dart:19` es el único consumidor de
  `MediaQuery.disableAnimationsOf`. El resto no lo consulta: `detail_tabs.dart:76`,
  `app_router.dart:97`, `segmented_control.dart:65`, `bottom_nav_bar.dart:84`,
  `validated_field.dart:161`, `selectable_pill.dart:27`, `category_chip.dart:21`,
  `payment_method_selector.dart:109`, `:211`.

**Qué nota el usuario:** con la opción de reducir movimiento activada en el sistema, la app
sigue animando.

**Corrección:** helper compartido de duración de animación y condición en cada
`AnimationController` o `AnimatedContainer`.

#### CODE-B-22 · Sin tokens de espaciado ni de radio — **Media**

32 usos literales de `EdgeInsets.all(16)` y 15 de `EdgeInsets.fromLTRB`/`symmetric`; radios
`20`, `999` y `16` repetidos en cada formulario.

**Qué nota el usuario:** no lo nota, pero hace que cualquier ajuste de espaciado global sea
imposible sin tocar 30 sitios.

**Corrección:** `AppSpacing` (4/8/12/16/24/32) y `AppRadius` (8/16/20/full), migrando por
pasos.

#### CODE-B-23 · Colores fuera del sistema de diseño — **Media**

- `lib/presentation/commons/widgets/cuackdra_image.dart:46`, `:50`
- `lib/presentation/checkout/section/widgets/checkout_bottom_bar.dart:34`
- `payment_method_selector.dart:225`, `segmented_control.dart:77`, `color_tint.dart:8`,
  `validated_field.dart:170`

**Corrección:** mover cada valor a `AppColors` y un linter que prohíba `Color(0xFF…)` fuera de
`app_colors.dart`.

#### CODE-B-24 · Riesgo de desbordamiento de texto — **Media**

89 archivos de `lib/presentation` usan `Text(` y solo 10 definen `maxLines` u `overflow`. Caso
confirmado: la insignia de serie dentro de la miniatura del carrito no tiene restricción alguna
y el `Stack` no recorta (`lib/presentation/cart/section/widgets/cart_item_card.dart:45-65`), así
que un nombre de serie largo se desborda fuera de la imagen.

**Qué nota el usuario:** con nombres largos, el texto invade la imagen o salta de línea.

**Corrección:** `maxLines: 1, overflow: ellipsis` en badges y `Flexible` en las filas de precio
y cantidad. El español es un 15-25 % más largo que el inglés, así que el riesgo es real en
checkout y en el panel.

### B.6 Rendimiento percibido

#### CODE-B-25 · `MainScreen` dispara tres peticiones al arrancar, dos en tabs no visitados — **Alta**

- `lib/presentation/main_screen.dart:24-26`

Siempre monta `HomeContent`, `SearchContent` y `ProfileContent`, ocultos con `Opacity` e
`IgnorePointer`.

**Qué nota el usuario:** al arrancar ve la home más lento de lo necesario, y con el servidor
caído el tab de búsqueda nace ya en error sin haberlo abierto.

**Corrección:** `IndexedStack` con construcción diferida por tab, o no montar el contenido
hasta que se abra.

#### CODE-B-26 · La búsqueda se lanza sin consulta — **Media**

- `lib/presentation/search/riverpod/search_provider.dart`

`searchResultsProvider` se dispara con la query vacía al construir el tab.

**Corrección:** no observar el provider mientras la query esté vacía (estado idle).

#### CODE-B-27 · Listas construidas de forma eager — **Media**

- `lib/presentation/cart/cart_content.dart` (items dentro de `ListView(children:)`)
- `lib/presentation/order_detail/order_detail_content.dart:94-99`

Con carritos o pedidos largos se crean todos los subárboles de golpe. Hoy el daño es bajo porque
los volúmenes son pequeños, pero el patrón no escala.

**Corrección:** `ListView.builder` en ambos.

#### CODE-B-28 · Sin caché de decodificación en imágenes — **Media**

- `lib/presentation/commons/widgets/cuackdra_image.dart:26-33`

No se fija `memCacheWidth`, así que `CachedNetworkImage` decodifica a resolución completa en
las listas de productos.

**Qué nota el usuario:** scroll entrecortado y calor en gama baja.

**Corrección:** `memCacheWidth` según el ancho visual declarado.

#### CODE-B-29 · `setState` en cada pulsación de teclado — **Media**

- `lib/presentation/auth/auth_content.dart:258`, `:279`
- `lib/presentation/change_password_content.dart:167`, `:178`, `:199`
- `lib/presentation/commons/widgets/validated_field.dart:65` (propaga el foco al padre)

Cada carácter reconstruye la pantalla completa, y `validated_field` además notifica al padre,
que reconstruye el formulario entero.

**Corrección:** `ValueListenableBuilder` en los subárboles afectados en lugar de `setState`
global.

#### CODE-B-30 · `IntrinsicHeight` en scroll horizontal — **Baja**

- `lib/presentation/home/section/widgets/home_section/home_section_horizontal_scroll.dart:16-24`

Obliga a dos pasadas de layout por elemento en las tres secciones de home.

**Corrección:** `Row` con altura fija o sliver.

---

## 3. Descartados como falsos positivos

Verificados durante esta auditoría para que nadie los investigue:

1. **`_confirmClear` vacía el carrito aunque se cancele el diálogo** — **falso**.
   `lib/presentation/cart/cart_content.dart:112-137` hace `if (confirmed == true)`, así que
   cancelar o descartar el diálogo no borra nada. Lo que sí falta es un `try/catch` alrededor de
   `clearCart` (un fallo de red no se avisa), pero no es una eliminación sin confirmar.
2. **El campo de código OTP envía un código distinto del que se ve** — **falso**.
   `lib/presentation/commons/widgets/otp_field.dart:80-104` concatena los controllers, que son
   exactamente lo que se muestra. El defecto real es menor: al borrar una casilla intermedia
   los dígitos siguientes se quedan, dejando un hueco visual. Recogido en `CODE-A-31`.
3. **La comparación `o.status != 'cancelled'` contra una columna enum está mal** — **falso**.
   `ColumnEnum(..., EnumSerialization.byName)` es una columna de texto, y la comparación es
   correcta.
4. **`notEquals(null)` como "borrar todo"** — **falso**. Es el idioma idiomático de Serverpod y
   genera `IS NOT NULL` (`cuackdra_server/lib/src/admin/admin_endpoint.dart:17`).
5. **`CartEndpoint` tiene una carrera entre invitado y registro** — **falso**. Lo gestiona
   correctamente.

---

## 4. Cobertura de tests

Tests existentes en `test/`: `architecture_test.dart`, `auth_flow_test.dart`, `autofill_test.dart`,
`format_test.dart`, `mock_data_test.dart`, `pdp_empty_content_test.dart`, `repository_test.dart`,
`store_events_test.dart`, `widget_test.dart`.
En `admin/test/`: `formatters_test.dart`, `image_dimensions_test.dart`,
`login_autofill_test.dart`, `product_form_test.dart`, `shelf_editor_navigation_test.dart`.
En `cuackdra_server/test/`: `integration/` y `unit/`.

Áreas sin ninguna cobertura:

- Home, búsqueda, carrito, pedidos, detalle de pedido, favoritos y perfil.
- Todos los estados de carga, error y vacío de esas pantallas.
- Accesibilidad: tamaños de los objetivos táctiles, etiquetas, contraste y orden de tabulación.
- Movimiento reducido.
- En el panel: ninguna prueba de pantalla con red, de paginación ni de error.
- Idempotencia de la creación de pedidos y del toggle de favoritos.

Mínimo viable para cerrar los huecos que importan: un `pumpWidget` por pantalla con el
`FutureProvider` fallando (cubre el bloque B.2 y B.4 entero), pruebas de `Semantics` con
`SemanticsTester` en los seis controles críticos de `CODE-B-05` y `CODE-B-06`, y una prueba de
`expect(find.byType(CircularProgressIndicator), findsNothing)` tras resolver el future de
carga, que es la que blinda `CODE-B-01`.

Nota sobre la estructura: `tool/check_presentation_structure.dart` pasa, pero solo recorre
`lib/presentation` (`:25`, `:167`), de modo que `admin/`, con cuatro archivos de más de 350
líneas, queda sin ninguna verificación estructural. Además el doc-comment de `:23` dice "las
tres reglas" cuando hay cinco.

---

## 5. Mantenibilidad

| Archivo | Líneas | Nota |
| --- | --- | --- |
| `lib/data/repositories/remote/remote_repository.dart` | 749 | Mezcla cliente, auth, suscripciones y mapeo a dominio |
| `admin/lib/src/screens/shelf_editor_screen.dart` | 587 | |
| `lib/presentation/checkout/section/widgets/payment_method_selector.dart` | 582 | 10 métodos |
| `lib/data/repositories/mock_repository.dart` | 541 | |
| `lib/data/mock_data.dart` | 509 | |
| `admin/lib/src/screens/orders_screen.dart` | 467 | Red, paginación y UI en el mismo `State` |
| `admin/lib/src/screens/news_editor_screen.dart` | 379 | |
| `lib/presentation/checkout/section/widgets/shipping_address_form.dart` | 373 | |
| `admin/lib/src/widgets/product_form.dart` | 353 | |
| `lib/presentation/checkout/section/widgets/billing_address_form.dart` | 337 | |
| `lib/presentation/checkout/checkout_confirmation_content.dart` | 308 | |
| `lib/presentation/auth/auth_content.dart` | 292 | 7 métodos |
| `lib/presentation/checkout/checkout_content.dart` | 291 | 7 métodos |

(`lib/l10n/app_localizations.dart` con 2282 y `app_localizations_es.dart` con 1229 son
generados y no son deuda.)

Dos problemas estructurales concretos:

1. **`RemoteAppRepository` mezcla cuatro responsabilidades**: construcción de cliente y sesión
   (`:69-99`), autenticación (`:154-234`), ciclo de vida de suscripciones (`:104-140`) y
   traducción de DTO a dominio más carrito invitado (`:41-58`, `:517-524`). Cualquier cambio
   toca un archivo que toca todo.
   **Corrección:** separar en `AuthRemoteDataSource`, `CatalogRemoteDataSource` y
   `CartRemoteDataSource` más un mapper puro, dejando el repositorio como fachada.
2. **Los formularios de checkout están triplicados**: `shipping_address_form.dart` (373),
   `billing_address_form.dart` (337) y `payment_method_selector.dart` (582) suman 1292 líneas
   con la misma estructura de campos, validaciones, `padding` 16 y radios 20.
   **Corrección:** un `AddressForm` parametrizado por variante.

---

## 6. Hoja de ruta de mejora

> Ejecutada el 2026-12-18; el estado real de cada fila está en la §0. Esta tabla se conserva
> como plan original y estimación de esfuerzo.

Esfuerzo: **S** menos de 1 h · **M** 1-3 h · **L** más de 3 h.

Orden pensado para maximizing impacto por hora de trabajo: primero los quick wins que
cambian lo que el usuario ve, después la infraestructura de estados.

| # | Acción | Hallazgos | Esfuerzo | Impacto |
| --- | --- | --- | --- | --- |
| 1 | Discriminador de error por tipo de excepción en auth (login, registro, invitado, Google, OTP) | `CODE-A-02`, `A-03`, `A-04`, `A-19` | M | Alto: deja de haber bucles de soporte |
| 2 | Mensajes de error honestos en checkout: distinguir `emptyCart` de red, y quitar el `_scrollToTop` vacío | `CODE-A-05`, `A-34`, `A-35` | S | Alto: evita el pedido duplicado |
| 3 | Arranque con `try/catch` y pantalla de error con reintento | `CODE-A-01` | M | Alto: deja de haber pantalla blanca |
| 4 | Resuscripción del stream de eventos con backoff e indicador de "sin conexión" | `CODE-A-11` | M | Alto: datos que dejan de estar obsoletos |
| 5 | Idempotencia en la creación de pedidos y en el toggle de favoritos, con guardas de doble toque | `CODE-A-06`, `A-12`, `A-13`, `A-14`, `B-07` | L | Alto: integridad de pedidos y favoritos |
| 6 | Esqueletos de carga en las 10 pantallas de `CODE-B-01` | `CODE-B-01`, `B-17` | L | Alto: la percepción de velocidad |
| 7 | `EmptyState` único y parámetros, con estado vacío de búsqueda y copy de pedido inexistente | `CODE-B-09`, `B-10`, `B-11`, `B-14`, `B-15` | M | Medio: mensajes coherentes |
| 8 | Accesibilidad del catálogo: `Semantics` en tarjetas, objetivos de 44 px y tooltips | `CODE-B-05`, `B-06`, `B-08`, `B-18` | M | Alto para usuarios con discapacidad |
| 9 | Mapear los errores del servidor a `code` estable y dejar de mostrar excepciones crudas | `CODE-A-10`, `B-02`, `B-04` | M | Medio: mensajes accionables |
| 10 | Paginación real del historial de pedidos y propagar el estado de error | `CODE-A-07`, `A-08` | M | Alto: deja de perder pedidos |
| 11 | Validaciones que hoy solo existen en el cliente: envío, facturación, precio, método de pago, `LIKE` | `CODE-A-23`, `A-24`, `A-25`, `A-28` | M | Medio: datos válidos garantizados |
| 12 | Integrar pasarela de pago o retirar el formulario de tarjeta | `CODE-B-03` | L | Crítico: honestidad del checkout |
| 13 | Arreglos de ciclo de vida: `mounted` tras `await`, controllers en `State`, `signOut` esperado | `CODE-A-21`, `A-22`, `A-30` | S | Medio: sin crashes por disposed |
| 14 | Carga diferida de las tres pestañas del shell y estado idle en búsqueda | `CODE-B-25`, `B-26` | S | Medio: arranque más rápido |
| 15 | Tokens de espaciado y radio, colores al sistema, contraste y tipografía mínima de 12 sp | `CODE-B-19`, `B-20`, `B-22`, `B-23` | M | Medio: consistencia visual |
| 16 | `memCacheWidth`, `ListView.builder`, `ValueListenableBuilder` en vez de `setState` global | `CODE-B-27`, `B-28`, `B-29`, `B-30` | M | Medio: scroll fluido |
| 17 | Movimiento reducido respetado en todas las animaciones | `CODE-B-21` | S | Medio: accesibilidad |
| 18 | Dividir `RemoteAppRepository` y unificar los tres formularios de checkout | Sección 5 | L | Bajo: mantenibilidad |
| 19 | Extender el checker estructural a `admin/` y corregir su doc-comment | Sección 4 | S | Bajo: previene regresiones |
| 20 | Tests de estados de carga, error y vacío; `Semantics`; idempotencia | Sección 4 | M | Medio: blinda todo lo anterior |

Las acciones 1, 2, 3, 13, 14 y 17 son las de mejor relación esfuerzo/impacto de la lista, y
ninguna toca arquitectura. Las acciones 5, 6, 12 y 18 son las que requieren más trabajo y conviene
planificarlas aparte.
