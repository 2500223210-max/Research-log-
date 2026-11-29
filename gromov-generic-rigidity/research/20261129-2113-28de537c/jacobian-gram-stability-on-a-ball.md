# 满 k 阶框的局部 Gram 稳定估计

在球 $B_R(x_0)\subset\mathbb R^n$ 上取 $C^k$ 映射 $f,g$，任取固定参考长度 $\ell>0$，组成带权矩阵
$$
 F_I=\ell^{|I|-1}\partial^I f,\quad G_I=\ell^{|I|-1}\partial^I g,\quad
 1\le |I|\le k,\qquad \Delta=G^tG-F^tF .
$$
列数记 $m$。下述 $L^2$ 范数均取球均方根，矩阵取 Frobenius 范数。设 $\sup_B\|F\|_F\le M$，$\inf_B s_{\min}(F)\ge\sigma>0$，$\kappa=M/\sigma$。固定 $\ell$ 有实际作用：若把它强行设为正在缩小的球半径，原来靠最高阶列张满的框可能退化。

**球上估计。** 令 $A(x)$ 为点态 Procrustes 最优正交矩阵。若 $\|\Delta\|_{L^\infty,\mathrm{op}}<\sigma^2/2$，则可直接选唯一连续的 $A=\operatorname{polar}(GF^t)$。以下也适用于任意可测最优选择，只须满足小振幅条件。存在只依 $n,k,q$ 的常数 $c,C$，只要
$$
 \frac{\operatorname{osc}_B F}{M}
   +\frac R\ell+\operatorname{osc}_B A
 \ \le\ c\,\kappa^{-2},
$$
便有一个常运动 $Q,b$ 使
$$
 \left(\fint_B \sum_{1\le |I|\le k}
 \ell^{2(|I|-1)}|\partial^Ig-Q\partial^I f|^2\right)^{1/2}
 +R^{-1}\left(\fint_B|g-Qf-b|^2\right)^{1/2}
 \le C\,\frac{\kappa^2}{\sigma}
       \left(\fint_B|\Delta|_F^2\right)^{1/2}.
$$
$\operatorname{osc}$ 可取本质振幅；$k=1$ 没有低阶向上递推，$R/\ell$ 项可删。若不愿要求移动 Procrustes 标架的振幅，可在上述一致小 Gram 误差下由两个输入框估计它：
$$
 \operatorname{osc}_B A
 \le C_{m,q}\kappa^2(\operatorname{osc}_B F+\operatorname{osc}_B G)/M .
$$
因此两端给定的连续模、框界和参考长度即可选择统一小球。后式来自 $\operatorname{polar}$ 在最小奇异值至少 $c\sigma^2$ 的两可逆矩阵之间的割线界；例如对 $X=UP,Y=VS$，$U^tV-I$ 满足以 $P,S$ 为系数的 Sylvester 方程，右端范数至多 $2\|X-Y\|_F$。

**点态拟合。** 取正交坐标使 $F=[\Sigma,0],G=[Y,Z]$。$\Sigma$ 的最小对角元为 $\sigma$ 或更大。$|Y|-\Sigma$ 解 $|Y|X+X\Sigma=Y^tY-\Sigma^2$，故其 Frobenius 范数至多 $\|\Delta\|_F/\sigma$。用极分解（必要时延拓部分等距），得 $Y$ 与正交矩阵乘 $\Sigma$ 的此误差界。若 $\|\Delta\|_F<\sigma^2/2$，由 $s_{\min}(Y)\ge\sigma/\sqrt2$ 及块 $Y^t Z$ 同界控制 $Z$。否则用 $\|Z\|_F^2\le\sqrt m\|Z^tZ\|_F\le\sqrt m\|\Delta\|_F$。故在所有幅度都成立
$$
 \min_{U\in O(q)}|G-UF|_F\le C_m|\Delta|_F/\sigma .
