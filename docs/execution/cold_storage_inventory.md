# Cold Storage Inventory

Check this file before creating new downloads or raw data artifacts.

## Artifact Table

| Artifact ID | Dataset ID | Storage Location | Scope | Date Created | Authoritative? | Refresh Logic | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `<artifact-id>` | `<dataset-id>` | `<uri/path>` | `<full/sample/derived>` | `<yyyy-mm-dd>` | `yes/no` | `<append/upsert/rebuild>` | `<notes>` |

## Rules

- Prefer authoritative cold artifacts over new downloads.
- Do not duplicate raw data unnecessarily.
- Record sample-vs-full scope clearly.
