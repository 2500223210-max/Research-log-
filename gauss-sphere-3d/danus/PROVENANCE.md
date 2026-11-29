# Danus 机制来源与 Git 适配

2026-11-29 核查了用户本地 dns项目文件中的 ARCHITECTURE.md、danus/core/schema.py、global_memory.py、execution/layout.py，以及旧项目 gromov_generic_local_rigidity 的目录、project.json、TASK 和日志样例。这里不复制旧项目数学内容、身份配置或运行控制文件。

| 已核查机制 | 本仓库实现 |
|---|---|
| 项目问题、目标和研究者目录 | PROBLEM、TARGET、project 与 workers |
| 本地笔记和事件 | 各 session 的 local_memory |
| 11 类共享记忆 | 沿用类别和核心字段，按 session 分文件 |
| 追加状态变化 | 每个 session 的 _status.jsonl |
| 事实依赖与连带撤销 | 规定审阅准入及追加撤销记录，未部署自动级联程序 |
| 内容寻址的事实 ID | 准入时采用 Danus schema 的精确计算方法；不凭空生成历史事实 |
| 独立验证网关和角色门禁 | 本次未安装、未启动 |
| worker 运行状态、PID、停止和轮次控制 | 不导入本机控制文件；历史会话运行状态标为 unknown |
| 定期综合和研究指引 | elaboration 与 master_guidance 记录；未安排自动运行 |

单机 Danus 的共享 kind.jsonl 由本地存储访问；Git 上多个会话改写同一个文件容易冲突，因此改为 global_memory/<session_id>/<kind>.jsonl。身份和日志格式可追溯，但目录不能直接当作未经改造的 Danus 运行时输入。

Danus 原生判断类状态为 open、supported、challenged；可验证声明状态为 unverified、verifying、verified、refuted。当前文件规则没有程序强制力，采用者仍须实际执行审阅与写入检查。若以后接入原生服务，需要单独实现导入、单写者汇总、服务门禁和数据兼容验证。
