# Security architecture baseline

- Require authenticated, authorized access for personal and family data;
  enforce MFA according to the approved identity and risk requirements.
- The API validates JWT bearer tokens against a configured HTTPS OIDC
  authority and API audience. Registration, password handling, MFA, and
  recovery remain with the selected identity provider; the API does not create
  local passwords or issue temporary tokens.
- Use AES-256-GCM for document encryption. Protect key-encryption keys in
  Azure Key Vault; never persist plaintext key material in the database,
  logs, or repository.
- Keep uploaded files in private Blob Storage. Use narrowly scoped,
  short-lived access only when direct transfer is required.
- Use TLS in transit, least-privilege managed identities, and secret-free
  application configuration.
- Validate authorization on every API operation; identifiers are not
  permissions. Default to private access and explicit sharing grants.
- Avoid logging document contents, tokens, credentials, or unnecessary
  personal information. Restrict and protect audit data.
- Define secure recovery, key rotation, deletion, backup, and incident
  response before handling production documents.

JWT validation and owner-scoped API queries are implemented, but no provider
is configured in this repository. Document encryption, storage controls,
sharing grants, MFA, and recovery are not implemented. See the
[threat model](threat-model.md) for initial risks and mitigations.
