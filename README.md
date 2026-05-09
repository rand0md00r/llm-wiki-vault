# LLM Wiki Vault

这是一个根据 Karpathy 的 LLM Wiki 思路搭建的个人知识库骨架。

核心用法：

- 把原始资料放进 `raw/inbox/`。
- 让我执行“ingest/整理/更新知识库”。
- 我会把原始资料编译成 `wiki/` 里的结构化 Markdown 页面。
- 每次有可复用的问答、比较、结论，都可以沉淀回 wiki。

最常用入口：

- [wiki/index.md](wiki/index.md) - 内容索引
- [wiki/log.md](wiki/log.md) - 知识库更新日志
- [wiki/maps/home.md](wiki/maps/home.md) - 首页地图
- [AGENTS.md](AGENTS.md) - Codex 维护规则

推荐配合 Obsidian 打开这个目录。它也是一个普通 git repo，所以可以直接版本管理。

## 配合 Obsidian

把 Obsidian 当作阅读、浏览、搜索和轻量手写前端；把 Codex 当作
ingest、总结、交叉链接、维护和重构后端。

### 第一次打开

在 Obsidian 中选择 `Open folder as vault`，打开项目根目录：

```text
/Users/wangyaqi/Documents/llm-wiki-vault
```

这样 `wiki/` 的知识页和 `raw/` 的原始资料在同一个 vault 里，source
页里的原始资料链接也更容易点开。

建议把这些页面加入 Obsidian 书签：

- [wiki/index.md](wiki/index.md) - 总索引
- [wiki/maps/home.md](wiki/maps/home.md) - 首页
- [wiki/maps/physical-intelligence-pi-series.md](wiki/maps/physical-intelligence-pi-series.md) - 当前论文阅读地图
- [wiki/questions/2026-05-08-how-to-use-with-obsidian.md](wiki/questions/2026-05-08-how-to-use-with-obsidian.md) - Obsidian 配合用法

### 日常循环

1. 把新论文、网页摘录、笔记或 PDF 放进 `raw/inbox/`。
2. 对 Codex 说：

   ```text
   ingest raw/inbox/xxx.pdf
   ```

3. Codex 会生成或更新 `wiki/sources/`、`wiki/concepts/`、
   `wiki/entities/`、`wiki/maps/`，并更新 `wiki/index.md` 和
   `wiki/log.md`。
4. 在 Obsidian 里从 `wiki/index.md` 或 `wiki/maps/home.md` 开始阅读。
5. 阅读中产生自己的判断，可以直接在相关页面加：

   ```md
   ## 个人笔记

   ## 我的疑问

   ## 待核对
   ```

6. 如果一次问答、比较或结论有长期价值，让 Codex 沉淀到
   `wiki/questions/`。

### 常用指令

```text
ingest raw/inbox/xxx.pdf
```

```text
从这个 wiki 回答：pi0 到 pi0.7 的技术主线是什么？
```

```text
把这个问答沉淀到 wiki/questions/
```

```text
health check 这个 wiki
```

### 编辑约定

- `raw/` 是原始证据层，默认不要在 Obsidian 里重写或移动。
- `wiki/` 是理解和综合层，可以持续更新。
- 页面正文默认中文；论文标题、模型名、方法缩写、数据集名和 URL 可保留原文。
- 文件名继续使用 lowercase English slug，方便跨工具和版本管理。
- Obsidian 里推荐常用 Search、Backlinks 和 Graph View，但稳定导航仍以
  `wiki/index.md` 和 `wiki/maps/` 为准。
