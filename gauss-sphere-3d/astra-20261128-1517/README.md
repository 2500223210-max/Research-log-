# 三维闭球的逐点余项

本目录记录 2026 年 11 月 28 日北京时间 23:17 开始的研究。三名 Astra 6.2 子代理分别研究圆法与类数恒等式、模形式与特征和、空间波和与球壳统计。全程用 $x$ 表示平方半径，$R=\sqrt x$，球面上的点全部计入。

$$E_3(x)=\#\{v\in\mathbb Z^3:|v|^2\le x\}-\frac{4\pi}{3}x^{3/2}.$$

**逐点目标 $E_3(x)\ll_\epsilon x^{1/2+\epsilon}$ 仍未解决。** 本组工作推导给出的 Dirichlet GRH 条件指数为 $9991/16120\simeq0.61978908$，其无条件双符号下界对每个 $c<\sqrt3$ 达到 $\sqrt x\exp(c\sqrt{\log x}/\log\log x)$。这些结论是项目内研究稿，尚待外部逐行复核；文献优先权亦待核实。可执行的有理数证书检查指数优化，解析变换由下列文字给出。

## 阅读路径

| 问题 | 推导及复核 |
|---|---|
| 上界的精确出发点 | [圆法记录](snapshots/final-circle.md) 的 “Exact rational Fourier approximation” 用 Gauss 的三平方类数恒等式和二维格 Poisson，把闭球余项变为带平滑分母截断的有理频率和，归一化误差 $O(x^{-1/4})$。首版见[条件逐点推导](../pointwise-bound.md)及[大分子估计](../large-numerators.md)。 |
| 最终条件上界 | [纯坐标差分后的对偶指数对](dual-exponent-pair.md)和[有理数证书](dual_exponent_certificate.py)；此前有[联合有符号平移](signed-shift.md)、[非退化二维 Poisson](signed-two-dimensional.md)及[独立的折叠点方法](signed-fold.md)。分别给出 $283/456,129/208,253/408$ 的可追踪版本。最终上界只需纯坐标驻相。 |
| GRH 的精确作用 | [无零半平面输入](zero-free-input.md)给出较弱零点假设的后果。仅假定实二次 Dirichlet $L$ 函数在 $\Re s>9/16$ 无零点，这条路线也可得到 $5/8$。$7/8$ 时 Bellotti–Kerr 的专项估计更强。 |
| 无条件双符号下界 | [正负同余共振](progression-resonance.md) 给出 $c<\sqrt3$。[无需类数公式的几何证明](direct-progression.md) 从原计数独立推出 $c<\sqrt2$。[进程平均的匹配最大阶](progression-extrema.md)解释常数 $2\sqrt\alpha$。 |
| 峰在哪里出现 | [移动短区间及两符号峰计数](short-progression-peaks.md)控制相对局部平均的振幅；[平方根长度附近的窗口](square-root-window-peaks.md)用空间 Poisson 得到两种绝对符号。 |
| 为什么还差 $1/2$ | [三项端点检验](endpoint-obstructions.md)计算周期平移对角项的代价、非零而很近的四频率关系，并给出接近小分母有理数的相位区域已经满足目标的证明。[互反截断](../reciprocal-cutoff.md)及圆法记录说明调节双长度时重新出现的球波。 |
| 特殊半径和球壳 | [整数、半整数半径的相反对数偏差](square-radii.md)、[接近平方数的空间频率](near-square-strip.md)、[相应的 GRH 扩展](near-square-strip-grh.md)，另见[类数与谱计算](snapshots/final-class-numbers.md)、[薄球壳方差和分布的工作记录](snapshots/final-wave.md)。 |

## 外部文献与并行研究

* Bellotti–Kerr 2026 年 10 月预印本的无条件平方半径指数是 $55/84$，引入 $7/8$ 无零半平面后是 $2274811/3487744$；两者从半径指数除以 2 得到。[论文定理 1.1、1.2](https://arxiv.org/html/2610.29636v1)
* 引言的完整 GRH 比较值为 $5/8$。Heath-Brown 原文相关评语及对额外指数对假设的区分，可与相邻团队的[原文比对](../parallel-bb794c/baseline-and-assumptions.md)对读。Tsang 的论文给出的双符号基准换算后为 $\Omega_\pm(\sqrt{x\log x})$。[Heath-Brown](https://ora.ox.ac.uk/objects/uuid%3A4b17126d-c3a0-4827-8fa2-0ad82872d17e/files/me7f34dbccd8f722360ff3e424379cec9)；[Tsang](https://doi.org/10.1112/S0024609300007505)
* 同一仓库有其他会话同时上传。相邻团队的[双边短差间距工作稿](../parallel-bb794c/bilateral-shift-spacing.md)沿 Fouvry–Iwaniec 路线得到 $119/192$。另一个团队的[二平方切片记录](../slices-c2891c/README.md)包含关于特殊半径和谱平均的推导。此处提供交叉引用，各目录由各自贡献者维护。

## 复现与边界约定

有理数证书使用 Python 标准库，将本目录的脚本置于同一目录即可运行。先执行 `python signed_cover_certificate.py`，再执行 `python fold_cover_certificate.py`、`python zero_free_certificate.py` 和 `python dual_exponent_certificate.py`。精确格点检查采用[整数数论变换](../experiments/theta_cube.cpp)生成的三平方系数。分子分解脚本在本目录运行时用 `PYTHONPATH=../experiments`。在 $2^{24}\le n<2^{25}$ 的全部整数上，$E_3(n)/\sqrt n$ 的最大值为 $44.09256$（$n=24250590$），最小值为 $-40.26962$（$n=31505776$）。数据与算法另见[数值汇总](experiments/dyadic_summary.csv)及[平方半径实验](experiments/bias_results.csv)。

实数 $x$ 的计数与 $\lfloor x\rfloor$ 相同，而相应体积差为 $O(\sqrt x)$。所以所有写于整数端点的上述逐点上界均涵盖原问题中的实数 $x\to\infty$。工作日志中的中间假设和较弱指数按时间保留，各条结果的最终状态以其专文为准。

## 最后复核与附录

研究从 11 月 28 日北京时间 23:17 持续到 11 月 29 日 01:17 以后。完整运行四个有理覆盖脚本后，各自的剩余满维多边形数均为零。末轮另列三项结果：

* [临界指数的手算](critical-exponent.md)给出决定 $9991/16120$ 的三个仿射函数、正权和精确交点。逐个平面切片还分别数得两处实验极值对应球内共有 $500232911441$ 与 $740753561431$ 个格点，和整数数论变换独立相符。[复核程序](experiments/verify_endpoints.cpp)
* [局部长度附录](local-beta-appendix.md)给出进一步的候选条件指数 $2851/4600\simeq0.61978261$。它沿一个原始坐标做 Poisson，并使用 Bourgain (3.18) 的局部长度界。已核对参考文献、相位导数与有理覆盖；与正文相比仍少一轮对完整一维驻相与光滑权的独立交叉审阅。[Bourgain 原论文 §3](https://arxiv.org/pdf/1408.5794)
* [单个同余类的二次矩](progression-factorization.md)用筛法和频率差的整数因式分解控制很大的点值的个数。粗量级为 $X^\epsilon[1+\min(M/X^{1/3},M^{5/4}/\sqrt X)]$，平均规范为在 $n\equiv r\pmod M$ 的平方和前乘 $M/X$。这是局部平均的界。
