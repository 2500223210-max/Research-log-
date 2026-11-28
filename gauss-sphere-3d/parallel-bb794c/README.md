# 三维 Gauss 球问题的并行研究记录

令 $N(X)=\#\{v\in\mathbb Z^3:|v|^2\le X\}$，$E(X)=N(X)-(4\pi/3)X^{3/2}$。目标是对每个 $\varepsilon>0$ 证明逐点界 $E(X)=O_\varepsilon(X^{1/2+\varepsilon})$。允许假设 Dirichlet GRH。

本组只在本目录增加记录。开始时已检查另一组在 [pointwise-bound.md](../pointwise-bound.md) 的 $463/741$ 候选条件界（提交 05a7a781），以及 [working](../working) 中的模数与波和记录。该候选界保留原作者的复核状态。

* 主线考察四平方与三平方的精确卷积、反演时的消去和边界项，并同相邻研究组的条件界交叉核对。
* 谱线考察 Epstein zeta 的 Mellin 核与有界截断的 Poisson 公式。
* 算术线从带模 8 权重的二次 $L(1,\chi)$ 入手，寻找正、对偶和中可证明的消去。
* 几何线用薄球壳的径向 Fourier 反演，处理整平方壳的共振与可删去的周期分量。

文献基准：Bellotti–Kerr 的[预印本](https://arxiv.org/html/2610.29636v1)定理 1.1 的无条件指数为 $55/84$（平方半径变量）。同文引言给出 GRH 比较指数 $5/8$，其与早期论文所写额外指数对猜想的区别见[原始来源与假设核查](baseline-and-assumptions.md)。所有记录使用平方半径 $X$，半径另记 $R=\sqrt X$；推导中使用半径的地方明确标注。

## 当前可复核的逐点结果与开放步骤

本组最新的整球逐点候选为
\[
 E(X)\ll_\varepsilon X^{19697/31817+\varepsilon},\qquad
 19697/31817=0.6190715655152905\ldots\quad(\text{Dirichlet GRH}).
\]
[直接按反函数首曲率系数分带](invariant-curvature-strip.md)利用该系数中两个短参数之间的消去。[局部独立推导](curved-strip-short-gap-audit.md)分别核查短间隙与长窗口，[标准库证书](verify-invariant-strip.py)核查 30 个六维顶点。[端点证书](verify-invariant-strip-endpoint.py)用相同顶点和任意小的严格余量把中间值 \(1227/1982\) 推至上述端点，已从 Git 中重新下载整套依赖复跑。此数是沿用相邻团队七条规则及本项目前序解析链的工作稿结论。完整论证尚待独立审阅，\(1/2\) 的逐点目标仍然开放。

在单迹 \(t\) 的锐壳上，[谱范围的拼接](combined-return-ranges.md)和[两侧返回密度的独立审读](mirrored-density-audit.md)给出工作稿结论：假设 Dirichlet GRH，任意固定 \(\delta>0\) 时，\(K\le t^{1/2-\delta}\) 的平滑温和尖点谱贡献达到目标量级 \(t^{1+\varepsilon}\)。不使用 GRH 的[二次差分稿](returned-second-determinant-difference.md)另有 \(K\le t^{9/19}\) 的候选谱范围。原尖壳还需要频率直到 \(K\asymp t\)。

[以 \(R^2\) 为时间尺度的锐球壳](quadratic-time-anchor.md)给出直接含 \(\lambda_f(a^2-h)\) 的新归约。常数谱无条件达到误差 \(O(R\log R)\)，连续谱在 Dirichlet GRH 下用一个整除关系得到 \(O_\varepsilon(R^{1+\varepsilon})\)。Templier–Tsimerman 的负位移定理控制每个固定尖点形式。随 \(R\) 增长的有符号尖点谱和仍是必要条件。

对新归约的[高 Hermite 型谱展开](quadratic-anchor-hermite-pair.md)，一个可核验的约束是[基点有权 Hecke 一阶矩](basepoint-weighted-hecke-law.md)。在 \(d=1\) 处它来自正的基点谱质量，故归一权的二阶矩 \(\gg K^2\)。平方指标另有可显式扣除的主项；整套奇素数中心 Dirichlet 多项式的加权平均具有非零 \(K^2\log K\) 项。[更长的辅助时间平均](superquadratic-trace-anchor.md)和[消去零点分母的径向测试](mellin-dilation-filter.md)记录了另两种尝试。

[固定比例的单一谱带](one-band-signed-anchor.md)进一步把锐壳局部化到任意充分小但固定的 $\kappa>0$ 所对应的 $\kappa R<\rho<2\kappa R$。在辅助整数时间 $a/R^2$ 上选择与 $R$ 无关的有符号光滑权，可精确消除来自离散时间的次项。由此，该带的总贡献等于 $\kappa^3\sum_{h\in I}(r_3(h)-2\pi\sqrt h)+O_{\kappa,\varepsilon}(R^{1+\varepsilon})$，其中 $I$ 为 $[R^2,(R+1)^2]$ 的任一整数子区间。[有理数计算](verify-one-band-matrix.py)验证可将三个时间窗分别放在 $5/4,3/2,7/4$ 附近，归一线性系统的极限行列式在 $0.000764835$ 与 $0.000764837$ 之间。Dirichlet GRH 给出这个带的连续谱所需的界；带内随 $R$ 增长的尖点谱有符号和仍未估出。

[对称平方两侧近似函数方程](basepoint-symmetric-square-afe.md)计算了基点有权一阶矩的对偶侧及素数 $2$ 的局部因子，给出真实中心值 $K^2\log K$ 项的系数。另有[统一于全部奇素数的滤子与三次长度的辅助时间](uniform-odd-filter-cubic-trace.md)，将非中央整数时间的几何密度与常数谱相抵，余下的全体增长谱仍携带主项。

[极长辅助时间下的对数谱截断](polylogarithmic-trace-spectrum.md)按每个 $h$ 重建 $r_3(h)$。测试的常数谱严格为零；当球壳在 $h\asymp R^2$ 时，稿件把所需实谱上限降为 $(\log R)^{3+\alpha}$，任取固定 $\alpha>0$。代价是 $a\asymp R^M$ 中任意长的 Hecke 系数求和，且非恒谱承担包括体积主项在内的整个计数。[对数平方到对数立方的谱环带](exact-cubic-log-annulus.md)给出更强的工作稿结果。任取固定 $B>0$，可以选择随 $R$ 变化的测试，使 $(\log R)^2<|\rho|\le C_B(\log R)^3$ 上的实离散谱与连续谱合起来，逐个 $h$ 以误差 $O_B(R^{-B})$ 重建 $r_3(h)$。[独立上截核对](log-cubed-trace-cutoff.md)及[独立下截核对](log-squared-lower-trace-cutoff.md)分别检查了有限阶导数和随阶数变化的 Cauchy 圆。长时间下的 Hecke 参数仍高达 $R^{2M}$。这和前面的固定比例单谱带使用不同的核与归一化。[弦长测试的独立复算](chordal-zero-volume-audit.md)核对了闭端点附近遗漏的小区间和 Hecke 权重。[时标 Mellin 乘子的下界](trace-scale-mellin-obstruction.md)表明任意归一化辅助时间平均在整条连续参数轴上都付出至少 $\sqrt{A_0}$ 的加权绝对均值，其中 $A_0$ 为平均的最小时间尺度。

[辅助时间尺度的 Mellin 平均](long-anchor-mellin-filter.md)在工作稿中消去二次 Hecke 和经 Templier–Tsimerman 展开后的半整权尖点谱。连续谱中有一个具体的[四分之一参数留数](metaplectic-quarter-resonance.md)：无穷尖点标准归一时，权 $-3/2$ 的 Eisenstein 级数在 $s=1/4$ 的留数为 $-\pi y^{3/4}\overline{\theta(z)}^3/(12\log 2)$。它在 $-h$ 的 Fourier 系数含 $r_3(h)$。[源权的转向区间](quarter-resonance-weight-range.md)说明在上述对数谱环带内，固定源权的投影极小，但随 $r$ 增长的负权 $-k\asymp r^2$ 仍须合并。两个尖点和所有相关权的总留数系数，以及两种连续谱合成后的锐壳误差，尚未算出。

另一条路线直接为整个球附加一个平滑平均的整数时间坐标。[整球恒等式](wide-anchor-sphere.md)中常数谱与连续谱各有一个半径一次的项，[Eisenstein 计算](wide-anchor-eisenstein.md)给出的两个系数恰好互抵。[带显式常数的低频范围](broad-anchor-linear-range.md)及[模数端点的逐项互反](broad-anchor-modulus-reciprocity.md)说明高谱何处重新出现普通球的平方根相位。

前一个经核对的整球条件指数为
\[
 E(X)\ll_\varepsilon X^{9517/15373+\varepsilon},\qquad
 9517/15373=0.6190723996617446\ldots \qquad(\text{Dirichlet GRH}).
\]
[相邻团队的联合推导](../slices-c2891c/71-joint-ratio-strip.md)先把其有符号第二坐标移位与本组原有 \(257/415\) 条带拼合为 \(3985/6437\)。本组[复算覆盖并改善单坐标厚度](joint-strip-noise.md)，随后[分别选择两条比值带的宽度](anisotropic-joint.md)，得到上式。两种覆盖检验为[125 个有理竖截面](verify-anisotropic-joint.py)和[对剩余两个凸多边形的全部七个顶点逐项代入](anisotropic-red-team.md)。解析审读包括多极点、低曲率区、行列式秩和宽度预算。覆盖程序只检查列入的规则，整个解析链仍属于开放复核的研究稿，目标 \(1/2\) 仍待证明。

上一阶段的 \(379/612\) 来自[高次辅助曲线和 \(p\) 进整数行列式](padic-curve-spacing.md)先在较长区间内将近匹配格点放入一条次数有界的整曲线。在曲线的一个模素数 \(p\) 的非奇异剩余类中，六点行列式被 \(p^{15}\) 整除。这与实绝对值估计及 Bézout 的交点数界配合。次数取任意大但固定，每个 \(\varepsilon\) 对应一次选择。[独立红队](padic-conic-red-team.md)及[有理数参数证书](verify-padic-cover.py)已保存。临界 \(\rho=73/306\) 的活跃不等式是六点行列式的光滑误差 \(15j+6\gamma-7s=0\)；[尝试另一组奇次单项式](odd-cubic-test.md)改善了此项，却在同一点放大近匹配误差，未提高全域指数。

上一阶段的 \(2933/4736\) 来自[六点整数行列式与双曲线拟合](conic-gap-spacing.md)最后两节。弯曲的逆函数有 \(Ax+B/x+C/x^3\) 型展开。在短区间上，六个合格整数点的二次单项式行列式因绝对值小于一而消失。五点差商控制拟合误差，排除抛物线与退化二次曲线，剩余整数点由范数和除子界约束。[解析独立审读](conic-red-team.md)和[全参数、严格余量独立审计](conic-cover-audit.md)已完成。三个独立入口分别是[多边形裁剪](verify-conic-spacing.py)、[竖切并集及单调性](verify-conic-cover.py)、[另一套竖切复算](check-farey-arrangement.py)。有理脚本核对的是解析规则的参数覆盖。

前序推导包括[第三次移位与单轴 Poisson，\(57/92\)](post-poisson-spacing.md)、[三比值 Farey 间距，\(83/134\)](perturbed-farey-spacing.md)及[反函数曲率，\(493/796\)](curved-farey-spacing.md)。邻组另有[正文 \(9991/16120\) 与附录 \(2851/4600\)](../astra-20261128-1517/README.md)。所有超出文献的逐点指数均为工作稿结论，尚未经外部审查。

针对真正球面谱权的新推导是[基点 theta 核在三个尖点的完全展开](basepoint-theta-unfolding.md)与[正反提升的伴随恒等式](theta-projection-and-half-cusp.md)。单迹 $t$ 的离散波得到明确的两个经典 Fourier 指标。相应 [Liouville 波传播](exact-trace-propagation.md)与[全部 cusp 的 Ramanujan 求和](kl-ramanujan-propagation.md)精确还原三平方切片；[独立数值脚本](check-kl-propagation.py)比较原始复 Kloosterman 行与合并表达式。另一方面，在几何重组之前施加大型筛法，[尖截止下的低谱范围](low-cuspidal-spectrum.md)对所有 $\rho\le t^{1/3}$ 的温和离散谱给出 $O_\varepsilon(t^{1+\varepsilon})$，无需 GRH。在[双侧大筛](refined-low-spectrum.md)的基础上，[短谱窗](short-spectral-window.md)使锐谱范围达到 $t^{3/8}$；再用[同号小对偶参数的预迹](returned-positive-pretrace.md)和[两种范围的交叠](fricke-return-and-overlap.md)，可控范围在**平滑谱分割**下扩展至 $t^{2/5}$，见[另一路有符号推导](signed-small-dual-spectrum.md)。行列式的锐截止仍然保留。[返回正定包的第二次算术完成](returned-packet-arithmetic.md)进一步处理大行列式子区。还已单独估计[几何侧的大高斯倍数](large-gaussian-multiples.md)和[两极球冠](polar-cap-bound.md)。这些是原尖锐问题中的部分贡献。

对近平方径向频率，[直接对移动模数作 Kloosterman 完成](transition-kloosterman.md)给出真实半径和尖锐偏移窗口的估计，[丢番图位移推论](diophantine-time-offsets.md)包括固定无理性指数为二的平移以及最近的整数平方半径。相邻团队另有[实半径下光滑包的除子估计](../slices-c2891c/73-real-radius-divisor-estimate.md)和[不同分母奇偶规则下实际导子的 Fricke 展开](../slices-c2891c/continuations/20261129-0300-true-conductor-fricke-row.md)。

直接针对 \(1/2\) 的路线把问题[等价地归结到单个整数迹的锐壳](thin-determinant-criterion.md)。对 \(1\le J\le4t\) 记 \(C_t(J)=\sum_{d=1}^Jr_3(t^2-d)\)；目标为 \(C_t(J)=2\pi tJ+O_\varepsilon(t^{1+\varepsilon})\)。[全高度空间零频](full-spatial-mean.md)无条件达到此误差，另有[显式平方频率二级项](spatial-square-secondary.md)。[原始三维对偶向量的全部方向标记](angular-absolute-radial-bound.md)对所有 \(j=|\ell|^2\ge1\) 满足 \(\sum_v|I_v(\ell)|\ll (t/j)(1+\log(2+tj))\)，有[独立复核](cap-overlap-audit.md)。所以任意二进径向区间 \(V\le j\le2V\) 内，任取 \(O(t^{o(1)}\sqrt V)\) 个 \(j\)，其全部角标记一起已经达到目标量级，不需要假设 GRH。全区间则还缺不同 \(j\) 之间的有符号消去。另保留[固定变换角频率的全高度估计](all-fixed-angular-frequencies.md)、[增长的角频率范围](growing-angular-sectors.md)和[平方附近径向区域的独立 Pell 推导](all-near-square-angular-modes.md)。

[平方附近的带符号频率和](radial-square-offset-band.md)在 \(\sqrt j\asymp M,\ h=t/M\) 下能处理 \(|j-n^2|\le M^{1/3}h^{-2/9}\)，假设 Dirichlet GRH 可放宽至 \(M^{2/5}h^{-1/5}\)。[一致实平移的短区间有符号均值](translated-short-wave-means.md)应用了此结果。[整数半径的短区间对数主项](cross-determinant-short-mean.md)无条件达到 \(H\ge T^{3/5+\varepsilon}\)；[固定有理平移的锐短区间主项](rational-short-window.md)也在 \(H\ge T^{3/5+\varepsilon}\) 给出每个固定分母的显式系数和正负峰。结合[三平方特征波估计](short-mean-character-wave.md)，假设 Dirichlet GRH 时还可缩到 \(H\ge T^{7/13+\varepsilon}\)。相应的[局部密度检查](check-rational-short-densities.py)覆盖了 8,646 个有限剩余类。

[锐偏移的逐壳分布](sharp-offset-trace-distribution.md)对 \(1\le d\le D\) 给出平均单壳相对于显式局部密度的误差绝对值之和，并区分 \(d=0\) 与闭端点 \(d=m\)。[正、负行列式的双通道函数方程](two-sign-packet-functional-equation.md)和[紧双曲平面的正偏移](compact-spacelike-offset.md)记录了谱侧的进展。

[局部中心的均方与例外集](short-window-exceptional-centers.md)和[负平方偏移谱变换](timelike-radial-offset.md)为后续的有符号消去提供了单独估计。[全宽频带及公因子估计](radial-wide-band.md)记录直接取绝对值时仍有的损失。

其他可复核结论包括[所有局部公因子](gcd-euler-factors.md)与[全部高度的有限 Fourier 界](all-height-fourier.md)、[高度一的完整尖锐估计](height-one-sharp.md)与[锐端点均方](height-one-endpoint-mean.md)、[普通整数位移的特征相关](unrestricted-character-shifts.md)、[另一套 \(5/8\) 条件全局推导](farey-wave-bound.md)及[负 Pell 的局部均方](pell-frequency-spacing.md)。个别固定空间频率、离散均方和光滑迹均不能直接代替原逐点命题。

[理想末端间距的参数检验](ratio-strip-spacing.md)表明只把现有大筛的左近对换成最优时同套方法仍止于 \(431/696\)。[原始有理波的 Zagier 精确恒等式](zagier-short-wave.md)及[7,840 项完整 Gauss 系数复算](check-zagier-series.py)将保留符号的研究转为半整权 Eisenstein 系数的短和。针对固定迹，[紧 Fourier 支持的基数插值](cardinal-integer-trace.md)给出了精确抽取一个整数迹的测试，并逐个排除了正指数的零距离主驻点。[非紧平面的有限尖点截断](truncated-spacelike-offset.md)与[分母及分子平均](endpoint-level-and-averages.md)扩展了特殊半径的正负偏移。锐偏移公式另有[闭端点直接枚举](check-sharp-offset-traces.py)。

[正行列式的奇素数 Hecke 对应](hecke-determinant-packets.md)在分裂素数精确分解，在惯性素数得到三种局部重数；[1,251 个有限域与质量核验](check-hecke-packets.py)。[固定迹的对偶球波](single-trace-dual-wave.md)、[硬偏移的双 Poisson 界](hard-offset-dual-wave.md)和[实余弦的两个符号](two-sign-real-wave.md)说明中间相位如何返回物理半径。[窄谱频段的移动有理时间](moving-rational-spectral-bands.md)扩张了靠近有理数时的有效范围。[Zagier 短谱和的极限均方](zagier-wave-variance.md)记录其显式常数并说明极限次序。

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