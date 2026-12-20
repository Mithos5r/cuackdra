# Auditoría de seguridad

Revisión estática del repositorio `<REPO_ROOT>`
(storefront `lib/`, panel de administración `admin/`, servidor Serverpod `cuackdra_server/`,
cliente generado `cuackdra_client/`).

- **Fecha de la auditoría:** 2026-09-27.
- **Estado de remediación verificado:** 2026-12-18 (sección 0). Los hallazgos siguientes se
  conservan como registro histórico; **la sección 0 es la fuente de verdad sobre lo que hoy
  está corregido, mitigado o todavía abierto**.
- **Método original:** lectura de código y búsquedas sobre el árbol de trabajo. No se ejecutó
  la aplicación, ni el servidor, ni la base de datos, ni los tests. No se modificó ningún
  archivo.
- **Método de la remediación:** lectura del código resultante y ejecución de `flutter analyze`,
  `flutter test`, `dart analyze` y `dart test` en todos los paquetes del workspace (ver
  `docs/Code_improve.md` §0 para las cifras).
- **Alcance del estado:** los cambios siguen **sin commitear**; el árbol de trabajo incluye el
  WIP preexistente. Los hallazgos describen lo que hay en disco, no `HEAD`.
- **Convención:** cada hallazgo lleva ID estable (`SEC-nn`), severidad, `archivo:línea`,
  evidencia, impacto y corrección propuesta. Se marca explícitamente lo que se **verificó**,
  lo que queda **por verificar** y lo que se descartó como **falso positivo**.

Severidades: **Crítico** (bloquea salida a producción) · **Alto** · **Medio** ·
**Bajo** · **Info**.

---

## 0. Estado de remediación (2026-12-18)

