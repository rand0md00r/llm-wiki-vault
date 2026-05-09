---
title: Physical Intelligence
type: entity
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [organization, robotics, physical-intelligence, pi-series]
sources:
  - wiki/sources/2026-05-08-pi0-vla-flow-model.md
  - wiki/sources/2026-05-08-pi05-open-world-generalization.md
  - wiki/sources/2026-05-08-pistar06-recap.md
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Physical Intelligence

## 摘要

Physical Intelligence 是当前 vault 已摄入的 pi 系列 robot foundation model 论文的作者/来源机构。这组论文展示了一条技术演进线：从 VLM-backed robot control，到开放世界家务泛化，到 experience-driven RL 改进，再到可 steer 的通用 VLA。

## 关键事实

- 已摄入论文都把 Physical Intelligence 标为作者/来源，并给出 `physicalintelligence.company` 或 `pi.website` 下的项目页。
- 这些论文聚焦用 [[../concepts/vision-language-action-models|vision-language-action models]] 做通用机器人操作。
- pi 系列反复使用一组核心配方：宽泛机器人数据、VLM 语义、flow-based action modeling、post-training 或部署经验，以及越来越丰富的 context conditioning。

## 相关页面

- [[../maps/physical-intelligence-pi-series|Physical Intelligence pi Series]]
- [[../sources/2026-05-08-pi0-vla-flow-model|pi0: A Vision-Language-Action Flow Model for General Robot Control]]
- [[../sources/2026-05-08-pi05-open-world-generalization|pi0.5: a Vision-Language-Action Model with Open-World Generalization]]
- [[../sources/2026-05-08-pistar06-recap|pi*0.6: a VLA That Learns From Experience]]
- [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7: a Steerable Generalist Robotic Foundation Model with Emergent Capabilities]]

## 开放问题

- pi 系列中哪些组件是通用研究贡献，哪些更偏公司内部系统工程？
- 性能有多少依赖私有数据采集基础设施？
