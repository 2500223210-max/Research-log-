# 保留差分符号后在第二个变量上消去约数权

一次新的全局估计。使用 Dirichlet GRH 以及已证明的经典指数对。推导给出 $E_3(x)\ll_\epsilon x^{283/456+\epsilon}$，只取初等的 $(1/6,2/3)$ 时为 $x^{41/66+\epsilon}$。本稿有明确的指数证书；属于工作稿，尚未经过外部同行评议。

## 第一次平移和对偶求和

采用 [先前的逐点展开及两个 GRH 估计](../pointwise-bound.md)，$R=\sqrt n$，$q\asymp Q$、$a\asymp A$ 均光滑。区块（归一化后）的形式为
$$T=(A\sqrt Q)^{-1}\sum_{a,q} C_a(q)w(a/A,q/Q)e(-na/q),$$
其中 $C_a(q)$ 有界，周期为 $8a$。在所有 $a,q$ 上作一次 Cauchy–Schwarz，以保留不同 $a$ 的求和符号。具体地，先用 $q\mapsto q+8ia$、$1\le i\le H$ 平均，然后 Cauchy 把整个 $C_a(q)$ 系数除去。展开平移平均的绝对平方。对角为 $O(Q/H)$。令 $p$ 为两个平移编号之差，$p\asymp P\le H$，则非对角由各段
$$\frac1{AH}\left|\sum_{p\asymp P}\sum_{a,q} w_1(a,q,p) e\left(\frac{8n p a^2}{q(q+8pa)}\right)\right| \tag{1}$$
控制。$1-p/H$ 来自移位重数。平移幅度须 $HA\le cQ$，$c$ 可任意小；下文取 $c=R^{-\delta}$，$\delta$ 任意小。$w_1$ 及其在各自区块尺度上的固定阶导数一致有界。靠近 $p=H$ 的三角权可用分部求和处理；也可从一开始用支于 $[1,H]$ 的光滑平均，得到光滑相关权。

沿 $q$ 作 Poisson。设 $X_p\asymp X_P=nA^2 P/Q^2$ 为差相位尺度，驻点整数 $k$ 的尺度 $K=X_P/Q$。若 $K$ 充分小，所有项迅速衰减；若仅有常数多个整数，则仍可取 $K\asymp1$。远离加宽驻点范围的项用任意阶分部积分。以下用于证明的区域始终 $X_P\ge R^{c_0}$，故误差任意幂小。令 $d=a|k|\asymp D=AK$，取有驻点的符号。将 $q=a(y-4p)$，相位在无关符号及整数 $4pd$ 之外写为
$$ \frac{8np}{y^2-16p^2}+dy. $$
所以驻点的作用量 $\Phi(p,d)$ 仅依赖 $p,d$。积分大小为 $O(Q/\sqrt{X_P})$。当 $PA/Q\ll R^{-\delta}$ 时作用量为
$$ \Phi(p,d)= 3(2n p d^2)^{1/3}\left[1+O\left((PA/Q)^2\right)\right]. \tag{2}$$
此误差在 $p/P,d/D$ 上保持所有所需的有限阶导数界。事实上取 $y=(16np/d)^{1/3} t$ 后，归一化相位是 $t$ 与 $1/(t^2-\xi)$ 的固定线性组合，其中 $\xi=16p^2(d/(16np))^{2/3}\ll(PA/Q)^2$。$\xi=0$ 时驻点为 1，二阶导数非零，隐函数定理给出上述一致展开。无需假定 (2) 的绝对误差小。

驻相展开的主项、任意有限个修正项都带有同一个相位，除去该相位及尺度后的振幅是 $a/A,d/D,p/P$ 的一致光滑函数。将这种权在三个变量上 Fourier 或 Mellin 分离，代价由固定阶导数控制，各积分的较大参数按任意幂衰减。合并乘积 $d=a|k|$ 后，得到仅依赖 $d$ 的系数 $|b_d|\le\tau(d)$（可带模为 1 的 Mellin 因子）。其余权只须有一致的部分和控制。驻相余项可按任意幂 $X_P^{-1}$ 截断。由 $QK=X_P$，(1) 因而至多是
$$ O_\epsilon\left(R^\epsilon\frac P H\sqrt{X_P}\, M(D,P)\right),\quad
M(D,P)=\frac1{DP}\left|\sum_{d\asymp D,p\asymp P} b_d w_2(d/D,p/P)e(\Phi(p,d))\right|. \tag{3} $$

## 第二次差分改用长变量估计

