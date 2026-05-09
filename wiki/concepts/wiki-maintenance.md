---
title: Wiki Maintenance
type: concept
status: seed
created: 2026-05-08
updated: 2026-05-08
tags: [workflow, maintenance]
sources: [wiki/sources/2026-05-08-karpathy-llm-wiki.md]
---

# Wiki Maintenance

Wiki maintenance keeps the knowledge base useful as it grows.

## Maintenance Tasks

- Update `wiki/index.md` whenever pages are added or substantially changed.
- Append `wiki/log.md` after ingests, major queries, and lint passes.
- Add links from concept pages to source pages and related pages.
- Mark uncertain, stale, or weakly sourced pages as `needs-review`.
- Split large pages when they start mixing several independent concepts.
- Merge or redirect duplicate concepts.

## Lint Checklist

- Contradictions between pages.
- Claims without sources.
- Orphan pages with no inbound links.
- Important mentioned concepts without their own page.
- Stale claims superseded by newer sources.
- Missing tags, frontmatter, or index entries.

## Related Pages

- [[../maps/llm-wiki-pattern|LLM Wiki Pattern]]
- [[ingest-workflow|Ingest Workflow]]
