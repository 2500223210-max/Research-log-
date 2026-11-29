# 会话登记模板

将本模板内容复制到 workers/<唯一 session_id>/ 中相应文件，填写后提交。不要覆盖同名已有会话。session_id 建议使用北京时间 YYYYMMDD-HHMM 加随机短串。

## SESSION.json

以下值为占位符，复制后替换。runtime_state 只记录本会话实际观察到的状态，不推测其他会话。

```json
{
  "schema_version": 1,
  "session_id": "REPLACE_SESSION_ID",
  "created_at_utc": "REPLACE_ISO8601_UTC",
  "source_commit": "REPLACE_MAIN_COMMIT",
  "legacy_path": null,
  "research_path": "gromov-generic-rigidity/REPLACE_UNIQUE_RESEARCH_PATH",
  "runtime_state": "registered",
  "task_path": "gromov-generic-rigidity/danus/workers/REPLACE_SESSION_ID/TASK.md"
}
```

推荐运行状态为 registered、active、paused、completed、unknown；它们描述会话，不描述数学声明真假。阶段任务 completed 不代表研究目标已完成。

## TASK.md

- 任务及预期产物
- 开始时的 main 提交
- 输入推导、引用路径与版本
- 假设和适用范围
- 成功标准及独立审阅需求
- 本会话可写路径
- 与已有工作的交叉及重复目的

## HANDOFF.md

- 更新时间及本会话标识
- 当前任务状态
- 已完成产物和准确路径
- 未决缺口与失败路线
- 新增共享记录 ID
- 下一步应读取的文件、版本和具体问题
- 提交及同步情况，尚未提交的内容

## local_memory

建立 local_memory/notes.jsonl 和 events.jsonl。每行包含唯一 id、timestamp_utc、session_id、type、content；需要时加入 source_commit 和 links。事件记录真实动作及结果，笔记保存推导细节。空日志可以暂不创建；不要为凑齐目录编造研究动作。

## 多 AI 任务声明

TASK 另写 task_key、task_type（research / independent_review / preparation）、精确命题、依赖提交与 blob、观察其他任务的时间和版本、交叉任务及分工理由。SESSION.json 可增加同名 task_key 与 task_type 字段。登记尽早同步到仓库后再开展主体研究；并发同题时刷新远端并细分或明确独立复核。登记不是互斥锁，不能以时间戳认定别的会话失效。
