---
trigger: always_on
description: pstack model selection and delegation preferences
---

## pstack 模型与委派

- 使用 pstack 时保留主会话选定的模型。所有角色使用 `inherit-parent`，以本共享指令覆盖技能的固定模型默认值；不另外创建或改写各宿主的独立模型配置文件。推理预算偏好 `medium (high)`，继承时保留主会话的实际推理档位。
- 在 pstack 工作流或独立代码评审中，只有我明确要求使用子代理时才委派。使用宿主支持的主模型继承方式：Devin 用 `subagent_general`，Antigravity 用 `model: inherit`。无法确认会继承时，由主会话执行，不改用固定模型预设或默认路由。
- 保留面板的默认席位数；需要不同厂商模型的交叉评审步骤跳过并说明。
