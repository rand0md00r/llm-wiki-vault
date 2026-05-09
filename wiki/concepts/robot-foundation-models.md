---
title: Robot Foundation Models
type: concept
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [robotics, foundation-models, vla]
sources:
  - wiki/sources/2026-05-08-pi0-vla-flow-model.md
  - wiki/sources/2026-05-08-pi05-open-world-generalization.md
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Robot Foundation Models

## 定义

Robot foundation models 是跨任务、跨机器人、跨环境训练的通用机器人策略，之后可以通过 prompting、fine-tuning、post-training 或部署期 adaptation 复用。

## 为什么重要

这个概念把语言和视觉中的 foundation model 范式引入 embodied control。它的承诺是：宽泛预训练可以提升数据效率、语言跟随能力、鲁棒性，以及跨任务/跨机器人身体的迁移能力。

## 证据

- [[../sources/2026-05-08-pi0-vla-flow-model|pi0]] 把 pretraining + post-training 作为通用机器人控制的基础配方。
- [[../sources/2026-05-08-pi05-open-world-generalization|pi0.5]] 通过 heterogeneous co-training 把这个配方扩展到未见家庭环境。
- [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7]] 认为更丰富的 context 能让通用模型更可 steer、更具组合性。

## 相关页面

- [[vision-language-action-models|Vision-Language-Action Models]]
- [[cross-embodiment-transfer|Cross-Embodiment Transfer]]
- [[diverse-context-conditioning|Diverse Context Conditioning]]

## 开放问题

- 衡量 robot foundation model 规模时，最合适的单位是什么：小时、轨迹、timesteps、任务、环境，还是 embodiments？
- 当数据、机器人和评估协议都是私有时，领域该如何比较 foundation-model-style robot systems？
