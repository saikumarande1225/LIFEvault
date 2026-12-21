# Architecture overview

## Goals and principles

- One Flutter and Dart application serves web, Android, and iOS.
- The backend is a **modular monolith**: one ASP.NET Core API deployment with
  clear internal modules, not a set of microservices.
- PostgreSQL is the source of truth for structured records and authorization
  relationships; Blob Storage holds document objects.
- Sensitive data is private by default, authorization is enforced by the API,
  and external providers are accessed through backend adapters.
- Keep cloud resources and provider integrations out of the starter until
  requirements, data region, and operating costs have been approved.

## Stack and component purpose

| Component | Purpose |
| --- | --- |
| Flutter + Dart | Shared responsive client for web, Android, and iOS |
| ASP.NET Core Web API, .NET 10 | Authentication integration, authorization, validation, and business use cases |
| PostgreSQL | Users' application records, household membership, permissions, and document metadata |
| Azure Blob Storage | Private storage for encrypted document objects |
| Microsoft Entra External ID or approved identity provider | Registration, sign-in, MFA, and identity lifecycle |
| AES-256-GCM + Azure Key Vault | Authenticated document encryption and protected key-encryption keys |
| Azure AI Document Intelligence | OCR and structured extraction after an authorized processing request |
| Push and email/SMS providers | User-approved reminders and alerts |
| Terraform | Reviewed, repeatable Azure resource definitions |
| GitHub Actions | Build, test, and later controlled deployment automation |
| Azure Monitor + Application Insights | Operational metrics, traces, and actionable alerts without document contents |

## System boundaries

```text
Flutter web / Android / iOS
             |
       HTTPS + identity token
             v
 ASP.NET Core API (modular monolith)
   |          |          |          |
   v          v          v          v
PostgreSQL  Blob      Key Vault   OCR / notification adapters
            Storage
```

The client does not connect directly to PostgreSQL, Key Vault, or
Document Intelligence. The API validates the authenticated identity and
authorizes every operation against the relevant user, household, or
organization before reading metadata or issuing narrowly scoped file access.
Use managed identity for Azure-to-Azure access where supported.

## Backend shape

Keep a single deployable API and organize code by business capability
(Identity, Households, Documents, Policies, Vehicles, and Notifications) as
those capabilities are implemented. Each module should own its application
rules and persistence access. Shared infrastructure adapters provide database,
blob, encryption, OCR, and notification integrations; controllers should
remain thin transport adapters.

Do not add a message broker, cache, separate worker service, or microservice
unless measured needs and an approved design justify it. Long-running OCR or
reminder work may later use a background worker; its hosting model is a
decision for that phase, not a prerequisite for the starter.

## Recommended repository structure

```text
frontend/lifevault_app/
  lib/                       Flutter screens, navigation, and client services
  test/                      Flutter unit and widget tests
backend/
  LifeVault.Api/
    Controllers/             HTTP routes and request/response mapping
    Data/                    PostgreSQL configuration and repositories
    Models/                  Transport or persistence models as appropriate
    Services/                Application and provider integration services
  LifeVault.Api.Tests/       Backend tests
database/migrations/         Reviewed, versioned schema changes
infrastructure/terraform/    Azure resource definitions (not provisioned yet)
docs/
  architecture/              System and data/API design proposals
  api/                       Endpoint conventions and contracts
  development/               Local setup and workflow
  requirements/              Phases and testable acceptance criteria
  security/                  Security baseline and threat model
.github/
  workflows/                 Build and test automation
  copilot-instructions.md    Repository-specific implementation guidance
```

This is a recommended organization, not a requirement to create empty
directories. Add module folders and platform-specific files when their
features are approved.

## Environment and deployment boundaries

Local development needs the .NET 10 SDK and Flutter stable SDK. Flutter's
web-server device can be used when Chrome is unavailable; in a remote VS Code
workspace, forward the selected port to the browser. PostgreSQL and OIDC
configuration are required for protected data routes; the liveness endpoint
and Development OpenAPI can run without them. Azure credentials and
Terraform are not needed for the current prototype.

Terraform definitions for Azure are present but have not been applied. No
identity provider, database connection, Azure resource, encryption workflow,
OCR, notification provider, or deployment is configured. See
[local setup](../development/setup.md) before running it.

## Decisions required before production

- Select the identity provider and account recovery policy.
- Select Azure region, data residency, retention, backup, and deletion rules.
- Approve household sharing roles and the future organization isolation model.
- Define encryption key rotation, recovery, and OCR data-handling requirements.
- Choose and configure the migration approach and protected Terraform state.
- Set operating cost limits and production monitoring/alert ownership.
