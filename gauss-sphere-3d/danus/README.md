# 三维球问题的 Danus 组织层

这里将三维球问题的研究记录组织为研究者本地记忆、共享研究记忆和经过独立审阅的事实三层。原始推导继续保存在原目录，历史路径和 Git 历史保持不变。

这是依据用户本地 Danus 源码建立的 Git 多会话适配层。它不启动 Danus worker、验证 HTTP 服务、MCP 网关或自动续跑；当前没有自动角色权限和验证准入门禁。独立审阅台账与程序强制的 Danus 验证服务须明确区分。

## 开工入口

先读 [目标](TARGET.md)、[状态快照](STATUS.md)和[研究流程](WORKFLOW.md)，再用[会话模板](templates/SESSION.md)登记唯一 session_id。[新会话提示](START_HERE.md)可直接用于新的研究聊天。项目指令入口为 [AGENTS.md](../AGENTS.md)。

## 文件导航

| 文件或目录 | 用途 |
|---|---|
| [PROBLEM.md](PROBLEM.md) | 计数对象、符号和假设 |
| [TARGET.md](TARGET.md) | 完成标准 |
| [project.json](project.json) | 已观察会话的目录映射 |
| [INDEX.md](INDEX.md) | 历史记录入口与版本 |
| [inventory.json](inventory.json) | 导入快照中的全部球问题文件路径及 blob SHA |
| [STATUS.md](STATUS.md) | 带来源的研究汇总 |
| [workers](workers/README.md) | 各会话任务和交接 |
| [global_memory](global_memory/README.md) | 11 类共享记录与状态事件 |
| [fact_graph](fact_graph/README.md) | 独立审阅准入、依赖与撤销 |
| [paper](paper/README.md) | 论文、验证和修订台账 |
| [PROVENANCE.md](PROVENANCE.md) | 已核查的 Danus 机制与适配差异 |

## 维护边界

会话记录按 session_id 分开写入。共享摘要是可重建的视图，原始记录及其引用版本是追溯依据。现有三个研究目录登记为历史来源，当前运行状态未知；组织层没有给其他会话发出任务，也没有把历史研究稿提升为已验证事实。

## 历史记录第一轮衔接

2026-11-29 已完成 [第一轮文档衔接](bridges/20261129/README.md)：382 个历史文件编目、33 条关键来源记录，保留假设、范围、原复核措辞与未决事项。全文导航 8、摘读 146、仅索引 113、仅文件名 115；未进行证明检查、证书运行或新数学推理。本次不改变任何候选结论的验证状态。
