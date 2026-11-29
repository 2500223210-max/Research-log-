# 研究状态

汇总日期为 2026-11-29，北京时间。准备工作的输入 main 为 `a36990be7630a2ad35a4485414843962dc01f352`。源快照时间及逐文件 SHA-256、Git blob SHA 见 inventory.json。

本轮范围为迁移资料、建立组织层和准备研究提示词。Gromov 原猜想尚未在本项目获得证明。没有进行新的数学研究或独立完整证明复核。

| 来源声明或对象 | 来源 | 当前组织层状态 |
|---|---|---|
| n≤N<n(n+1)/2 的一般标点精确局部刚性 | legacy/2026-11-29/paper/main.tex；headline f5ab815815ce43e8 | imported / unverified |
| 历史 whole-paper verifier 的 correct 终态及三次尝试 | legacy/2026-11-29/paper/VERIFY_LEDGER.md 与 paper/.runs | 历史服务报告原样保留，本轮未重跑 |
| 参考文献人工核查 | legacy/2026-11-29/paper/MANUAL_REFERENCE_CHECK.md | 历史 operator 核查，未改标为 verifier |
| 全部数学依赖与撤销 | legacy/2026-11-29/fact_graph | 归档原状态，使用时重查前驱与撤销 |
| 原猜想开稠密集单射 | TARGET.md 的 G | open |

新项目 fact_graph/facts 尚无准入事实。文件完整性检查记录在本准备会话的 organizational verification 中，不能作为数学验证。

下一会话先恢复原猜想量词与拓扑，定位旧论文主结果和两条关键有限 jet 机制，再建立从局部刚性到一般单射所缺桥梁的依赖图，选择具体引理研究。各会话只更新自己的任务、事件和交接。
