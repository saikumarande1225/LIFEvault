# Initial threat model

This is a starting design review, not a security certification. Revisit it
when authentication, family sharing, document storage, OCR, and emergency
access are implemented.

## Assets and trust boundaries

**Assets:** identity sessions, personal/family records, uploaded documents,
encryption keys, sharing grants, audit events, and backups.

**Trust boundaries:** user device to API; API to PostgreSQL; API to Blob
Storage and Key Vault; API to identity, OCR, and notification providers; and
one user/household's data to another's.

## Threats and controls

| Threat | Example impact | Initial mitigations |
| --- | --- | --- |
| Spoofing | Stolen or forged session accesses a vault | Use a supported OIDC identity provider, validate issuer/audience/signature, short-lived access tokens, MFA and recovery controls based on risk |
| Tampering | Modified upload, metadata, or sharing grant | TLS, AES-GCM authentication, server-side validation, authorization checks, database constraints, and auditable changes |
| Repudiation | User disputes a sensitive share or download | Record minimal tamper-resistant audit events with actor, action, resource, time, and outcome; protect log access |
| Information disclosure | IDOR or overly broad family sharing exposes a document | Deny by default, object-level authorization on every request, private Blob Storage, short-lived scoped access, and cross-account tests |
| Denial of service | Large uploads or repeated OCR exhaust capacity or cost | Enforce request/file size and rate limits, quotas, timeouts, cost alerts, and bounded processing; tune from measured usage |
| Elevation of privilege | Household role change grants unintended access | Centralize authorization rules, validate invitation and role transitions, require reauthentication for sensitive actions, and test role boundaries |
| Key compromise | Key or credential exposes stored documents | Key Vault with managed identity and least privilege, envelope-encryption design, rotation/revocation procedures, and no secret logging |
| Malicious document | Parser/OCR processes hostile or malformed input | Allowlist supported formats, validate content, limit size/pages, isolate processing where appropriate, and avoid serving active content inline |
| Provider exposure | OCR provider receives sensitive plaintext | Minimize submitted data, obtain product/legal approval, select region and retention settings, review provider terms, and document user disclosure |
| Backup or deletion gap | Deleted file remains recoverable or key is lost | Coordinate database/blob lifecycle, backup retention, key recovery, restore exercises, and deletion verification |

## High-risk design questions before release

- What is the approved identity provider, MFA policy, and account-recovery
  process?
- Can household members share individual documents, and how are grants
  revoked and audited?
- Is encryption performed by the API using envelope encryption, and what
  recovery and key-rotation guarantees are required?
- Which data is sent to Document Intelligence, in what region, and under what
  retention policy?
- What are the retention, deletion, backup, and disaster-recovery targets?
- What does emergency access reveal, who approves it, and how is consent
  withdrawn?

Do not release document, sharing, or emergency features until these questions
have reviewed answers and authorization, encryption, and recovery behavior
have security tests.
