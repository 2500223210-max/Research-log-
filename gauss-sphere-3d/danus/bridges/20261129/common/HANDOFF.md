# 早期公共记录交接

来源固定于提交 47c801fc9c9c00fc26ed2bc307a327747c6325e5。本轮覆盖公共目录的 14 个历史文件，另有项目 AGENTS 作为组织规则，不计入历史研究清单。完整清单与阅读程度见 [catalog.json](catalog.json)。

所有数学内容均为来源所报；本次只整理声明、范围和阅读路径，不检查证明、重算实验或核实外部文献。原文出现 proved 的段标题也不构成本轮审阅结论。

## 路线与声明

| 入口 | 来源所报内容 | 范围和假设 | 来源留下的事项 |
|---|---|---|---|
| [早期逐点稿](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/pointwise-bound.md) | 候选指数 463/741，原文明示工作稿供逐行复核 | Dirichlet GRH，平方半径，闭球；原文说明一般实端点的转换 | 原文结尾指出仍需压低三个分块上界的最小值，未解决目标 |
| [大分子专文](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/large-numerators.md) | 报告有限有理频率模型的大分子估计 | Dirichlet GRH，指定光滑分子及分母窗口 | 小分子叠加和有限模型以外的逐点余项仍待研究 |
| [有理均方近似](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/rational-approximation.md) | 报告有理频率模型解释归一化二阶矩的对数增长 | 平方平均，来源引用既有二阶矩定理及 Poisson | 原文明示允许少数端点很大，未控制有限和的逐点峰值 |
| [长模数配平](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/long-moduli.md) | 报告长模数非平方段有非零平方配平项 | 原文标无条件，固定光滑权、长模数范围 | 反例只针对每个模数段都小的要求，原猜想仍开放 |
| [截断互反](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/reciprocal-cutoff.md) | 报告逐壳表示数的精确截断互反 | 原文标无条件，整数 n≥1，任意正截断参数 | 原文明示等式本身不提供端点抵消 |

## 时序工作笔记

- [circle-method.md](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/working/circle-method.md)：保留 UTC 时序。阅读入口是 Exact rational Fourier approximation；后续有光滑公式绝对误差及 GRH 指数检查。中间条目中的未完成事项应按所在时间理解，不能自动视为最终状态。
- [class-numbers.md](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/working/class-numbers.md)：按标题区分归一化、非平方特征准则、固定域及绝对 Perron 障碍、文献归属更正、后续互反振荡。原文分别标记 proved、derived 和文献陈述；本轮保留这些来源标签，不改判。
- [wave-sums.md](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/working/wave-sums.md)：块准则、共振与高矩障碍、shifted-product 的条件估计分时记录。末段原文明示波包估计是中间结果，本身没有改善已发表的全局球指数。

## 源文明示的连接

早期逐点稿的“起点”链接到 circle-method 的精确有理 Fourier 段，并把大分子输入链接到 large-numerators；截断互反也引用 circle-method 的类数展开。这些是 reported source links，不是已经审计的数学依赖。

后续三组目录各有独立索引。数值更好的候选不自动使早期引理失效；只有原文明示替代时才登记替代关系。本轮没有推断额外的跨路线等价或依赖。

## 实验资产与阅读程度

experiments 下五个脚本或数据文件仅按路径编目，未执行、重算或核对数据。三份 working 长笔记和大分子专文按片段阅读；其余五份短文读取全文。全文阅读也仅用于整理，未逐步审查推导。

## 后续接入入口

继续该路线时先阅读对应原稿的定义、声明及其后续会话索引，再由用户授权决定是否复核或研究。当前没有分配任何证明任务。需优先补读的文档部分是三份 working 长笔记的未显示正文及公共实验用途说明。
