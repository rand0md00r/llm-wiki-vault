# LLM Wiki Vault Operating Rules

This repository is a persistent, LLM-maintained knowledge base inspired by
Karpathy's "LLM Wiki" pattern. The raw sources are the evidence; the wiki is
the compiled, cross-linked understanding; this file is the operating manual.

## Directory Contract

- `raw/` contains immutable source material. Do not rewrite or reorganize raw
  files unless the user explicitly asks.
- `raw/inbox/` is the landing zone for unprocessed sources.
- `raw/assets/` stores downloaded images, PDFs, and other attachments.
- `wiki/` contains LLM-maintained Markdown pages.
- `wiki/sources/` contains one page per ingested source.
- `wiki/concepts/` contains reusable idea, method, theory, or topic pages.
- `wiki/entities/` contains people, organizations, projects, places, products,
  datasets, models, and other named entities.
- `wiki/questions/` contains durable answers produced from user questions.
- `wiki/maps/` contains overview pages, taxonomies, timelines, and reading maps.
- `manifests/` contains structured source inventories and metadata.
- `templates/` contains page templates. Prefer these before inventing formats.
- `tools/` contains lightweight scripts that help inspect, lint, or search the
  wiki.

## Core Principles

1. Preserve evidence. Raw sources are the source of truth.
2. Compile knowledge once, then keep it current.
3. Prefer many small, linked pages over one giant summary.
4. Every non-obvious claim should point to a source page or raw file.
5. When new information conflicts with old information, update the synthesis and
   preserve the tension in a `Contradictions / Nuance` section.
6. Keep index and log current. They are the navigation and memory layer.
7. Do not let useful chat answers disappear. If a question produces durable
   insight, file it under `wiki/questions/` and link it from relevant pages.

## Page Conventions

Use YAML frontmatter on wiki pages:

```yaml
---
title: Page Title
type: source | concept | entity | question | map
status: seed | growing | mature | needs-review
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: []
sources: []
---
```

Use Obsidian-style wikilinks for internal links: `[[Page Title]]`.

Use relative Markdown links for raw evidence and exact local files, for example:

```md
[raw source](../../raw/inbox/example.md)
```

Use short page names with stable slugs:

- Source page: `wiki/sources/YYYY-MM-DD-short-title.md`
- Concept page: `wiki/concepts/short-concept-name.md`
- Entity page: `wiki/entities/entity-name.md`
- Question page: `wiki/questions/YYYY-MM-DD-question-slug.md`
- Map page: `wiki/maps/map-name.md`

## Ingest Workflow

When the user asks to ingest a source:

1. Identify the raw source path or URL.
2. If the source is web-based and the user wants current content, fetch it and
   save a copy or metadata record under `raw/inbox/` or `manifests/`.
3. Read the source and extract:
   - bibliographic / origin metadata;
   - central claims;
   - important concepts and entities;
   - examples, numbers, methods, caveats, and open questions;
   - contradictions with existing wiki pages.
4. Create or update one source page in `wiki/sources/`.
5. Update any relevant concept, entity, map, and question pages.
6. Update `wiki/index.md`.
7. Append an entry to `wiki/log.md`.
8. Tell the user what changed and where.

## Query Workflow

When answering a question about the knowledge base:

1. Read `wiki/index.md` first.
2. Search the wiki with `rg` for relevant terms.
3. Read the relevant wiki pages before raw sources.
4. Consult raw sources when precision, quotes, dates, or uncertainty matter.
5. Answer with source links.
6. If the answer is reusable, ask or decide to file it as a question page, then
   update index and log.

## Maintenance Workflow

When asked to lint or health-check the wiki:

1. Find orphan pages with few or no inbound links.
2. Find pages marked `needs-review`.
3. Find duplicated concepts under different names.
4. Find claims without sources.
5. Find stale pages whose sources have been superseded.
6. Propose missing concept/entity pages.
7. Make small, direct fixes when safe; otherwise produce a prioritized report.

## Style

- Write wiki pages in Chinese by default. Keep paper titles, model names,
  dataset names, method acronyms, URLs, and exact quoted terms in their original
  language when that improves searchability or precision.
- Write concise, structured Markdown.
- Separate evidence from interpretation.
- Prefer bullet lists for factual extraction and short prose for synthesis.
- Use `Open questions` / `开放问题` liberally. A good wiki should expose what is
  not yet known.
- Avoid fake certainty. If a claim is inferred, label it as inference / 推断.
- Keep Chinese user-facing explanations in Chinese unless the user prefers
  English. Wiki pages may be bilingual when useful, but keep filenames in
  lowercase English slugs for portability.
