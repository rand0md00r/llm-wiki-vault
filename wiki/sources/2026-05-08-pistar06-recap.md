---
title: "pi*0.6: a VLA That Learns From Experience"
type: source
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [paper, robotics, vla, reinforcement-learning, recap, physical-intelligence, pi-series]
sources:
  - raw/inbox/pi0_6__2511.14759v2.pdf
---

# pi*0.6: a VLA That Learns From Experience

## 来源

- 原始 PDF：[raw/inbox/pi0_6__2511.14759v2.pdf](../../raw/inbox/pi0_6__2511.14759v2.pdf)
- arXiv: 2511.14759v2
- 作者 / 来源：[[../entities/physical-intelligence|Physical Intelligence]]
- 发布 / 版本日期：2025-11-19
- 项目页：https://pi.website/blog/pistar06

## 摘要

这篇论文研究 VLA 如何在部署后继续改进，而不是只依赖 demonstration。论文提出 RECAP，即 RL with Experience and Corrections via Advantage-conditioned Policies。

RECAP 从带有 offline RL 支持的预训练 VLA 出发，将其部署到真实机器人上，收集 autonomous rollouts 和人类 intervention，在这些经验上训练 value function，再用估计出的 advantage 条件化策略以改进行为。最终模型称为 pi*0.6。

## 核心主张

- 通用 robot foundation model 在预训练后仍需要练习，尤其是要掌握困难真实世界技能时。
- [[../concepts/recap-advantage-conditioned-robot-rl|RECAP]] 为 flow-based VLA 提供了一种可扩展的 RL-style 改进方式。
- Advantage conditioning 可以把异构经验转化为策略改进，而不必依赖脆弱的纯在线 RL 循环。
- Autonomous execution 中的人类 intervention 很有价值，因为它们展示了模型真实失败状态附近的纠正动作。
- 在最难的评估任务上，RECAP 让 task throughput 超过翻倍，并大约将 failure rate 减半。

## 证据 / 细节

- 数据来源包括 demonstrations、on-policy autonomous collection、reward feedback 和专家 teleoperated interventions。
- 方法训练 value function，估计 action advantage，并用由 advantage 得出的 improvement indicator 条件化策略。
- 评估任务包括真实家庭中的多样衣物折叠、纸箱组装，以及使用专业咖啡机制作 espresso drinks。
- 论文使用 throughput 和 success rate 作为实践指标：throughput 统计每小时成功完成的任务数，success rate 基于人工标注统计成功 episode 比例。
- 该来源把 pi*0.6 定位为 pi0.6 的 RL 改造版本，而 pi0.6 又被描述为 [[2026-05-08-pi05-open-world-generalization|pi0.5]] 的改进版。

## 相关概念

- [[../concepts/vision-language-action-models|Vision-Language-Action Models]]
- [[../concepts/recap-advantage-conditioned-robot-rl|RECAP and Advantage-Conditioned Robot RL]]
- [[../concepts/robot-foundation-models|Robot Foundation Models]]
- [[../concepts/flow-matching-action-expert|Flow Matching Action Expert]]

## 相关实体

- [[../entities/physical-intelligence|Physical Intelligence]]

## 矛盾 / 细微差别

- RECAP 从 imitation 走向 experience-driven improvement，但仍依赖真实机器人部署、reward 定义，以及某些设置下的人类纠正。
- 论文在困难任务上的结果很强，但还不足以证明一个 RL 配方可以解决所有 robot self-improvement 问题。
- 这种方法把部分负担从 demonstration collection 转移到了部署运维、评估和 intervention 基础设施上。

## 开放问题

- 随着任务和环境扩展，需要多少人类 intervention？
- 面对更长时程、稀疏或模糊 reward 的任务，advantage-conditioned policy extraction 能否保持稳定？
- 当机器人时间很稀缺时，RECAP 与 online RL 或 preference-based robot learning 相比如何？
