# 两个不同宽度的乘性比值与联合全域覆盖

沿用 [一次条带](ratio-strip-spacing.md) 和 [实与模素数行列式](padic-curve-spacing.md)。邻组 [七条联合规则](../slices-c2891c/verify-3985-6437.py) 已将一次条带与其余区域合并，给出 $X^{3985/6437+\epsilon}$。在此公共起点上，同时切两个独立比值并保留全部同盒近对，得到 Dirichlet GRH 下的候选
$$E_3(X)\ll_\epsilon X^{9517/15373+\epsilon}.$$
此处新增的区域估计和证书均独立于邻组文件。只取等宽也能给出 $X^{9075/14659+\epsilon}$。

## 三个 Fourier 变量的斜率计数

令 $Y=TC$，其中短移位 $t\asymp T,c\asymp C$，真反函数首斜率为 $A=(t_1/t_2)^{1/2}(c_1/c_2)^{2/3}$。对
$$W_t=t/c^{4/3},\qquad W_c=c^{2/3}/t$$
的对数使用分别长 $\omega_t,\omega_c\le1$ 的区间。记 $\omega_m=\min(\omega_t,\omega_c)$，$\omega_M=\max(\omega_t,\omega_c)$，$\Omega=\omega_t\omega_c$。要求 $T\omega_m,C\omega_m\gg1$。这两个对数是 $(\log t,\log c)$ 的固定可逆线性变换。同盒短参数对总数 $O(Y^2\Omega)$：每盒含 $O(Y\Omega)$ 个整数点，由放大各整数为一个单位方格并比较面积可得，盒的每个对数宽度均容纳该方格造成的误差；盒数 $O(1/\Omega)$。对原有符号和的盒求 Cauchy，另一侧点集不变，故最终需将所有盒内部的近对之和乘 $O(1/\Omega)$。

若 $m,l\asymp L$, $|A-m/l|\ll\delta$，满足三项条件的有序六元组总数为
$$ N(\delta,L)\ll R^\epsilon\{YL+\delta\Omega(YL)^2[1+1/(\omega_M L)]\}.       \tag{1}$$
按前稿以 Gaussian 正权包络三个对数近邻，积分的归一因子为 $\delta\Omega$，Gaussian 频宽分别是 $1/\delta,1/\omega_t,1/\omega_c$。三条 Dirichlet 多项式的频率为
$$x_T=y/2+\xi-\zeta,\qquad x_C=2y/3-4\xi/3+2\zeta/3,\qquad x_L=y.$$
自然 dyad 权的 RH 界为 $R^\epsilon N^{1/2}+N(1+|x_N|)^{-B}$。全取第一部得 $YL$。全取极点部时三个独立线性形式都可积，故得 $O(\delta\Omega (YL)^2)$。其余情形的归一积分与平方振幅如下。

| 极点 | 归一积分上界 | 平方振幅 |
|---|---:|---:|
| $T,C$ | $O(\delta\omega_m)$ | $Y^2L$ |
| $T,L$ | $O(\delta\omega_m)$ | $T^2 C L^2$ |
| $C,L$ | $O(\delta\omega_m)$ | $TC^2 L^2$ |
| $T$ | $O(\delta)$ | $T^2 C L$ |
| $C$ | $O(\delta)$ | $TC^2 L$ |
| $L$ | $O(\delta)$ | $Y L^2$ |

对两个极点，被积函数沿一条直线有非衰减长度；两剩余短窗频率在该线上都以非零斜率变化，故长度至多 $O(1/\omega_M)$。具体 $x_T=x_C=0$ 给 $\xi=3y/2,\zeta=2y$；$x_T=x_L=0$ 给 $\xi=\zeta$；$x_C=x_L=0$ 给 $\zeta=2\xi$。只一个 $T$ 或 $C$ 极点时，可在 $y$ 上积分其衰减而丢弃 $y$ 的高斯，余下两变量的高斯宽度乘积为 $1/\Omega$；只有 $L$ 极点同理。表内第一行正是 (1) 的附加项。第二、三行由 $C\omega_M,T\omega_M\ge1$ 吸收，第四、五行可由 $C\omega_m,T\omega_m\ge1$ 及 (1) 的附加项控制，末行用 $Y\Omega\ge1$。这证明 (1)。

## 曲率与短间隙

记 $\mu_t=(T/H)^2,\mu_c=(C/H)^2,\ \mu\asymp\max(\mu_t,\mu_c)$，
$$\widetilde\mu=\mu_t\omega_t+\mu_c\omega_c.$$
同盒给
$$(t_1/(At_2))^2=W_{t,1}/W_{t,2},\qquad (c_1/(Ac_2))^2=W_{c,1}/W_{c,2}.$$
因此组成真反函数的两组归一平方参数的差为 $O(\widetilde\mu)$。第 $k\ge1$ 阶齐次多项式的差为 $O_k(\mu^{k-1}\widetilde\mu)$，对有限固定阶缩放导数皆同；在一致解析的反演方程中逐阶比较即得
$$
f(x)=Ax+B/x+C_1/x^3+O_{C^6}(H\mu^2\widetilde\mu),\quad
 |B|\ll H^2\widetilde\mu,\quad |C_1|\ll H^4\mu\widetilde\mu.
