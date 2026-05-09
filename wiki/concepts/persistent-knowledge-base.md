---
title: Persistent Knowledge Base
type: concept
status: seed
created: 2026-05-08
updated: 2026-05-08
tags: [knowledge-management, llm-wiki]
sources: [wiki/sources/2026-05-08-karpathy-llm-wiki.md]
---

# Persistent Knowledge Base

A persistent knowledge base is a knowledge layer that compounds over time. Instead of asking an LLM to reconstruct context from raw files for every query, the LLM maintains a wiki of summaries, concepts, entities, comparisons, contradictions, and durable answers.

## Key Idea

The wiki is a compiled artifact. Each source and each useful question can update the standing synthesis.

## Contrast With RAG

- RAG: retrieve chunks, answer now, leave little persistent synthesis behind.
- LLM Wiki: ingest sources, update pages, preserve links and conclusions for future queries.

## Why It Works

The LLM absorbs the bookkeeping cost: summaries, cross-references, indexes, logs, contradictions, and page updates. The human stays focused on curation, judgment, and asking better questions.

## Related Pages

- [[../maps/llm-wiki-pattern|LLM Wiki Pattern]]
- [[ingest-workflow|Ingest Workflow]]
- [[wiki-maintenance|Wiki Maintenance]]
