# LIFEVault Copilot instructions

- Follow the confirmed stack in the root README; do not replace technologies
  without an explicit decision.
- Read the architecture, database, API, security, and roadmap docs before
  proposing structural changes.
- Keep the backend a modular monolith; do not introduce microservices or
  extra infrastructure without an approved design.
- Implement only the currently approved phase. Stop and request approval
  before beginning the next roadmap phase.
- Keep Flutter UI and ASP.NET Core API responsibilities separate.
- Prefer small, testable changes and run the relevant tests before finishing.
- Treat family, identity, and document data as sensitive. Never log document
  contents, credentials, access tokens, or encryption keys.
- Do not add secrets, real user data, or cloud credentials to source control.
- Put uploaded files in private Blob Storage, not PostgreSQL.
- Keep encryption key material protected by Key Vault and use established
  cryptographic libraries; do not invent cryptographic protocols.
- Keep external providers behind backend services and avoid claiming an
  integration works until it is configured and tested.
