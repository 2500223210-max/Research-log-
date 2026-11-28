# 二维 Poisson 后保留对偶方向的振荡

在 Dirichlet GRH 及前两份稿件的逐点有理频率展开、双变量移位估计下，本节得到
\[
 E_3(x)\ll_\epsilon x^{9991/16120+\epsilon}.
\]
指数约为 0.619789，尚未达到 1/2。本节不使用折叠驻相与双边短差间隔定理。原有输入、独立核查记录分别见 [一次移位](signed-shift.md)、[二维移位](signed-two-dimensional.md)、[研究笔记](snapshots/final-class-numbers.md)。下文给出在其基础上所需的新估计。

## 光滑作用量与两次差分

写 $R=\sqrt n$，约化区块 $q\asymp Q,a\asymp A$。在 $q$ 上按周期 $8a$ 平移 $H$ 次并 Cauchy，以 $P\le H$ 表示平移差的二分长度。前两稿给出
\[
 |T|^2\ll_\epsilon R^\epsilon\left\{Q/H+
 \sum_{P\le H}^{\mathrm{dyad}}(P/H)\sqrt{X_P}\,M(P,D)\right\},\qquad
 X_P=nA^2P/Q^2,\quad D=A X_P/Q .
\]
在有驻点的块上 $D\gg1$，$M$ 是归一化双和
\[
 (PD)^{-1}\left|\sum_{j\asymp P,d\asymp D} b_d w(j/P,d/D)e(\Phi(j,d))\right|,\qquad
 |b_d|\le\tau(d).
\]
作用量首项为 $3(2njd^2)^{1/3}$，按 $s=j/P,y=d/D$ 缩放后，将作用量除以 $X_P$，余项的任意固定阶光滑范数为 $O((PA/Q)^2)$。支集处于正象限的一个固定紧集。

对 $j$ 轴用长度 $U$ 的整数平移平均再 Cauchy，利用 $\sum_{d\asymp D}|b_d|^2\ll D^{1+\epsilon}$ 去掉系数；然后对一阶差沿 $j$ 或 $d$ 轴再作长度 $V$ 的平移平均并 Cauchy。以 $L=P$ 或 $D$ 表示第二个坐标的长度，$E_{b,c}$ 表示两次差分后的、带光滑权的归一化双和。普通范德科普特不等式给出
\[
 M\ll R^\epsilon\{U^{-1/2}+V^{-1/4}+\max_{1\le b\le U,1\le c\le V}|E_{b,c}|^{1/4}\}.
\]
取 $U/P,V/L,PA/Q\ll R^{-\delta}$；截断参数可损失任意小幂。写 $Z=X_Pbc/(PL)$。二次中值积分给出二差相位 $Z F(s,y)$，其中
\[
 F(s,y)=C s^\alpha y^\beta+O_{C^J}((PA/Q)^2+U/P+V/L).
\]
$L=P$ 对应 $(-5/3,2/3)$，$L=D$ 对应 $(-2/3,-1/3)$，$C$ 为非零固定常数或处于固定非零紧区间的常数。$J$ 可按所需的指数对与驻相余项阶数预先取足够大。两种相位的偏导分别离零，且 Hessian 行列式的主要项是 $C^2\alpha\beta(1-\alpha-\beta)s^{2\alpha-2}y^{2\beta-2}$，一致非零。

## 对偶和的指数对

沿两轴应用 Poisson。归一化后，每个对偶整数对产生积分
\[
 I(k,l)=\iint W(s,y)e(ZF(s,y)-Pks-Dly)\,ds\,dy .
\]
设 $K=Z/P, B=Z/D$。由于 $F_s,F_y$ 的绝对值在固定正紧区间，主范围须同时有 $|k|\asymp K, |l|\asymp B$。从而若 $K$ 或 $B$ 小到这个加宽范围不含非零整数，整个和可忽略。特别 $k=0$ 或 $l=0$ 对应积分的一个偏导绝对值 $\gg Z$，即使另一个方向有驻点，也可反复在前一方向分部积分。远尾 $|Pk|+|Dl|\gg Z$ 可再对最大梯度方向分部，多取任意固定阶即得总尾 $O(R^{-C_0})$，这里使用 $Z\ge R^{1/100+o(1)}$ 且所有变量至多为 $R$ 的固定幂。若 $K,B$ 均不小，则有效频率数分别 $\ll K$ 与 $\ll B$。

