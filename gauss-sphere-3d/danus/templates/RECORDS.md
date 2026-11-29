# 共享记录格式

所有记录为 UTF-8 JSONL，每行一个对象。每条 id 使用 session_id 加随机 UUID，跨文件唯一。下列示例值为占位符，使用前填写。已有记录不原地改写；更正时新增记录并用 links.supersedes 指向旧 ID。

## 类别与初始状态

| kind | 含义 | 默认 verifiable | 初始 status |
|---|---|---|---|
| conclusion | 有证据的结论声明 | true | unverified |
| example | 例子 | true | unverified |
| counterexample | 反例声明 | true | unverified |
| proof_attempt | 证明尝试 | true | unverified |
| plan | 计划 | false | open |
| dead_end | 失败路线判断 | false | open |
| direction | 研究方向 | false | open |
| obstacle | 障碍判断 | false | open |
| master_guidance | 协调者的阶段指引 | false | open |
| verification | 独立审阅或具体检查的记录 | false | open |
| elaboration | 协调者的阶段综合 | false | open |

保存到 global_memory/<session_id>/<kind>.jsonl。true 类别要求非空 evidence，必要时含完整证明或明确固定版本的证明链接。verification 中另注明 check_type：analytic_full、analytic_local、parameter_certificate、numerical 或 organizational。只记录确实完成的检查，并注明 reviewed_commit、reviewed_blobs、reviewer、verdict、critical_errors、gaps、report_path；不是每种检查都能支持事实准入。

## 声明记录

```json
{"id":"REPLACE_SESSION_ID:REPLACE_UUID","timestamp_utc":"REPLACE_ISO8601_UTC","author":"REPLACE_SESSION_ID","kind":"conclusion","claim":"准确陈述","evidence":"证明文本或固定版本证明链接","verifiable":true,"status":"unverified","fact_id":null,"links":{"source_commit":"REPLACE_COMMIT","source_paths":[],"predecessors":[]},"glossary":{},"assumptions":["Dirichlet GRH"],"scope":"明确逐点或平均、变量和端点"}
```

## 状态事件

状态事件写入本会话的 _status.jsonl，保留 id 指向原记录，并用 event_id 唯一区分事件。

```json
{"event_id":"REPLACE_SESSION_ID:REPLACE_UUID","timestamp_utc":"REPLACE_ISO8601_UTC","author":"REPLACE_SESSION_ID","id":"REPLACE_CLAIM_ID","previous_status":"unverified","status":"verifying","fact_id":null,"evidence_record_id":null,"reason":"已交付固定版本完整证明以供审阅"}
```

可验证声明使用 unverified、verifying、verified、refuted；判断记录使用 open、supported、challenged。verified 必须关联通过准入的事实及审阅记录，不能只凭脚本退出成功设置。refuted 必须提供具体反例或错误依据；其他依赖节点通过撤销台账处理。

同一声明的状态由记录所有者或明确指定的汇总者维护，其他会话追加独立审阅、反驳或状态建议并引用原 ID。有两个不兼容状态事件时标为待协调，不按不同机器时间戳强行选出“正确”状态。读取时先展示原记录，再折叠经过协调的状态事件；本次未部署自动汇总程序。
