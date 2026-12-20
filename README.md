# Cuackdra

Cuackdra is a Flutter e-commerce prototype for collectible rubber ducks. It includes a storefront app, a Serverpod backend, a generated client package, and a small web admin panel.

> Portfolio/learning project. Not production-hardened and not intended for real payments.

## What is in this repository

| Package | Purpose |
| --- | --- |
| `./` | Flutter storefront app (`lib/`) |
| `cuackdra_server/` | Serverpod backend (Postgres, auth, catalog, orders, uploads) |
| `cuackdra_client/` | Generated Serverpod client (do not hand-edit generated files) |
| `admin/` | Flutter web admin panel |
| `cuackdra_viewer/` | Shared 3D viewer package |

## Requirements

- Flutter (stable channel) and Dart SDK matching the workspace constraints
- Docker (for local Postgres used by Serverpod)
- A Firebase project only if you want to run the Firebase-configured mobile/web flavors locally

## Local setup

1. Install dependencies:

```bash
flutter pub get
```

2. Create local server environment variables:

```bash
cp cuackdra_server/.env.example cuackdra_server/.env
# edit cuackdra_server/.env with local values
```

3. Start local Postgres services:

```bash
cd cuackdra_server
docker compose up -d
```

4. Apply migrations and run the server (see `cuackdra_server/README.md` for Serverpod details):

```bash
cd cuackdra_server
dart bin/main.dart --apply-migrations
```

5. Run the storefront app:

```bash
flutter run \
  --dart-define=MOCK=false \
  --dart-define=SERVER_URL=http://localhost:8080
```

For a UI-only local run without backend:

```bash
flutter run --dart-define=MOCK=true
```

## Firebase configuration (local)

Firebase configuration files are not versioned. Generate them locally with FlutterFire and keep the generated files out of git:

```bash
flutterfire configure
```

Expected local files (ignored by git):

- `lib/firebase_options.dart`
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`
- `macos/Runner/GoogleService-Info.plist`
- `firebase.json`

Example templates are provided as `*.example.*` files.

## Admin panel

```bash
cd admin
flutter run -d chrome --dart-define=SERVER_URL=http://localhost:8080
```

## Quality checks

```bash
flutter analyze
flutter test
cd admin && flutter test
```

## Documentation

Project documentation lives under `docs/` (planning, design, security notes, and improvement notes).

## Security

Please do not open public issues for security vulnerabilities. See [SECURITY.md](SECURITY.md).

## License

MIT. See [LICENSE](LICENSE).
