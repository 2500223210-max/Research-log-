# 在原 Jacobi 权上用任意整数差分

2026-11-28。写 $R=\sqrt n$。区块 $P_{Q,A}$ 的符号约定见 [原始点态界](../pointwise-bound.md)。原周期差分 $q\mapsto q+8ah$ 若选 $h\le J$ 需要 $J\ll Q/A$，平方中对角 $Q/J$ 因而有 $\gg A$ 的限制。改用普通整数平移，保留完整算术相关，允许 $J\le cQ$。以下给出任意固定次数的局部相关公式，完整的零频项也显式保留。单次普通差分所得最简单数值上界与原方法的二阶导数界相同。

## 完整相关的局部结构

分解 $a=2^e d b^2$，其中 $d$ 奇且无平方因子，$b$ 奇，允许 $(d,b)>1$。由完整二次 Gauss 和公式，周期权为
$$
 C_a(q)=\xi_a(q\bmod8)(q/d)1_{(q,b)=1}.
$$
令 $b_0=\prod_{p\mid b,p\nmid d}p$，$L=8d b_0$ 是一个周期，且 $L\ll a$。对 $l$ 次正整数差分 $h_1,\ldots,h_l$，记 $P_{\mathbf h}(x)=\prod_{I\subset [l]}(x+h_I)$、$h_I=\sum_{i\in I}h_i$。权的乘法差分 $B_{\mathbf h}(q)$ 是各原权或其共轭的移位乘积。在每个 $p\mid d$，因 Jacobi 符号实值，局部因子为 $(P_{\mathbf h}(q)/p)$。在每个 $p\mid b_0$，要求 $q\not\equiv-h_I\pmod p$；模 8 只有有界因子。

设 $p$ 为奇素数。$P_{\mathbf h}$ 在 $\mathbf F_p[X]$ 中为平方，当且仅当 $p\mid\prod_i h_i$。若有一步为零，每个因子都重复出现。反之，根的重数奇偶由
$$
 \prod_i(1+T^{h_i})\quad\text{在 }\overline{\mathbf F}_2[T]/(T^p-1)\text{ 中的系数}
$$
给出；若每个 $h_i$ 都非零，在一个非平凡 $p$ 次单位根处每个因子为非零。因此至少有一个重数为奇。特别是即使某些不同的子集和重合，也无需将这种情形列入退化素数。

定义未归一化完整和 $D_{\mathbf h}(m)=\sum_{q\bmod L} B_{\mathbf h}(q)e(mq/L)$。当 $P_{\mathbf h}$ 非平方，有限域的乘、加性混合和 Weil 界（$m=0$ 时为通常的纯乘性特征和界）给每个 $p\mid d$ 的局部因子 $O_l(\sqrt p)$。重复的平方因子可先除去并扣掉至多 $2^l$ 个零点。若为平方，局部函数在至多 $2^l$ 个剩余类之外等于 1；非零加性频率贡献 $O_l(1)$，零频最多 $p$。中国剩余定理中局部频率乘以单位，不改变其是否为零。对 $p\mid b_0$ 用上界 $p$；模 8 用固定常数。由 $b_0\le b$ 得到对任意 $m$ 的一致估计
$$
 |D_{\mathbf h}(m)|\ll_{l,\epsilon} a^\epsilon\sqrt a\,
 (d,m,\textstyle\prod_i h_i)^{1/2}.                                      \tag{1}
$$
$l=1, p\nmid hm$ 时有更精确的公式
$$
 \sum_{x\bmod p}(x(x+h)/p)e_p(mx)
 =e_p(-mh/2)\operatorname{Kl}(1,(mh/4)^2;p).