| ID | Estado | Evidencia en el árbol actual |
| --- | --- | --- |
| `SEC-01` | **Mitigado en repo / rotación externa pendiente** | `RELEASE.md` §5 prohíbe copiar claves de `development`; la CI genera secretos aleatorios por job. La clave ya versionada debe rotarse y purgarse del historial si el repo se publica. |
| `SEC-02` | **Parcial** | `lib/core/config/demo_account.dart` lee `DEMO_EMAIL`/`DEMO_PASSWORD` por `dart-define`; el seed lee `passwords.yaml`/`CUACK_DEMO_*` y solo usa el par conocido en `test`. `passwords.yaml` de desarrollo sigue con la cuenta demo; rotarla tras la demo y no publicarla. |
| `SEC-03` | **Mitigado en repo / rotación externa pendiente** | `RELEASE.md` §5 pide un `googleClientSecret` propio por entorno. El secreto de desarrollo sigue en el fichero local ignorado y sus `redirect_uris` solo sirven para localhost. |
| `SEC-04` | **Mitigado en repo / rotación externa pendiente** | `cuackdra_server/docker-compose.yaml` exige `CUACK_DEV_DB_PASSWORD`/`CUACK_TEST_DB_PASSWORD`; `cuackdra_server/.env.example` documenta el fichero ignorado; la CI usa un contenedor efímero con `trust`. Las contraseñas antiguas del historial deben rotarse. |
| `SEC-05`, `SEC-06`, `SEC-11` | **Resuelto** | `cuack_auth_endpoint.dart` devuelve un token opaco (`_newOpaqueToken`), guarda la contraseña en `PendingRegistration` y la recupera por token; el cliente ya no conserva ni reenvía la contraseña. Añadido `resendRegistrationCode`. |
| `SEC-07` | **Resuelto** | `catalog_endpoint.dart`, `search_endpoint.dart` y `staff_endpoint.dart` devuelven una página vacía si el slug no existe, sin sustituir el predicado `published`. La búsqueda además conserva el filtro de texto y escapa comodines. |
| `SEC-08` | **Pendiente — bloquea release** | `initialize_cuack_auth.dart` **no escribe códigos en logs de producción**; sigue sin haber envío real de email (falta proveedor/credenciales SMTP2GO) y en producción solo se muestra un aviso genérico. Registro y reset son inservibles hasta integrarlo. Ver `RELEASE.md` §4. |
| `SEC-09` | **Resuelto en código / CI pendiente** | `lib/main.dart` usa `defaultValue: kDebugMode` y aborta el bootstrap si `MOCK=true` con `kDebugMode == false`; Firebase/Google solo se inicializan en modo real; `GOOGLE_SERVER_CLIENT_ID` ya no tiene valor hardcodeado. Falta el job de build web release que lo fuerce (ver `ci.yml`). |
| `SEC-10` | **Resuelto** | `admin_endpoint.dart` exige `requireAdmin(session)` en `development`, limita `seedDemoUser` a `test` sin sesión (fixture) y devuelve `seedOnlyInDevelopment` en otros modos. |
| `SEC-12` | **Resuelto** | `admin_guard.dart` distingue `adminNotConfigured` de `notAdmin`; el panel traduce ambos con `adminErrorMessage` en vez de tratar cualquier excepción como falta de permisos. |
| `SEC-13` | **Parcial** | `allowedOrigins` configurado en development/staging/production; el WebSocket ya no declara `allowAnyOrigin`. Los valores de producción siguen siendo placeholders (`examplepod.com`): sustituir por el dominio real. |
| `SEC-14` | **Parcial** | `shared/rate_limit.dart` añade un limitador DB por IP/usuario en catálogo, búsqueda, carrito, pedidos, auth y eventos, desactivado en `test` salvo `enforceInTest: true`. El rate limiting de borde (Cloudflare) sigue siendo tarea operativa. |
| `SEC-15` | **Mayormente resuelto** | `staff_endpoint.dart` valida rango de precio, longitudes, magic bytes y tope de 8 MB en imágenes (las dimensiones solo se miden en el panel); `order_endpoint.dart` valida longitudes de envío/facturación, método de pago y clave de idempotencia; `search_endpoint.dart` escapa `%`, `_` y `\` de `LIKE`. El servidor todavía acepta `card` por compatibilidad con tests; el cliente solo ofrece transferencia. |
| `SEC-16` | **Parcial** | `SecurityHeadersMiddleware` se monta globalmente en `server.dart` (HSTS cuando `publicScheme == https`). CSP/HSTS en el proxy de producción siguen siendo tarea operativa. |
| `SEC-17` | **Resuelto** | `PublicImagesRoute` añade `X-Content-Type-Options: nosniff` y usa `max-age=86400` en vez de `immutable`. |
| `SEC-18` | **Resuelto** | `uploadProductImage` usa `productId` para actualizar `Product.imageUrl` y borrar la imagen previa. Queda sin recolección automática el huérfano creado antes del swap. |
| `SEC-19` | **Resuelto** | `config/test.yaml` usa `localhost` y admite `SERVERPOD_DATABASE_HOST` (en CI/local se inyecta por entorno). |
| `SEC-20` | **Resuelto** | `profile_endpoint.dart` excluye `delivered` **y** `cancelled` de `activeOrderCount`. |
| `SEC-21` | **Parcial** | La credencial demo ya no está en el bundle del cliente ni en docs de uso; sigue en `passwords.yaml` local y en fixtures de test. Rotar tras cada demo. |
| `SEC-22` | **Resuelto** | Protocolo regenerado: `endpointRefLookup` incluye `storeEvents` (`cuackdra_client/lib/src/protocol/client.dart:1250+`). |
| `SEC-23` | **Sin cambios** | Resultado negativo se mantiene: no hay sinks HTML, `dart:html`, `url_launcher` ni redirecciones abiertas. |

**Bloqueos reales para producción tras la remediación:** (1) entrega de email (`SEC-08`,
depende de SMTP2GO), (2) rotación/purgado de secretos ya expuestos (`SEC-01`, `SEC-03`,
`SEC-04`), (3) dominios y CSP/HSTS/rate limiting en el borde (`SEC-13`, `SEC-14`, `SEC-16`),
y (4) el build web de release con `MOCK=false` enforceado en CI (`SEC-09`).

---

## 1. Veredicto: ¿se expone si eres admin y puede el cliente modificarlo?

**Respuesta corta: no.** El estado de administrador no viaja al cliente, y el cliente no tiene
ninguna vía para concederse ese estado. La frontera de confianza está bien puesta.

Evidencia verificada:

| Control | Veredicto | Evidencia |
| --- | --- | --- |
| ¿El rol viaja al cliente? | **No** | `AuthSuccess` solo expone `token`, `tokenExpiresAt`, `refreshToken`, `authUserId` y `scopeNames`. No hay ningún campo de rol ni de admin. `AuthUser` y `ServerUser` tampoco lo tienen. No existen columnas de rol en las migraciones. |
| ¿El front decide algo por rol? | **No** | No hay `isAdmin`, `roleName` ni lectura de claims en `lib/` ni en `admin/lib/`. El panel es una aplicación Flutter Web separada, sin ninguna ruta `/admin` en el storefront. |
| ¿La identidad viene del cliente? | **No** | Ningún endpoint acepta `userId`, `authUserId` ni `serverUserId` como parámetro. La única identidad suministrada es `anonymousId` en los seis métodos de carrito, y el usuario servidor se deriva de `session.authenticated` (`cuackdra_server/lib/src/shared/server_user_utils.dart`). |
| ¿La autorización de admin es robusta? | **Sí** | `requireAdmin` exige sesión, comprueba el email del perfil contra una allowlist y compara en minúsculas. Está aplicado en `curation_endpoint.dart`, `staff_endpoint.dart` y `store_events_endpoint.dart`. Además hay tests que cubren los tres casos: no autenticado, autenticado no-admin y admin permitido (`cuackdra_server/test/integration/staff_test.dart:62-106`). |
| ¿El panel protege sus rutas? | **Servidor sí, UI no del todo** | Las pantallas del panel cargan datos al abrirse y fallan con `notAdmin` si la sesión no es admin. La UI no verifica el rol al restaurar sesión, así que un usuario normal con sesión válida vería errores en cada pantalla. La autorización no depende de esto. |
| ¿Los precios los decide el cliente? | **No** | `order_endpoint.dart` los obtiene de la tabla `Product`; no se acepta ningún precio desde el cliente. |
| ¿Hay IDOR en pedidos? | **No** | `order_endpoint.dart:155-160` filtra por `id` **y** `serverUserId`. |

Tres matices donde sí hay que poner atención (no rompen el diseño, pero son puntos donde una
equivocación se convierte en agujero):

1. **`MOCK` ya no se activa por defecto en release/profile** (`lib/main.dart:89-95`): en debug
   sigue siendo cómodo trabajar sin servidor, pero una build no-debug aborta si recibe
   `MOCK=true`. Queda por enforcearlo en CI (`SEC-09`).
2. **`admin.seed` y `admin.seedDemoUser` ya exigen sesión admin en `development`**; solo `test`
   permite el seed sin sesión como fixture de integración (`SEC-10`).
3. **La allowlist de admin distingue "sin configurar" de "sin permisos"**: responde
   `adminNotConfigured` si falta `adminEmails`/`CUACK_ADMIN_EMAILS`, y `notAdmin` si el email no
   está en la lista (`SEC-12`).

**Conclusión de esta sección:** la lógica de permisos está bien diseñada, no hay vía de
elevación de privilegios desde el cliente y los tres matices anteriores están mitigados en el
código actual. Los problemas que aún bloquean producción son el **envío real de email**
(`SEC-08`), la **rotación de secretos ya versionados** (`SEC-01`, `SEC-03`, `SEC-04`) y la
**configuración operativa del borde** (`SEC-13`, `SEC-14`, `SEC-16`).

---

## 2. Resumen

| Severidad | Cantidad | IDs |
| --- | --- | --- |
| Crítico | 5 | `SEC-01`, `SEC-02`, `SEC-04`, `SEC-05`, `SEC-09` |
| Alto | 3 | `SEC-07`, `SEC-11`, `SEC-12` |
| Medio | 6 | `SEC-08`, `SEC-15`, `SEC-13`, `SEC-14`, `SEC-16`, `SEC-17` |
| Bajo | 5 | `SEC-03`, `SEC-18`, `SEC-19`, `SEC-20`, `SEC-21` |
| Info | 4 | `SEC-06`, `SEC-10`, `SEC-22`, `SEC-23` |

> Esta tabla es el estado **original** de la auditoría. El estado actual está en la §0.

Los cinco riesgos que atendí antes de exponer el sistema (estado original; resueltos salvo
los tres que siguen abiertos, ver §0):

1. `SEC-01` — la clave privada de firma JWT está versionada y la guía de release indica
   copiarla a producción.
2. `SEC-02` — credenciales del admin demo dentro del bundle web y del seed.
3. `SEC-04` — contraseñas de PostgreSQL versionadas en dos sitios más, con rol superusuario.
4. `SEC-09` — `MOCK` con `defaultValue: true`: una build de release sin el flag arranca con
   datos falsos y sin backend.
5. `SEC-05` — la contraseña del usuario viaja en claro dentro del `registerToken`.

---

## 3. Hallazgos

### 3.1 Secretos y credenciales

#### SEC-01 · Clave de firma JWT versionada y reutilizable en producción — **Crítico**

- `RELEASE.md:65`
- `.github/workflows/ci.yml:76`
- `cuackdra_server/config/passwords.yaml:24` (development), `:33` (test)

La guía de despliegue instruye explícitamente a copiar las claves del bloque `development`:

```markdown
- [ ] Generarlas (longitud ≥32, base64): las puedes copiar del bloque `development`
  (valores en el fichero local, **no versionado**) o generar nuevas
