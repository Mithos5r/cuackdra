# Security Policy

## Reporting a vulnerability

Please use **GitHub Private Vulnerability Reporting** for this repository:

- https://github.com/Mithos5r/cuackdra/security/advisories/new

Do not open a public issue for security vulnerabilities.

If private reporting is unavailable, contact the repository owner through GitHub without posting exploit details publicly.

## Scope notes

- This is a portfolio/learning project and is not production-hardened.
- Local development uses Docker/Postgres on the developer machine. No production infrastructure is operated from this repository.
- Do not commit real credentials. Use local environment files (`.env`, `config/passwords.yaml`) and the provided `*.example` templates.
- Firebase/client configuration files are intentionally not versioned; generate local configs with FlutterFire and restrict/rotate keys if they were ever exposed.
- Demo/test credentials in code are non-sensitive fixtures for local/test flows only. Real demo credentials (if used) must be provided via environment/config and rotated when shared.

## Supported versions

Only the latest `main` branch is maintained.
