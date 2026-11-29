# 固定靶缺额 e 的一般普通首端：单尺度分离支撑给真实伙伴

设固定正整数 $e$，$p=n(n+1)/2$，$q=p-e$，$L=n(n-1)/2$。对每个 $0<c<1/(2e)$ 和所有充分大的 $n$，置 $K=\lfloor c n^2/\log n\rfloor$。原始 $K$ 阶完整度量 Jacobian 一般满行；即使保留首端普通二阶，也能订正所有次数至少三的测量误差。因而一般普通 $K$ 阶首端的每个点均有**一份**解析实现与同一完整度量的 $\lfloor L/e\rfloor-1$ 个解析伙伴，固定源参数小球上同现，标点二阶法形两两不同。这里未预定给定整个光滑芽。上侧的刚性阶 $A(n,q)$ 与首次度量关系阶 $K_0(n,q)$ 因而各自满足
$$
\liminf_{n\to\infty} \frac{\log n}{n^2}A(n,p-e)\ \ge\frac1{2e},
\qquad
\liminf_{n\to\infty} \frac{\log n}{n^2}K_0(n,p-e)\ \ge\frac1{2e}.
$$
最大靶 $e=1$ 的端点更精确的下界已在 2050/multiscale-stress-cover.md 及本目录 multiscale-restricted.md；这里使用 2050 的指数平移、三角抽样和 Newton 节点，但只扰动一个支撑大小。新处是任意固定 $e$ 的多行应力、相互远离的支撑与同一节点上足以分离这些行的多个割评价。

## 应力方程与只留一个支撑的测试

取 $J$ 为 $n$ 个坐标平方与 $e$ 个一般矩阵 $v_a v_a^t$ 的张成，$H=J^\perp$，取其一组基为二次法图的恒定 Hessian $h_b$。诸 $v_a$ 可取正，且其任意 $e$ 个坐标行独立；再与下述有限节点的非零条件相交。真实坐标图 $F=(x,Z)$ 的半度量微分写成 $\operatorname{sym}d\alpha-\sum_b b_b\operatorname{Hess}Z^b$。将图函数作一次扰动 $\epsilon w_b\sum_{S\in\mathcal C}\exp(p_S\cdot x)$，每个 $p_S$ 恰支撑 $S$ 且该处各分量为正。$\mathcal C$ 全由同样大小 $t$ 的子集组成，任意两不同支撑有 $|S\setminus U|\ge e$，且 $e<t<n$。截断指数至有限阶亦可。

用阶乘配对给度量应力以次数至 $K$ 的矩阵多项式 $T(\xi)$ 表示。切变分给 $T(\xi)\xi=0$。保留法速度到固定二阶，即法变分从三次开始时，法方程
$$
 h_b:T_\epsilon(\tau)+\epsilon w_b
 \sum_{U\in\mathcal C}p_U^t T_\epsilon(\tau+p_U)p_U
$$
仅要求为次数至二的多项式。未限制的情形右边全零。受限情况下，低于三阶的任意散度零应力都是未定规范：取 $T_\epsilon$ 的次数至二部分直接减掉，不改高层方程与切方程。若次数至少三的测量误差存在无法订正的方向，则有限维对偶产生一个以上述规范为零、非零的 $T_\epsilon$。如一列非零 $\epsilon\to0$ 持续失败，单位化取极限 $T_0\ne0$。因为 $h_b:T_0$ 次数至二而不存在低次项，得 $T_0(\xi)\in J$；未限情况直接成立。实际上未限和受限可仅证明后者再用二阶一般满射分开相交。以下论证也直接排除未限余法。

写 $T_0=\operatorname{diag}(b_i)+\sum_a z_a v_av_a^t$，各 $z_a,b_i$ 皆为次数至 $K$ 的多项式。当 $\xi$ 至少 $e$ 个指定坐标为零时，切方程在这些行给
$$
 \sum_a (v_a)_i(v_a\cdot\xi)z_a=0 .
$$
在所用仿射坐标面上，只要各 $v_a\cdot\xi$ 不恒零，一般坐标处即得各 $z_a=0$、未消失坐标上的 $b_i=0$。下述平面至少留一个自由坐标或若干固定正坐标，正系数 $v_a$ 足够。由多项式恒等，相关配对在整面消失。