```

Ese valor ya está en Git y es byte-idéntico en los tres sitios:

```yaml
jwtHmacSha512PrivateKey: '<REDACTED_SECRET_VALUE>'
```

**Impacto:** si se sigue la guía, la clave de firma de producción es un valor público. Con ella
se falsifican los JWT de `serverpod_auth_idp` y se puede impersonar cualquier `authUserId`,
incluido un admin de la allowlist, saltándose contraseña, segundo factor y rate limiting.

**Corrección:**
- Quitar de `RELEASE.md` la opción de copiar claves de `development` a `production`.
- Generar siempre con `openssl rand -base64 32` por entorno.
- Rotar la clave expuesta. Si el repositorio se ha publicado alguna vez, purgar el historial.

#### SEC-02 · Credenciales del admin demo compiladas en el cliente — **Crítico**

- `lib/core/config/demo_account.dart:5-6`
- `cuackdra_server/lib/src/seed/seed_data.dart:787-788`
- `admin/tool/admin_smoke.dart:118-119`
- `cuackdra_server/test/integration/staff_test.dart:12-13`
- `cuackdra_server/test/integration/curation_test.dart:13-14`

```dart
static const email = 'duck@maspato.es';
static const password = '<DEMO_PASSWORD_REDACTED>';
```

**Matiz importante, verificado:** el email está en la allowlist de admin **solo en
`development` y `test`** (`passwords.yaml:27` y `:36`). En `staging` (`:40`) y `production`
(`:45`) la clave `adminEmails` no existe o está comentada, así que la lista se resuelve vacía y
`requireAdmin` rechaza a todos. Es un *fail-closed* correcto.

**Impacto:** cualquiera que descargue la web o lea el repositorio obtiene credenciales válidas
contra `development` y `test`, donde dan **administración completa**. Contra producción fallan,
salvo que alguien añada ese email a `CUACK_ADMIN_EMAILS`.

**Corrección:** rotar la contraseña; no sembrar cuentas con contraseña conocida en entornos
alcanzables; inyectar el par como secreto en lugar de compilarlo; no sembrar la cuenta de admin
salvo petición explícita durante el setup.

#### SEC-03 · `googleClientSecret` reutilizable desde desarrollo — **Bajo**

- `cuackdra_server/config/passwords.yaml:25` (development), `:34` (test)
- `RELEASE.md:64-65`

El fichero está correctamente ignorado por Git, pero `RELEASE.md:64-65` indica copiar también
el `client_secret` de Google desde `development`.

**Impacto:** si se copia, se expone el secreto OAuth del flujo de login. Agravante: los
`redirect_uris` del secreto solo incluyen `http://localhost:8080/auth/google/callback`, así que
el login con Google está limitado a localhost y no es funcional en producción tal como está.

