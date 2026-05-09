---
title: Cross-Embodiment Transfer
type: concept
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [robotics, transfer, vla, robot-foundation-models]
sources:
  - wiki/sources/2026-05-08-pi0-vla-flow-model.md
  - wiki/sources/2026-05-08-pi05-open-world-generalization.md
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Cross-Embodiment Transfer

## 定义

Cross-embodiment transfer 指利用一个机器人身体、动作空间或平台上的数据/技能，提升另一个机器人上的表现。

## 为什么重要

机器人数据昂贵。如果每一种 robot embodiment 都需要单独的数据集和模型，扩展会非常慢。Cross-embodiment transfer 是 foundation-model-style robotics 吸引人的原因之一：许多机器人的数据可以变成共享训练信号。

## 证据

- [[../sources/2026-05-08-pi0-vla-flow-model|pi0]] 跨单臂机器人、双臂机器人和移动操作机器人训练。
- [[../sources/2026-05-08-pi05-open-world-generalization|pi0.5]] 使用其他机器人数据提升未见家庭中的移动操作。
- [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7]] 报告了灵巧任务跨 robot embodiments 的 zero-shot transfer。

## 相关页面

- [[robot-foundation-models|Robot Foundation Models]]
- [[vision-language-action-models|Vision-Language-Action Models]]
- [[open-world-robot-generalization|Open-World Robot Generalization]]

## 开放问题

- 如何表示 action spaces、camera views 和 morphology differences，才能让迁移可靠？
- 什么时候加入另一个 embodiment 的数据会有帮助，什么时候会引入 negative transfer？