$$
斜线分数指 $\mathbf F_p$ 中的除法。置 $y=x+h/2$，解 $w^2=y^2-h^2/4$，以 $z=y+w\ne0$ 参数化；非平凡加性频率消掉点数公式中的常数。$p\nmid h,m=0$ 时和为 $-1$；$p\mid h,p\nmid m$ 时也为 $-1$；二者皆被 $p$ 整除时为 $p-1$。因此一次差分的零频还可采用 $|D_h(0)|\ll_\epsilon a^\epsilon b_0(d,h)$。脚本 [局部恒等式复算](check-character-differences.py) 检验 880 个 Kloosterman 等式与 5464 组五阶以内的重数奇偶关系。一次差分的素模界可参看 [Harcos 的 Weil 界证明](https://users.renyi.hu/~gharcos/weil.pdf)；多次差分采用通常的混合特征和 Weil 界。

## 对偶整数频率的平均

设 $F=na/Q$, $Y=F\prod_i(h_i/Q)$，每个 $1\le h_i\le c_lQ$。原相位 $f(q)=-na/q$ 的加法 $l$ 重差在 $q\asymp Q$ 上有一、二阶缩放导数在大小上一致可比于 $Y$，更高各固定阶导数 $O_l(Y)$。此结论由多重导数积分给出，诸因子的符号均固定。令 $w$ 为缩放光滑紧支权，分别对 $q\bmod L$ 作 Poisson。对 $m\ne0$，驻相范围 $|m|\asymp LY/Q$ 中单个积分 $\ll Q/\sqrt{1+Y}$。因
$$
 \sum_{1\le m\le T}(d,m,\textstyle\prod_i h_i)^{1/2}\le T\tau(d)\qquad(T\ge1)
$$
（按整除 $m$ 的因子求和），(1) 给非零驻相频率总量 $\ll R^\epsilon\sqrt{a(1+Y)}$。非驻相模式用导数下界和任意阶分部积分，单个归一化积分 $\ll_N(1+Y+|m|Q/L)^{-N}$。按 $|m|$ 部分求和用上同一整除平均，即使 $LY/Q<1$ 也成立。$m=0$ 独立提取，得到
$$
 \left|\sum_q B_{\mathbf h}(q) w(q/Q)e(\Delta_{h_l}\cdots\Delta_{h_1} f(q))\right|
 \ll_{l,N,\epsilon} R^\epsilon\sqrt{a(1+Y)}
 +\frac QL |D_{\mathbf h}(0)|(1+Y)^{-N}.                              \tag{2}
$$
最后一项对小相位不可一概丢弃。大相位终端 $Y\ge R^\eta$ 可取任意大 $N=N(\eta)$。

## 一次平移的结果以及适用范围

给定任意 $J\le cQ$，对原一维和进行普通 $q$ 平移，再用 Cauchy。$A\ge R^\eta,Q\le R^{1+\delta}$、$0<2\delta<\eta$ 时，$Y=nah/Q^2\ge R^{\eta-2\delta}$。用 (2) 对非零差求和，归一化并对 $a$ 求和，得
$$
 |P_{Q,A}|^2\ll_\epsilon R^\epsilon\left(\frac QJ+
                                           \frac{R A}{Q}\sqrt J\right).    \tag{3}
$$
这里平移上限只由支集 $J\le cQ$ 决定。未截断的最佳 $J=(Q^2/(RA/Q)^2)^{1/3}$，给出 $(R^2A^2/Q)^{1/6}$ 的块估计。若 $J<1$，平凡界 $\sqrt Q$ 已足够；若上限 $J=cQ$ 生效，对角只留下 $O(1)$。对 $A\le R^\eta$，原周期差分的附加项 $\sqrt A$ 在 $R^{\eta/2}$ 内，故任意小幂损失允许这个全域结论。由于 $AQ\le R^{2+O(\delta)}$，原单次差分采用 $(1/2,1/2)$ 时其 $\sqrt A$ 附加项实际上也由同一主项吸收：此项数值界本身没有推进全局指数。

高次应用 (2) 时，每一层都可用普通整数移位，所需零频和局部退化完全可见。要接近 $R^\epsilon$，还需在对偶驻相频率保留上面 Kloosterman 核的符号，或者取得强于逐项 Weil 的多参数平均节省。
