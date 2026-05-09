---
title: Physical Intelligence pi Series
type: map
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [map, robotics, vla, physical-intelligence, pi-series]
sources:
  - wiki/sources/2026-05-08-pi0-vla-flow-model.md
  - wiki/sources/2026-05-08-pi05-open-world-generalization.md
  - wiki/sources/2026-05-08-pistar06-recap.md
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Physical Intelligence pi Series

这张 map 追踪当前已摄入的 [[../entities/physical-intelligence|Physical Intelligence]] pi 系列论文，把它们整理成 robot foundation models 的阅读路径。

## 阅读路径

1. [[../sources/2026-05-08-pi0-vla-flow-model|pi0]]：建立 VLM backbone + flow-matching action expert 的基本配方。
2. [[../sources/2026-05-08-pi05-open-world-generalization|pi0.5]]：通过 heterogeneous co-training，把配方扩展到未见家庭环境中的移动操作。
3. [[../sources/2026-05-08-pistar06-recap|pi*0.6]]：加入从 reward、autonomous rollouts 和 human corrections 中进行部署期学习的机制。
4. [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7]]：通过 rich context conditioning，让通用模型更可 steer。

## 技术演进

| Paper | 核心问题 | 主要机制 | 要点 |
|---|---|---|---|
| pi0 | 能否把 VLM 语义转成灵巧机器人控制？ | VLM backbone + flow-matching action expert | Generalist VLA 的 pretraining/post-training 可以超过此前机器人策略 baseline。 |
| pi0.5 | VLA 能否泛化到新家庭？ | 跨机器人、web 数据、语义子任务和指令的 heterogeneous co-training | 当模型能从多种数据源迁移知识时，开放世界家务泛化会提升。 |
| pi*0.6 | VLA 能否从自己的部署经验中改进？ | RECAP：value learning、advantage conditioning、rollouts 和 interventions | 经验和纠正可以提高困难真实任务的 throughput，减少失败。 |
| pi0.7 | 一个通用模型能否跨策略、任务和 embodiment 被 steer？ | 带 metadata 和 subgoal images 的 diverse context conditioning | Rich prompts 有助于使用 mixed-quality data，并释放更强的组合和跨 embodiment 行为。 |

## 概念簇

- [[../concepts/vision-language-action-models|Vision-Language-Action Models]]
- [[../concepts/robot-foundation-models|Robot Foundation Models]]
- [[../concepts/flow-matching-action-expert|Flow Matching Action Expert]]
- [[../concepts/open-world-robot-generalization|Open-World Robot Generalization]]
- [[../concepts/recap-advantage-conditioned-robot-rl|RECAP and Advantage-Conditioned Robot RL]]
- [[../concepts/diverse-context-conditioning|Diverse Context Conditioning]]
- [[../concepts/cross-embodiment-transfer|Cross-Embodiment Transfer]]

## 综合理解

这个系列从架构开始，走向数据，再走向部署中学习，最后走向可 steer 性。一个好记的压缩说法是：

- pi0 解决“如何让 VLM 动起来”。
- pi0.5 解决“如何让它在实验室外泛化”。
- pi*0.6 解决“如何让它通过练习改进”。
- pi0.7 解决“如何让异构经验变得可控，而不是被平均成模糊行为”。

## 开放问题

- 这些能力主要来自更好的模型架构、更好的数据运营，还是更好的评估基础设施？
- 什么公开 benchmark 可以让这条路线被独立比较？
- 没有私有机器人数据时，pi 系列配方能复现多少？
