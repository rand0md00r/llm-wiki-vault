---
title: 如何配合 Obsidian 使用 LLM Wiki Vault
type: question
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [obsidian, workflow, knowledge-management]
sources:
  - wiki/index.md
  - wiki/maps/home.md
  - AGENTS.md
---

# 如何配合 Obsidian 使用 LLM Wiki Vault

## 简短回答

把 Obsidian 当作这个知识库的阅读、浏览、轻量手写前端；把 Codex 当作 ingest、总结、交叉链接、维护和重构后端。

推荐在 Obsidian 中直接打开项目根目录：

```text
/Users/wangyaqi/Documents/llm-wiki-vault
```

这样 `wiki/` 页面、`raw/` 原始 PDF、`templates/` 模板和 `manifests/` 元数据都在同一个 vault 里，source 页里的原始资料链接也更容易点开。

## 分工

- Obsidian：读页面、看反向链接、看 graph、写个人补充、快速搜索。
- Codex：摄入论文和网页、生成 source/concept/entity/map/question 页、更新 index/log、做 health check。
- `raw/`：原始证据层，默认不改。
- `wiki/`：理解和综合层，可以持续更新。

## 日常流程

1. 把新论文、网页摘录、笔记或 PDF 放进 `raw/inbox/`。
2. 对 Codex 说：`ingest raw/inbox/xxx.pdf`。
3. Codex 会生成或更新 `wiki/sources/`、`wiki/concepts/`、`wiki/entities/`、`wiki/maps/`，并更新 [[../index|Index]] 和 [[../log|Log]]。
4. 在 Obsidian 里从 [[../index|Index]] 或 [[../maps/home|Home]] 开始阅读。
5. 如果阅读中产生自己的判断，可以直接在相关页面加 `## 个人笔记`，或让 Codex 帮你整理成概念页/问题页。
6. 如果一次问答有长期价值，让 Codex 写进 `wiki/questions/`。

## 推荐 Obsidian 用法

- 把 [[../index|Index]] 和 [[../maps/home|Home]] 加入书签，作为固定入口。
- 阅读论文主题时，从 map 开始，例如 [[../maps/physical-intelligence-pi-series|Physical Intelligence pi Series]]。
- 在概念页里用 Backlinks 看这个概念来自哪些 source 页。
- 用 Graph View 看概念、来源和实体之间的连接，但不要让 graph 取代 index；index 才是稳定导航层。
- 用 Obsidian 搜索查术语；用 Codex 查询则适合需要综合、多页比较或回到原始 PDF 核对的问题。

## 命名和编辑习惯

- 文件名继续用 lowercase English slug，保证可移植。
- 页面正文默认中文；论文标题、模型名、方法名、数据集名和 arXiv ID 保留原文。
- 手写补充尽量放在清楚的小节里，例如 `## 个人笔记`、`## 待核对`、`## 我的疑问`。
- 不要在 Obsidian 里重写或移动 `raw/` 原始资料，除非明确要重整原始材料。

## 常用指令

```text
ingest raw/inbox/xxx.pdf
```

```text
这个概念和哪些论文相关？请从 wiki 回答并给链接
```

```text
把这次问答沉淀到 wiki/questions/
```

```text
health check 这个 wiki
```

## 开放问题

- 是否要增加 Dataview 字段，用于自动列出论文、概念和待核对页面？
- 是否要建立 `wiki/maps/reading-queue.md` 来管理待读论文？
- 是否需要把现有 wikilinks 统一成更适合 Obsidian 项目根目录 vault 的路径格式？
