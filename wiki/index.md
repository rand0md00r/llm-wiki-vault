---
title: Index
type: map
status: seed
created: 2026-05-08
updated: 2026-05-08
tags: [index]
sources: []
---

# Index

这是知识库的内容索引。回答问题或整理新资料时，先读这里，再进入具体页面。

## Maps

- [[maps/home|Home]] - 知识库首页和导航。
- [[maps/llm-wiki-pattern|LLM Wiki Pattern]] - Karpathy LLM Wiki 方法的本地化说明。
- [[maps/physical-intelligence-pi-series|Physical Intelligence pi Series]] - Physical Intelligence 的 pi 系列机器人 foundation model 论文阅读地图。

## Sources

- [[sources/2026-05-08-karpathy-llm-wiki|Karpathy - LLM Wiki]] - 原始启发文档，描述用 LLM 维护个人 wiki 的模式。
- [[sources/2026-05-08-pi0-vla-flow-model|pi0: A Vision-Language-Action Flow Model for General Robot Control]] - 用 VLM backbone 和 flow matching action expert 做通用机器人控制。
- [[sources/2026-05-08-pi05-open-world-generalization|pi0.5: a Vision-Language-Action Model with Open-World Generalization]] - 通过异构 co-training 让移动操作机器人泛化到新家庭环境。
- [[sources/2026-05-08-pistar06-recap|pi*0.6: a VLA That Learns From Experience]] - RECAP：用 advantage conditioning、真实 rollouts 和人工纠正做 VLA 部署后学习。
- [[sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7: a Steerable Generalist Robotic Foundation Model with Emergent Capabilities]] - 用 rich context conditioning 提升通用机器人模型的可控性和组合泛化。

## Concepts

- [[concepts/persistent-knowledge-base|Persistent Knowledge Base]] - 把知识库视为持续编译产物，而不是一次性 RAG 检索。
- [[concepts/ingest-workflow|Ingest Workflow]] - 新资料进入知识库后的处理流程。
- [[concepts/wiki-maintenance|Wiki Maintenance]] - 索引、日志、交叉链接、矛盾检查等维护任务。
- [[concepts/vision-language-action-models|Vision-Language-Action Models]] - 视觉、语言和机器人动作联合建模的机器人策略范式。
- [[concepts/robot-foundation-models|Robot Foundation Models]] - 跨任务、跨环境、跨机器人训练的通用机器人策略。
- [[concepts/flow-matching-action-expert|Flow Matching Action Expert]] - 给 VLM/VLA 增加连续动作 chunk 输出的机器人控制模块。
- [[concepts/open-world-robot-generalization|Open-World Robot Generalization]] - 机器人离开实验室后在新环境、新物体、新任务上的泛化。
- [[concepts/recap-advantage-conditioned-robot-rl|RECAP and Advantage-Conditioned Robot RL]] - 从部署经验、reward 和人工纠正中改进 VLA 的方法。
- [[concepts/diverse-context-conditioning|Diverse Context Conditioning]] - 用 metadata、subgoal images、quality/length 等上下文让 VLA 可控地吸收混合质量数据。
- [[concepts/cross-embodiment-transfer|Cross-Embodiment Transfer]] - 在不同机器人身体和动作空间之间迁移技能与数据。

## Entities

- [[entities/andrej-karpathy|Andrej Karpathy]] - LLM Wiki 模式的 gist 作者。
- [[entities/physical-intelligence|Physical Intelligence]] - pi 系列机器人 foundation model 论文的作者/来源机构。

## Durable Questions

- [[questions/2026-05-08-how-to-use-with-obsidian|如何配合 Obsidian 使用 LLM Wiki Vault]] - 用 Obsidian 做阅读/浏览前端，用 Codex 做 ingest/维护后端。

## Open Maintenance Items

- 继续补充机器人 foundation model / VLA 方向的对照论文，例如 OpenVLA、Octo、RT-2、DROID、OXE。
- 为 pi 系列增加一页 durable question：这些论文的技术主线和可复现难点是什么？
- 根据你的使用习惯决定是否增加 Dataview frontmatter 字段。