**Corrección:** un secreto OAuth propio por entorno; la guía nunca debe sugerir copiarlo.

#### SEC-04 · Contraseñas de PostgreSQL versionadas con rol superusuario — **Crítico**

- `cuackdra_server/docker-compose.yaml:10` (development), `:23` (test)
- `.github/workflows/ci.yml:44`, `:60`, `:73`
- `cuackdra_server/config/passwords.yaml:20` (development), `:30` (test)

```yaml
POSTGRES_PASSWORD: "<REDACTED_SECRET_VALUE>"   # == passwords.yaml:20
POSTGRES_PASSWORD: "<REDACTED_SECRET_VALUE>"   # == passwords.yaml:30
```

**Impacto:** credenciales de base de datos de desarrollo y test en el historial de Git, además
con el usuario `postgres` (superusuario). Si el Compose se levanta en una red alcanzable,
cualquier PostgreSQL externo con esa contraseña acepta la conexión.

**Corrección:** mover a `env_file` o `.env` ignorado; crear un rol de aplicación sin
superusuario; rotar ambas contraseñas.

### 3.2 Exposición de datos

#### SEC-05 · La contraseña del usuario viaja en claro dentro del token de registro — **Crítico**

- `cuackdra_server/lib/src/auth/cuack_auth_endpoint.dart:26-29`

```dart
// Encode accountRequestId + password so the client can pass them back.
return '$accountRequestId:$password';
```

El "token" es literalmente `requestId:contraseña`. El cliente lo conserva en memoria
(`lib/presentation/auth/riverpod/pending_register.dart:4-14`) y lo reenvía al verificar el
código (`verify_code_content.dart`).

**Impacto:** el secreto viaja dos veces por el cable y queda dentro de una cadena llamada
"token", con alta probabilidad de acabar en logs de crash o de analítica. Compromete la
contraseña de todas las cuentas que usan registro por email.

**Corrección:** el servidor debe devolver un token opaco y aleatorio; la contraseña solo viaja
en la primera petición.

#### SEC-06 · El token de registro se parsea sin validar — **Info**

- `cuackdra_server/lib/src/auth/cuack_auth_endpoint.dart:40`, `:56`

```dart
final parts = token.split(':');
final accountRequestId = UuidValue.fromString(parts[0]);
```

**Impacto:** un token mal formado produce `RangeError` o excepción de parseo y termina en un
500 con stack en el log, en lugar de un 401 limpio. Además, una contraseña que contenga `:` se
trunca en el registro y el usuario queda con una contraseña distinta de la que cree.

**Corrección:** con el token opaco de `SEC-05` desaparece el parseo. Mientras tanto, validar
longitud y formato antes de indexar.

#### SEC-07 · Slug de categoría desconocido devuelve los productos despublicados — **Alto**

- `cuackdra_server/lib/src/catalog/catalog_endpoint.dart:28-29`
- `cuackdra_server/lib/src/search/search_endpoint.dart:36-40`
- `cuackdra_server/lib/src/admin/staff_endpoint.dart` (mismo patrón)

```dart
if (category == null) {
  where = (t) => t.published.equals(false);
}
```

Cuando la categoría no existe, el filtro **se sustituye** por `published = false`.

**Impacto:** dos consecuencias distintas, ambas verificadas por lectura:
1. Cualquier cliente puede pedir el catálogo con un slug inexistente y recibir **productos sin
   publicar**, es decir, el catálogo privado del negocio.
