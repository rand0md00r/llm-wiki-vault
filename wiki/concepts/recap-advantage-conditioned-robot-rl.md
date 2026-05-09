---
title: RECAP and Advantage-Conditioned Robot RL
type: concept
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [robotics, reinforcement-learning, vla, recap]
sources:
  - wiki/sources/2026-05-08-pistar06-recap.md
---

# RECAP and Advantage-Conditioned Robot RL

## 定义

RECAP 是 pi*0.6 论文中用于让 VLA 从真实部署经验中改进的方法，全称是 RL with Experience and Corrections via Advantage-conditioned Policies。

## 为什么重要

Demonstrations 可以教机器人好行为长什么样，但往往不包含部署策略实际会犯的错误。RECAP 试图通过结合 demonstrations、autonomous rollouts、reward feedback 和 human interventions 来弥合这个缺口。

## 证据

- [[../sources/2026-05-08-pistar06-recap|pi*0.6]] 在混合经验上训练 value function，估计 action advantages，并用 improvement indicator 条件化 VLA policy。
- 论文报告在困难真实世界任务上取得明显实践收益，包括 hardest tasks 上 throughput 超过翻倍，failure rates 大约减半。

## 相关页面

- [[vision-language-action-models|Vision-Language-Action Models]]
- [[flow-matching-action-expert|Flow Matching Action Expert]]
- [[robot-foundation-models|Robot Foundation Models]]

## 开放问题

- 面对混乱、长时程家务任务，reward 和 success labels 应该如何设计？
- 当同一个模型同时跨许多任务持续改进时，advantage conditioning 是否仍可扩展？