$$
在原先需用二次参考模型的分支 $\mu_0=|B|/H^2\gg\max(\mu^2,J^{-2})$，仍有原先的可逆性，且新相对误差
$$ r_2\ll \mu^2\widetilde\mu/\mu_0+\mu^2\widetilde\mu^2/\mu_0^2. $$
于是 $\mu_0^4r_2\ll\mu^2\widetilde\mu^4$、$\mu_0^2r_2\ll\mu^2\widetilde\mu^2$。小曲率分支仍按原两点法。该分支中实际斜率非线性上界可取 $\mu_*\ll\mu_0+\mu\widetilde\mu$；它同时满足 $\mu_*\ll J^{-2}$ 和 $\mu_*/\omega_M\ll\mu$，后一式用 $\widetilde\mu\ll\mu\omega_M$。因此 (1) 的新增误差可在这一分支同样处理。

具体地，原来乘 $H/L$ 的小间隙估计中，(1) 额外的厚度项至多 $(HY)^2\Omega/(\omega_M Z)$，额外的曲率项归一前至多 $HY^2\Omega\mu_*/\omega_M\ll HY^2\Omega/J$，因既有站立条件 $\mu J\ll1$。在每斜率重数有界的较大间隙中，曲率项的额外部分 $Y^2\Omega\mu_0 L/\omega_M\ll Y^2\Omega\mu J\ll HY^2\Omega/J$，厚度项亦不超过前一界。长间隙仍在每对参数的长度 $JK$ 窗口用实与 $p$ 进行列式计数。最后以 Cauchy 因子 $1/\Omega$ 归一化，同盒左近对界为
$$R^\epsilon\{(\omega_M Z)^{-1}+(HJ)^{-1}\},\qquad J\ll Y\Omega.         \tag{2}$$
小曲率分支采用足够大常数的原截断，或先用 $\mu_0\ll\max(J^{-2},\mu\widetilde\mu)$，结果相同。

## 消去三个自由宽度

设 $\gamma_t=2d-2s$, $\gamma_c=2a-2s$，$\gamma=\max(\gamma_t,\gamma_c)$，$\widetilde\gamma=\log_R\widetilde\mu+O(1/\log R)$。用 $\beta_i=-\log_R\omega_i$，$\lambda=\log_R K$, $l=j+\lambda$。旧的五点/短间隙站立条件保留。新的实六点与模素数六点条件为
$$ 15j+2\gamma+4\widetilde\gamma-7s\le0,\qquad
 10j+3\widetilde\gamma-2s-z\le5\lambda. $$
初始大固定次数曲线的充分极限条件为
$$l\le s,\qquad 9l+2\gamma+2\widetilde\gamma-5s\le0,\qquad
4l+\widetilde\gamma-z\le0 .$$
原五点差商和精确二次参考的条件使用未加宽度收益的旧检验。令 $B=a+d-j$。足以要求
$$ \beta_t+\beta_c\le B,\quad
 \max(\beta_t,\beta_c)\le a,d,e+w-b-4p,w-s-4p. $$
最后两界已经比 (2) 中只需约束较小 $\beta_i$ 的要求更强。对给定 $\widetilde\gamma$，取 $\beta_i=(\gamma_i-\widetilde\gamma)_+$。使宽度可行的 $\widetilde\gamma$ 最小值是下列所有数的最大值：
$$
 \gamma_i-b_0\quad(i=t,c;\ b_0=a,d,e+w-b-4p,w-s-4p,B),\qquad
 (\gamma_t+\gamma_c-B)/2 .
$$
$B$ 与各上限非负，靠前稿站立条件和正位移分支保证。取每个下界分别代入上面要控制的左式即可；它们随 $\widetilde\gamma$ 非减。$l$ 同时检验 $j$ 及 $j+(10j+3\widetilde\gamma-2s-z)/5$，$\gamma$ 分别取两端。等宽子版本用 $\widetilde\gamma=\gamma-\beta$，上限再加 $B/2$。

[精确有理证书](verify-anisotropic-joint.py) 读取邻组七条规则原文件和本组已有的凸片几何实现，核查所有边和中间竖线（等宽 127 条，不等宽 125 条）。全部新增条件按 $a,d,e,s$ 顺序的斜率范围分别为 $[1,44]$、$[3,518/5]$、$[2,383/5]$、$[46,8748/5]$；外层对 $\rho$ 的斜率为 $[-17496/5,-92]$。因此闭规则上调任意 $\eta>0$ 后可取得固定严格裕量，允许对宽度毛边及所需固定辅助次数作原稿所述选择。两阈值各减 $10^{-10}$ 均留有正面积缺口。

等宽联合给 $\rho=3491/14659$。不等宽给 $\rho=3661/15373$，临界参数以 $15373$ 为共同分母，依次为
$$
 (u,v,s,d,e,a,j,z,\widetilde\gamma,\beta_t,\beta_c,\lambda)
 = (10430,1554,3108,1458,2916,1522,2660,8556,-3396,96,224,328)/15373 .
$$
此处邻组规则 $I$ 与首修正的对偶指标移位同时取等。新盒的总宽度预算 $a+d-j=\beta_t+\beta_c$，真实曲率由两项共同达到。代回得 $(1+\rho)/2=9517/15373$。

An independent limiting check gives a benchmark for this fixed outer collection. Replacing the last spacing expression by the ideal density \(1/Z+1/(HTC)\) with cost-free perfect counting moves the joint threshold to \(\rho=5/21\), or \(X^{13/21+\epsilon}\), touching \((u,v)=(2/3,2/21)\). This calculation describes the assumed rules only. It does not bound other analytic methods.