2. En búsqueda, como el `where` se reemplaza entero, además se **descarta el predicado de
   texto**: una búsqueda con categoría desconocida deja de filtrar por nombre y devuelve todo lo
   no publicado.

**Corrección:** si la categoría no existe, devolver lista vacía (o un `unknownCategory`). Nunca
cambiar `published` como reacción a un slug inválido.

### 3.3 Autenticación y autorización

#### SEC-08 · Códigos de verificación y reset solo se escriben en el log — **Medio**

- `cuackdra_server/lib/src/auth/initialize_cuack_auth.dart:13-15`, `:25-27`
- `cuackdra_server/config/test.yaml:41-43`

```dart
session.log('[Cuackdra][Mailbox] Código de registro para $email: $verificationCode');
```

No hay envío de email. `RELEASE.md:59` lo reconoce como pendiente. En `test.yaml` los logs son
persistentes (`persistentEnabled: true`).

**Impacto:** en un entorno con logs accesibles, cualquiera puede leer los códigos y completar
la verificación o el reset de contraseña de cualquier cuenta, es decir, tomar el control de
la cuenta. Hoy el flujo de registro es inservible salvo por log, así que el riesgo es doble:
inseguro por diseño e inutilizable en la práctica.

**Corrección:** integrar el envío real antes de exponer; desactivar `persistentEnabled` en
producción o restringir el acceso a los logs.

#### SEC-09 · `MOCK` activado por defecto: el cliente decide estar autenticado — **Crítico**

- `lib/main.dart:34-39`
- `lib/data/repositories/mock_repository.dart:148-155`, `:166-176`

```dart
const useMocks = bool.fromEnvironment('MOCK', defaultValue: true);
```

El repositorio mock mantiene la sesión en memoria y valida contra un mapa local, así que
`signInAsGuest()` y el login funcionan sin servidor.

**Impacto:** cualquier build sin `--dart-define=MOCK=false` arranca con autenticación 100 %
local y la UI muestra pedidos, favoritos y perfil sin tocar el servidor. `RELEASE.md:95` sí pasa
el flag, pero **no hay ningún job en CI que construya la web de release ni verifique el flag**,
así que nada lo fuerza. El usuario ve precios y stock falsos creyendo que son reales.

**Corrección:** `defaultValue: false`; abortar el arranque si se combina con `kReleaseMode`;
añadir un job de CI que construya la web y falle si el flag no está; y un banner visible en la
app cuando hay mocks.

#### SEC-10 · Endpoints de escritura sin autenticación: `admin.seed` y `admin.seedDemoUser` — **Info**

- `cuackdra_server/lib/src/admin/admin_endpoint.dart:14-35`
- `cuackdra_server/tool/smoke_remote.dart:39`

```dart
if (session.server.runMode != 'development' && session.server.runMode != 'test') {
  throw CuackServerException(code: 'devOnly');
}
```

El único control es el `runMode`. **No hay comprobación de sesión.** `seed` borra la tabla de
pedidos y vuelve a sembrar catálogo y datos de demo. La propia herramienta de smoke lo invoca
sin autenticar, como patrón previsto.

**Impacto:** en `development` y `test`, un atacante anónimo puede invocar `admin.seed` por HTTP
y destruir los pedidos. En producción falla cerrado, lo cual es correcto.

**Corrección:** exigir también `requireAdmin` en desarrollo, o excluir estos endpoints del build
de producción con compilación condicional.

#### SEC-11 · La contraseña en claro se propaga hasta el cliente — **Alto**

- `cuackdra_server/lib/src/auth/cuack_auth_endpoint.dart:16-29`
- `lib/presentation/auth/riverpod/pending_register.dart:4-14`
- `lib/presentation/auth/verify_code_content.dart` (reenvío)

Detalle de `SEC-05` que afecta también al cliente: la contraseña se conserva en el estado de
Riverpod entre la pantalla de registro y la de verificación, y se reenvía en claro.

**Corrección:** con el token opaco de `SEC-05` el cliente deja de conservar el secreto.

#### SEC-12 · Allowlist de admin vacía produce un diagnóstico engañoso — **Alto**

- `cuackdra_server/lib/src/shared/admin_guard.dart:11-13`, `:32-34`

```dart
final raw = session.serverpod.getPassword('adminEmails') ??
    Platform.environment['CUACK_ADMIN_EMAILS'];
if (raw == null || raw.trim().isEmpty) return const [];
...
if (email == null || !adminEmails(session).contains(email)) {
  throw CuackServerException(code: 'notAdmin');
}
```

Si ni la password ni la variable de entorno están definidas, la allowlist queda vacía y **toda**
la consola responde `notAdmin`.

**Impacto:** es *fail-closed* (correcto desde el punto de vista de seguridad), pero el operador
ve un error de permisos en lugar de "falta configurar `adminEmails`", que es el fallo más
probable en un despliegue nuevo. En el panel, `login_screen.dart:90-108` interpreta cualquier
`ServerpodClientException` como falta de permisos, así que un 500 de red expulsa al usuario de
su propia cuenta y le dice que no es admin.