$$
前述一致小的算子范数情形更给 $s_{\min}(GF^t)=s_{\min}(Y\Sigma)\ge\sigma^2/\sqrt2$，保证唯一最优极因子。$\sigma^{-1}$ 的量纲及幂次不可改善：把两个相近但不等距的框同时乘正标量时，导数残差一次缩放、Gram 残差二次缩放。这里没有主张 $\kappa^2$ 是最佳条件数幂。

**定量冻结。** 冻结 $C_I=F_I(x_0)$。在斜对称矩阵元组 $T_i$ 上定义 $L_C(T)$，其分量为所有 $T_i C_J$（$|J|<k$）和 $T_i C_{jL}-T_j C_{iL}$（$|L|=k-1$）。若其欧氏误差为 $e$，则每个 $|\langle T_i C_J,C_D\rangle|\le C_{n,k}Me$。有一个低阶列时即由斜对称性得到；两列均最高阶时，$2k+1$ 指标的标量在各中心换位下误差至多 $2Me$，交换两块又精确变号。经过只依 $k$ 的有限次换位得此界。两次应用 $s_{\min}(C)\ge\sigma$，得 $|T|\le C_{n,k}M e/\sigma^2$。这是全一阶张量左逆，不局限于纯符号。

缩放源球到单位球，令 $Q=\operatorname{polar}(\fint A)$，$Z=Q^tA-I=S+P$ 分为斜对称和对称部分。小振幅给 $\|Z\|_\infty\le C\operatorname{osc}A$（平均矩阵近任一取值，极分解是最近正交矩阵），$\fint S=0$，$P=-Z^tZ/2$。写 $E=Q^t(G-AF)$。整组 $ZF+E$ 是两套真实导数之差：其低阶导数等于 $(R/\ell)$ 乘上一级列，最高层旋度为零。在 $H^{-1}$ 中求导耗费至多一份 $L^2$ 范数。将 $L_C(\nabla S)$ 用这些精确关系替换，有
$$
 \|L_C(\nabla S)\|_{H^{-1}}
 \le C_{n,k}\big[(\operatorname{osc} F+MR/\ell)\|Z\|_2
 +M\|P\|_2+(1+R/\ell)\|E\|_2\big].
$$
实质是把 $Z(C_I-F_I)$ 的导数整体放到测试函数上，对任何最高阶实际列不求导。用冻框的常数左逆、零均值 Nečas 估计和小振幅吸收，得 $\|Z\|_2\le C M\|E\|_2/\sigma^2$。加回拟合误差给 $\|G-QF\|_2\le C\kappa^2\|E\|_2$。最后取 $b=\fint(g-Qf)$ 并施球上 Poincaré 不等式。全部常数在所列几何条件下独立于球半径。若保留冻框真实最小奇异值 $\lambda=s_{\min}(L_C|_{\rm skew})$，则可将以上保守的 $\kappa^2$ 换为维数常数乘 $1+M/\lambda$。

**均方小而无振幅控制的反例。** $k\ge2$ 时固定单位球取 $f=(x,x_1^k)$，折叠 $g=(x,\operatorname{sgn}(x_1)x_1^k)$。首端满框且两侧有精确正交匹配。用固定光滑过渡函数 $\psi(t)$（$|t|\ge1$ 时等于 $\operatorname{sgn}(t)$）以 $g_\epsilon=(x,\psi(x_1/\epsilon)x_1^k)$ 平滑折叠。厚 $\epsilon$ 的层内所有至 $k$ 阶导数一致有界，层外 Gram 相等；故任意有限 $p$ 的 Gram 缺陷 $L^p$ 范数趋零。若某序列常 $Q_\epsilon$ 在全部导数列的均方误差趋零，正交群紧性给子列极限，满框迫其在两半球分别为恒等和末轴反射，矛盾。$k=1$ 对 $|x_1|$ 以同样方式平滑即得。把球预选得再小亦同。这个序列的一致 Gram 误差并不趋零；它排除只靠积分误差而无其他分支控制的普适估计。它没有判定同一取向且 Gram 在一致范数下很小能否用另一机制取得无振幅假设的结论。
