# 固定次数的通用 Hilbert 渐近及其真实法 Gram 纤维

本审阅核对 curvature-symbol-degree-thresholds.md。设 $h_d(n,k)$ 为 $n$ 变量一般 $k$ 维二次式子空间 $I$ 的 $d$ 次商维数；若用任意 $k$ 个生成元作参数，超过二次空间维数时自然饱和。对固定 $d\ge2$ 且 $k_n/n^2\to\alpha$，原稿的归一化极限与严格阈值成立。以下给出可省一条额外边的外部输入，并从四次结果算真实同 Gauss 自由度。

**有限尺寸输入。** 直接用 He–Li–Sun–Zhang, arXiv:1804.07055v5，第 3.1 节 Theorem 3.2(a,b)。原文 (a) 在 Shearer 开区域外给某组有限因子维数的确切张满，(b) 在区域内给某组有限维数的确切相对余维等于带符号独立多项式。其 Theorem 1.3 的所有充分大维数表述则带 $\epsilon$；不必把二者混用。取 $K_d$ 各边为局部二因子约束、各顶点为因子，匹配计数给
$$
 M_d(\rho)=\sum_{j=0}^{\lfloor d/2\rfloor}
 (-\rho)^j\frac{d!}{2^j j!(d-2j)!}.
$$
对共同有理相对维数 $\rho$，若在区域内，用 (b)；否则用 (a)。故总能在某有限尺寸上达到余维比例至多 $\max(0,M_d(\rho))$。这里不需要预先判断每个诱导图，也不需辅助的全支撑约束。原稿加辅助约束的证明亦可；如只想用严格越界的版本，可取其维数比例为 $M_d+\epsilon$ 后取极限。原文来源 https://arxiv.org/pdf/1804.07055 。

**实一般性与余数。** 各因子张上辅助空间等尺寸至 $t$ 后，各边取 $c=\rho t^2$ 个双线性式。达到目标秩是一个实整系数子式非零条件，故复张量见证足以给出实一般见证。每个 $d$ 块元组的条件都非空，它们有限相交仍非空，即便共用边变量。块内加入所有纯二次式，度数 $d$ 中有重复块的项立即消失，其他项受已证张量界。在 $N=t\lceil n/t\rceil$ 变量先构造后令额外变量等于零，所得齐次商由上面的商满射，所以余数不会增大商维数。用固定 $t$ 取极限，有 $\binom{N/t}d t^d/n^d\to1/d!$，生成元数为 $\rho n^2/2+O_t(n)$。在 $\alpha>0$ 时取固定有理 $\rho<2\alpha$，保证对足够大的 $n$ 可补足给定 $k_n$。若推广到 $k_n>\dim S_2$，改用生成元元组或先截到 $\dim S_2$，均不再影响正次数的商。每个有限 $n,d$ 的秩开条件从满秩基元组下降到 Grassmann 流形；本论断无须不同 $n$ 共用一个一般子空间。

**阈值与积分。** $M_d(\rho)=\rho^{d/2}\mathrm{He}_d(1/\sqrt{\rho})$。令 $\alpha_d=1/(2z_d^2)$，$z_d$ 为 $\mathrm{He}_d$ 最大实根。$0<\alpha\le\alpha_d$ 时令 $\rho$ 从下逼近 $2\alpha$，即得 $\limsup h_d/n^d\le F_d(\alpha)=M_d(2\alpha)/d!$。$\alpha>\alpha_d$ 时择位于**首根之后、下一根之前**且小于 $2\alpha$ 的有理 $\rho$，$M_d<0$ 即已精确张满；更大密度靠添加生成元，而非错误沿用后来可能转正的多项式。$\alpha=0$ 用平凡上界；$d=2$ 用线性维数直接计算。临界只得归一化商维数趋零。

一条一般有序生成元表可同时取到有限个前缀的一般秩；一般性由各投影的满射及有限开交保证。乘最后一项的像至多有 $h_{d-2}(n,j)$ 维，因此
$$
 h_d(n,k_n)\ \ge\ \binom{n+d-1}d-\sum_{j=0}^{k_n-1}h_{d-2}(n,j).
