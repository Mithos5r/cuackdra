# RELEASE.md · Demo Cuackdra (Android + Web)

Documento operativo para sacar la demo a usuarios seleccionados. El **plan
técnico** (fases de código) está en [`DEMO_PLAN.md`](./DEMO_PLAN.md); aquí está
todo lo que **depende de ti**, en orden, con comandos.

> Fecha: 2026-09-18 · Decisiones tomadas:
> - Distribución: **Android por Google Play (track _internal testing_)** + **Web** servida desde el NAS.
> - Sin iOS en la demo (falta cuenta de Apple Developer; dejar bundle id `com.example.testSceneFlutter` arreglado para luego).
> - Server desplegado en el **NAS** en Docker + **Cloudflare Tunnel** (HTTPS/dominio sin abrir puertos).
> - Fotos de patos alojadas en el **storage del propio server** (`DatabaseCloudStorage`, en Postgres) → `https://<dominio>/serverpod_cloud_storage?method=file&path=…`.
> - Consola de administración: **app Flutter web aparte** (`admin/`).
> - Email de verificación: **SMTP2GO** (≤1000 registros, límite del plan free).
>
> **Estado 2026-12-18:** el código ya no filtra códigos en logs de producción y el bundle no
> contiene credenciales demo, pero **el envío real de email sigue sin integrar**: el registro y
> el reset por email no son utilizables hasta conectar el proveedor. Es un bloqueo de release,
> no un detalle de configuración. Ver §4 y `docs/Security.md` §0 (`SEC-08`).

---

## Ya está listo (no requiere nada de ti)

- `lib/main.dart`: Google Sign-In funciona en **web** (rama `kIsWeb` con `clientId`) y en nativo (`serverClientId`).
- Android build de debug compila (`flutter build apk --debug` ok) y `INTERNET` ya está en el manifest principal (release).
- macOS configurado para Google Sign-In (plists + entitlements), aunque la demo no lo usa.
- Serverpod migrado a **4.0.0 estable** (CLI, dependencias, `serverpod generate`, migración `upgrade-to-4` aplicada en dev y test; analyze + tests verdes).
- `cuackdra_server/Dockerfile` y `docker-compose.yaml` (Postgres dev/test) presentes.

---

## Checklist — depende de ti

### 1. Google Play Console
- [ ] Crear cuenta de desarrollador (25 USD/año) en https://play.google.com/console.
- [ ] Crear app con paquete **`com.cuackdra.ecommerce`** (ya configurado en `android/app/build.gradle.kts`).
- [ ] _Es lo único que hay que conservar del misterio_: el nombre público (p.ej. "Cuackdra").

### 2. Keystore de release (upload key)
- [ ] Generar y guardar el keystore **fuera de git** (`~/Documents/keystores/cuackdra-release.jks` es opción):
  ```bash
  keytool -genkey -v -keystore cuackdra-release.jks -alias cuackdra \
    -keyalg RSA -keysize 2048 -validity 10000
  ```
- [ ] Cuando toque firmar, yo creo `android/key.properties` y apunto el `signingConfig` de release en `build.gradle.kts` (hoy se firma con la debug key).
- [ ] Anotar el **SHA-1** del keystore, servirá para Firebase:
  ```bash
  keytool -list -v -keystore cuackdra-release.jks -alias cuackdra | grep SHA1
  ```
- [ ] Añadir los `.jks` / `key.properties` a `.gitignore`.

### 3. Dominio + Cloudflare Tunnel
- [ ] Dominio gestionado en Cloudflare (p.ej. `cuackdra.dev`) o subdominio.
- [ ] Instalar `cloudflared` en el NAS y crear el túnel (`cloudflared tunnel login`, `cloudflared tunnel create cuackdra`).
- [ ] Publicar 1 origen que apunte al puerto del servidor (ver `DEMO_PLAN.md` F3):
  - `https://<dominio>` → `http://localhost:8080` (API) y `/serverpod_cloud_storage` → web server `8082` (las fotos).
  - Admin web en `https://<dominio>/admin/` (proxy al contenedor admin estático).
- [ ] Elegir el dominio final y avisarme para rellenar `config/production.yaml` (`apiServer/publicHost`, `webServer/publicHost`, `publicPort: 443`, `publicScheme: https`, `allowedOrigins`).

### 4. SMTP2GO + DNS
- [ ] Crear cuenta en https://www.smtp2go.com (plan free ≤1000 emails/mes).
- [ ] Verificar el **dominio emisor** y añadir los registros **SPF** y **DKIM** que indique SMTP2GO en la DNS de **Cloudflare**.
- [ ] Obtener credenciales: `host mail.smtp2go.com`, puerto `2525` o `587` (STARTTLS), `fromAddress` (p.ej. `no-reply@<dominio>`).
- [ ] ⚠️ **Bloqueo:** `cuackdra_server/lib/src/auth/initialize_cuack_auth.dart` todavía no envía
  email. En producción solo escribe un aviso genérico (`[Cuackdra][Mailbox] Envío de email no
  configurado`) para no filtrar códigos; en no-producción los códigos siguen en el log. Falta
  integrar el cliente SMTP2GO con las credenciales anteriores y verificar SPF/DKIM. Hasta
  entonces, registro y recuperación de contraseña por email no funcionan para el usuario final.
- [ ] No publicar logs persistentes: `production.yaml` deja `sessionLogs.persistentEnabled`
  desactivado; mantenerlo así o restringir el acceso a los logs.

