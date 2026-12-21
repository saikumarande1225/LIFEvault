# Development environment

## Prerequisites

- Git.
- .NET 10 SDK.
- Flutter stable SDK, with its `bin` directory on `PATH`.
- A browser for Flutter web. The Flutter web-server device does not require
  Chrome to be installed in the workspace.

PostgreSQL is required for API data endpoints; Terraform is not required for
local development. Azure environment definitions and plan instructions are
available in the [infrastructure guide](../../infrastructure/terraform/README.md).
Planning requires Azure authentication; applying is a separate, manually
approved step.

## Start the backend

Configure the connection string through an environment variable or an
approved local secret store; do not commit credentials. For example, set
`ConnectionStrings__LifeVault` to your local PostgreSQL connection string.
The API also requires a trusted OIDC issuer and audience for authenticated
requests; set `Authentication__Authority` and `Authentication__Audience`.
No development authentication bypass is provided.

From the repository root:

```sh
dotnet restore backend/LifeVault.slnx
dotnet test backend/LifeVault.slnx
dotnet run --project backend/LifeVault.Api --urls http://0.0.0.0:5108
```

Open `http://localhost:5108/api/health`; the liveness endpoint returns
`{"status":"ok"}`. In a remote VS Code workspace, forward port `5108` from the
Ports panel and use its forwarded URL. The API root is not a website.

The protected API uses JWT bearer validation against the configured issuer
and audience. No passwords, local test tokens, or default signing keys are
created by the application. In Development without a database, only health
and OpenAPI are available; database-backed requests fail rather than falling
back to in-memory storage.

Create and apply reviewed schema migrations when a PostgreSQL instance is
available:

```sh
dotnet tool restore
dotnet tool run dotnet-ef migrations list \
  --project backend/LifeVault.Api \
  --startup-project backend/LifeVault.Api
dotnet tool run dotnet-ef database update \
  --project backend/LifeVault.Api \
  --startup-project backend/LifeVault.Api
```

## Start the Flutter web app

From the repository root:

```sh
cd frontend/lifevault_app
flutter doctor
flutter pub get
flutter analyze
flutter test
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 5173
```

Open `http://localhost:5173`. In a remote VS Code workspace, forward port
`5173` in the Ports panel and open the forwarded URL. Stop a running
development server with `q` in its terminal or Ctrl+C.

The UI provides prototype screens with mock data only; it is not connected to
real accounts or API data.

## Development checks

Run backend tests after API changes and Flutter analysis/tests after client
changes. CI runs both. Terraform formatting and validation are checked in CI; do not run
`terraform apply` until the infrastructure design, subscription, region,
remote state, and cost approvals are in place.

## Configuration and sensitive data

Keep local credentials in an approved secret store or untracked local
configuration. Never commit secrets, real personal data, uploaded documents,
tokens, encryption keys, Terraform state, or unreviewed plan files. The API
requires a PostgreSQL connection string for data routes and OIDC authority
and audience configuration for protected routes; no local auth bypass or
default credentials are provided.
