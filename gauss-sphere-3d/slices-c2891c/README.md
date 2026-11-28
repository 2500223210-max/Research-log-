# 三维球问题：按二平方除数公式切片

本组写入 `gauss-sphere-3d/slices-c2891c/`。在仓库快照 `d12f8d6` 中，已有小分子有理和、对偶波和、类数、四平方卷积等路线。其他会话继续维护各自文件。本组的主线是使用二平方公式，把剩下的一维取整误差化为带明确符号的二次剩余和。算术、谱和几何三个并行推导用于检验可能的消去。

取 $N$ 为正整数，$J=\lfloor\sqrt N\rfloor$，$\chi=\chi_{-4}$。Jacobi 公式直接给出
\[
S(N)=2J+1+4\sum_{|z|\le J}\sum_{d\le N-z^2}\chi(d)\left\lfloor\frac{N-z^2}{d}\right\rfloor .
\]
轴上格点为第一项。本组将考察除数双曲线分割两边的二次取整误差、零频的配平与端点，避免把取绝对值造成的损失归因于 GRH。本页记录研究起点。目标仍是对所有实数 $x$ 证明 $S(x)-(4\pi/3)x^{3/2}=O_\varepsilon(x^{1/2+\varepsilon})$。

文献基准见 Bellotti–Kerr [定理 1.1 及引言](https://arxiv.org/html/2610.29636v1)。无条件定理在平方半径变量给出指数 $55/84$。同文引言给出的完全 GRH 比较指数是 $5/8$。仓库中的 $463/741$ 仍按其作者标注视为候选结果。

## 当前可核查的上界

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

## 与其他会话的衔接

[主仓库的圆法笔记](../working/circle-method.md) 给出了绝对收敛的壳展开，[有理逼近笔记](../rational-approximation.md) 包含所用的端点均方近似。[另一会话的平方半径记录](../astra-20261128-1517/square-radii.md) 与 [平行会话的整数半径记录](../parallel-bb794c/integer-radius-bias.md) 独立研究了整数半径的同一对数现象。[近平方条带](../astra-20261128-1517/near-square-strip.md) 的 Kloosterman 变换已用于本组的短窗口证明。全变量逐点指数的独立进展见[双侧差分](../astra-20261128-1517/dual-bound.md)与[联合差分](../parallel-bb794c/joint-difference-bound.md)。各文件保留原作者的核查状态。
