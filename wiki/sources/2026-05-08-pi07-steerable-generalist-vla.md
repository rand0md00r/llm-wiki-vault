---
title: "pi0.7: a Steerable Generalist Robotic Foundation Model with Emergent Capabilities"
type: source
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [paper, robotics, vla, steerable-models, context-conditioning, physical-intelligence, pi-series]
sources:
  - raw/inbox/pi0_7__2604.15483v2.pdf
---

# pi0.7: a Steerable Generalist Robotic Foundation Model with Emergent Capabilities

## 来源

- 原始 PDF：[raw/inbox/pi0_7__2604.15483v2.pdf](../../raw/inbox/pi0_7__2604.15483v2.pdf)
- arXiv: 2604.15483v2
- 作者 / 来源：[[../entities/physical-intelligence|Physical Intelligence]]
- 发布 / 版本日期：2026-04-24
- 项目页：https://pi.website/pi07

## 摘要

pi0.7 提出一个可 steer 的 [[../concepts/robot-foundation-models|robot foundation model]]，训练时使用 diverse context conditioning。它不只根据语言任务描述进行条件化，prompt 还可以包含详细语言、subgoal images、episode metadata、quality/length 信号和 control-mode 信息。

目标是让异构数据可用，同时避免模型把互不兼容的策略平均成平庸行为。通过告诉模型“不只是发生了什么，还包括它是如何发生的、质量条件是什么”，pi0.7 可以吸收 demonstrations、包含失败的 autonomous data、specialist policies、非机器人数据和 web 多模态数据。

## 核心主张

- Detailed context conditioning 让 VLA 更可 steer：prompt 不仅指定做什么，还能指定应该如何完成任务。
- [[../concepts/diverse-context-conditioning|Diverse context conditioning]] 帮助模型从 mixed-quality data 中学习，而不坍缩为平庸的平均行为。
- pi0.7 在没有 task-specific post-training 的情况下展示了灵巧长时程任务上的 out-of-the-box performance。
- 模型展示了 unseen environments 中的 instruction following、zero-shot [[../concepts/cross-embodiment-transfer|cross-embodiment transfer]] 和 compositional task generalization。
- 论文强调 dataset diversity 和 context diversity 之间存在强协同。

## 证据 / 细节

- Prompt 设计包括 subtask instructions、生成的 subgoal images、episode metadata 和 control mode。
- 训练数据包括机器人 demonstrations、autonomous data、来自 RL post-trained agents 的数据、失败数据、egocentric human data 和通用 web multimodal data。
- 评估任务包括操作 espresso machine、折叠衣物、取出垃圾袋、折纸箱、削蔬菜，以及涉及厨房电器的任务。
- 论文报告 pi0.7 可以把 shirt folding 这样的灵巧任务迁移到没有接受过该 laundry task 训练的机器人上。
- 讨论部分指出，seen tasks 的成功率可以超过 90%，而 zero-shot 或 unseen task-robot combinations 较低，大约在 60-80% 区间。

## 相关概念

- [[../concepts/vision-language-action-models|Vision-Language-Action Models]]
- [[../concepts/diverse-context-conditioning|Diverse Context Conditioning]]
- [[../concepts/open-world-robot-generalization|Open-World Robot Generalization]]
- [[../concepts/cross-embodiment-transfer|Cross-Embodiment Transfer]]

## 相关实体

- [[../entities/physical-intelligence|Physical Intelligence]]

## 矛盾 / 细微差别

- 论文主张 emergent capabilities，但报告的 zero-shot success 仍低于 in-distribution task performance。
- Context conditioning 降低了异构数据歧义，但也引入了对 metadata、subgoal generation 和 prompt construction 的新依赖。
- 来源显示出较强的 compositional generalization，但已评估的组合仍受可用机器人技能、环境和安全约束限制。

## 开放问题

- 哪些 context field 最关键：subgoal images、quality metadata、detailed language、control mode，还是它们的交互？
- 部署时模型能否自动推断有用 context，还是性能依赖 engineered prompts 和辅助模型？
- 如何把 pi0.7-style steering 从 task-specific demo selection 和 operator protocol 中独立评估出来？
