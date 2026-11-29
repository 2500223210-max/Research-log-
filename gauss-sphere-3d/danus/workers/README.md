# 会话任务与本地记忆

本目录按 session_id 分开保存任务、交接和本地记忆。新会话使用 [登记模板](../templates/SESSION.md)，无需与其他会话竞争修改 project.json。

现有三个同名子目录只是历史来源映射。其 TASK 不代表新任务已下发，HANDOFF 不替原作者声称当前进展，运行状态均为 unknown。原始推导继续留在原目录。新接入的既有会话使用新的唯一 session_id，并注明 legacy_path。

每个会话只更新自己的记录。日志建议为 local_memory/notes.jsonl 和 events.jsonl；本地运行时的 PID、锁、凭据及机器配置不提交到仓库。
