---
title: Vision-Language-Action Models
type: concept
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [robotics, vla, multimodal-models]
sources:
  - wiki/sources/2026-05-08-pi0-vla-flow-model.md
  - wiki/sources/2026-05-08-pi05-open-world-generalization.md
  - wiki/sources/2026-05-08-pistar06-recap.md
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Vision-Language-Action Models

## 定义

Vision-language-action model 是一种多模态机器人策略：输入视觉观测和语言指令，输出机器人动作。在 pi 系列论文中，VLA 可以理解为“VLM + 连续控制动作接口”的机器人版本。

## 为什么重要

VLA 是从窄机器人技能走向 [[robot-foundation-models|Robot Foundation Models]] 的候选路径。它让机器人学习复用预训练 vision-language backbone 中的语义知识，同时又通过真实机器人轨迹把模型 grounding 到物理世界。

## 证据

- [[../sources/2026-05-08-pi0-vla-flow-model|pi0]] 使用预训练 VLM backbone 加 flow-matching action expert 来输出连续动作。
- [[../sources/2026-05-08-pi05-open-world-generalization|pi0.5]] 展示了在异构机器人和非机器人数据上训练 VLA，用于未见家庭环境中的移动操作。
- [[../sources/2026-05-08-pistar06-recap|pi*0.6]] 把 VLA 扩展到部署期学习：从 reward、rollouts 和人类纠正中改进。
- [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7]] 加入 rich context conditioning，使 VLA 能使用 mixed-quality data，并在推理时被 steer。

## 相关页面

- [[robot-foundation-models|Robot Foundation Models]]
- [[flow-matching-action-expert|Flow Matching Action Expert]]
- [[open-world-robot-generalization|Open-World Robot Generalization]]

## 开放问题

- VLA 最适合理解为 policy、planner、world model，还是混合体？
- 数据多样性、embodiment 多样性和模型规模如何共同影响 VLA performance scaling？
