# Astra 历史记录衔接（文档整理）

整理者：bridge-20261129-astra。输入固定为 2500223210-max/Research-log- 提交 47c801fc9c9c00fc26ed2bc307a327747c6325e5，目录 gauss-sphere-3d/astra-20261128-1517/。本次只做历史文档衔接：没有检查证明、运行脚本/数学证书、复算数据、开展新数学推理。所有数学结论均为来源报告（reported），保持 unverified；障碍和路线判断保持 open，fact_id 为 null。

## 覆盖与阅读深度

递归 Git tree 覆盖 40 个源文件（28 个 Markdown，12 个脚本/数据），另有 experiments、snapshots 两个目录条目不算源文件。README 全文导航阅读；其余 27 个 Markdown 摘读标题、声明、首尾、复核/候选/未决措辞，长段只作声明识别，不声称精读证明。12 个脚本/数据只读取第 1–8 行识别用途，其余未读。catalog.json 为每个文件保留固定 blob SHA 和 read_level。读取整段文本用于抽取标题不等于全文精读。


## 主导航与来源报告成果

固定版本首选入口：[README](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/astra-20261128-1517/README.md)、[主上界稿](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/astra-20261128-1517/dual-exponent-pair.md)、[局部 β 附录](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/astra-20261128-1517/local-beta-appendix.md)、[同余下界](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/astra-20261128-1517/progression-resonance.md)、[方法障碍](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/astra-20261128-1517/endpoint-obstructions.md)。

统一记号按 README：x 为平方半径、R=√x，球面格点全部计入，E3(x)=闭球格点数−4πx^(3/2)/3。README 明言目标 E3(x)≪ε x^(1/2+ε) 仍未解决，全部结论为项目内研究稿，尚待外部逐行复核，文献优先权待核实。

| 路线 | 来源报告的范围与状态 | 阅读入口 |
|---|---|---|
| 条件逐点上界 | Dirichlet GRH 下 9991/16120；全实数闭球逐点，尚待外部独立审核 | README；dual-exponent-pair.md:3–7,72；critical-exponent.md |
| 局部 β 附录 | 2851/4600 候选；明确不改变主结果；少完整一维驻相与光滑权的独立交叉审阅 | local-beta-appendix.md:3,23；README 最末附录 |
| 无条件双符号下界 | 每个 c<√3，√x exp(c√log x/loglog x)；直接几何路线给 c<√2 | progression-resonance.md:3,38–40；direct-progression.md:3,17 |
| 峰与窗口 | 移动短区间相对局部平均偏差；平方根附近窗口取得两个绝对符号；不能混为全局上界 | short-progression-peaks.md；square-root-window-peaks.md |
| 同余类二次矩 | X^ε[1+min(M/X^(1/3),M^(5/4)/√X)]，F=E3/(2π√n)，规范 M/X 乘平方和；1≤M≤X^(1−δ) | progression-factorization.md:3–7；峰计数另依赖原文明示的 primorial signed mean |
| 特殊半径与频谱 | 整数/半整数半径相反对数偏差；近平方光滑频带的无条件和 GRH 扩展，均有局部范围 | square-radii.md；near-square-strip.md；near-square-strip-grh.md |
| 无零输入 | Z(9/16)→5/8、Z(3/4)→77/120、Z(7/8)→115/176，均为该路线声明 | zero-free-input.md:3–11；不把 Z(σ) 与完整 GRH 混称 |

这些只转述报告，不建立正确性、优先权或“最佳界”判断。README 的数值极值与脚本覆盖次数也仅登记为原作者报告，未复算。

## 版本关系（只记明示，均为 reported）

README 阅读路径明确列 signed-shift（283/456）、signed-two-dimensional（129/208）、signed-fold（253/408）为可追踪此前版本，并以 dual-exponent-pair 为最终条件上界入口。dual-exponent-pair.md:7 明言最终路线不需要折叠驻相与双边短差间隔定理；其输入明确指向 signed-shift、signed-two-dimensional、final-class-numbers。不能把折叠稿自动设为最终主结果的必要依赖。

signed-fold.md:35 称折叠改进对非退化结果“可独立移除”。local-beta-appendix.md:3 明言“不改变已经核查的 9991/16120 主结果”，所以 2851/4600 不能登记为替代已完成主结果。dual-bound.md 是较早条件证明稿，开头报告 68/109 与 19897/31908，末段保留共同损失；本整理不额外建立它到后文的证明依赖。

README 最后说明工作日志保留中间假设和较弱指数，各条最终状态以专文为准。snapshots 中 1616、1645、final 是文件名及正文时间入口；没有仅凭时间标签断言逐文件完全取代。日志中的 automorphic_dualb.md、progression_bias.md 等名称按历史原文保留，当前目录没有同名文件；不自行认定重命名映射。

## 原复核措辞及其边界

README 报告四个有理覆盖脚本运行后剩余满维多边形均为零；这仅是来源报告的参数覆盖。final-class-numbers.md:313–319 的 17:02 UTC 段报告 signed shifts、129/208、253/408 的内部检查，收束原话：“This is an independent internal check, not peer review.” final-circle.md:226–239 的 17:02 UTC 段自述同余下界的内部检查并不声称外部同行评议。数值对照不能验证渐近定理，final-class-numbers.md:331 也明确如此。

本次没有独立审阅，未把这些自述写成自己的 verification，更未接纳事实节点。

## 已记未决问题与失败路线

1. 全实数逐点 1/2 目标仍未解决；完整解析链、外部逐行审阅与文献优先权仍未完成。
2. 局部 β 附录优先待核的是扰动条件和一维驻相权一致性（local-beta-appendix.md:23）。保留“候选”措辞。
3. 周期平移的对角代价是三项估计组合的限制，不是真实点值下界（endpoint-obstructions.md:7）。
4. 只保留高阶矩精确频率关系会漏掉近差频抵消，属于该方法的障碍报告（endpoint-obstructions.md:9–15）。
5. 高斯双长度调节后极点再生球波，空出的模数未提供免费估计（endpoint-obstructions.md:21，指向 final-circle 的 Mellin/pole 段）。
6. Burgess 替换无零假设未超过公开无条件上界，是原文保存的失败尝试（zero-free-input.md:17）。
7. 平方条带只是一块光滑频谱，仍需更远频率/中低频控制，不能单独推出整球目标。

## 建议阅读路径（供后续获授权时使用）

先 README 的记号、声明和边界，再按问题进入专文；上界依 README→signed-shift→signed-two-dimensional→dual-exponent-pair→critical-exponent，局部 β 单列。下界依 progression-resonance，并对照 direct-progression；峰数量再读 short-progression-peaks、square-root-window-peaks、progression-factorization。特殊半径/光滑贡献单独读 square-radii 与两个 strip 稿。方法局限读 endpoint-obstructions 和 zero-free-input。需要追溯时才进入相应 final-* 的带时间段落，再以 1616/1645 快照查历史措辞；不得仅凭相似公式建立依赖。

## 快照主题索引

各快照的带行号标题入口见 [NAVIGATION.md](NAVIGATION.md)。

## 文件使用说明

catalog.json 的 read_level：full=全文导航阅读；excerpt=明示节选或声明摘读；index-only=仅由导航索引识别；filename-only=仅文件名识别。本次实际使用 full 1、excerpt 39，未使用后两种。所有非 README 文本的数学推导仍未精读；脚本/数据第 9 行以后未读。records.jsonl 收录少量可共享声明和障碍，不等于穷尽全部日志成果。分类共享记录由协调者写入 global_memory，predecessors 留空，不推断依赖。
