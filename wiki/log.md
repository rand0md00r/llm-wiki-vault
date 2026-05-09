# Log

## [2026-05-08] setup | LLM Wiki Vault scaffold

- Created the initial repository structure.
- Added operating rules in `AGENTS.md`.
- Seeded index, home map, source page, concept pages, and entity page based on
  Karpathy's LLM Wiki pattern.
- Saved a raw copy of the Karpathy gist under `raw/inbox/`.

## [2026-05-08] maintenance | Rename project to LLM Wiki Vault

- Renamed the project directory to `llm-wiki-vault`.
- Updated project-facing titles in `README.md`, `AGENTS.md`, and `wiki/log.md`.

## [2026-05-08] ingest | Physical Intelligence pi-series papers

- Ingested four local PDF papers from `raw/inbox/`:
  - `2410.24164v4.pdf`
  - `pi0_5__2504.16054v1.pdf`
  - `pi0_6__2511.14759v2.pdf`
  - `pi0_7__2604.15483v2.pdf`
- Added source pages for pi0, pi0.5, pi*0.6, and pi0.7.
- Added a [[maps/physical-intelligence-pi-series|Physical Intelligence pi Series]] reading map.
- Added concept pages for VLAs, robot foundation models, flow-matching action experts, open-world robot generalization, RECAP, diverse context conditioning, and cross-embodiment transfer.
- Added [[entities/physical-intelligence|Physical Intelligence]] as an entity page.
- Updated `wiki/index.md`, `wiki/maps/home.md`, and `manifests/sources.yml`.

## [2026-05-08] maintenance | Default wiki page language set to Chinese

- Updated `AGENTS.md` to make Chinese the default writing language for wiki pages, while preserving paper titles, model names, method acronyms, URLs, and exact terms when useful.
- Localized page templates for source, concept, entity, and question pages.
- Rewrote the newly added pi-series source pages, concept pages, entity page, and map page in Chinese.

## [2026-05-08] question | How to use with Obsidian

- Added [[questions/2026-05-08-how-to-use-with-obsidian|如何配合 Obsidian 使用 LLM Wiki Vault]] as a durable question page.
- Updated `README.md` with the recommended Obsidian workflow.
- Updated `wiki/index.md` to link the new question page.

## [2026-05-08] docs | Expand README Obsidian usage

- Expanded `README.md` with first-open instructions, daily ingest/read workflow, common Codex commands, and editing conventions for Obsidian use.
