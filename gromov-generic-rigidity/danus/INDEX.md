# 旧研究的准确入口

所有下列相对路径的根均为 legacy/2026-11-29。文件精确版本由 inventory.json 中的 repository_path、sha256 和 git_blob_sha1 固定；Git 提交后可直接使用 blob SHA。

| 先读对象 | 路径及作用 |
|---|---|
| 完整旧论文 | paper/main.pdf、paper/main.tex，定理 1.2、章节 4–7 |
| 论文意图及范围 | paper/PROJECT_BRIEF.md、PROBLEM.md、TARGET.md |
| 历史验证与修订 | paper/VERIFY_LEDGER.md、REVISION_LOG.md、PENDING_REVISION_NOTES.md、paper/.runs/*/log.md |
| 引用链 | paper/REFERENCE_LEDGER.md、MANUAL_REFERENCE_CHECK.md、paper/.provenance.json |
| 原猜想的已归档原文 | workers/xhigh/downloads/gromov_1985_isometric_immersions.pdf，第 132 页 |
| 原猜想历史摘录 | fact_graph/facts/19a9a66f6c67867a.md，连同前驱 28df5170e6fe8563 |
| 旧主定理 | fact_graph/facts/f5ab815815ce43e8.md 与其前驱 |
| transverse-history 机制 | fact_graph/facts/f3d3514fd8278b77.md |
| same-span 消去机制 | fact_graph/facts/83262d07e4a149ea.md |
| raw jet 饱和 | fact_graph/facts/5ed40ac76a7a6fd9.md |
| 局部到精确结论 | fact_graph/facts/14032ef8276c013d.md、c0602d3f78380e28.md |
| 局部单射不足的抽象例子 | fact_graph/facts/c017bc991d2305ed.md，圆周平方映射；这不是等距浸入反例 |
| 事实状态核查 | fact_graph/revocation_log.jsonl、fact_graph/_revoked/，及每个节点的 predecessors |
| 共享研究过程 | global_memory/ 下全部 11 类 JSONL 和 verification.jsonl |
| 各旧会话细节 | workers/<历史名>/TASK.md、local_memory/notes.jsonl、events.jsonl |

历史路径 /workspace/danus/runtime/projects/gromov_generic_local_rigidity/... 和 本地 Danus 项目根下的 ... 均映射到本快照下的同一后缀。绝对路径保留在原件中，阅读时通过这张映射定位。

建议顺序为新 TARGET/PROBLEM，原文第 132 页，旧主定理与验证记录，两条有限 jet 机制及其实际前驱，然后按 global_memory 的 obstacle、dead_end、counterexample、proof_attempt 找回已走路线。索引是入口，不代替阅读完整证明与依赖。