固定 $S$，令 $\tau|_S=0$，选非零 $\eta$ 支撑于 $S$ 且垂直全部 $v_a$；因 $t>e$ 可行。联立得 $\tau\odot\eta\in H$，写成 $\sum_b c_b(\tau)h_b$，其中 $c_b$ 线性齐次。它并非恒零，一般固定法幅 $w$ 可对全部有限 $S$ 同时使 $\sum c_bw_b$ 不恒零。以 $c_b$ 配法方程，第一项由切方程为零。除 $\epsilon$ 取极限；即使限制右项的系数在除法后无界，由左侧收敛逐级知极限系数仍无次数超过三的项。所有 $U\ne S$ 都缺至少 $e$ 个 $S$ 中的坐标，上一段应用于 $\tau+p_U$，对应 $p_U$ 在所缺坐标上全零，故配对消失。因此
$$
 (c(\tau)\cdot w)\ p_S^t T_0(\tau+p_S)p_S
$$
在自由坐标上的次数至多三。若其中任意 $e$ 个自由坐标同为零，上述零轴论证也使中间二次配对恒零。因此该二次配对的每个非零单项式至少涉及 $n-t-e+1$ 个不同的自由坐标：否则遗漏至少 $e$ 个坐标，在设这 $e$ 个为零的限制上该系数仍在。乘上一次齐式后最低次数至少 $n-t-e+2>3$。整环消去得每张指定平移面上的测量
$$
 p_S^t T_0(x)p_S=0,\qquad x_i=(p_S)_i\quad(i\in S).
$$
未限情形直接消去零右端。受限时横势 $\alpha$ 的低阶 Killing 部分可减掉；对欲订正的 $O(|x|^3)$ 误差，$b=O(|x|^3)$ 保证余下 $\alpha=O(|x|^4)$。因此环境速度本身的普通二阶也可固定。

## 一个节点上的多支撑

在正节点 $x$，命中的 $p_S=x_S$ 即将外部坐标置零。用切条件 $b_i x_i=-\sum_a z_a(v_a)_i(v_a\cdot x)$ 消去 $b_i$，测量系数成为
$$
 p_S^tT_0(x)p_S
   =-\sum_a z_a(x)(v_a\cdot x_S)(v_a\cdot x_{S^c}).
$$
当 $t<n/2$，不同支撑的无向割不同。上述关于可变 $v$ 的二次式，各非对角系数除以非零的 $x_i x_j$ 恰为割的零一向量。任何 $d$ 维线性子空间至多容纳 $2^d$ 个零一向量：取使坐标投影单射的 $d$ 个枢轴坐标。若节点命中超过 $2^{e-1}$ 个支撑，则至少 $e$ 个二次式线性独立。独立的多项式可在 $e$ 个独立选取的实点 $v_a$ 上给满评价；非零子式证明一般正 $v_a$ 也行。对有限各节点同时取一般值，并满足先前任意 $e$ 行及平方独立诸开。于是 $z_a(x)=b_i(x)=0$。若全部 $|\alpha|\le K$ 的 Newton 节点 $x_i=\alpha_i+1$ 均被如此多次命中，则对 $T_0$ 的每个矩阵项用多元 Newton 基的逐层三角性，得 $T_0=0$，矛盾。

## 构造一个同时适合全部节点的码

令 $D=K$，$L_0=\lceil2D/n\rceil$，$Z=L_0(L_0+1)/2$，$\mu_j=(L_0-j)_+/Z$。固定节点 $\alpha$，设 $w_i=\mu_{\alpha_i}$。其和
$$
 W\ge W_0=(nL_0-D)/Z=(1+o(1))\frac{\log n}{2c},
 \qquad \max_i w_i/W=O(1/n).
$$
取单一整数 $t=\lfloor W_0\rfloor$。在全部 $t$ 子集中，若 $1\le |S\setminus U|\le e-1$ 则相邻；此正则图的度
$$
 \Delta=\sum_{j=1}^{e-1}\binom tj\binom{n-t}j
 \le n^{e-1+o(1)}.
$$
给每个顶点独立均匀 $[0,1]$ 优先级，仅留小于其全体邻居的顶点。所得 $\mathcal C$ 无相邻对，每子集保留概率为 $1/(\Delta+1)$。节点的命中权 $U_\alpha=\sum_{S\in\mathcal C}\prod_{i\in S}w_i$ 因而有期望
$$
 \mathbb E U_\alpha
 =\frac{\sum_{|S|=t}\prod_{i\in S}w_i}{\Delta+1}
 \ge \frac{(1-o(1))W_0^t}{(\Delta+1)t!}
 \ge n^{1+\eta}
