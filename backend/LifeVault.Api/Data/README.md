# Data

`ApplicationDbContext` maps profiles, document metadata, insurance, vehicles,
family contact records, reminders, emergency contacts, and audit events to
PostgreSQL using Npgsql. EF Core migrations and the model snapshot live in
`Migrations/`; review and apply them as a deliberate deployment step.

Never store document bytes, plaintext passwords, bearer tokens, or encryption
keys in PostgreSQL. The current document module stores metadata only; blob
storage and envelope encryption are not connected.
