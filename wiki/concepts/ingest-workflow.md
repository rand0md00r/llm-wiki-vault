---
title: Ingest Workflow
type: concept
status: seed
created: 2026-05-08
updated: 2026-05-08
tags: [workflow, ingestion]
sources: [wiki/sources/2026-05-08-karpathy-llm-wiki.md]
---

# Ingest Workflow

Ingest is the process of turning a raw source into wiki updates.

## Default Steps

1. Put the source in `raw/inbox/` or provide a URL.
2. Read the source and extract metadata, claims, concepts, entities, examples, caveats, and open questions.
3. Create or update one page in `wiki/sources/`.
4. Update relevant concept and entity pages.
5. Add links from maps or indexes.
6. Update `wiki/index.md`.
7. Append a chronological entry to `wiki/log.md`.

## Good Ingest Output

- A source summary page.
- New or improved concept pages.
- New or improved entity pages.
- Explicit open questions.
- Clear links back to evidence.

## Related Pages

- [[persistent-knowledge-base|Persistent Knowledge Base]]
- [[wiki-maintenance|Wiki Maintenance]]
