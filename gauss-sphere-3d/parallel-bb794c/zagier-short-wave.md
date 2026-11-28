# 原始有理波的精确 Zagier 谱系数和

取 $n>0$、$R=\sqrt n$；$A\le Q/8$, $H=Q/A$。本稿在第一次 Cauchy 之前保留原始三次 Gauss 和及其相位。结果是一个显式的、可检验的局部谱和问题，尚未得到新的统一个数幂。它补充 [大分子展开](../large-numerators.md) 对每个平移分别使用 GRH 的做法。

## 整模数 Dirichlet 恒等式

记 $G(a,q)=\sum_{r\bmod q}e(ar^2/q)$，
$$
 D_q(k)=q^{-3}\sum_{a\bmod q}^* G(a,q)^3 e(-ak/q),\qquad
 \mathscr L_D(s)=\frac{\zeta(2s)}{\zeta(s)}
   \sum_{q\ge1}q^{-s}\#\{x\bmod 2q:x^2\equiv D\pmod{4q}\}.
$$
$D\not\equiv0,1\pmod4$ 时令后式恒零。对 $k>0$、$x=2^{-s}$ 有
$$
 \boxed{\displaystyle \sum_{q\ge1}\frac{qD_q(k)}{q^s}
  =\frac{(1+2x^2)\mathscr L_{-4k}(s)-6x^2\mathscr L_{-k}(s)}
        {(1-x^2)\zeta(2s)} .}                                       \tag{1}
