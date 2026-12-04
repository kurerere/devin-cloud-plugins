---
trigger: always_on
description: pstack model selection and delegation preferences
---

## pstack 模型与委派

- 启动 `/poteto-mode` 即授权按其工作流自动委派（含 Fan-out），无需逐次确认。
- 子代理一律继承主会话的模型与实际推理档位：Devin 委派用 `subagent_general`，不创建宿主独立的 pstack 模型配置文件，不改用固定模型预设或默认路由；无法确认会继承时由主会话执行。所有角色 `inherit-parent`，推理预算偏好 `medium (high)`。
- 保留面板默认席位数；无法保证不同厂商模型时，交叉评审步骤跳过并说明。
