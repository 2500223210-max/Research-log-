# 原始三平方径向和中的平方类和线性频率

2026-11-28。取 $R=\sqrt n$，$1\le J\ll n$，$W$ 为固定光滑 dyad 权。直接研究 Poisson 球公式中的复径向和
$$ \sum_{j\asymp J} \frac{r_3(j)}j W(j/J)e(R\sqrt j).$$
相位可取共轭，或取其实部。以下两个局部估计均不需要 GRH。

## 原始系数的近整数小分母分支

当 $B\ge1$，满足 $\min_m|nj-m^2|\le B$ 的所有 $j\asymp J$ 的绝对贡献
$$ \ll_\epsilon n^\epsilon(1+B/\sqrt J).$$
若 $B\ge J$ 则由整块平凡界即得。其余情况下 $m\ll\sqrt{nJ}\ll n$。对每个非零差 $z$，整数 $m$ 满足 $m^2\equiv -z\pmod n$，解数 $\ll n^\epsilon(n,z)^{1/2}$；由素数幂分解直接可证，包括 2。求和 $|z|\le B$，用 $\sum_{1\le z\le B}(n,z)^{1/2}\le B\tau(n)$。精确平方情形 $j=\operatorname{sf}(n)m_0^2$ 在 dyad 中至多 $O(1+\sqrt{J/\operatorname{sf}(n)})$ 个。最后使用 $r_3(j)/j\ll n^\epsilon J^{-1/2}$。因此距离整数 $O(1/R)$ 内的全体相位已处于目标尺度。

## 沿每个平方类实施 Poisson

唯一写作 $j=4^s d m^2$，$d$ 无平方因子，$m$ 为奇数。再将 $d\asymp D,m\asymp M$ 平滑分段；$4^s D M^2\asymp J$。记此子和为 $Z_{s,D,M}$，并置 $R'=2^sR$。对任何适用于平方根模型的一维指数对 $(\kappa,\lambda)$，有
$$
 |Z_{s,D,M}|\ll_\epsilon
 4^{-s} n^\epsilon\left\{\frac{\sqrt D}{M}
      +(R')^{\kappa/(1+\kappa)} D^{(\lambda-1/2)/(1+\kappa)}\right\}.  \tag{1}
$$
同一子和还有直接绝对界 $O(4^{-s}n^\epsilon\sqrt D)$。Bourgain 的指数对 $(13/84,55/84)$ 使 (1) 的第二项为 $(R'D)^{13/97}$。例如在 $s=0,J\asymp R^2$，所有 $D\le R^{95\cdot97/(398\cdot13)-1}$ 的子块满足 $R^{95/398+\epsilon}$，对应核的幂次约 $0.7810$。这个局部结论没有覆盖近于无平方因子的全部径向整数，也没有推得 $R^\epsilon$ 的全域估计。

利用 $r_3(4b)=r_3(b)$ 以及在奇数 $m$ 上的平方倍数恒等式
$$
 r_3(d m^2)=r_3(d)\sum_{a b c=m}\mu(a)\chi_d(a)c,\qquad
 \chi_d(a)=\left(\frac{-d}{a}\right)\quad(a\text{ 奇}).
$$
例如由 Gauss 的 Hurwitz 类数公式和二次整环类数的导子因子即得，也可逐奇素数核查局部生成函数 $ (1-\chi_d(p)x)/((1-x)(1-px))$。$d\equiv7\pmod8$ 两边均零。相关显式式见 [Borwein–Choi §4](https://www.sfu.ca/~schoia/paper/dirichlet.pdf) 和 [Henri Cohen 的三平方公式](https://oeis.org/A005875)。于是固定 $l=ab$ 后，径向和的 $c$ 轴是无算术权的奇数区间，长度 $L=M/l$、相位 $e(R' l\sqrt d\,c)$。分母 $c^2$ 中约去一因子后留下 $c^{-1}$，在 dyad 上可并入光滑权。Poisson 求和给出，取任意大 $B_0$，
$$
 |Z_{s,D,M}|\ll 4^{-s} n^\epsilon D^{-1/2}
 \sum_{l\ll M}\frac{\tau(l)}{l^2}
 \sum_{d\asymp D}(1+L\|2R'l\sqrt d\|)^{-B_0}.                    \tag{2}
$$
此处对奇 $c$ 的 Poisson 产生系数 2；只有在 $d$ 项取绝对值后才放开其平方自由限制。长度 $L$ 在有效块上至少为固定正常数。

为核查 (2) 中的计数，令 $\alpha=2R'l$。对 $1/L$ 大小的模 1 间隔，用 Erdős–Turán 或 Selberg 上包络，选 $1\le K\le L$，各非零谐波的权 $\ll 1/K$。一维指数对给
$$
 \left|\sum_{d\asymp D} e(h\alpha\sqrt d)\right|
 \ll n^\epsilon\left[D^\lambda(h\alpha/\sqrt D)^\kappa+
                         \sqrt D/(h\alpha)\right] .
$$
$D$ 用一致光滑正权覆盖，或直接用部分区间的指数对界。本题 $R\gg\sqrt D$，故补项无害。取
$$ K\asymp\max(1,\min(L,(D^{1-\lambda+\kappa/2}/\alpha^\kappa)^{1/(1+\kappa)})) $$
可得间隔中的 $d$ 数
$$ \ll n^\epsilon\left(D/L+D^{(\lambda+\kappa/2)/(1+\kappa)}
                 \alpha^{\kappa/(1+\kappa)}\right).$$
若未截断的最佳 $K<1$，第二项已覆盖平凡计数。对扩大 $2^j$ 倍的间隔，替换 $L$ 为 $L/2^j$ 并利用快速衰减，得到同一界用于 (2) 的光滑近邻权。代回 $l$ 的求和，第一项用 $\sum_{l\le M}\tau(l)/l\ll n^\epsilon$，第二项的 $l$ 级数绝对可和，得到 (1)。