### 5. Secrets de producción
- [ ] `cuackdra_server/config/passwords.yaml` solo tiene `database` y `serviceSecret` para production. Faltan las claves que ya usa dev/test:
  - `emailSecretHashPepper` · `jwtRefreshTokenHashPepper` · `jwtHmacSha512PrivateKey`
  - `googleClientSecret` (opcional para login Google; JSON completo con `redirect_uris` del dominio real).
  - `adminEmails` (allowlist de la consola; sin ella **nadie** es admin, fail-closed).
  - `demoEmail` / `demoPassword` solo si se quiere sembrar la cuenta demo fuera de `test`.
- [ ] **Generar valores nuevos con `openssl rand -base64 32` por entorno. Está prohibido copiar los del bloque `development`**: ya están en el historial de Git y son públicos para quien tenga el repo. Rotar también los passwords de Postgres y el `client_secret` de Google que aparecen ahí.
  ```bash
  openssl rand -base64 32   # ejecutar una vez por clave y por entorno
  ```
- [ ] Inyectarlos al contenedor vía `SERVERPOD_PASSWORD_DATABASE` / `SERVERPOD_PASSWORD_SERVICE_SECRET` / `SERVERPOD_PASSWORD_EMAIL_SECRET_HASH_PEPPER` / `SERVERPOD_PASSWORD_JWT_REFRESH_TOKEN_HASH_PEPPER` / `SERVERPOD_PASSWORD_JWT_HMAC_SHA512_PRIVATE_KEY` / `SERVERPOD_PASSWORD_GOOGLE_CLIENT_SECRET` / `SERVERPOD_PASSWORD_ADMIN_EMAILS` / `SERVERPOD_PASSWORD_DEMO_EMAIL` / `SERVERPOD_PASSWORD_DEMO_PASSWORD`.
- [ ] Mantener `passwords.yaml`, `.env` y `key.properties` fuera de Git. La CI genera secretos aleatorios efímeros; no reutilizar los de un entorno en otro.
- [ ] Si el repositorio se ha publicado, purgar del historial las claves rotadas (`SEC-01`, `SEC-03`, `SEC-04`).

### 6. "Continuar con Google" en builds de Play
- [ ] Registrar en Firebase Console (Proyecto `cuackdra` → Configuración del proyecto → tus apps → Android) el **SHA-1 del certificado de firma de _Play App Signing_** (Google maneja la key final; consultarlo en Play Console → App signing). Con la debug key solo funciona en dev.
- [ ] Si se crea OAuth Android nuevo en Google Cloud (client type 1), añadir su id al `google-services.json`.

### 7. Testers
- [ ] En Play Console → Internal testing → crear grupo de testers y añadir **emails** (máx. 100) y **lista de dispositivos** (para Android 11+).
- [ ] Compartir el enlace de inscripción con los usuarios seleccionados.

### 8. Backups del NAS
- [ ] Backup periódico del volumen Postgres de producción (foto para recuperar catálogo, pedidos y fotos — las imágenes viven en la BD).
  ```bash
  docker exec <pg_container> pg_dump -U postgres cuackdra -Fc > cuackdra_$(date +%F).dump
  ```

---

## Comandos de release (resumen para más adelante)

```bash
# Android → Play (internal testing)
flutter build appbundle --release
# subir `build/app/outputs/bundle/release/app-release.aab` en Play Console (Internal testing → Create new release)

# Web → NAS (MOCK=false es obligatorio: release/profile aborta con MOCK=true)
flutter build web --release \
  --dart-define=SERVER_URL=https://<dominio> \
  --dart-define=MOCK=false \
  --dart-define=GOOGLE_SERVER_CLIENT_ID=<client_id_web>
# publicar `build/web` en el contenedor estático (F3 de DEMO_PLAN.md)

# Admin web → NAS (misma API, allowlist de emails)
cd admin && flutter build web --release --dart-define=SERVER_URL=https://<dominio>

# SHA-1 debug (solo referencia, para Firebase en dev)
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android | grep SHA1
```

### 9. Cuenta demo y flags de build
- [ ] La cuenta demo **ya no está compilada en el cliente**: se inyecta con
  `--dart-define=DEMO_EMAIL=... --dart-define=DEMO_PASSWORD=...` solo en builds de demostración.
  Sin esos flags el botón "Invitado" en modo real muestra un error explicativo.
- [ ] El servidor siembra esa cuenta con `passwords.yaml`/`CUACK_DEMO_*`; en `test` usa un par
  fijo de fixture. **Rotar la contraseña demo antes de cada demo pública** y darla solo a los
  asistentes; no reutilizar la que aparece en documentación antigua.
- [ ] `MOCK` por defecto es `kDebugMode`; los builds release/profile abortan si se compilan con
  `MOCK=true`. Verificar que el build publicado habla al servidor (`SERVER_URL` real).
- [ ] La allowlist de admin debe contener los emails de quienes operarán la consola; sin ella
  el panel responde `adminNotConfigured` (fail-closed).

## Notas de seguridad
- `passwords.yaml` **no está versionado**; en producción llegar por env (`SERVERPOD_PASSWORD_*`). No subir el `.aab` firmado ni el keystore a git. Copiar `cuackdra_server/.env.example` a `.env` (ignorado) y rellenar los passwords de Postgres antes de `docker compose up`.
- Admin web: la app `admin/` no se distribuye (queda solo en el NAS) y usa la auth del server (allowlist de emails admin, ver `DEMO_PLAN.md` F1).
- `allowedOrigins` en `production.yaml` sigue siendo un placeholder: sustituir por los dominios reales antes de publicar; terminar TLS/CSP/HSTS y rate limiting en Cloudflare.
- Los orígenes permitidos y el dominio del web server deben coincidir con el `SERVER_URL` inyectado al build, o el navegador bloqueará las peticiones y el streaming.