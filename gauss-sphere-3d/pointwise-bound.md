# 一个低于 5/8 的候选逐点界及其证明

2026-11-28 北京时间 23:51 起。工作稿，供逐行复核。假设 Dirichlet GRH。这个推导的目标仍是 $x^{1/2+\varepsilon}$。本稿证明路线给出的指数为

$$
\theta=\frac{463}{741}=\frac58-\frac1{5928}.
$$

本文没有判断这一数值是否已有文献取得。下文用 $n$ 表示整数平方半径、$R=\sqrt n$。半整数或一般实数的端点只增加 $O(R)$。容许任意小幂损失，文中的 $\ll_\varepsilon$ 均容许 $R^\varepsilon$；这部份最后重新命名 $\varepsilon$。

## 起点

参见 [类数展开及平方化 Gauss 和](working/circle-method.md) 中的 “Exact rational Fourier approximation”。在那里用 Gauss 恒等式 $r_3(m)=12(H(4m)-2H(m))$、二元正定格的自对偶和两次离散分部求和得到

$$
\frac{E_3(n)}R=\pi+
2\pi\sum_{q>1}\frac{V_q(q/R)}{q^3}\sum_{a\bmod q}^*
\frac{G(a,q)^3 e(-na/q)}{1-e(a/q)}+O(R^{-1/2}).
\tag{1}
$$

$V_q$ 仅依赖 $q$ 在奇数和四的倍数中的类别，$q=2\bmod4$ 的项为零。权在零点平坦，在无穷快降。$G(a,q)=\sum_{x\bmod q}e(ax^2/q)$。把 $q\asymp Q$、居中分子 $|a|\asymp A$ 均光滑分段；只需 $Q\le R^{1+\delta}$，其中 $\delta>0$ 可任意小。靠近 $\pm1/2$ 的周期权用光滑坐标覆盖。每个区块等于下式乘以一个有界常数，或为其共轭：
$$
T=\frac1{A\sqrt Q}\sum_{a\asymp A}\sum_{q\asymp Q}
 C_a(q)\,w(a/A,q/Q)e(-na/q).
\tag{2}
$$
$w$ 具有一致有限阶导数界（$a/(q(1-e(a/q)))$ 在对应坐标光滑），可以依赖 $A/Q,Q/R$。大分子的估计在 [large-numerators.md](large-numerators.md) 中直接对具体分子权证明。对一般 $w$ 亦可先对 $a$ Fourier 展开。$C_a(q)$ 在 $(a,q)=1$ 时等于 $G(a,q)^3/q^{3/2}$，否则取零。

## 三个区块上界

对固定指数对 $(k,l)$，使用以下三个上界。导数法使用的指数对只须对相位 $x^{-2}$ 的小光滑扰动适用。

$$
\begin{split}
I&=\sqrt Q/A,\\
II&=1+R\sqrt A/Q,\\
III&=(R^2 A^2/Q)^{k/(2+2k)} Q^{(l-k)/(2+2k)}+\sqrt A .
\end{split}
\tag{3}
$$

第一个是对分子作 Fourier 展开后，在模数方向用 Dirichlet GRH，见上引专文。下面补足另两个。

### 沿模数 Poisson 求和并在参数上用 GRH

写 $a=r d b^2$，$r$ 为 2 的幂，$d$ 为无平方因子的奇数，$b$ 为奇数，允许 $b,d$ 不互素。有 $\ D=A/(r b^2)$，$d\asymp D$。用完整 Gauss 和公式和二次互反律，
$$ C_a(q)=\xi(q\bmod 8)(q/d)1_{(q,b)=1}.$$
其中 $\xi$ 在固定 $r$ 及 $d\bmod 8$ 时有界并固定，因为奇数 $b^2=1\bmod8$。对 $r>1$ 时的偶数 $q$ 把 $\xi$ 置零；$r=1$ 时 $q=0\bmod4$ 的因子由偶模数 Gauss 和公式给出。用 $h\mid b$ 的 Möbius 反演除去互素条件，并写 $q=hm$；仅 $(h,d)=1$ 有贡献。以下称 $F=nA/Q$。

对 $m\bmod 8d$ 作 Poisson 求和。模 $d$ 的原始二次 Gauss 和的 Fourier 系数为 $d^{-1/2}$ 乘以 $(j/d)$ 及只依赖于模 8 类的相位，模 8 因子只依赖 $j,d,h\bmod8$。原先换元还给出 $(h/d)$。所以当固定 $j,h$ 和 $d\bmod8$，总的算术乘子为常数乘以 $(h j/d)/\sqrt d$（可含固定的符号或 2 因子，按模 8 分开即可）。

有驻点的对偶整数满足 $j\asymp K=n A D h/Q^2$，取适当的符号。不含驻点且远离此较宽范围的部分由反复积分分部给出可忽略界，因为 $F\gg R^{1-\delta}$；零频亦然。若 $K$ 小，只有真正存在的整数需要计入。对一个有效 $j$，在含 $1/(A\sqrt Q)$ 的归一化后，去掉 $\sqrt d$ 算术分母的振荡积分为
$$
\ll \frac{Q}{R h A^{3/2}}.
$$
确实，积分长度为 $Q/h$，驻相节省 $F^{-1/2}$。重要的是，其主相位与 $d$ 无关：换元 $q=q_0s$，$q_0=\sqrt{8h d n a/j}$，被积相位成为 $-\sqrt{na j/(8h d)}(s+s^{-1})$，且 $a/d=r b^2$ 固定。对 $d\partial_d$ 作任意固定次数的微分，仅作用于光滑振幅和前因子，保留同样的二阶导数估计。

