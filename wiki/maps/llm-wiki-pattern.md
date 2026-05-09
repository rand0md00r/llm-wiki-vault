---
title: LLM Wiki Pattern
type: map
status: seed
created: 2026-05-08
updated: 2026-05-08
tags: [llm-wiki, knowledge-management]
sources: [wiki/sources/2026-05-08-karpathy-llm-wiki.md]
---

# LLM Wiki Pattern

LLM Wiki 的核心不是把文件丢给模型临时检索，而是让模型持续维护一个中间层：结构化、互相链接、可更新的 Markdown wiki。

## Three Layers

- Raw sources：原始资料，不改写，是证据层。
- Wiki：LLM 维护的总结、概念、实体、比较、地图和问题页。
- Schema：维护规则，也就是本仓库的 `AGENTS.md`。

## Three Operations

- Ingest：读入新资料，更新 source page、concept page、entity page、index、log。
- Query：基于已有 wiki 回答问题，必要时回到 raw source 查证。
- Lint：周期性检查矛盾、孤儿页、缺少引用、重复概念和过期结论。

## Why It Matters

普通 RAG 每次回答都要重新发现知识。LLM Wiki 则把一次读到的东西沉淀下来，让之后的问题从已有综合理解出发。随着来源增加，知识库应该变得更清楚，而不是更散。

## Local Design Choices

- 保持轻量：Markdown + git + `rg` 搜索，先不引入数据库。
- 兼容 Obsidian：使用 wikilinks 和 frontmatter。
- 可追溯：重要结论都链接回 source page 或 raw source。
- 可演化：目录和模板可以随着主题增长调整。

## Related Pages

- [[../sources/2026-05-08-karpathy-llm-wiki|Karpathy - LLM Wiki]]
- [[../concepts/persistent-knowledge-base|Persistent Knowledge Base]]
- [[../concepts/ingest-workflow|Ingest Workflow]]
- [[../concepts/wiki-maintenance|Wiki Maintenance]]
