# 历史研究记录第一轮衔接

本轮把旧研究接入 Danus 组织层，提供来源声明、版本脉络、未决事项和续接入口。输入固定在提交 [47c801fc9c9c00fc26ed2bc307a327747c6325e5](https://github.com/2500223210-max/Research-log-/commit/47c801fc9c9c00fc26ed2bc307a327747c6325e5)；原文件与历史保持原状。

本轮仅做文档整理。没有检查证明、执行数学脚本或证书、复算数据、访问外部论文核实结论，或开展新的数学推理。所有数学声明保留 unverified；原文中的 proved、audit、已复核均为来源当时的措辞。

## 四组交接入口

| 来源 | 历史文件数 | 交接摘要 | 逐文件清单 |
|---|---:|---|---|
| 早期公共记录 | 14 | [公共记录交接](common/HANDOFF.md) | [catalog](common/catalog.json) |
| Astra 组 | 40 | [Astra 交接](astra/HANDOFF.md) | [catalog](astra/catalog.json) |
| 平行组 | 229 | [平行组交接](parallel/HANDOFF.md) | [catalog](parallel/catalog.json) |
| 切片组 | 99 | [切片组交接](slices/HANDOFF.md) | [catalog](slices/catalog.json) |

快照标题导航另见 [Astra 导航](astra/NAVIGATION.md)，平行组完整文档链接见 [平行组导航](parallel/NAVIGATION.md)。

## 来源报告与未决事项

[声明登记](CLAIMS.md)列出 33 条关键历史记录的分类与原文出处；[未决事项](OPEN_ITEMS.md)汇总来源明确留下的障碍和失败尝试；[关系登记](REPORTED_RELATIONS.json)仅保留来源明示的接续或局部替换。主题阅读顺序不是证明依赖图。

各组历史索引报告的候选数值并不同时代表同一个“已验证最佳结果”。主稿、附录候选、特殊半径和平均结果分别保留范围，未经审阅不进入 fact_graph。

## 覆盖与阅读深度

382 个历史文件均有路径及 blob SHA。阅读程度为全文导航 8、摘读 146、仅索引 113、仅文件名 115。全文或摘读都只用于提取文档声明，不意味着检查证明。仅索引与仅文件名的 228 个文件正文尚未在本轮读取；摘读文件的未显示正文也留待后续按任务取阅。

[coverage.json](coverage.json)保存计数、边界及结构检查范围。各 catalog 标明每个文件的阅读程度；不把全量编目写成全量精读。

## 新会话如何续接

先读取项目 AGENTS、组织层目标与状态，再选本页中对应组的 HANDOFF，读取原始文件的固定版本。用新的 session_id 登记本轮具体任务，不修改原会话的任务或运行状态。这里没有新分配证明任务，也没有启动定时研究。

分类共享记录已写入 global_memory 下四个 bridge 会话目录。三个组的 records.jsonl 是相应历史导入记录的副本，ID 与共享日志保持一致，汇总时按 ID 去重。原始记录和引用仍为追溯依据。
