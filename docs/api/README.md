# API architecture

## API surface

The API exposes an unversioned `GET /api/health` liveness endpoint and
protected `/api/v1` resources for the current identity and profile, document
metadata, insurance policies, vehicles, family contact records, reminders,
emergency contacts, and audit events. Use the checked-in
[HTTP request collection](../../backend/LifeVault.Api/LifeVault.Api.http) for
example payloads.

The liveness endpoint does not test PostgreSQL or cloud dependencies. The API
root `/` is not a website route. Versioned OpenAPI documentation is available
at `/openapi/v1.json` in Development.

## Proposed shape

Keep one ASP.NET Core deployment as a modular monolith. Controllers handle
HTTP concerns and delegate to application services/use cases. Current
modules own their records and rules; PostgreSQL persistence is shared through
EF Core. Blob Storage, Key Vault, Document Intelligence, and notification
providers are not integrated yet. Do not call external providers directly
from controllers.

For each business endpoint, document the request and response schemas,
authentication and authorization requirements, validation, error responses,
and audit expectations. Use DTOs rather than exposing persistence entities.
Prefer consistent `ProblemDetails` errors and make authorization decisions
server-side for every object access.

Business resources use `/api/v1`; keep health/liveness separate from
readiness checks. Add readiness only when dependency-aware hosting requires
it. OpenAPI should describe supported contracts without exposing internal
secrets or sensitive data.

## Security expectations

Require TLS and validated identity tokens for protected API routes. Apply
least privilege and deny by default. Never trust a client-supplied user,
household, or organization identifier without checking the caller's
membership and permission. Upload/download operations must use private Blob
Storage and narrowly scoped, short-lived access when direct transfer is
necessary.

JWT bearer validation is configured for a trusted OIDC authority and API
audience. Registration, password storage, MFA, and account recovery remain
the responsibility of the approved identity provider and are not implemented
in this API. Do not send access tokens in checked-in request files or logs.

All resource queries are scoped to the validated identity subject. Creating
metadata does not upload a document, sending a family invitation, scheduling
a reminder, or triggering emergency access. Audit events record metadata
mutations in the same database save as their resource change.

Production requires a PostgreSQL connection string and the configured
identity authority and audience. Development can start without a database
only for liveness and OpenAPI; persistence endpoints require PostgreSQL.
