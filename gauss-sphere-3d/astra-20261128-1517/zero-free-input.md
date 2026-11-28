# 哪一段无零区才能用于逐点上界

写 $Z(\sigma)$ 为对所有非主原始实二次 Dirichlet 特征，$L(s,\chi)$ 在 $\Re s>\sigma$ 无零点；$1/2\le\sigma<1$ 固定。考虑此前[有符号差分](signed-shift.md)与[非退化的二维 Poisson](signed-two-dimensional.md)所需的算术输入。无零区给出以下平方半径误差指数，均允许 $+\epsilon$：
 
| 假设 | 本路线可核的上界指数 |
|---|---|
| $Z(9/16)$ | $5/8$ |
| $Z(3/4)$ | $77/120$ |
| $Z(7/8)$ | $115/176$ |

对 $Z(7/8)$，Bellotti–Kerr 利用专项解析估计得到更小的 $2274811/3487744$。这些数值说明近期无零区与球问题的具体接口。$Z(9/16)$ 是更强假设。参见 [Bellotti–Kerr，定理 1.1、1.2](https://arxiv.org/html/2610.29636v1) 及[无零半平面原稿](https://github.com/openai/math/tree/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026)。

在 $\Re s\ge\sigma+\epsilon$，无零假设与标准复分析推出 $L(s,\chi)\ll_\epsilon(2+\operatorname{cond}(\chi)(1+|s|))^\epsilon$。例如以 $2+it$ 为中心，选三个固定半径 $r_0<r_1<r_2$ 使小圆位于绝对收敛域，中圆覆盖所求横坐标，最大圆仍在无零域且距边缘有余量。解析分支 $\log L$ 在小圆 $O(1)$，在大圆由更大圆上的 Borel–Carathéodory 不等式与粗多项式界得 $O_\epsilon(\log(2+\operatorname{cond}(\chi)(1+|t|)))$。Hadamard 三圆定理在中圆给出对数的严格次幂；取指数即得所需的任意小幂界。非原始字符的有限 Euler 因子可由任意小幂吸收。

[大分子估计](../large-numerators.md)中的分部因子 $D^{-1/2}$ 换为 $D^{\sigma-1}$。代入 $D=Q/b^2$ 时 $b$ 剩余幂为 $1-2\sigma\le0$，$b$ 又必须整除所选位移后的整数，约数个数足够。$2$-因子的级数截断至 $O(\log Q)$ 亦足够。故模数段估计为 $Q^{\sigma-1}R^\epsilon$，傅里叶展开后的分子界为 $I_\sigma=R^\epsilon Q^\sigma/A$。对[模数 Poisson 后的对偶分子和](../pointwise-bound.md)，无平方因子的特征和长度为 $D\asymp A/(2^j b^2)$，去掉权后用 $D^{\sigma+\epsilon}$；与 GRH 相比多出 $D^{\sigma-1/2}\ll A^{\sigma-1/2}$。平方及二倍平方的例外贡献仍为常数尺度，故 $II_\sigma=R^\epsilon(1+RA^\sigma/Q)$。使用这两个界之外的区域必有 $1+v-u\ge 1+\sigma v-u>t$，所以第一步驻相的正幂尺度要求继续满足。

其余指数对与差分不使用 GRH。在原有 $0\le v\le u\le1$ 的有理三角形上，把两条半平面分别换为 $\sigma u-v\le t$ 和 $1+\sigma v-u\le t$，$t=2\theta-1$；其余条件见[完整可执行证书](zero_free_certificate.py)，三个表项均验证剩余面积为零。另试用 Burgess 代替无零假设后，所得全局界弱于当前公开的无条件上界；该尝试在本组圆法终稿中保留。
