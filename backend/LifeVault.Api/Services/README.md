# Services

Business services are organized under `Modules/` with their controllers,
contracts, and domain records. They scope database queries to the subject of
the validated bearer token and add audit events in the same save as each
mutation.

External integrations belong behind interfaces. No Blob Storage, OCR,
notification, document encryption, or family-sharing provider is connected.
Do not introduce a local auth bypass or persist credentials.