**Corrección:** distinguir `adminNotConfigured` de `notAdmin`, y en el panel no tratar un error
de servidor como falta de permisos.

### 3.4 Validación de entrada y configuración de despliegue

#### SEC-13 · `allowedOrigins` sin configurar en ningún entorno — **Medio**

- `cuackdra_server/config/production.yaml`, `staging.yaml`, `development.yaml`
- `RELEASE.md:53` (tarea pendiente)

Serverpod trata `null` como "no rechazar ningún origen", y el WebSocket va además con
`allowAnyOrigin: true`.

**Impacto:** cualquier origen web puede invocar la API. Hoy el daño real es limitado porque la
autenticación viaja en la cabecera `Authorization` y no en cookies, así que un sitio hostil no
puede robar la sesión; pero todos los endpoints públicos (catálogo, búsqueda, carrito invitado,
auth) quedan invocables cross-origin, y cualquier futuro `authCookie` habilitaría CSRF de
inmediato.

**Corrección:** fijar `allowedOrigins` a los dominios reales antes de exponer;
`allowAnyOrigin: false`; HSTS en el borde.

#### SEC-14 · Rate limiting solo heredado del Email IDP — **Medio**

- `cuackdra_server/SERVERSIDE.md:943-951` documenta los límites heredados
- No hay ningún límite propio en `cuackdra_server/lib/`

Quedan sin cubrir `cuackRefreshJwtTokens` y el flujo de Google IDP, además de los endpoints
públicos de lectura, que son amplificables.

**Corrección:** rate limiting en el borde (Cloudflare ya está contemplado en `RELEASE.md:49`) y
límites explícitos por endpoint sensible.

#### SEC-15 · Validaciones de entrada ausentes en el servidor — **Medio**

- `cuackdra_server/lib/src/admin/staff_endpoint.dart:148-155`, `:162-168`, `:201-205`
- `cuackdra_server/lib/src/orders/order_endpoint.dart:17-29`
- `cuackdra_server/lib/src/search/search_endpoint.dart:25`
- `admin/lib/src/widgets/product_form.dart:102-103` (el precio solo se valida en el panel)

Cuatro casos confirmados:

1. **Subida de imágenes sin validar contenido ni tamaño.** Solo se comprueba que no esté vacío y
   que la extensión esté en `jpg/jpeg/png/webp`. No se validan *magic bytes*, ni dimensiones, ni
   tamaño: el límite de 8 MB existe únicamente en el cliente
   (`admin/lib/src/util/assets.dart:106`). El `contentType` se deduce de la extensión que envía
   el cliente. Una llamada directa a la API sube archivos de tamaño arbitrario (agotamiento de
   memoria) y un fichero arbitrario renombrado a `.png` se almacena y se sirve como `image/png`.
2. **`priceCents` solo se valida en el cliente.** `createProduct` y `updateProduct` no comprueban
   rango.
3. **Método de pago y bloques de dirección son cadenas libres**, sin enum cerrado ni límites de
   longitud.
4. **La búsqueda no escapa los comodines de `LIKE`:** `final pattern = '%$q%'`. Buscar `%`
   devuelve el catálogo entero.

**Corrección:** validar tipo y tamaño de imagen en el endpoint; validar rangos de precio;
convertir el método de pago a enum; escapar `LIKE` explícitamente.

#### SEC-16 · Cabeceras de seguridad ausentes en el servidor web — **Medio**

- `cuackdra_server/lib/src/web/widgets/built_with_serverpod_page.dart`
- No hay configuración de nginx, Caddy ni Traefik en el repositorio (solo `firebase.json`)

Sin CSP, HSTS ni `X-Frame-Options`.

**Corrección:** configurarlas en el proxy al definir el dominio (`RELEASE.md:47-53`).

#### SEC-17 · `public_images_route` sirve sin `nosniff` y con caché inmutable — **Medio**

- `cuackdra_server/lib/src/web/routes/public_images_route.dart:58-62`

Solo se construye `Cache-Control`, y es `immutable` de por vida.

**Impacto:** quedan activos los mecanismos de sniffing MIME del navegador (agravado por
`SEC-18`) y una imagen subida por error no se puede corregir nunca.

**Corrección:** añadir `X-Content-Type-Options: nosniff` y reconsiderar `immutable`.

### 3.5 Otros

#### SEC-18 · `uploadProductImage` acepta un `productId` que nunca usa — **Bajo**

- `cuackdra_server/lib/src/admin/staff_endpoint.dart:140-180`

```dart
Future<String> uploadProductImage(Session session, ByteData bytes, String extension,
    {String? productId})
```

El parámetro se declara y no se usa en el cuerpo. Cada subida crea `images/<uuid>.<ext>` y nada
borra la imagen anterior cuando el panel sustituye una foto.