$$
令 $g_n(u)=n^{-(d-2)}h_{d-2}(n,\lfloor n^2u\rfloor)$。归一化和精确为 $\int_0^{k_n/n^2}g_n$。在任一固定有界积分区间均由环境单项式维数除以 $n^{d-2}$ 一致控制，故把变化端点换成 $\alpha$ 的误差是 $o(1)$。Hermite 根交错给 $\alpha_d<\alpha_{d-2}$（低阶用 $F_0=F_1=1$）。在 $[0,\alpha]$ 的每一点，先前已独立构造的**上界**给 $\limsup g_n(u)\le F_{d-2}(u)$。以常数上界减 $g_n$ 用 Fatou，便有 $\limsup\int g_n\le\int F_{d-2}$。$F'_d=-F_{d-2}$、$F_d(0)=1/d!$，与上界相等；没有假设事先已有逐点极限或单调收敛。由任意严格两侧密度再夹逼最小生成元阈值。本法只解决各固定目标度的该缩放极限，不推出有限 $n$ 的 Hilbert 级数猜想。

**实际正 Gram 模空间及秩账本。** 标点首端法形满秩，法行 $H\subset S^2V^*$，$I=H^\perp$。其固定行、固定 Gauss 的所有正法 Gram 在一般首端附近恰为仿射空间 $A+(I S_2)^\perp$ 与 $H$ 上正定锥的开交：固定支撑的 Gram 差须杀 $I$，而 Gauss 的线性核是四对称张量。正定 Gram 的局部光滑平方根给真实法 Hessian 柱；商去法标架 $O(r)$ 后没有额外自由系数。因此内在的局部纤维维数对于有限 $n$ **精确等于** $h_4(n,p-r)$。记 $p=\binom{n+1}2$、$r/n^2\to\beta$，代入 $\alpha=1/2-\beta$：
$$
 \frac{e_2}{n^4}\longrightarrow
 \max\!\left(0,\frac{\beta^2}{2}-\frac1{12}\right).
$$
临界 $\beta=1/\sqrt6$ 只保证 $o(n^4)$，无需声称有限 $n$ 的零纤维。严格 $\beta<1/\sqrt6$ 时适用最终零结论，上面是同固定行的实际单点 Gram 判据。

按 normal-span-rank-ledger.md，固定行后相较固定全部法柱得到的测量秩是 $\binom{r+1}2-e_2$，归一化趋 $\min(\beta^2/2,1/12)$。特别在 $\beta\ge1/\sqrt6$，固定行的 Gauss 秩已取得全部代数曲率空间维数 $n^2(n^2-1)/12$ 的首项。自由法柱的 Gauss 秩介于此秩和环境曲率维数之间，故 $R-R_H=o(n^4)$，其中普通切向/坐标项在差中抵消。于是同 Gauss **动行**局部维数另得
$$
 \frac{D_2}{n^4}\longrightarrow \beta(1/2-\beta)
 \qquad (\beta\ge1/\sqrt6).
$$
这只是 Grassmann 维数首项全部实现，不把低阶余维误认为精确零，也不把单点有限形状的实现提升为等距芽。

**近期文献界限。** Boij–Dannetun–Lundqvist, arXiv:2605.03872（https://arxiv.org/abs/2605.03872），其第二个非平凡次数的定理要求生成元次数大于二；2026-11-27 的 KTH 学位答辩公告对第一篇论文给出同一限制（https://www.kth.se/sv/math/kalender/eric-dannetun-on-betti-numbers-and-hilbert-series-of-generic-ideals-1.1503465）。Fröberg–Löfwall, arXiv:2504.13591 讨论一般表示和 Hilbert 级数（https://arxiv.org/abs/2504.13591）。这些已核来源中未见本次任意固定输出度、$k/n^2$ 固定极限的相同断言；检索不能单独确立优先权。证明也不需要将 Fröberg 的比较定理解释成逐系数下界。