$$
先在绝对收敛域证明。令 $r_j=\#\{v\bmod j:v^2\equiv-k\pmod j\}$，因换元 $x=2v$，它恰是 $\mathscr L_{-4k}$ 定义中的根数。单位 $a$ 上，$q$ 奇数时 $G(a,q)^3=q\overline{G(a,q)}$；$4\mid q$ 时为 $-2q\overline{G(a,q)}$；$2\Vert q$ 时 $G=0$。这是标准完整二次 Gauss 和公式。于是把共轭的一个 Gauss 和展开，用 Ramanujan 和公式得到 $qD_q(k)=(\mu*r)(q)$ 乘以奇数时的 1、四倍数时的 $-2$；$2\Vert q$ 时 $(\mu*r)(q)=0$，因 $r_2=r_1=1$。此处 $\mu$ 是 Möbius 函数。写 $Z_D=\mathscr L_D/\zeta(2s)$，$O_k$ 为 $Z_{-4k}$ 的奇系数子级数。则所求为 $3O_k-2 Z_{-4k}$。进而 $r_{2^{j+2}}$ 恰为 $\mathscr L_{-k}$ 定义中的模 $2^j$ 根数的二倍，包括 $-k$ 模 4 不可解时；奇素数的局部根数在 $-4k$ 与 $-k$ 之间相同（后者的模4条件在2进因子给出）。由此
$$ Z_{-4k}=(1-x^2)O_k+2x^2 Z_{-k}. $$
代入得到 (1)。两类负判别式均无主 Dirichlet 特征极点。右端给出 $\Re s>1/2$ 的解析延拓。[完整 Gauss 系数检验](check-zagier-series.py) 以有限复 Gauss 和直接比较 $q\le98$、$1\le k\le80$ 的全部 7840 个系数，含所有出现的 2 进类别和非平方自由模数。Zagier 级数的定义、基本判别式分解及其半整权 Voronoi 应用见 [Frolenkov，式 (2.7)–(2.10) 及 §3](https://www.mathnet.ru/links/50333895bed69d2952934b9157b53091/im9640_eng.pdf)。

## 方向固定的短谱和

令 $y=q/Q$, $v=h/H$, $\alpha=A/Q$。对于正分子光滑块，上引 Fourier 展开中的联合权可取
$$ \Phi(y,v)=\Psi(y)\int_0^\infty
  \frac{\alpha\psi(u)}{y[1-e(\alpha u/y)]}e(vu/y)\,du. $$
径向调制 $V_q(q/R)$ 的奇偶两类应分别包含在 $\Psi$。若奇偶两权相同，直接用 (1)；实际不同的情形分别用 $O_k$ 与 $2(O_k-Z_{-4k})$ 的相应系数，线性组合仍只涉及 $\mathscr L_{-k},\mathscr L_{-4k}$。在正分子远离周期端点的当前区间，振幅统一光滑。$\Phi$ 在 $v$ 的 Fourier 支集远离 0（支于 $u/y$ 的固定紧正区间），因此全部连续矩均严格为零。负分子给出共轭和负频支集。设
$$ W_s(v)=\int_0^\infty \Phi(y,v)y^{s-2}\,dy. $$
它在任意固定实部竖线上对 $|v|,|\Im s|$ 联合快速衰减，且仍有相同的单侧 Fourier 支集。将 $k=n+h$ 限制为正数的尾部损失任意负幂；例如 $H\le O(R^{1+o(1)})$ 而 $n=R^2$。对公共分母权 $\Psi$，精确到这项尾误差的有理块为
$$
 \frac{2\pi}{2\pi i}\int_{(1/2+\eta)}
 \frac{Q^{s-1}\,ds}{(1-2^{-2s})\zeta(2s)}
 \sum_{h:n+h>0}W_s(h/H)
 \{(1+2^{1-2s})\mathscr L_{-4(n+h)}(s)
   -6\,2^{-2s}\mathscr L_{-(n+h)}(s)\}.                        \tag{2}
$$
这是从 $\sum_{h,q}2\pi D_q(n+h)\Phi(q/Q,h/H)$ 直接作模数 Mellin 反演得来，没有对 $h$ 或算术系数取绝对值。$\eta>0$ 可任意小；所用的竖线多项式增长可由基本判别式分解和 Dirichlet $L$ 函数凸性给出。若用 Dirichlet GRH，单个 $\mathscr L_{-b(n+h)}(1/2+\eta+it)$ 在有效区为 $O_\epsilon(R^\epsilon)$；逐项求和便只恢复 $H/\sqrt Q$。

一个完全定量的充分谱命题是对 $b=1,4$、上列 $W_s$ 和所有有效 $Q,A,n$ 证明
$$
 \left|\sum_{h:n+h>0}\mathscr L_{-b(n+h)}(s)W_s(h/H)\right|
 \ll_{\eta,\epsilon,N} R^\epsilon\sqrt Q(1+|\Im s|)^{-N},
 \qquad \Re s=1/2+\eta .                                        \tag{3}
$$
取 $\eta$ 充分小，(2) 即给每个归一块 $O_\epsilon(R^\epsilon)$。真正的等价条件是 (2) 中保留两判别式相对符号、再对 $s$ 积分之后有此大小；(3) 较强，适合直接检验。临界样例 $Q=R^{271/415},A=R^{73/830}$ 有 $H=R^{469/830}$，阈值 $\sqrt Q=R^{271/830}$；这要求在单个谱系数的 GRH 界以外再有 $R^{99/415}$ 的相消。对 $H>2$ 及固定小 Fourier 支集上界 $<H$，Poisson 还给 $\sum_{h\in\mathbb Z}W_s(h/H)=0$；任意固定多项式背景同样精确消失。

## 单次 Voronoi 能承担的尺度

Balkanova–Frolenkov 已给出任意有理加性分母的半整数权非全纯 Maass 形式 Voronoi 公式并用在 Zagier 值；已刊出中心 $s=1/2$ 的显式式可在 Frolenkov §3 核对。[原论文](https://doi.org/10.1007/s00605-023-01921-3)

对出现同号振荡 Bessel 核的一个固定层级分量，其大参数主相位为 $e(\pm c\sqrt{mk})$，$c\ne0$ 取决于固定 cusp 的宽度。写 $k=n+Hv$。与 $W_s(v)$ 的单侧频支相配要求
$$ m\asymp M=n/H^2. $$
这里在 $|\Im s|$ 固定、$n$ 趋于无穷的标准主项尺度下说明：$v$ 上的线性振荡频率为 $\pm cH\sqrt{m/n}/2$；展开中二次及以上项 $O(H/n)$（$m\asymp M, |v|\asymp1$）。中心公式归一化的 Fourier 系数为常数乘 $\mathscr L_d(1/2)/\sqrt{|d|}$，振荡 Bessel 核含 $(mk)^{1/4}$ 乘固定相位。因此每个对偶系数的绝对前因子为 $\asymp H(nM)^{-1/4}=H^{3/2}/\sqrt n$。若逐个对偶系数只使用假设的 $R^\epsilon$ 型估计，直接求和返回 $\sqrt{n/H}$，仍不能证明 (3)。需要对相位 $e(\pm c\sqrt{nm})$ 的真正带符号谱系数和拿到 $O_\epsilon(R^\epsilon\sqrt{MA})$。本段给出单分量的出发尺度；一般 $s$、两类负判别式、各 cusp 及残项的组合以精确式 (2) 为依据，本文不把中心公式误用为整条竖线已证明的统一 Voronoi 界。