对紧支集作有限细分；在梯度映射的局部坐标上作统一驻相，必要时延拓支集与光滑截断。取 $k/K,l/B$ 为对偶坐标，驻相作用量 $Z F^*(k/K,l/B)$ 为 Legendre 变换（符号不影响估计）。一项主振幅是 $Z^{-1}$ 乘缩放后有界光滑权，后续有限个修正项额外有 $Z$ 的负整数幂，其余和可忽略。在各个有定号的紧块上，隐函数定理给出 $F^*$ 在全部所需导数中是对应幂函数变换的小扰动。若 $F=C s^\alpha y^\beta$，解梯度方程并代入即得
\[
 F^*(\xi,\eta)=C'|\xi|^{\alpha/(\alpha+\beta-1)}
                       |\eta|^{\beta/(\alpha+\beta-1)}.
\]
在此 $\alpha+\beta=-1$，故沿两个对偶坐标的幂指数分别是 $(5/6,-1/3)$ 或 $(1/3,1/6)$。四个幂次均非零且小于 1；固定另外一个坐标，可按标准有限阶幂型相位指数对估计。固定 $l$ 沿 $k$ 应用指数对 $(\kappa,\lambda)$，一阶导数尺度为 $Z/K=P\gg1$（有界长度处取平凡界）。对偶振幅由分部求和去除，得到 $\ll R^\epsilon P^\kappa K^\lambda$。将另外 $O(B)$ 项绝对相加，包括 $Z^{-1}$ 的驻相因子便有
\[
 |E_{b,c}|\ll R^\epsilon Z^{\lambda}P^{\kappa-\lambda}/D .
\]
亦可交换 $P,D$。指数对的一阶导数补项 $P^{-1}$ 由主项吸收，交换后亦同。这条界随 $Z$ 增大而增大。

## 指数与覆盖

写 $u=\log_R Q,v=\log_R A,h=u-2t,m=\log_R P\le h$，并令
\[
 d=2+3v-3u+m,\quad x_0=2+2v-2u+m,\quad
 g=m-h+x_0/2-2t.
\]
若 $g\le0$，在 $M$ 上平凡估计已够。否则希望节省 $R^g$，取 $U,V$ 的指数分别为 $2g,4g$。写 $l_0\in\{m,d\}$ 为第二次差分的轴指数，也写 $(s_0,o_0)=(m,d)$ 或 $(d,m)$ 为对偶求和轴和另外一轴的指数。令
\[
 z_{\min}=x_0-m-l_0,\qquad z_{\max}=x_0-m+6g-l_0 .
\]
本方法的充分条件为
\[
 h\ge0,\quad v\le 2t,\quad 2g\le m,\quad 4g\le l_0,\quad
 z_{\min}\ge 1/100,\quad
 \lambda z_{\max}+(\kappa-\lambda)s_0-o_0+4g\le0 .
\]
前两式确定外层平移范围，第三、四式确定内层平移范围，末式要求二差估计至多 $R^{-4g+\epsilon}$。在满足这些闭条件的边界，把 $H,U,V$ 按需各减任意小幂，然后把有限次损失吸收进最终 $R^\epsilon$。若 $g=O(\delta)$ 可直接使用平凡界。对更小的 $m$，$g$ 的斜率为 $3/2$，$x_0,d,s_0,o_0,l_0$ 的斜率皆为 1，$z_{\min}$ 的斜率为 $-1$；末式左端的斜率是 $7\lambda+\kappa+5>0$。因此 $m=h$ 对所有这些要求同时最严格。

[精确覆盖脚本](dual_exponent_certificate.py) 以普通二维稿的有理多边形证书为基础，依次除去以上充分条件的闭交集。令 $t=1931/8060$ 时剩余区域为空，故 $(1+t)/2=9991/16120$。覆盖所用原三角形与闭边界说明见二维稿。用于对照，另一个[联合证书](automorphic_jointb.py) 先加入折叠与双边短差的条件，再加入本稿估计；同一端点也完全覆盖，联合计算的二分搜索没有降低这一端点。本稿所需的指数对资料见 [Tao、Trudgian、Yang](https://teorth.github.io/expdb/blueprint/exponent-pairs-chapter.html)。具体可复核的保守结论是该有理端点成立；工作稿尚待外部独立审核。
