---
title: Flow Matching Action Expert
type: concept
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [robotics, vla, flow-matching, action-chunking]
sources:
  - wiki/sources/2026-05-08-pi0-vla-flow-model.md
  - wiki/sources/2026-05-08-pistar06-recap.md
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Flow Matching Action Expert

## 定义

Flow matching action expert 是接在 VLM/VLA backbone 后面的机器人专用模块，用于生成连续 robot action chunks。在 pi 系列中，它用于避免把灵巧机器人控制简化成离散的 text-like tokens。

## 为什么重要

灵巧操作通常需要平滑、高频、多模态的动作分布。Flow matching 给策略提供了表达力强的连续动作头，同时保留预训练 vision-language model 的语义优势。

## 证据

- [[../sources/2026-05-08-pi0-vla-flow-model|pi0]] 用 flow matching 和 action chunking 处理 laundry folding、table cleaning 等任务。
- [[../sources/2026-05-08-pistar06-recap|pi*0.6]] 在 flow-based VLA 上构建 RL-style advantage conditioning。
- [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7]] 保留 flow-based VLA 建模，但重点转向更丰富的 prompt/context 设计。

## 相关页面

- [[vision-language-action-models|Vision-Language-Action Models]]
- [[robot-foundation-models|Robot Foundation Models]]

## 开放问题

- 在机器人控制中，flow matching 什么时候优于 diffusion、离散 autoregressive actions 或 direct regression？
- 实时操作里，flow-based action expert 能容忍多大 latency？