用长度 $U\le cP$ 的普通整数平移在 $p$ 上平均，对所有 $p,d$ 作 Cauchy。$\sum_{d\asymp D}|b_d|^2\ll_\epsilon D^{1+\epsilon}$，因此和内的约数权被除去。对差 $1\le b\le U$，相位 $\Phi(p+b,d)-\Phi(p,d)$ 作为 $d$ 的函数，是 $d^{2/3}$ 的小光滑扰动，尺度 $X_P b/P$。由 (2) 对 $p$ 的导数和中值积分可见，在差分后相对微分误差仍为 $O((PA/Q)^2)$，任取所需有限阶。指数对 $(k,l)$ 沿 $d$ 使用，得到
$$M^2\ll_\epsilon R^\epsilon\left[ U^{-1}+\left(\frac{X_P U}{PD}\right)^k D^{l-1}\right]. \tag{4}$$
在此 $X_P/(PD)=Q/(AP)\gg1$，故指数对的一阶导数补项被对角吸收。若区块长度有界直接用平凡界。(4) 区别于在 $p$ 上用一维指数对；$b_d$ 已在 Cauchy 中除去，因而能够在 $d$ 上使用指数对。

## 全局指数证书

写 $u=\log_R Q, v=\log_R A$，$0\le v\le u\le1+O(\delta)$。要将 $|T|$ 压至 $R^t$，选择 $H\asymp R^{u-2t}$，使第一次对角项为 $R^{2t}$。任意小的端点损失通过 $\epsilon$ 吸收。令 $m=\log_R P\le h=u-2t$，$z=2+2v-2u$，则 $\log_R X_P=z+m$，$\log_R D=2+3v-3u+m$。由 (4)，相对于 $M\ll R^\epsilon$ 的节省指数是
$$\max\left(0,\min\left(\frac m2,\frac{(1-l)(2+3v-3u+m)-k(u-v-m)}{2(1+k)}\right)\right).$$
来源是优化 $U$ 并截在 $1\le U\le cP$。该函数关于 $m$ 的斜率在 $[0,1/2]$，而 (3) 的其余指数为 $m-h+(z+m)/2$，斜率为 $3/2$。故最大非对角界在 $P\asymp H$ 取得。代入 $m=h$ 直接化简得到充分条件
$$t\ge L_{k,l}:=\frac{(1-k-2l)u+(k+3l-1)v+2k+2l}{2(2k+l+2)},\quad t\ge(1+v-u)/2,\quad t\ge v/2. \tag{5}$$
后两个条件分别处理第二次和第一次平移长度上限。若 $u\le2t$ 可直接用 $\sqrt Q$。

另有之前已经证明的两个界（在此引入 GRH），指数分别为 $I=u/2-v$ 和 $\max(0,J_0)$，其中 $J_0=1-u+v/2$。取 Bourgain 已证指数对 $(k,l)=(13/84,55/84)$（任意小损失）。$I,J_0,L_{k,l}$ 以正权 $149/912,1/57,249/304$ 作加权平均，得到常数 $55/228$，$u,v$ 均消去。因此取 $t=55/228$。

为核对截断，不妨只讨论 $I,J_0>t$ 的区域。此时 $v<u/2-t<2t-O(1)$，故 $HA/Q$ 有幂次余量，且 $z>2t+v$，特别 $X_P$ 统一是 $R$ 的正幂。若 $u\ge2-6t$，有 $(1+v-u)/2\le(1-u/2-t)/2\le t$，(5) 均成立。若 $2t<u<2-6t$，则固定 $a$，在周期 $8a$ 的等差数列上直接应用 $A^3(1/2,1/2)=(1/30,13/15)$。相位在进程上的自然长度为 $Q/A$，频率尺度 $nA/Q$，得到指数
$$1/15+(3/10)u+(1/5)v\le 1/15+(2/5)(2-6t)-t/5<t.$$
该区域的一阶导数参数 $nA^2/Q^2\gg1$。这处理了 (5) 中的另一项。所有 dyadic 及任意小幂损失都可吸收。指数对资料及有限阶扰动的定义见 [Tao、Trudgian、Yang 的数据库](https://teorth.github.io/expdb/blueprint/exponent-pairs-chapter.html)。

最后 $E_3(x)\ll_\epsilon R^{1+55/228+\epsilon}=x^{283/456+\epsilon}$。若将二次差分后的指数对换为初等的 $(1/6,2/3)$，$I,J_0,L_{k,l}$ 的正权为 $1/6,1/66,9/11$，得到 $t=8/33$ 及 $x^{41/66+\epsilon}$。其余截断检验相同。
