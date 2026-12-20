# Security configuration

This folder contains the internal security audit (`Security-audit.md`) and notes about the final repository state.

## Applied in the public tree

- Firebase/Google service configuration files are not versioned; local setup uses FlutterFire-generated files and `*.example.*` templates.
- Postgres passwords come from local environment variables (`cuackdra_server/.env`, based on `.env.example`); `config/passwords.yaml` remains local and ignored.
- Demo/test account credentials are non-sensitive fixtures for local/test flows. Real demo credentials must be injected via environment/config.
- Server web responses add baseline security headers (`X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, `Permissions-Policy`, CSP); HSTS remains opt-in for HTTPS deployments.
- Public image/model routes keep wildcard CORS only because those assets are intentionally public and unauthenticated.
- Android manifest now sets `allowBackup=false` and a network security config that blocks cleartext by default, allowing it only for local development hosts (localhost/127.0.0.1/10.0.2.2).
- iOS/macOS use default App Transport Security (no arbitrary-load exceptions added).

## Not deployed / N/A

- There is no external backend deployment in this repository: Postgres runs locally (Docker/NAS) and no production project rules are deployed from here.
- No Firebase/Google Cloud rules were deployed during this release preparation; credentials/config that were ever committed must be rotated by the owner in the provider console if actual keys were exposed.
- GitHub-side protections (secret scanning, push protection, Dependabot, private vulnerability reporting, branch ruleset) are configured after the repository is made public.
