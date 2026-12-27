# Error Catalog — urirun-connector-human

Consumer error catalog required by `wellmanifest/logs` for the `human://` task provider connector.

## Runtime Notes

| Scope | Behavior |
| --- | --- |
| `human://` task provider | Uses standard Python exceptions and HTTP status responses; no custom exception hierarchy or machine error-code taxonomy is declared. |
