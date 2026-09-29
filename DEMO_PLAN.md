# DEMO_PLAN.md · Plan técnico de la demo (Android + Web)

Guía de implementación para retomar el trabajo más adelante. El checklist
operativo (depende de ti) está en [`RELEASE.md`](./RELEASE.md).

> Fecha: 2026-09-18.
> Objetivo: demo cerrada — **Android por Google Play internal testing** + **Web**
> servida desde el NAS, server Serverpod en Docker detrás de **Cloudflare
> Tunnel**, fotos en el storage del server, y una **consola admin** (Flutter
> web) para patos y pedidos.
> Puedes retomar por **fases**; F1 y F2 son validables en local sin NAS.

---

## F1 — Endpoints de staff (server)

Hoy solo existe `AdminEndpoint.seed` bloqueado a dev/test (`cuackdra_server/lib/src/admin/admin_endpoint.dart:32`).

**Crear `cuackdra_server/lib/src/admin/staff_endpoint.dart`** (nuevo):
- Auth: requiere `session.isUserSignedIn` **y** el email del auth user en una allowlist configurable. Sin tocar `server_user.spy.yaml`:
  - Leer allowlist de `pod.getPassword('adminEmails')` o env `CUACK_ADMIN_EMAILS` (CSV).
- Métodos:
  - `listProducts({required bool includeUnpublished})` — sin filtrar `published` (hoy `catalog_endpoint.dart:10` filtra `published==true`).
  - `createProduct(Product product)`, `updateProduct(Product product)`.
  - `deleteProduct(int id)` → **soft delete** (`published=false`). Borrado duro chocaría con FK de `order_item` (no cascada).
  - `uploadProductImage(List<int> bytes, String extension)` → `pod.storage['public'].storeFile(...)` a `images/<uuid>.<ext>`; devuelve la URL servida: `https://<publicHost>/serverpod_cloud_storage?method=file&path=…`.
  - `setOrderStatus(int orderId, OrderStatus status)` — el enum ya existe (`order_status.spy.yaml`: preparing/in_transit/delivered/cancelled); hoy el status queda fijo a `preparing` al crear (`order_endpoint.dart:58`).
  - `listOrdersAdmin({int page, int limit, OrderStatus? status})` — el `list` actual (`order_endpoint.dart:182`) está acotado al `serverUserId`.

**Ajustes de server:**
- `cuackdra_server/config/production.yaml`: subir `maxRequestSize` (hoy 512 KB) a ~10 MB para subir fotos.
- `cuackdra_server/Dockerfile` (línea 58): añadir `--apply-migrations` al entrypoint para aplicar migraciones al arrancar.
- Registrar el endpoint y `serverpod generate`.

**Validación F1:** `dart analyze`, `dart test` (server), y probar el endpoint con un usuario admin contra la DB dev.

---

## F2 — Admin web (nuevo miembro `admin/` del workspace)

App Flutter web aparte que consume `cuackdra_client` (generado) + los endpoints staff de F1.

- Añadir `admin` a `workspace:` del `pubspec.yaml` raíz (línea 24) y depender de `cuackdra_client` por path.
- `--dart-define=SERVER_URL=https://<dominio> --dart-define=MOCK=false` (el default es `localhost:8080` vía `getServerUrl()` de `serverpod_flutter`; ver `REMOTE_REPOSITORY` — `remote_repository.dart:50`).
- Pantallas:
  1. **Login** email/password (auth del server).
  2. **Patos**: lista (incl. no publicados) · form crear/editar (nombre, serie, precio, descripción, badges, categoría, `published`) · subida de foto principal y galería (`uploadProductImage`).
  3. **Pedidos**: listado de todos (`listOrdersAdmin`) · detalle con items · dropdown de estado → `setOrderStatus`.
- Opcional: script `tool/seed_images.dart` que sube una carpeta local `duck_photos/` y actualiza los 18 `Product`s del seed (`cuackdra_server/lib/src/seed/seed_data.dart`) para el lanzamiento.

**Validación F2:** `flutter analyze`, `flutter test` en `admin/` y prueba contra dev (`cuackdra_server` en local).

---

## F3 — Despliegue NAS + Cloudflare Tunnel

Ampliar `cuackdra_server/docker-compose.yaml` (hoy solo `postgres` 7090 y `postgres_test` 7190):

- `postgres` **producción** (puerto interno postgres, sin exponer; volumen persistente).
- `server`: build de `cuackdra_server/Dockerfile`, `environment: { runmode: production, server-id: default, logging: normal, role: monolith }` + `SERVERPOD_PASSWORD_*` (ver RELEASE.md §5) + URL de la DB interna. Entrada `--apply-migrations` (F1).
- `admin-web` + `nginx`: SPA de la app en `/`, build admin en `/admin/`, y rutas:
  - `/serverpod_cloud_storage` → server web server `8082` (fotos públicas).
  - resto → API `8080`.
- `cloudflared` (o túnel corriendo en el host del NAS) publicando `https://<dominio>` → nginx.

**Config:**
- `config/production.yaml` con URLs reales del túnel (`publicHost`, `publicPort: 443`, `publicScheme: https`, `allowedOrigins`), `authCookie` si se pasa web con cookies.
- Migraciones: aplicar al arrancar; verificar `migration_registry.txt`.

**Email real (SMTP2GO):** hoy los códigos se loguean (`initialize_cuack_auth.dart:14-33`). Cambiar los callbacks `_send*VerificationCode` para enviar vía SMTP2GO (`mail.smtp2go.com`, 2525/587 STARTTLS) con `emailConfig` en passwords; mantener los `session.log` como fallback de debug.

**Validación F3:** deploy en NAS, `docker compose up`, túnel arriba → login, registro con email real, subida de foto, imágenes servidas por `https://<dominio>/serverpod_cloud_storage?...`.

---

## F4 — Play internal testing (Android) + Web

- **Android**: tras generar el keystore (RELEASE.md §2) →
  - `android/key.properties` + bloque `signingConfigs { release }` en `android/app/build.gradle.kts` (quitar el `signingConfig = debug`, línea 35-41).
  - `flutter build appbundle --release` → subir `build/app/outputs/bundle/release/app-release.aab` en Play Console → Internal testing → Create new release.
  - Registrar SHA-1 de Play App Signing en Firebase (RELEASE.md §6).
- **Web**: `flutter build web --release --dart-define=SERVER_URL=https://<dominio> --dart-define=MOCK=false`; publicar `build/web` en el contenedor estático de F3.

---

## F5 — Verificación end-to-end

1. Docker compose up en NAS; túnel activo; migraciones aplicadas.
2. Admin (F2): login staff, subir foto a un pato, crear pato con la foto, cambiar estado de un pedido.
3. App Android (internal testing): registro con email real (SMTP2GO), login, catálogo con fotos del server, checkout, pedido visible en admin.
4. Web: misma batería + Google Sign-In (origin authorized en el OAuth web client).

---

## Referencias
- [`RELEASE.md`](./RELEASE.md) — checklist operativo y comandos que dependen de ti.
- `SERVERSIDE.md` — arquitectura del backend (auth, endpoints, config).
- Hitos previos cerrados: migración Serverpod 4.0.0 estable (CLI + `serverpod generate` + migración `upgrade-to-4` aplicada en dev/test), Google Sign-In web (`lib/main.dart` rama `kIsWeb`), `INTERNET` en manifest principal de Android, config Google Sign-In macOS.