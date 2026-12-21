# Database architecture proposal

## Responsibilities

PostgreSQL is the source of truth for structured account, household,
authorization, and document metadata. Store the encrypted document object in
private Blob Storage; keep only its opaque storage reference and encryption
metadata in PostgreSQL. Never store document bytes, plaintext encryption
keys, or OCR secrets in relational rows.

## Initial domain model

```text
User 1---* HouseholdMembership *---1 Household
Household 1---* Document
Document 1---* DocumentVersion
Document *---1 Category (optional)
User/Household 1---* AuditEvent
```

Proposed records:

- **User profile**: provider subject identifier and minimal product
  preferences; authentication credentials remain with the identity provider.
- **Household**: owner/administrative context for family data.
- **Household membership**: user, household, role, status, and invitation
  lifecycle.
- **Document**: owning user or household, display metadata, category,
  lifecycle state, and creation/update timestamps.
- **Document version**: opaque Blob Storage key, encrypted size and content
  type, encryption algorithm/version, nonce, authentication tag, and wrapped
  data-encryption-key reference/metadata. Do not store raw key material.
- **Audit event**: actor, action, resource identifier, timestamp, and
  outcome; exclude document contents, access tokens, and unnecessary personal
  data.

Policies, vehicles, reminders, emergency-sharing grants, and organizations
should be added as separate domain records in their corresponding phases.
Do not prebuild these tables before their ownership and workflows are
specified.

## Authorization and integrity

- Model user and household ownership explicitly; do not infer access from
  possession of a document identifier.
- Enforce membership and role checks in the API for every read and write.
- Use foreign keys, unique constraints, and check constraints for invariants
  that can be represented in the database.
- Use PostgreSQL transactions for changes that span related records.
- Consider PostgreSQL row-level security only after its interaction with
  connection pooling, background operations, and admin access is designed
  and tested; it does not replace API authorization.
- Design deletion and retention as explicit lifecycle operations that
  coordinate database records, Blob Storage objects, backups, and audit
  requirements.

## Query and migration approach

Use UUID identifiers where opaque identifiers reduce accidental disclosure.
Add indexes based on observed access patterns, initially including ownership,
household membership, document lifecycle state, and relevant timestamps.
Avoid indexes on sensitive free-text fields unless a reviewed requirement
needs them.

Use version-controlled, reviewed EF Core migrations with Npgsql, applied as a
deliberate deployment step. The initial migration and model snapshot are
checked in under `backend/LifeVault.Api/Data/Migrations/`; no database is
created or migrated automatically at application startup.

## Open decisions

Confirm personal versus household ownership rules, data retention and
deletion, soft-delete requirements, audit retention, backup/restore targets,
and whether organizations will share the same tenancy model before finalizing
the schema.