**Impacto:** el parámetro sugiere una limpieza que no ocurre; el almacenamiento crece sin límite
y las imágenes huérfanas se acumulan.

**Corrección:** borrar la imagen previa al reemplazar, o implementar recolección de basura.

#### SEC-19 · IP interna de la LAN versionada — **Bajo**

- `cuackdra_server/config/test.yaml:33` → `host: 192.168.1.100`

Expone una topología interna. Parametrizar por variable de entorno.

#### SEC-20 · Contadores de perfil que cuentan pedidos cancelados como activos — **Bajo**

- `cuackdra_server/lib/src/profile/profile_endpoint.dart:17-22`

```dart
final activeCount = await Order.db.count(session,
    where: (t) => ~t.status.equals(OrderStatus.delivered));
```

"Todo lo que no está entregado" incluye `cancelled`. Un usuario con cinco pedidos cancelados ve
"5 pedidos activos". Compárese con `curation_endpoint.dart:111`, que sí excluye `cancelled`.

**Corrección:** excluir también `cancelled`.

#### SEC-21 · Contraseña del admin demo reutilizada en la documentación de demo — **Bajo**

- `DEMO_PLAN.md` y el seed comparten el mismo par que `SEC-02`. Si la demo se publica, las
  credenciales son públicas por diseño. Marcar la cuenta como de un solo uso y rotarla tras la
  demo.

#### SEC-22 · Cliente generado inconsistente: `endpointRefLookup` incompleto — **Info**

- `cuackdra_client/lib/src/protocol/client.dart:1165` declara `storeEvents`
- `cuackdra_client/lib/src/protocol/client.dart:1170-1187` no lo incluye en `endpointRefLookup`

No es seguridad, pero afecta a la invalidación de caché en vivo que el panel admin usa para
recatalogar. Regenerar el protocolo y verificar el enrutado de streams.

#### SEC-23 · Resultado negativo: sin XSS ni redirección abierta — **Info**

Se buscó en `lib/` y `admin/lib/` y **no hay coincidencias**: `innerHtml`, `unsafeHtml`,
`dart:html`, `package:web`, `Html(`, `HtmlWidget` y `javascript:`. No hay dependencia de
`url_launcher` ni uso de `launchUrl`. Las URLs de imagen del seed son relativas y no se
renderizan como documento.

`lib/main.dart:41-49` expone la API key y el App ID de Firebase y el
`GOOGLE_SERVER_CLIENT_ID`: son identificadores de cliente públicos por diseño, limitados por
*HTTP referrer* y SHA-1/SHA-256. No es un hallazgo.

---

## 4. Controles que sí funcionan

Resultado negativo de la auditoría, recopilado para que nadie los "arregle" por error:

| # | Control | Evidencia |
| --- | --- | --- |
| A | La identidad nunca viene del cliente | Ningún endpoint acepta `userId`/`authUserId`; única entrada `anonymousId` en carrito; usuario derivado de `session.authenticated` |
| B | `requireAdmin` es *fail-closed* y está bien aplicado | Sesión obligatoria, email en allowlist, comparación en minúsculas, y tests de los tres casos |
| C | El estado admin no se serializa al cliente | `AuthSuccess`, `AuthUser` y `ServerUser` sin campos de rol; sin columnas de rol en migraciones |
| D | El front no puede concederse el rol | Sin `isAdmin`/`roleName`/claims en cliente ni panel; sin rutas `/admin` en el storefront |
| E | Sin JWT persistido en el bundle web | `lib/data/repositories/remote/remote_storage.dart:36-58` persiste solo `tokenExpiresAt`; el token se re-emite al arrancar |
| F | Los precios se recalculan en servidor | `order_endpoint.dart` los toma de `Product`; no se acepta precio del cliente |
| G | Los pedidos se filtran por propietario | `order_endpoint.dart:155-160` filtra por `id` + `serverUserId` |
| H | Borrado de producto es *soft-delete* | Confirmado en `staff_test.dart:162-189` |
| I | La configuración filtra borradores | `home_endpoint.dart:42-50` y `catalog_endpoint.dart:21-22` filtran `published` (el camino normal, no el de `SEC-07`) |
| J | El seed es un botón de producción creíble pero no expuesto | Sin sinks de HTML; solo `runMode` lo limita (ver `SEC-10`) |

---

## 5. Por verificar y no verificable estáticamente

> Actualizado 2026-12-18: los puntos 1 a 4 ya tienen mitigación de código o de pipeline
> (§0); el 5 y el 6 siguen dependiendo del despliegue real, y el 7 y el 8 requieren un entorno
> con S3 / repositorio publicado.

### Sospechas (requieren inspección adicional)

1. Si `RELEASE.md:65` llegó a ejecutarse, producción firmaría JWT con la clave pública de
   `SEC-01`. No hay despliegue en el repositorio que lo confirme.
2. Si la base de datos de producción contiene la fila de `duck@maspato.es` creada por el seed.
   Sin acceso a la base de datos.
