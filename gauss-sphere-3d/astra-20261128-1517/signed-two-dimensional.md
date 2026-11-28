# 再保留一个变量的振荡：二维 Poisson 改进

在 [保留符号的差分](signed-shift.md) 的式 (3) 中，归一化双和记为 $M(D,P)$。对 $p$ 作一次长度 $U$ 的平移平均并 Cauchy，约数权全部消去。对所得的一阶差和，保留 $p,d$ 两个变量的求和，再作一次长度 $V$ 的平移并使用二维 Poisson。本文据此给出的全局逐点上界是
$$E_3(x)\ll_\epsilon x^{129/208+\epsilon}\qquad\text{(Dirichlet GRH)}.$$
这是本项目内待外部复核的上界；猜想的指数为 $1/2$。

## 二维估计

第二次平移可沿 $p$ 或 $d$ 轴，称相应的长度为 $L\in\{P,D\}$。对 $1\le b\le U,1\le c\le V$，二阶差的相位尺度 $Z\asymp X_P b c/(P L)$。归一化相位是 $p^{-5/3}d^{2/3}$（沿 $p$）或 $p^{-2/3}d^{-1/3}$（沿 $d$）的非零常数倍的小有限阶光滑扰动。这个结论由前稿的 (2) 作两次中值积分得到；两次平移都截在 $R^{-\delta}$ 倍各自的长度，$\delta$ 任意小。幂函数 $p^\alpha d^\beta$ 的 Hessian 行列式是 $\alpha\beta(1-\alpha-\beta)p^{2\alpha-2}d^{2\beta-2}$，两种情形都在固定紧区间与零分离。有限细分和隐函数定理可使梯度映射在每块单射；二维驻相一致给出积分 $O(Z^{-1})$。梯度之外用任意阶分部积分，再对坐标双重 Poisson，归一化双和至多
$$ \ll R^\epsilon\frac{(1+Z/P)(1+Z/D)}{Z}
=R^\epsilon\left[\frac{Z}{PD}+\frac1P+\frac1D+\frac1Z\right].$$
具体地，有效对偶坐标分别至多 $O(1+Z/P)$ 及 $O(1+Z/D)$ 个。远尾对相位梯度积分分部足以消掉所有格点，有限扩大对偶范围或允许 $R^{\epsilon}$ 损失均可。每个 $Z$ 须为正幂的区域由下列条件保证；若所需节省为零，直接平凡估计。两次 Cauchy 回代，足够要求 $U^{-1/2},V^{-1/4}$ 及上述四项的四次方根均不超过所需尺度。

## 区域覆盖

仍用 $u,v,t,h=u-2t$。对最大的移位区块 $P\asymp H$ 定义
$$d=2+3v-3u+h,\quad x=2+2v-2u+h,\quad \gamma=x/2-2t,\quad \lambda\in\{h,d\}.$$
此处小写 $d,x$ 分别代表 $D,X_P$ 关于 $R$ 的指数。第一份有符号估计的 (3) 说明要从 $M$ 节省 $R^\gamma$。若 $\gamma>0$，取 $U\asymp R^{2\gamma}, V\asymp R^{4\gamma}$，在端点损失任意小幂，则以下条件充分：
$$
\begin{gathered}
0\le h,\quad v\le 2t,\quad 2\gamma\le h,\quad 4\gamma\le\min(\lambda,h,d),\\
10\gamma\le 2h+d+\lambda-x,\qquad 4\gamma\le x-h-\lambda.
\end{gathered}
$$
最后两个条件分别用最大可能 $Z$ 控制 $Z/(PD)$、用最小可能 $Z$ 控制 $1/Z$。$\gamma\le0$ 时对 $M$ 本来就可用平凡界。在较小 $p\asymp P$ 区块，用 $m=\log_R P$ 取代 $h$ 来计算 $d,x,\lambda$，所需节省是 $m-h+x/2-2t$。它随 $m$ 以斜率 $3/2$ 增加，故所有上式在 $m=h$ 最严格；若某个 $K$ 小至没有有效驻点，用原一维 Poisson 的迅速衰减。排除先前的 $J_0\le t$ 区域后有 $X_P\ge R^{2t+o(1)}$。

取 $t=25/104$。用 [有理数区域覆盖证书](signed_cover_certificate.py) 可精确检验全部 $(u,v)$：从 $0\le v\le u\le1$ 的三角形出发，逐一除去由平凡界、两个 GRH 界、进程上 $A^2$ 或 $A^3$ 界、前稿的有符号界以及本文二维界所覆盖的有理多边形。只用有理运算，无数值容差。排除一维有符号界后剩余区域面积约 $0.00016547$；再用本文沿 $d$ 的差分，剩余面积严格为零。每一个可行区域都是闭多边形，连续性也包括边与顶点。$Q\le R^{1+O(\delta)}$ 带来的小延拓由 $\epsilon$ 吸收。故全局指数为 $(1+25/104)/2=129/208$。

这一证明保留中间变量上的振荡，但在两次 Cauchy 时仍有对角项。上述证书并未把这些对角项都压至 $R^\epsilon$。
