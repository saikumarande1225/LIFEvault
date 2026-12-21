# Requirements

The confirmed platform stack and initial scope are recorded in the root
[README](../../README.md). Implement one small, testable requirement at a time
and verify it before moving to the next phase.

## Development sequence

| Phase | Scope | Verification |
| --- | --- | --- |
| 1. Project foundation | Flutter app, .NET API, Git, and documentation | Both applications run locally |
| 2. UI design | Theme, responsive navigation and dashboard, login and registration screens | Review on phone, tablet, and desktop |
| 3. Database | PostgreSQL schema, migrations, and relationships | Verify tables and relationships |
| 4. Authentication | Registration, login, MFA, and session management | Confirm users cannot access other accounts |
| 5. Document vault | Upload, download, preview, categories, and metadata | Verify documents store and retrieve correctly |
| 6. AI processing | OCR, classification, and expiry extraction | User can review and correct extracted data |
| 7. Insurance | Policies, members, renewal dates, and claims contacts | Verify policies belong to the correct users |
| 8. Vehicle | RC, insurance, PUC, warranty, and service records | Verify records belong to the correct vehicle |
| 9. Family | Invitations, profiles, permissions, and sharing | Confirm private documents remain private |
| 10. Reminders | Expiry tracking, notifications, and scheduling | Verify notifications arrive at the correct time |
| 11. Emergency | SOS, trusted contacts, and selected information sharing | Verify consent, identity checks, and access logs |
| 12. Offline | Encrypted local documents and synchronization | Verify offline access does not expose files |
| 13. Business | Organization accounts, employee records, and access controls | Verify tenant isolation |
| 14. Security | Encryption, audit logs, threat testing, backups, and recovery | Security tests pass |
| 15. Deployment | Azure, web hosting, Android, and iOS builds | Verify all platforms use production APIs |
| 16. Launch | Store listings, privacy disclosures, support, and release management | Confirm readiness for a controlled public release |

Build and verify the basic document vault, permissions, and security
foundations before starting AI processing or emergency access features. Treat
each verification checkpoint as a release gate; do not claim a phase is
complete until its behavior has been tested.

## Current scope

The current implementation includes a Flutter UI preview and versioned API
modules for identity claims, profiles, document metadata, insurance policies,
vehicles, family contact records, reminders, emergency contacts, and audit
events. PostgreSQL persistence is modeled with EF Core migrations, and
protected endpoints validate OIDC JWT bearer tokens when configured.

Provider registration/MFA, real document uploads and encryption, family
sharing permissions/invitations, reminder delivery, emergency access,
external Azure integrations, and production deployment are not implemented.
The API and Flutter screens use no built-in fake authentication or production
user records.