3. Si `development` o `staging` son alcanzables desde la red. `staging` no tiene `adminEmails`,
   así que fallaría cerrado, pero `admin.seed` sigue sin auth.
4. Si el build web de release que se publicará lleva `MOCK=false`. La guía lo indica; ningún
   pipeline lo fuerza.
5. Rate limiting real en el borde. `RELEASE.md:49` contempla Cloudflare Tunnel, pero no hay
   configuración en el repositorio.
6. Que el túnel de Cloudflare termine TLS correctamente y si hay HSTS. `production.yaml` y
   `staging.yaml` declaran `publicScheme: https` y `requireSsl: true`, pero con hosts
   *placeholder* `examplepod.com`, y el `Dockerfile:58` expone puertos en claro confiando en un
   terminador externo.
7. Si la rama S3 de `uploadProductImage` guarda en `Product.imageUrl` una `publicDownloadUrl`
   firmada, que caduca. En local no se manifiesta. Requiere entorno S3.
8. Estado de publicación del repositorio: `git remote -v` está vacío. Si el repositorio es
   público, `SEC-01`, `SEC-02` y `SEC-04` pasan de "secretos en repositorio local" a "secretos
   públicos".

### No verificable con una auditoría estática

- Configuración real desplegada: dominio, proxy inverso, certificados, HSTS, `allowedOrigins`
  efectivo, cookies de sesión.
- Secretos de producción y si se inyectan por `SERVERPOD_PASSWORD_*` como sugiere
  `RELEASE.md:69`.
- Estado de la base de datos: filas de usuarios, pedidos, imágenes almacenadas.
- Controles de infraestructura: WAF, firewall, IAM, backups, rotación de logs, monitorización.
- Comportamiento en runtime: no se ejecutó cliente ni servidor, así que no hay análisis de
  tiempos, ni de la UI compilada.
- El paquete `admin/` completo está sin trackear: hay código que Git no versiona y que un
  revisor externo no vería.

---

## 6. Hoja de ruta de remediación

Esfuerzo: **S** menos de 1 h · **M** 1-3 h · **L** más de 3 h.

| # | Acción | Hallazgos | Esfuerzo | Bloquea producción |
| --- | --- | --- | --- | --- |
| 1 | Rotar la clave JWT, los passwords de PostgreSQL y el secreto OAuth; corregir `RELEASE.md` para prohibir la reutilización de claves de `development` | `SEC-01`, `SEC-03`, `SEC-04` | S | **Sí** |
| 2 | Purgar el historial de Git de los secretos rotados | `SEC-01`, `SEC-04` | M | **Sí**, si el repo es público |
| 3 | `MOCK` con `defaultValue: false`, guarda de arranque en release y job de CI que verifique el flag | `SEC-09` | S | **Sí** |
| 4 | Token de registro opaco en el servidor; el cliente deja de conservar la contraseña | `SEC-05`, `SEC-06`, `SEC-11` | M | **Sí** |
| 5 | Arreglar el fallback de categoría desconocida: devolver vacío, nunca `published = false` | `SEC-07` | S | **Sí** |
| 6 | Retirar la cuenta demo admin de la allowlist y del bundle; inyectar credenciales como secreto | `SEC-02`, `SEC-21` | S | **Sí** |
| 7 | Exigir sesión en `admin.seed` y `seedDemoUser`, o excluirlos del build de producción | `SEC-10` | S | No, si se mantiene el `runMode` |
| 8 | Validar tamaño, tipo y dimensiones de imagen en el endpoint; añadir `nosniff` | `SEC-15`, `SEC-17` | M | No |
| 9 | Configurar `allowedOrigins`, `allowAnyOrigin: false`, CSP y HSTS en el proxy | `SEC-13`, `SEC-16` | M | **Sí** |
| 10 | Integrar el envío real de códigos y desactivar `sessionLogs.persistentEnabled` en producción | `SEC-08` | L | **Sí** |
| 11 | Rate limiting en el borde y límites explícitos por endpoint sensible | `SEC-14` | M | **Sí** |
| 12 | Validaciones de servidor: precio, método de pago como enum, longitudes de dirección, `ESCAPE` en `LIKE` | `SEC-15` | M | No |
| 13 | Distinguir `adminNotConfigured` de `notAdmin`; no tratar un 500 como falta de permisos en el panel | `SEC-12` | S | No |
| 14 | Corregir `activeOrderCount` para excluir cancelados; usar el `productId` de `uploadProductImage` para borrar la imagen previa | `SEC-18`, `SEC-20` | S | No |
| 15 | Regenerar el protocolo del cliente y verificar `endpointRefLookup` | `SEC-22` | S | No |
| 16 | Verificar la sesión admin al restaurarla en el panel (defensa en profundidad) | Sección 1 | S | No |

Orden sugerido: los puntos 1 a 6 antes de exponer nada; el 10 y el 11 pueden ir en paralelo
porque tocan sistemas distintos (email y borde).
