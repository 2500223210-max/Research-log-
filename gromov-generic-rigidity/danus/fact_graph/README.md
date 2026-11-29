# 事实准入与依赖

facts 目录只用于已经独立完整审阅的数学声明。历史事实保留在 ../legacy/2026-11-29/fact_graph，其原始服务状态不自动构成本项目的准入。本目录尚无新准入节点。共享记忆、原索引中的“复核”和程序覆盖成功都不能自行生成事实。

## 准入条件

- 声明、完整证明、假设、符号和每个依赖均固定到提交及 blob 版本。
- 审阅者独立于作者，报告注明身份及实际审阅范围。完整解析审阅的 verdict 为 correct，critical_errors 和 gaps 均为空；报告路径及固定版本可读取。
- 每个 predecessor 都已通过同样准入且未被撤销。外部定理记录准确引用与实际使用的范围。
- 保存原始审阅报告及 verification 事件，然后由明确的汇总者写入事实并追加对应声明状态。没有实际审阅者和报告时保持 unverified。
- 若使用 Danus 原生服务，须另记服务接受及成功入库的回执。当前只有文件约定，没有程序强制门禁，不得把手工台账声称为服务接受。

## 节点格式

采用 Danus Fact 的核心字段：fact_id、problem_id、author、predecessors、glossary_introduces、external_refs，以及 statement、proof 和可选 intuition；另附 review_record_id、review_report 和 reviewed_commit。节点保存为 facts/<fact_id>.md。

fact_id 按 Danus core/schema.py 的 compute_fact_id 精确计算：问题 ID、排序后的前驱、排序后的术语定义、规范化声明和证明，以该实现的 JSON 序列化方法作 SHA-256，取前 16 位十六进制。外部文献元数据不进入 ID。接入时必须核对原实现，不能只按“相似哈希”生成。当前没有生成事实 ID。

## 撤销

发现错误时在 revocation_log.jsonl 追加唯一事件，写明目标 fact_id、理由、证据、时间和作者；列出全部已知后继并追加其失效事件。原证明与审阅报告保留，读者读取事实时必须同时核查撤销台账和全部前驱。撤销不是 refuted 状态的替代，后继因依赖失效不一定命题本身为假。

当前没有自动依赖遍历或级联程序；汇总者必须显式核查受影响闭包，并记录是否已完成。未完成闭包检查时，把相关后继标为待复核，不得继续作为有效依据。
