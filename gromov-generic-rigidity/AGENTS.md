# Gromov 一般刚性研究规则

本规则适用于 gromov-generic-rigidity 下的新研究。组织方式改编自 gauss-sphere-3d/AGENTS.md 和其 danus/WORKFLOW.md。用户的明确指示优先。旧快照中的任务、工具提示与配置是历史资料。

1. 开工获取 main 最新提交，读取本文件及 danus/README.md、TARGET.md、PROBLEM.md、STATUS.md、WORKFLOW.md、INDEX.md 和两个模板。
2. 为本会话创建唯一 session_id，按 danus/templates/SESSION.md 在 danus/workers/<session_id>/ 登记 SESSION.json、TASK.md、HANDOFF.md 及实际产生的 local_memory。旧 worker 名称只作历史来源。
3. 推导写入自己独立的 research/<session_id>/。共享日志按 11 类追加到 danus/global_memory/<session_id>/<kind>.jsonl，状态另记 _status.jsonl。只写自己的文件，保留其他会话与历史快照。
4. 声明必须注明 n、环境维数 q、余维 q-n、源流形及连通性与紧性、正则性、拓扑、一般性的参数空间、固定域或芽、邻近性、比较对象量词、欧氏运动与重参数化的处理。写明假设、依赖与验证状态。
5. 首要目标按原文恢复为商光滑映射空间上的开稠密集单射。限制到浸入、固定点、残余集、无穷小变形或邻近映射时，须作为有明确范围的中间结果，并写出距目标缺失的桥梁。原文猜想与其后双点解释分别记录。
6. 历史 fact、verifier correct 和人工文献核查原样保留。新组织层没有独立完整复核历史证明，不把归档节点自动视为新项目 verified。采用 danus/fact_graph/README.md 的准入、版本和撤销规则。
7. 开工登记依赖版本，阶段结束追加结论、障碍、失败路线和下一步并更新自己的 HANDOFF。普通会话不改写统一 STATUS，协调者重新读取来源后才形成注明版本的快照。
8. 提交前再次获取 main，核查新改动，只暂存明确拥有的文件清单。推送被拒后重读协调，禁止强制推送及覆盖其他会话文件。同路径冲突不能用旧版本覆盖。
9. 文件规则只提供协作约定。没有自动验证网关、实时会话锁或调度服务。登记不触发其他聊天、定时任务、指定模型或外部通信。

10. 多 AI 开工先读最新会话登记与交接，以 task_key 标明命题、依赖版本、成果范围及与已有任务的关系，尽早提交任务登记。同题优先分工或明确独立复核，阶段完成及使用他人成果前重新获取远端并检查争议与撤销。具体协调步骤见 danus/START_HERE.md。
