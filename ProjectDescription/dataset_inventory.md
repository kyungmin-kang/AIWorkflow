# Dataset Inventory

## Lock Metadata

- Status: `draft | locked`
- locked_at:
- lock_version:
- lock_basis:

Create this during data discovery. Group datasets first by reusable ingestion base code, then by theme.

Use the product description to decide thematic grouping.

## Grouping Rules

- Group by shared ingestion mechanism first.
- Within each ingestion group, group by product-relevant theme.
- Avoid creating one oversized ingestion job with unrelated data responsibilities.

## Sampling Rule

- If source data is `<=100MB`, download and use the entire data source for proof-building.
- If source data is `>100MB`, download a sample of 3,000 data points:
  - prefer `1,000 latest + 2,000 random historic` without overlap
  - otherwise `1,500 latest + 1,500 eldest`
  - otherwise `3,000 latest`

## Dataset Table

| Dataset ID | Theme Group | Shared Ingestion Group | Product Relevance | Source Type | Access Requirements | Update Frequency | Update Logic | Full Size | Prototype Sample Plan | Copyright / Commercial Use | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `<dataset-id>` | `<theme>` | `<ingestion-group>` | `<why it matters>` | `<api/csv/db/etc>` | `<api key? auth?>` | `<daily/monthly/etc>` | `<append/upsert/full replace; key field>` | `<size>` | `<sampling choice>` | `<allowed / restricted / unknown>` | `<notes>` |

## Per-Dataset Schema Summary Template

### `<dataset-id>`

- Source:
- Access steps required before download:
- Variables:
- Grain:
- Update frequency:
- Update trigger field or watermark:
- Append vs upsert vs rebuild:
- Estimated full size:
- Sample acquired for proof-building:
- Copyright / usage limits:
- Commercial use suitability:
- Shared ingestion code opportunity:
- Theme grouping:
- Risks:

## Heavy Compute / Future Bottleneck Watchlist

List tasks likely to become expensive at full-data scale even if the prototype uses a small sample.

| Concern | Why it may bottleneck later | Trigger size | Potential mitigation | Add to key decisions? |
| --- | --- | --- | --- | --- |
| `<example>` | `<reason>` | `<threshold>` | `<option>` | `yes/no` |
