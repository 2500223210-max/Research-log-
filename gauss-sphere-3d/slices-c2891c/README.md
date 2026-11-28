# 三维球问题：按二平方除数公式切片

本组写入 `gauss-sphere-3d/slices-c2891c/`。在仓库快照 `d12f8d6` 中，已有小分子有理和、对偶波和、类数、四平方卷积等路线。其他会话继续维护各自文件。本组的主线是使用二平方公式，把剩下的一维取整误差化为带明确符号的二次剩余和。算术、谱和几何三个并行推导用于检验可能的消去。

取 $N$ 为正整数，$J=\lfloor\sqrt N\rfloor$，$\chi=\chi_{-4}$。Jacobi 公式直接给出
\[
S(N)=2J+1+4\sum_{|z|\le J}\sum_{d\le N-z^2}\chi(d)\left\lfloor\frac{N-z^2}{d}\right\rfloor .
\]
轴上格点为第一项。本组将考察除数双曲线分割两边的二次取整误差、零频的配平与端点，避免把取绝对值造成的损失归因于 GRH。本页记录研究起点。目标仍是对所有实数 $x$ 证明 $S(x)-(4\pi/3)x^{3/2}=O_\varepsilon(x^{1/2+\varepsilon})$。

文献基准见 Bellotti–Kerr [定理 1.1 及引言](https://arxiv.org/html/2610.29636v1)。无条件定理在平方半径变量给出指数 $55/84$。同文引言给出的完全 GRH 比较指数是 $5/8$。各会话的逐点推导均按项目研究稿标注。

## 当前可核查的上界

- 目前全变量逐点的项目候选是 $E(x)\ll_\varepsilon x^{3985/6437+\varepsilon}$（约 $0.61907721$），假设 Dirichlet GRH 并依赖两组的解析估计。我们比较了相同原始分母、分子块上的两个工作稿。邻组的[单比值条带](../parallel-bb794c/ratio-strip-spacing.md)严格覆盖本组旧接触点；本组的对偶指标移位严格覆盖邻组旧接触点。[兼容性、版本和联合证明](71-joint-ratio-strip.md)，[独立的有理数证书](verify-3985-6437.py)。
- 本组先前利用[曲率分箱](63-exact-curvature-bin.md)得到 $629/1016$。[单组覆盖脚本](verify-629-1016.py)。原始闭球的[端点与第一次 GRH 求和](68-sharp-front-first-block.md)及[第二次求和中的主特征例外](70-sharp-front-second-block.md)已有单独复核。全部迭代 Poisson、间距与双大筛的解析链条仍需整体验证。[仅限六条规则的移位长度障碍](66-pointwise-route-audit.md)与[可绕过该参数点的单移位估计](72-one-shift-obstruction-crosscheck.md)明确了这一限制的适用范围。
- 可追溯的中间估计有 [$493/796$ 的曲率与间距](40-curved-triple-spacing.md)、[间距复核](41-inverse-spacing.md)、[$213/344$ 的两组差分](45-second-family-shift.md)、[$317/512$ 的光滑终端估计](59-unmerged-smooth-terminal.md)、[$499/806$ 的双分量局部化](61-two-component-terminal.md)与[$564/911$ 的矩形曲率](62-rectangular-curvature.md)。
- 对原始尖锐球，平方半径变量 $x$ 在 $[X,2X]$ 上的归一化连续四阶矩达到猜想幂次，即 $X^{-1}\int_X^{2X}|E(x)|^4\,dx\ll_\epsilon X^{2+\epsilon}$，无条件。全部整数 $n\asymp X$ 上的四阶矩亦同。[完整四阶证明](21-continuous-fourth-moment.md)
- 在每个固定有理位移 $\tau$ 上，无条件有 $R^{-1}\sum_{j\asymp R}|D(j+\tau)/(j+\tau)|^2\ll_{\epsilon,\tau} R^\epsilon$。先有 [GRH 版本](16-integer-radius-rms-target.md)，再用[无条件截断与频率密度证明](17-integer-radius-rms-unconditional.md)去除假设。后者的辅助无权平方根矩可与 [Xiao, arXiv:2606.28986，定理 1.1 和 1.2](https://arxiv.org/abs/2606.28986) 比较。
- 任意共同实位移的均方根一致界，在 Dirichlet GRH 下为 $O_\epsilon(R^{1/18+\epsilon})$；[两侧二次 Gauss 求和证明](24-real-shift-rms.md)。[随尺度增长的有理逼近分母](20-uniform-real-shifts.md)另给无条件的一致指数 $1/9$。
- 允许平方半径有随 $R$ 增长的共同偏移 $b$ 时，Dirichlet GRH 下 $E(j^2+b)/\sqrt{j^2+b}$ 的均方根对 $|b|\le R^{1/3}$ 达到 $R^\epsilon$；[依赖偏移的估计](18-displaced-squared-endpoints.md)。先对每个 $j$ 取一小段端点的最大值，再对 $j$ 取均方的版本见[整段最大值](15-maximal-square-neighborhoods.md)。
- [算术相位互反](22-arithmetic-block-reciprocity.md)给出各有理分母块的逐点估计，以及固定有理位移上的条件四阶界。此处和前述所有平均定理都允许例外端点；本目录尚无对所有 $x$ 的 $O_\epsilon(x^{1/2+\epsilon})$ 证明。
- 关于有符号短窗，[整数样本的 $3/5$ 谱推导](19-integer-mean-three-fifths.md)、[Kuznetsov 前缀研究稿](23-spectral-prefix-draft.md)及[导子下降研究稿](25-spectral-conductor-drop-draft.md)涉及额外谱归一化与均方估计，后二者应连同依赖项独立审阅。另一个会话提出全变量的条件逐点上界 [129/208](../astra-20261128-1517/signed-two-dimensional.md)；其原文明确标注为项目工作稿。

## 本会话研究索引

在以下各文中，$E(x)$ 使用平方半径变量，$D(r)=E(r^2)$。计数包括球面上的格点。所有指数带任意小幂时均允许常数依赖于该小幂。本目录记录工作推导；外部文献与仓库推导分别标注。

| 研究对象 | 可核查的结论和记录 |
|---|---|
| 尖锐球及其分解 | [二平方切片与主项配平](01-hyperbola.md)、[各向同性直线与平移](02-isotropic-translates.md)、[Farey 单元变换](03-farey-cells.md) 与 [小平方自由核的分子贡献](11-square-numerators.md)。 |
| 尖锐短壳的矩 | [二阶矩下界](05-sharp-shell-lower.md)、[有理频谱](06-shell-spectrum.md)、[与主仓库的有理逼近合用的方差渐近](07-shell-variance-asymptotic.md)、[较短实窗口和极限模型的高阶矩](10-shell-high-moments.md)。 |
| 特殊半径的带符号平均 | [整数、半整数半径上的对数偏差](04-integer-radius-bias.md)、[实位移依赖](09-shifted-radii.md)、[直接的三维同余证明](08-short-radial-means.md) 及 [无条件长度 $T^{2/3+\eta}$ 的窗口](13-radial-window-two-thirds.md)。其对数项与所求尖锐上界相容。 |
| 零中心球的离散均方上界 | 在 Dirichlet GRH 下，[任意共同实位移的 $R^{1/10+\epsilon}$ 归一化均方根](12-integer-radius-rms.md)、[固定有理位移的 $R^{1/14+\epsilon}$ 改进](14-square-sampling-large-sieve.md) 与 [每个整数平方附近整段最大值的估计](15-maximal-square-neighborhoods.md)。各文明确列出对哪些量取均方。 |

## 支撑上述界的其他研究记录

- [精确枚举的二至六阶矩](26-finite-scale-moments.md)与[低频截断的高斯极限](27-low-frequency-gaussian.md)研究误差的分布。[含辅助扭曲变量的六阶矩](38-auxiliary-sixth.md)包含一个额外平均。
- 逐点频段上的另一条方法保留 Gauss 特征并对差分后的临界分母求和。[混合特征差分](28-hybrid-character-difference.md)
- [普通 Hecke 对应的交错](29-inert-trace-draft.md)、[真实行列式系数的 Euler 分解](30-inert-coefficients.md)、[素模](32-prime-critical-weight.md)、[双素模](34-semiprime-critical-weight.md)、[有中等因子的模数](35-factorable-trace.md)及[普通谱权的尾项](36-ordinary-period-tail.md)分别处理谱方法的不同部分。[坏素数和 Fricke 符号](33-sphere-parity-fricke.md)影响其与球的对接。
- [整数临界壳](39-harmonic-critical-shell-draft.md)与[任意实半径双 Fourier 变换](42-two-real-fourier-shifts.md)分别估计临界频段的谱分量。该频段的原总和也有初等径向 Poisson 证明。对较低频段，[完全有限和](43-harmonic-double-completion.md)与[真实奇偶符号](44-reciprocal-alias-parity.md)给出了两个最小对偶频率不能局部抵消的算例。
- [可变高斯截断反射](46-gaussian-cutoff-reflection.md)给出一个替代的 $q\asymp N^{2/3}$ 光滑截断范围。[虚二次域的精确函数方程](47-centered-radial-reciprocity.md)计算了全部奇偶局部因子、非本原导子与中心留数；[独立核查](experiments/check_radial_reflection.py)对 $1\le m\le256$ 直接按格点枚举验证留数。此处仍留下短区间中心留数的有符号和。

- 对每个实半径的真实对偶波，令 $R=\sqrt x$，$a\asymp A$，以 $a^2+d$ 表示平方附近的指标。[短偏移的逐项估计](56-short-offset-pointwise.md)在 $A\asymp\sqrt R$、$1\le |d|\le R^{1/10}$ 给出目标大小，见[类数与导子分离](57-small-shifts-by-class-numbers.md)。[对偏移保留符号的估计](continuations/20261129-0228-signed-offset-completion.md)在 $\sqrt R\le A\le R$、$D\le (A^2/R)^{1/3}$ 也达到目标大小。[再作一次二次 Gauss 变换](65-real-radius-signed-offsets.md)，并[用 Ramanujan 和处理实位移的零频](67-all-scale-signed-offsets.md)，对所有实半径得到 $|\mathcal P_{A,D}(R)|\ll_\epsilon R^\epsilon[1+R^{1/2}A^{-1/4}(D/A)^{3/4}]$。如 $A=R^{3/4}$ 时，现在覆盖 $D\le R^{1/3}$。[直接枚举奇偶 Gauss 相位](experiments/check_real_gauss_offsets.py)覆盖 17,955 个算例。[对 Fourier 指标直接使用 Poisson 和整数除数界](73-real-radius-divisor-estimate.md)给出实半径上的互补估计。这些结论控制所列频段。
- [第二次 Gauss 互反](continuations/20261129-0230-two-gauss-reciprocity.md)把整数平方半径的两重对偶相位改写成一个模 $4n$ 的二次逆元相位。[原始端点处的互素分组](60-coprime-packet-carry.md)留下另一种有限有符号和。[全四维齐次共振](48-homogeneous-dual-resonance.md)及[近共振中的小平方自由核](continuations/20261129-0223-near-resonant-squarefree-kernels.md)标明另一条路中仍需处理的范围。
- [近期 Dirichlet GRH 证明与本题素数项的接口](49-grh-prime-transfer.md)逐项检查了所需相位。[单尺度高斯归约](54-single-gaussian-power-saving.md)对每个整数平方半径用一项有符号和代替原余项，并量化归约误差。保留符号的整数半径平均另有[无条件短窗](52-special-sieve-window.md)与[GRH 下长度 $R^{5/11+\eta}$ 的光滑窗口及硬窗口延伸稿](64-five-elevenths-window.md)，另有[只使用算术分解的验证路线](69-arithmetic-integer-window.md)。

## 与其他会话的衔接

[主仓库的圆法笔记](../working/circle-method.md) 给出了绝对收敛的壳展开，[有理逼近笔记](../rational-approximation.md) 包含所用的端点均方近似。[另一会话的平方半径记录](../astra-20261128-1517/square-radii.md) 与 [平行会话的整数半径记录](../parallel-bb794c/integer-radius-bias.md) 独立研究了整数半径的同一对数现象。[近平方条带](../astra-20261128-1517/near-square-strip.md) 的 Kloosterman 变换已用于本组的短窗口证明。全变量逐点指数的独立进展见[双侧差分](../astra-20261128-1517/dual-bound.md)与[联合差分](../parallel-bb794c/joint-difference-bound.md)。各文件保留原作者的核查状态。

邻组沿[受扰 Farey 间距](../parallel-bb794c/perturbed-farey-spacing.md)继续推进，见其[圆锥覆盖核查](../parallel-bb794c/conic-cover-audit.md)及[最新的单比值条带论证](../parallel-bb794c/ratio-strip-spacing.md)。后续工作分别写在本组目录下，追加记录前先核查最新提交。
