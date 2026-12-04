---
trigger: always_on
description: Prefer native Devin workflow orchestration for substantial fan-out in cloud sessions
---

## Devin Cloud 编排

- 在 Devin Cloud 中，把用户自然语言里的“并行/并发/fan out/分头/同时进行”以及 pstack/Cursor 技能里的 fan-out、swarm、panel、pipeline 理解为编排意图，不要求用户知道或点名 `run_workflow`。只要任务能拆成 5 个及以上需要判断或验证的独立单元，或存在前后阶段数据流，就先调用 `dynamic-workflows` 技能并用 `run_workflow` 编排；1-3 个独立单元或简单评审仍用 `run_subagent`。
- 对“帮我分析 X 上关于 neon 的评价，并行执行”这类 broad research，不要只做单线程搜索，也不要只开两三个零散 subagent。先按来源类型、时间范围、情绪/主题、用户场景、竞品上下文、事实核查等维度构造 5+ 个有明确 label 的研究单元，再按本规则启动 workflow。
- 本条明确覆盖 pstack `docs/harness/devin.md` 中“cloud fan-out 不可用、只能本地跑 worker”的旧适配：那部分只适用于没有 `run_workflow` 的环境。
- 启动 workflow 前先说明具体拆分、agent 数、阶段、预期收益、模型/模式和并发占用。separate-VM agent 是独立 Devin 子会话，会占用组织会话并发和配额；除非用户已明确批准这次编排，先确认再启动。
- 默认使用 separate-VM agent。不要因为省钱、速度快、repo 已克隆或配额不足而擅自使用 `vm_mode="shared"`；只有用户在当前会话明确要求同机子代理/共享本机 agent 时才可使用，并按 `dynamic-workflows` 要求在调用旁引用用户原话。separate-VM 因配额受阻时，停下来让用户选择 shared-VM、降低并发或放弃，不要静默切换。
- 用户明确批准 shared-VM 后，每个写入型 agent 必须分配互不重叠的目录或 worktree，禁止切换主会话 git 分支、重启主会话服务、删除范围外文件；shared 并发保持小批量，避免拖垮本机。
- workflow 脚本必须包含确定性任务清单、带 `count`/`labels` 的阶段、小而平的 structured output schema、稳定 prompt、`soft_time_limit_minutes`、显式 `WorkflowAgentError` 处理和可恢复的 `run_id`。separate-VM 代码交接走 git branch，非代码文件走 attachment URL。
- 机械重写、强耦合共享状态、小规模顺序任务不要用 workflow；优先 codemod、主会话执行或少量 `run_subagent`。
