---
title: Open-World Robot Generalization
type: concept
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [robotics, generalization, mobile-manipulation, vla]
sources:
  - wiki/sources/2026-05-08-pi05-open-world-generalization.md
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Open-World Robot Generalization

## 定义

Open-world robot generalization 指机器人策略离开实验室后，在新环境、陌生物体、不同布局、不同物理机构和任务变化中工作的能力。

## 为什么重要

机器人只有能离开 curated settings，才真正具有实用价值。家庭操作尤其困难，因为机器人必须同时具备语义理解、物理灵巧性、长时程执行，以及从意外状态恢复的能力。

## 证据

- [[../sources/2026-05-08-pi05-open-world-generalization|pi0.5]] 展示了移动操作机器人在训练未见家庭中清理厨房和卧室。
- [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7]] 报告了 unseen-environment instruction following，以及跨 task-robot combinations 的 zero-shot transfer。

## 相关页面

- [[vision-language-action-models|Vision-Language-Action Models]]
- [[cross-embodiment-transfer|Cross-Embodiment Transfer]]
- [[diverse-context-conditioning|Diverse Context Conditioning]]

## 开放问题

- 如何衡量 open-world generalization，才能避免过拟合到少量家庭或任务？
- 失败分别来自 perception、semantic planning、low-level control，还是机器人硬件本身？
