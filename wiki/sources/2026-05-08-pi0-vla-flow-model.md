---
title: "pi0: A Vision-Language-Action Flow Model for General Robot Control"
type: source
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [paper, robotics, vla, robot-foundation-models, physical-intelligence, pi-series]
sources:
  - raw/inbox/2410.24164v4.pdf
---

# pi0: A Vision-Language-Action Flow Model for General Robot Control

## 来源

- 原始 PDF：[raw/inbox/2410.24164v4.pdf](../../raw/inbox/2410.24164v4.pdf)
- arXiv: 2410.24164v4
- 作者 / 来源：[[../entities/physical-intelligence|Physical Intelligence]]
- 发布 / 版本日期：2026-01-08
- 项目页：https://physicalintelligence.company/blog/pi0

## 摘要

这篇论文提出 pi0，一个用于通用机器人控制的 [[../concepts/vision-language-action-models|vision-language-action model]]。核心设计是从预训练 VLM backbone 出发，加入面向机器人动作的 action expert，并用 flow matching 训练策略，使模型能够输出连续 action chunks 来完成灵巧操作。

论文把 pi0 定位为 [[../concepts/robot-foundation-models|robot foundation model]] 的原型：先在宽泛的跨机器人数据上预训练，再直接 prompt 基础模型，或在高质量任务数据上 post-train，以掌握更难的长时程技能。

## 核心主张

- VLM 预训练为机器人策略提供了有用的语义理解和语言跟随先验。
- [[../concepts/flow-matching-action-expert|Flow matching action expert]] 适合连续、高频机器人控制，因为它可以表示多模态 action chunks。
- Cross-embodiment 预训练让同一个模型可以作为单臂机器人、双臂机器人和移动操作机器人的基础策略。
- 对复杂灵巧任务而言，“预训练 + post-training”的配方比单纯宽泛预训练或单纯窄任务训练更有用。
- 在论文的 direct prompting 和 fine-tuning 对比中，pi0 优于 OpenVLA、Octo 和较小的非 VLM baseline。

## 证据 / 细节

- 模型使用 PaliGemma 作为 VLM backbone，并为机器人状态和动作加入 action expert。论文报告的规模是 3B 参数 VLM backbone，加上约 300M 参数的 action expert。
- 训练混合数据包含超过 10,000 小时机器人数据、7 种 Physical Intelligence 机器人配置、68 个内部任务，以及 OXE 等开源机器人数据。
- 评估包括 shirt folding、table bussing、grocery bagging、toast removal 等 direct-prompting 任务，也包括 laundry folding、box assembly、mobile manipulation 等 post-trained 任务。
- 论文报告 pi0 在若干较简单 out-of-box 任务上接近完全成功，并在测试任务中相对 baseline 有大幅提升。
- 对复杂任务，作者强调高质量 post-training 数据提供流畅策略，而更宽泛的预训练帮助模型恢复错误和提升鲁棒性。

## 相关概念

- [[../concepts/vision-language-action-models|Vision-Language-Action Models]]
- [[../concepts/robot-foundation-models|Robot Foundation Models]]
- [[../concepts/flow-matching-action-expert|Flow Matching Action Expert]]
- [[../concepts/cross-embodiment-transfer|Cross-Embodiment Transfer]]

## 相关实体

- [[../entities/physical-intelligence|Physical Intelligence]]

## 矛盾 / 细微差别

- 这篇论文有力支持“VLM-backed robot policy 可以扩展到更灵巧任务”，但还没有解决如何选择和加权预训练数据混合。
- 一些任务仍不稳定；作者也明确把数据组成和“如何预测一个任务需要多少/哪类数据”列为开放问题。
- 当前来源是 vault 中的本地 PDF，其主张尚未与独立复现结果交叉核验。

## 开放问题

- 性能提升分别来自 VLM 语义、action chunking、数据规模、还是私有机器人数据混合？
- pi0 这类模型要离开 curated demo 场景，需要多少 task-specific post-training？
- 同样的架构能否迁移到非操作任务，例如 navigation 或 legged locomotion？
