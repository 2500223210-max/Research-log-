# 共享研究记忆

使用 [记录格式](../templates/RECORDS.md)规定的 11 类类别和状态。每个会话追加 global_memory/<session_id>/<kind>.jsonl，不共同改写一个 kind 文件。状态事件保存在该会话的 _status.jsonl。

初始化目录 organizer-20261129-import 只保存本次组织工作所做的来源声明导入与组织说明。它没有完成数学验证，也没有向其他会话分配任务。其 conclusion 记录仅登记原索引报告的候选，状态为 unverified。

原始记录是追溯依据，STATUS 是带版本的汇总视图。不同会话的审阅可以交叉引用原声明 ID；并发冲突按 WORKFLOW 和模板处理。空类别文件表示尚无条目。