$$
对某固定 $\eta>0$ 一致成立。中间估计是 $t$ 次按 $w_i/W$ 有放回抽样的碰撞概率 $O(t^2/n)$，末式用 $1/(2c)>e$ 和 Stirling。改变一个优先级最多改动 $\Delta+1$ 个保留状态，每份权值至多 $\mu_{\max}^t$。独立变量的有界差分不等式中，平方常数和至多
$$
 V=\binom nt(\Delta+1)^2\mu_{\max}^{2t}
 \le \exp(-(1+o(1))t\log n),
$$
因为 $\mu_{\max}=O(\log n/n)$、$t=\Theta(\log n)$。于是 $\Pr(U_\alpha<\mathbb E U_\alpha/2)\le\exp(-(\mathbb E U_\alpha)^2/(2V))$。其负对数远大于 $n\log n$，而 $\log\binom{n+K}n=O(n\log n)$，故有一个码对全体节点同时保留至少半期望。$e=1$ 时图无边，可直接取全体 $t$ 子集。

现在固定这个码，独立为每个支撑的每个活跃坐标抽样值 $j+1$，$j$ 独立服从 $\mu_j$。对每个节点，各支撑命中为独立 Bernoulli 量，其均值和为 $U_\alpha\ge n^{1+\eta}/2$。Chernoff 不等式给命中数不超过 $2^{e-1}$ 的概率至多 $\exp(-U_\alpha/8)$（充分大时 $U_\alpha/2>2^{e-1}$）。再对全部节点求和，正概率同时满足多重覆盖。得到一组确定的正整数移位与真图见证，无需节点之间的命中事件相互独立。

## 从受限满射回到实际伙伴

完整、受限这两种秩是各自普通有限 jet 空间的开条件。受限最大秩的低阶固定余核仅为必然的次数至二散度零规范；上述证明确实排除了所有高项。将它们与一般二阶 Vandermonde 伙伴条件相交：参见 0026/vandermonde-mates.md 及 five-thirteen.md 的受限订正接口。其 $\lfloor L/e\rfloor-1$ 个 Gauss 相容二阶速度使 $e$ 维截面余法的移动列全部独立，保持低二阶的订正把它们实现为同一个真实有限纤维内的速度。以实 IFT 取有限伙伴，使用 probe/multi-ck.md 的保阶多配对解析 Cauchy 定理一次实现全部映射，选择最高层补全后向普通首端 $K$ 阶投影。首次度量关系的下界只用完整满射；真实共同伙伴的下界还用到受限满射、二阶移动及解析 Cauchy 定理。此结论没有给最高允许的 $c$ 取到等号的逐维整数式，也没有证明低于刚性阶的所有首端实现都有伙伴。

## 允许缺额随源维变化

同一证明适用于整数 $1\le e=o(n)$。置 $H_n=(e-1)\log(n/e)+\log n$。给定固定 $0<\delta<1$，取 $K=\lfloor(1-\delta)n^2/(2H_n)\rfloor$ 和同一三角抽样。此时 $H_n=o(n)$，$K/n\to\infty$，$W_0\sim H_n/(1-\delta)$，$t=\lfloor W_0\rfloor=o(n)$ 且 $t/e\to\infty$。无碰撞概率由逐次抽样下界 $\prod_{j<t}(1-Cj/n)$ 给出 $\exp(-O(t^2/n))=\exp(-o(t))$，足以替换固定 $e$ 时的 $1-o(1)$。图的最大度在 $e\ge2$ 时满足
$$
 \log(\Delta+1)\le(e-1)\log(n/e)+(e-1)\log(t/e)+O(e+\log e)
 =H_n-\log n+o(H_n).
$$
理由为 $e/t\to0$，二项乘积在 $j\le e-1$ 递增，最后一项用 $\binom vj\le(\mathrm e v/j)^j$；当 $e$ 增长，$\log(t/e)=o(\log(n/e))$，有界时亦得显示余项。$e=1$ 已单独处理。故 $\log\mathbb E U_\alpha\ge\log n+\Omega_\delta(H_n)$，这个期望同时大于 $n\log n$ 和 $2^e$ 的任意固定倍数，因为 $H_n/e\to\infty$。另外 $\mu_{\max}=O(t/n)$，所以 $\log V\le-t\log(n/t)+O(t)+2\log(\Delta+1)=-\omega(t)$。两次并集界仍成立。零轴测试所需 $n-t-e+2>3$、支撑可选非零 $\eta$、以及 $t<n/2$ 均由上述尺度保证。所得普通 $K$ 阶真实共同伙伴数仍为 $\lfloor L/e\rfloor-1$。本段没有外推到 $e/n$ 有正下界的情形。
