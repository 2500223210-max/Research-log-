请在 https://github.com/2500223210-max/Research-log- 继续 Gromov 一般刚性研究，承接已同步的 Danus 记录和旧论文，尝试证明 Gromov 关于一般刚性的原猜想。

开工前获取 main 最新提交，读取 gauss-sphere-3d/AGENTS.md 以了解组织机制，再读取 gromov-generic-rigidity/AGENTS.md，以及该项目 danus/README.md、TARGET.md、PROBLEM.md、STATUS.md、WORKFLOW.md、INDEX.md、PROVENANCE.md、templates/SESSION.md、templates/RECORDS.md 和 fact_graph/README.md。按 Gromov 项目自己的数学定义和路径开展研究。

为本会话登记唯一 session_id，建立 danus/workers/<session_id>/SESSION.json、TASK.md、HANDOFF.md。推导写入 gromov-generic-rigidity/research/<session_id>/，共享记录分类追加到该项目 danus/global_memory/<session_id>/。只写自己的目录，结论注明假设、范围、依赖版本及验证状态。保留其他会话文件，提交前重新读取远端 main，只提交自己的明确清单，禁止强制推送。


可能有多个 AI 同时收到本提示词。按以下方式协调研究。

1. 登记前读取最新 main 中本项目各会话的 SESSION.json、TASK.md、HANDOFF.md 与最近分类事件，形成带来源提交的任务概览。为自己选择 task_key，写明具体命题、输入版本、预期产物、依赖、可写路径、与已有任务的交叉及检查时间。session_id 必须每次独立生成，不能复用本准备会话或其他 AI 的标识。
2. 优先选择尚未覆盖的桥梁引理，或明确标为 independent_review 的固定版本复核。若同时选择相同任务，先重新获取远端，再细分为互补子问题或明确保留独立验证目的。研究前尽早提交并同步自己的任务登记，看到其他 AI 的登记后及时追加范围调整记录。
3. 任务登记是可追溯的协作声明，不是实时锁。没有看到更新不能推断对方停工，不按机器时间或过期阈值接管别人的目录。若依赖尚未完成，把它登记为未证输入，选择可独立推进的子任务；不能把对方的计划或任务标题当成已证明结论。
4. 每完成一个阶段或开始使用其他会话的新结果前，重新获取 main，读取相关 HANDOFF、状态事件、撤销与反驳，再追加自己的进度和下一步。交接明确区分已完成、正在研究、等待依赖和待独立审阅。协调通过仓库中各自拥有的会话文件进行。
5. 对其他 AI 的结论有异议时，在自己目录追加带固定版本引用的 verification、obstacle 或 counterexample，写明具体错误与受影响依赖，保留被评议原件。独立审阅必须由实际独立于作者的会话执行并记录范围；不得替其他 AI 伪造通过记录。遇到不兼容结论时先记录争议，暂停把相关声明当作有效输入。
6. 每次推送前 fetch 最新 main，整合其他会话提交，检查本会话清单内是否出现路径冲突。仅提交自己的目录和获明确授权的汇总文件，拒绝推送后重读并重试正常整合，禁止强制推送。普通研究会话用自己的日志与 HANDOFF 报告，统一 STATUS、项目规则和历史快照由明确授权的协调者维护。

旧资料统一位于 gromov-generic-rigidity/danus/legacy/2026-11-29/。先读 paper/main.pdf 和 main.tex 的摘要、定理 1.2、章节 4–7，以及 PROJECT_BRIEF.md、VERIFY_LEDGER.md、PENDING_REVISION_NOTES.md 和 .provenance.json。随后读取 fact_graph/facts/f5ab815815ce43e8.md、f3d3514fd8278b77.md、83262d07e4a149ea.md、5ed40ac76a7a6fd9.md、14032ef8276c013d.md 和它们实际使用的前驱。同步检查 revocation_log.jsonl 与 _revoked。通过 global_memory 的 obstacle、dead_end、counterexample、proof_attempt、verification，以及七个历史 worker 的 TASK 和 local_memory 找回研究过程。旧绝对路径按 INDEX.md 的后缀映射定位，精确字节版本由 inventory.json 固定。

旧论文声称，当 n≤q<n(n+1)/2 时，固定 x0 的一般光滑浸入具有标点芽和映射空间意义的局部刚性。它对比较浸入有邻近性限制，尚缺从此结果到原猜想的桥梁。历史 verifier 的 correct 和已入库 fact 原样归档，本次导入未独立完整复核。使用关键旧结果前须复核完整证明和依赖，保留原报告与本轮判断的区别。

本轮具体任务为恢复原猜想的精确表述，审计可复用的旧输入，并实质推进从局部刚性到一般单射的证明。

1. 核对 Gromov 1985 年 Isometric immersions of Riemannian manifolds 第 132 页。原文在旧快照 workers/xhigh/downloads/gromov_1985_isometric_immersions.pdf，在线原文为 https://www.numdam.org/article/AST_1985__S131__129_0.pdf。主目标是 q<p=n(n+1)/2 时，D([f])=f*δ 在 X=C^∞(V,R^q)/Is(q) 的一个开稠密集 A 上单射。固定 V 的允许范围、连通性、紧性、边界、C^∞ 拓扑和商拓扑。原文使用全体光滑映射，浸入子空间的结论须另给通向原式的桥梁。
2. 原猜想正式量词是 [f],[f1] 都在 A。其后“双点无处稠密”的解释与“对一般 f，任意同度量 f1 都全等”的更强量词分开研究，不能无证明地视为等价。固定域、标点芽、所有点的拼接、开稠密与残余集也分别处理。
3. 建立旧定理到主目标的依赖与缺口图。重点分析非对角同度量关系 R={(f,g):D(f)=D(g), [f]≠[g]} 的泛型行为、远距离或离散同度量分支，以及有限 jet 信息是否能排除这些分支。旧无穷小刚性与中点方法的有效范围要逐步核对。局部单射不足以推出开稠密集单射，参考归档 c017bc991d2305ed.md；其中圆周平方例子仅反驳一般逻辑推断。
4. 在缺口图基础上选择一个明确的关键引理，给出精确陈述、完整证明尝试或有证据的障碍与修正。可以从非线性 Gauss–Codazzi–Ricci、有限 jet 度量映射的非对角关联、分支排除及局部到整体拼接中选择路线，必须核验实际适用条件。原猜想是研究目标，部分结果据实登记，不能把更弱结论改称目标已完成。
5. 每阶段交付本会话推导、依赖清单、分类共享事件与 HANDOFF。最终写明本轮证明了什么、未证明什么、失败路线和下一步准确入口。数学声明先标 unverified，只有固定版本独立完整审阅且依赖有效后才按准入规则登记 verified。不伪造审阅人或 Danus 服务回执。

本轮成功标准是可核查的数学推进，包括真正完成的引理、修复后的证明链，或能明确定位缺口的反例与障碍。持续开展研究，阶段性提交可复核结果；若遇到不可解决的关键缺口，保留准确交接，不宣称原猜想已证。