除 $|hj|$ 的无平方因子部分为 1 或 2 的例外外，对无平方因子奇数 $d\asymp D$ 的和，分到剩余类后，由 GRH 得 $O_\varepsilon(D^{1/2}R^\varepsilon)$。这是对 $\mu^2(d)\chi(d)$ 作 Mellin 反演所得，分子 $L(s,\chi)$ 在 $1/2+\varepsilon$ 使用 Lindelöf 界，分母 $L(2s,\chi^2)$ 在绝对收敛域；按模 8 类导致的可能主特征正包含于上述例外。权含 $1/\sqrt d$，故每个 $j$ 的界为 $Q R^\varepsilon/(R h A^{3/2})$。乘以 $K$ 得 $R^{1+\varepsilon}D/(Q\sqrt A)$。求和于 $r,b,h$，用 $\sum_{r=2^i}1/r<\infty$ 及 $\sum_b\tau(b)/b^2<\infty$，即得 $R^{1+\varepsilon}\sqrt A/Q$。

对例外 $j$，$h$ 无平方因子，因此 $|j|=c h t^2$，$c=1$ 或 $2$。区间中这类整数有 $O(\sqrt{K/h})$ 个（若区间非空此界也容纳 1）。对 $d$ 平凡求和得每组 $O_\varepsilon(D/(Ah))$，合计 $O_\varepsilon(R^\varepsilon)$。这证明 $II$。

### 利用周期的 van der Corput 差分

固定 $a$，$C_a$ 是周期 $p\le8a$ 的有界函数。令 $U$ 为对应的 $q$ 和，去掉外部归一化。把 $q$ 平移 $jp$ 后在 $1\le j\le J$ 取平均，再用 Cauchy–Schwarz，把有界周期因子从平方中除去。对 $Jp\le cQ$ 得
$$
|U|^2\ll Q^2/J+\frac QJ\sum_{1\le h\le J}
  \sup_{\widetilde w}\left|\sum_{q\asymp Q}\widetilde w(q)
       e(f(q+hp)-f(q))\right|,\quad f(q)=-na/q .
$$
$\widetilde w$ 是一致光滑的平移乘积权，$c$ 可取为任意固定小常数。差相位为 $nahp/[q(q+hp)]$，尺度为 $Fhp/Q$；在 $[1,2]$ 的归一化变量上，其固定有限阶导数接近 $x^{-2}$ 对应的导数，误差 $O(hp/Q)$。指数对估计给出
$$
\ll_\varepsilon (Fhp/Q^2)^k Q^l + Q^2/(Fhp).
$$
这里小一阶导数区域也可直接用一阶导数检验。取
$$
J_0=\left(Q^{1+2k-l}/(Fp)^k\right)^{1/(1+k)}.
$$
若 $J_0<1$，平凡界足够；若 $J_0>cQ/p$，截在 $cQ/p$，增加 $O(\sqrt p)$ 的归一化上界。若 $p\asymp Q$ 一开始就可用同一个平凡项。来自 $Q^2/(Fhp)$ 的贡献相对于对角项仅为 $O(Q\log Q/(Fp))$。可选取周期 $p=8a$，因此 $Fp/Q\gg R^2 A^2/Q^2\gg R^{-2\delta}$。这个损失在最后的 $\varepsilon$ 内。按 $a$ 求和并除以 $A\sqrt Q$ 即得 (3) 中 $III$。

## 选择指数对及优化

从 $(1/2,1/2)$ 出发，先作五次经典 $A$ 过程再作一次 $B$ 过程，得
$$ (k,l)=(19/42,32/63). $$
写 $Q=R^u,A=R^v$。忽略 $\sqrt A$ 和常数项后，(3) 的三个指数分别是
$$
i=u/2-v,\qquad j=1-u+v/2,\qquad
d=\frac{k}{1+k}(1+v)+\frac{l-2k}{2+2k}u .
$$
其最小值不超过 $\rho=(k+2l)/(3(1+k+l))=185/741$。这一结论也可直接由三个仿射函数的正权凸组合消去 $u,v$ 得到。对当前的 $(k,l)$，三个函数同时取该值于 $u=(4+2k)/(3(1+k+l)),\, v=u-2/3$。被略去的 $\sqrt A$ 可另用 $I$ 处理，$\min(\sqrt A,\sqrt Q/A)\le Q^{1/6}$。对 $O(\log^2 R)$ 个区块求和即得
$$ |E_3(n)|\ll_\varepsilon R^{1+185/741+\varepsilon}=n^{463/741+\varepsilon}. $$

尚需解决的是把 (3) 中的最小值进一步压到 $R^\varepsilon$。这个严格较小的指数并未解决原猜想。