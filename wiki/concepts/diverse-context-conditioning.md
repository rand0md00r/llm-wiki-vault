---
title: Diverse Context Conditioning
type: concept
status: growing
created: 2026-05-08
updated: 2026-05-08
tags: [robotics, vla, prompting, context-conditioning, steerable-models]
sources:
  - wiki/sources/2026-05-08-pi07-steerable-generalist-vla.md
---

# Diverse Context Conditioning

## 定义

Diverse context conditioning 是 pi0.7 的训练策略：用比任务语言更丰富的 prompt/context 来训练机器人策略。Context 可以包括详细语言、subgoal images、episode metadata、quality 和 length 信号，以及 control mode。

## 为什么重要

大型机器人数据集包含互不兼容的策略、mixed-quality behavior、失败样例、specialist policies 和非机器人样例。丰富 context 告诉模型一条轨迹代表哪种行为模式，使策略更可 steer，并降低在不兼容行为之间做平均的风险。

## 证据

- [[../sources/2026-05-08-pi07-steerable-generalist-vla|pi0.7]] 使用 context conditioning 从 demonstrations、autonomous data、失败、人类视频和 web multimodal data 中学习。
- 论文报告 context diversity 和 dataset diversity 会相互增强：当模型有足够 context 去解释数据时，diverse data 的帮助更大。

## 相关页面

- [[vision-language-action-models|Vision-Language-Action Models]]
- [[open-world-robot-generalization|Open-World Robot Generalization]]
- [[cross-embodiment-transfer|Cross-Embodiment Transfer]]

## 开放问题

- 哪些 context fields 是本质性的，哪些只是便利的工程细节？
- 部署后的机器人能否推断缺失 context，还是必须由人类或辅助模型提供？
