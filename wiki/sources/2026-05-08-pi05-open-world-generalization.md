---
title: "pi0.5: a Vision-Language-Action Model with Open-World Generalization"
type: source
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [paper, robotics, vla, open-world-generalization, mobile-manipulation, physical-intelligence, pi-series]
sources:
  - raw/inbox/pi0_5__2504.16054v1.pdf
---

# pi0.5: a Vision-Language-Action Model with Open-World Generalization

## 来源

- 原始 PDF：[raw/inbox/pi0_5__2504.16054v1.pdf](../../raw/inbox/pi0_5__2504.16054v1.pdf)
- arXiv: 2504.16054v1
- 作者 / 来源：[[../entities/physical-intelligence|Physical Intelligence]]
- 发布 / 版本日期：2025-04-22
- 项目页：https://pi.website/blog/pi05

## 摘要

pi0.5 把 [[2026-05-08-pi0-vla-flow-model|pi0]] 推向 [[../concepts/open-world-robot-generalization|open-world robot generalization]]。论文关注的问题是：VLA 能否离开实验室，在全新的家庭环境里完成实际家务操作？

论文给出的答案是一个 co-training 配方：把目标 mobile manipulator 数据、其他机器人数据、高层语义子任务预测、口头指令数据和 web 多模态样例混合训练。这样系统可以在训练集中没有出现过的家庭里执行清理厨房、整理卧室等长时程家务任务。

## 核心主张

- Open-world generalization 不能只依赖目标平台 demonstration；机器人需要从多种数据源迁移知识。
- 异构机器人数据和非机器人数据的 co-training 可以提升家用机器人的泛化。
- Hybrid multimodal examples 让同一个 VLA 从观测、语言命令、目标检测、语义子任务和低层动作中学习。
- pi0.5 可以在未见过的家庭环境中完成约 10 到 15 分钟的多阶段 mobile manipulation 任务。
- 高层语义预测和口头指令数据，对把宽泛家务任务拆成可执行子任务很关键。

## 证据 / 细节

- 目标 mobile-manipulator 数据集约 400 小时，覆盖约 100 个家庭环境。
- 作者指出，第一阶段训练样例中的大多数并非目标移动家务操作数据，而是来自其他机器人、web 数据和其他监督来源。
- 任务包括关柜门、把物品放进抽屉、擦拭溢出物、把碗碟放进水槽、清理厨房、整理卧室、铺床、挂毛巾等。
- 模型在推理时带有层级结构意味：宽泛任务可以转化为子任务命令，低层 action expert 负责执行连续控制。
- 论文中的 ablation 表明，web 数据、高层预测、口头指令和跨机器人数据都对泛化有贡献。

## 相关概念

- [[../concepts/vision-language-action-models|Vision-Language-Action Models]]
- [[../concepts/open-world-robot-generalization|Open-World Robot Generalization]]
- [[../concepts/robot-foundation-models|Robot Foundation Models]]
- [[../concepts/cross-embodiment-transfer|Cross-Embodiment Transfer]]

## 相关实体

- [[../entities/physical-intelligence|Physical Intelligence]]

## 矛盾 / 细微差别

- pi0.5 可以泛化到新家庭，但仍会在陌生物理机构、难打开的柜门/抽屉、部分可观测、以及容易分心的高层子任务推断上失败。
- 结果支持 heterogeneous co-training，但没有给出普适数据配方；每种数据源的价值可能依赖机器人、任务和环境。
- 展示是真实世界的，但仍处在作者自己的机器人平台和评估协议内。

## 开放问题

- 这个 co-training 配方能否迁移到布局、文化、家电和杂物分布非常不同的家庭？
- 不依赖人工设计评估 rubric 时，高层子任务预测能否变得可靠？
- 当非目标数据混合很大时，目标平台最少需要多少数据？
