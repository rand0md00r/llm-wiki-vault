---
title: Karpathy - LLM Wiki
type: source
status: seed
created: 2026-05-08
updated: 2026-05-08
tags: [llm-wiki, knowledge-management, karpathy]
sources:
  - https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f
---

# Karpathy - LLM Wiki

## Source

- URL: https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f
- Raw copy: [raw/inbox/2026-05-08-karpathy-llm-wiki.md](../../raw/inbox/2026-05-08-karpathy-llm-wiki.md)
- Author: [[../entities/andrej-karpathy|Andrej Karpathy]]
- Accessed: 2026-05-08

## Summary

Karpathy proposes a personal knowledge-base pattern where an LLM incrementally builds and maintains a persistent Markdown wiki from raw sources. The wiki becomes a compiled knowledge layer: summaries, entities, concepts, contradictions, links, and durable answers accumulate over time instead of being rediscovered at every question.

## Core Claims

- RAG-style systems retrieve relevant chunks at query time, but they do not naturally accumulate synthesis across sessions.
- A persistent wiki lets the LLM integrate new sources into existing understanding.
- Raw sources should remain immutable, while the LLM owns the wiki layer.
- The schema file, such as `AGENTS.md`, makes the LLM a disciplined maintainer.
- Good answers to user questions can become new wiki pages.
- Index and log files help both human and LLM navigate the growing knowledge base.
- Periodic linting keeps the wiki healthy by finding contradictions, stale claims, orphan pages, and missing links.

## Concepts Introduced

- [[../concepts/persistent-knowledge-base|Persistent Knowledge Base]]
- [[../concepts/ingest-workflow|Ingest Workflow]]
- [[../concepts/wiki-maintenance|Wiki Maintenance]]
- [[../maps/llm-wiki-pattern|LLM Wiki Pattern]]

## Useful Practices

- Use Obsidian as the browsing interface.
- Keep source documents in `raw/`.
- Maintain `index.md` for content navigation.
- Maintain `log.md` as append-only history.
- Add optional local search tooling only when the wiki outgrows simple Markdown search.

## Nuance

The gist is intentionally abstract. It describes the pattern, not a fixed implementation. The right schema, directory structure, metadata fields, and tooling should adapt to the user's domain and workflow.

## Open Questions

- What domain should this personal wiki start with?
- Should source pages be written in Chinese, English, or bilingual format?
- Should this wiki later add automated search, Dataview fields, or ingestion scripts?
