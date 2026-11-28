# 三维 Gauss 球问题的并行研究记录

令 $N(X)=\#\{v\in\mathbb Z^3:|v|^2\le X\}$，$E(X)=N(X)-(4\pi/3)X^{3/2}$。目标是对每个 $\varepsilon>0$ 证明逐点界 $E(X)=O_\varepsilon(X^{1/2+\varepsilon})$。允许假设 Dirichlet GRH。

本组只在本目录增加记录。开始时已检查另一组在 [pointwise-bound.md](../pointwise-bound.md) 的 $463/741$ 候选条件界（提交 05a7a781），以及 [working](../working) 中的模数与波和记录。该候选界保留原作者的复核状态。

* 主线考察四平方与三平方的精确卷积、反演时的消去和边界项，并同相邻研究组的条件界交叉核对。
* 谱线考察 Epstein zeta 的 Mellin 核与有界截断的 Poisson 公式。
* 算术线从带模 8 权重的二次 $L(1,\chi)$ 入手，寻找正、对偶和中可证明的消去。
* 几何线用薄球壳的径向 Fourier 反演，处理整平方壳的共振与可删去的周期分量。

文献基准：Bellotti–Kerr 的[预印本](https://arxiv.org/html/2610.29636v1)定理 1.1 的无条件指数为 $55/84$（平方半径变量）。同文引言给出 GRH 比较指数 $5/8$，其与早期论文所写额外指数对猜想的区别见[原始来源与假设核查](baseline-and-assumptions.md)。所有记录使用平方半径 $X$，半径另记 $R=\sqrt X$；推导中使用半径的地方明确标注。

## 当前可复核的逐点结果与开放步骤

平方半径变量下，已经写成证明并经过组内独立复核的条件候选为
\[
 E(X)\ll_\epsilon X^{57/92+\epsilon}\qquad(\text{Dirichlet GRH}).
\]
见[第三次移位与单轴 Poisson](post-poisson-spacing.md)及[有理覆盖程序](verify-post-poisson-spacing.py)。其前一步 \(119/192\) 另有[独立逐行核查](bilateral-red-team.md)。同期邻组沿另一套终端估计记录了[正文 \(9991/16120\) 与附录 \(2851/4600\)](../astra-20261128-1517/README.md)。候选的解析证明及参数验证应分别审核。

直接针对 \(1/2\) 的另一条路线已得到以下无条件结果。对整数 \(1\le J\le4t\) 令 \(C_t(J)=\sum_{d=1}^Jr_3(t^2-d)\)。要证的是 \(C_t(J)=2\pi tJ+O_\epsilon(t^{1+\epsilon})\)。[所有约化高度的空间零频总和](full-spatial-mean.md)已达到此误差，包括尖锐端点。有两套推导，分别使用 Mellin 恒等式和对所有 Gaussian 方向做精确球面平均。[不约去高度的公式](unreduced-height.md)把偶高度完全并入奇高度，留下有符号根 \(w^2+|k|^2=jh^2\)。[固定非零 \(k\) 的全高度估计](all-fixed-angular-frequencies.md)保持真实锐边，以角向驻相及 Pell 范数理想计数得到 \(O_{\epsilon,k}(t^{1+\epsilon})\)。在 \(j\asymp V\) 的本原分支还可同时纳入 \(|k|\le V^{1/4}\)。剩下的是更大角频率以及高公因子频率跨 \(j\) 的共同消去。

其他可复核结论包括[所有局部公因子](gcd-euler-factors.md)与[全部高度的有限 Fourier 界](all-height-fourier.md)、[高度一的完整尖锐估计](height-one-sharp.md)与[锐端点均方](height-one-endpoint-mean.md)、[普通整数位移的特征相关](unrestricted-character-shifts.md)、[另一套 \(5/8\) 条件全局推导](farey-wave-bound.md)及[负 Pell 的局部均方](pell-frequency-spacing.md)。个别固定空间频率、离散均方和光滑迹均不能直接代替原逐点命题。

## 研究记录索引

目前的一致逐点目标仍未证明。设 \(R=\sqrt X\)，表中的半径均指 \(R\)。

|方向|记录与结论|
|---|---|
|条件逐点改进|[临界块联合差分](joint-difference-bound.md)沿用另一组的[双侧差分归约](../astra-20261128-1517/dual-bound.md)。在其唯一临界区间对全部分子共同差分，保留乘积变量与位移之间的符号。[保留两个相位坐标的后续稿](two-coordinate-bound.md)给出候选平方半径指数 \(2491/4000\)，并附[有理数验证脚本](verify-joint-bound.py)。[合并乘积后消去约数权](merged-product-bound.md)得到 $283/456$，[二维驻相](two-dimensional-terminal.md)得到 $129/208$。邻组分别先在[保留符号的差分](../astra-20261128-1517/signed-shift.md)及[二维 Poisson](../astra-20261128-1517/signed-two-dimensional.md)提交了相同的两个指数。[保留双边短位移](bilateral-shift-spacing.md)使用 Fouvry–Iwaniec 的短差间距结果，给出 $119/192$，采用经典一维指数对时为 $67/108$。这些条件逐点界均为项目内候选，仍待独立审阅。|
|可直接验证的平均结果|[整数半径一阶矩](integer-radius-bias.md)及其[精确枚举](check-integer-radii.py)，[一致实平移剖面](uniform-radius-profile.md)和[有理平移的系数](rational-shifts.md)。整数与半整数半径的归一化误差平均各有符号相反的对数项。另一组也[独立计算](../slices-c2891c/04-integer-radius-bias.md)了这两个系数。|
|三平方短壳|[方差与两点相关](shell-variance.md)，[固定长度的高阶矩](shell-higher-moments.md)，[高模数四根近共振](near-resonance.md)。这些控制给定窗口的平均和例外比例。|
|固定迹 Hermitian 方法|[薄行列式等价条件](thin-determinant-criterion.md)把上界等价地缩到 \(0\le d\le4t\) 的单迹薄层。[Gaussian 短向量](short-hermitian-vector.md)给出可删去的深尖点族和[计数核对](check-hermitian-cusp.py)。[幺模锥分解](hermitian-cones.md)给出每个实半径精确到目标尺度的有限受限分拆公式。[正权方向恒等式](gaussian-direction-partition.md)消除了最小向量并列时的截断。[整个连续谱](continuous-spectrum.md)达到薄壳目标误差。[离散谱](discrete-packet.md)中固定特征参数已单独控制，高频尖点谱的总和仍待估计。[整数迹的 Bessel 变换](weight-one-bessel.md)和[低时间频率界](low-time-frequency.md)给出另一种逐点归约。|
|算术波和|[径向移位的精确变换](radial-shift.md)、[双指标的局部互易](product-reciprocity.md)、[分子互易变换](numerator-reciprocity.md)、[平方因子与尖峰](pruning-and-cotangent.md)、[单个二次扭曲的检验](pure-twists.md)。最后一文证明一个过强的逐扭曲充分条件还蕴含 Dirichlet 除数问题的猜想界。|
|其他起点|[四平方卷积](four-squares.md)、[Hecke 邻格](hecke-centers.md)、[谱反演及零横向频率](spectral-audit.md)。各文分别写出仍需估计的项。|

同期研究组各自维护独立目录。这里的文献比较和内部候选推导不作优先权判断。