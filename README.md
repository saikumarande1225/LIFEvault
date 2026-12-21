# LIFEVault

LIFEVault is planned as a shared family document and information vault. This
repository includes a Flutter UI prototype and a .NET modular API for
owner-scoped metadata workflows. It is not production-ready: identity-provider
user journeys, actual document storage/encryption, external integrations, and
deployable cloud resources remain to be built.

## Technology stack

| Layer | Technology |
| --- | --- |
| Web, Android, iOS | Flutter + Dart |
| Backend | ASP.NET Core Web API, .NET 10 LTS |
| Database | PostgreSQL |
| Document storage | Azure Blob Storage |
| Authentication | Microsoft Entra External ID or another approved provider |
| Encryption | AES-256-GCM with key management in Azure Key Vault |
| Document processing | Azure AI Document Intelligence |
| Notifications | Push plus email/SMS providers |
| Infrastructure | Terraform |
| CI/CD | GitHub Actions |
| Monitoring | Azure Monitor + Application Insights |

Flutter is the shared application choice. A separate React website can be
added later if SEO or desktop requirements justify it; it would use the same
backend API.

## Repository layout

```text
frontend/lifevault_app/    Flutter application
backend/LifeVault.Api/     ASP.NET Core API
backend/LifeVault.Api.Tests/
infrastructure/terraform/ Azure infrastructure configuration
database/migrations/      PostgreSQL schema change guidance
docs/                     Requirements, architecture, security, and API docs
.github/workflows/        CI checks
.github/copilot-instructions.md
```

The architecture, database, API, local setup, security/threat model, and
phased roadmap are documented under [docs](docs/).

## Getting started

### Backend

Requires the .NET 10 SDK.

```sh
dotnet restore backend/LifeVault.slnx
dotnet test backend/LifeVault.slnx
dotnet run --project backend/LifeVault.Api --urls http://0.0.0.0:5108
```

The API exposes `GET http://localhost:5108/api/health` and protected
versioned resources under `/api/v1`. Configure PostgreSQL and the trusted OIDC
authority/audience before using protected data routes; see the
[local setup guide](docs/development/setup.md). Development OpenAPI is
available at `/openapi/v1.json`.

### Flutter

Requires the Flutter stable SDK.

```sh
cd frontend/lifevault_app
flutter pub get
flutter analyze
flutter test
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 5173
```

Open `http://localhost:5173`. In a remote VS Code workspace, forward ports
`5108` and `5173` in the Ports panel. See the [local setup guide](docs/development/setup.md)
for details.

### Terraform

Terraform definitions for separate development, test, and production
environments are under `infrastructure/terraform/`; the initial development
plan targets Central India. No Azure resources have been provisioned.
Configure protected remote state and Azure workload identity, review the
generated plan and current costs, and approve it before any manual apply.
See the [Terraform deployment guide](infrastructure/terraform/README.md).

## Development workflow

Implement one clearly scoped requirement at a time: inspect the code, make the
change, run the focused tests, review the result, and then commit. CI runs
backend tests, Flutter analysis/tests, and Terraform formatting/validation.
Do not add credentials or real personal/document data to the repository.

## Current limitations

- Flutter and Terraform must be installed locally to run their checks.
- No identity provider, PostgreSQL connection, Azure resource, document
  encryption workflow, OCR, notification provider, or deployment is
  configured. Terraform definitions exist but have not been applied.
- Backend document, family, reminder, and emergency modules currently manage
  metadata only; they do not upload, share, notify, or trigger emergency
  actions.
- The health endpoint is liveness-only; it does not assert dependency health.

See [architecture](docs/architecture/overview.md) and
[database proposal](docs/architecture/database.md), [API architecture](docs/api/README.md),
[security baseline](docs/security/README.md), and
[threat model](docs/security/threat-model.md) for the initial design.
