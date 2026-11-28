# 整数与半整数半径的对数偏差可在更短区间检测

把本组的[短区间平均公式](08-short-radial-means.md)与另一会话的[近平方条带变换](../astra-20261128-1517/near-square-strip.md)和[精确类数展开](../working/circle-method.md)合用，得到下述推论。所用 Kloosterman 界为经典 Weil 界，无需 GRH。这里不判断文献优先权。

写 $D(r)=\#(\mathbb Z^3\cap B_r)-4\pi r^3/3$，$C=\pi/(2L(2,\chi_{-4}))$。固定光滑权 $w$，支集紧含于 $(0,1)$，积分为一。若 $T$ 为整数，$T^{2/3+\eta}\le H\le T$，$\eta>0$ 固定，则
\[
H^{-1}\sum_j w((j-T)/H)\frac{D(j+\tau)}{j+\tau}=
\begin{cases}
-C\log T+O_{w,\eta}(1),&\tau=0,\\
(C/2)\log T+O_{w,\eta}(1),&\tau=1/2.
\end{cases}
\]
先取非负权用球指标的平滑上下界；实值有符号权再用两个非负光滑权之差及线性性，主项乘各自积分。特别地，取非负权，在每个这样的窗口中均有一个整数半径给出负的 $T\log T$ 量级偏差，也有一个半整数半径给出正的 $T\log T$ 量级偏差。

## 精确保留离散频率与中心半径的距离

按 [08](08-short-radial-means.md) 的时间 Poisson 与空间夹逼，平方频率已给出主项和 $O(1)$ 误差。非平方频率写成 $n=s^2+d>0$，$s\asymp S$，$0<|d|\le cS$，$S$ 二进分段。其余远离最近平方的项，时间权提供任意幂衰减。置 $r=T+\tau$，$F=r|d|/S$，$L=1+F$。对该文式 (1) 取零别名后，线性相位 $-Ts$ 在整数 $s$ 上为一。平滑半径移动 $\pm1/T$ 包含在振幅中。抽出 $e(r\sqrt{s^2+d})$ 后，振幅中的空间与时间截断及所需固定阶导数（对 $s/S$）为
\[
O_B(V),\qquad V=(1+S/T)^{-B}(1+H|d|/S)^{-B}.
\]
权中还含因子 $(s^2+d)^{-1}$。引入精确展开
\[
r_3(n)=2\pi\sqrt n\sum_q V_{(q,4)}(q/\sqrt n)\,q^{-3}
\sum_{a\bmod q}^*G(a,q)^3e(-an/q).
\]
奇模数或 $4\mid q$ 有贡献，权 $V_{(q,4)}$ 在零点平坦，在无穷处快降。沿 $s\bmod q$ 再 Poisson 得到归一化的积分
\[
I_b=\int W_{S,d,q}(s)e(r\sqrt{s^2+d}-bs/q)\,\frac{ds}{\sqrt{s^2+d}},
\quad K_q(d,b)=q^{-4}\sum_a^*G(a,q)^3G(-a,b;q)e(-ad/q).
\]
对 $W_{S,d,q}$ 前述导数界可乘 $(1+q/S)^{-B}$；以下记 $V'=V(1+q/S)^{-B}$。奇模数上完全 Gauss 求和给出普通 Kloosterman 和。在 $4\mid q$ 时，奇数 $b$ 的项为零，偶数 $b$ 时还有一个 $\chi_{-4}(a)$，按两加法相位分解，且 $(q,d\pm q/4)\le4(q,d)$。因此按上述近平方条带文稿，
\[
|K_q(d,b)|\ll_\epsilon q^{-3/2+\epsilon}(q,d)^{1/2}.
\]

若 $b=qr$ 恰为整数，此时对 $s/S$ 的一阶导数大小 $\asymp F$，高阶导数为 $O_k(F)$。故 $|I_b|\ll_{K,B}V'L^{-K}$。与所有 $q$ 的系数相乘并求和为 $O_\epsilon(V|d|^\epsilon L^{-K})$，这里将 $(q,d)^{1/2}$ 按公共因子展开。

对 $b\ne qr$，利用 $r$ 的分母至多为二，有 $|b-qr|\ge1/2$。当 $q<c_0S/L$，绝对常数 $c_0$ 取小，全部这些项的一阶导数大小 $\gg S|b/q-r|$，其余导数为 $O_k(F)$。重复积分分部后按间距 $S/q$ 加总，得
\[
\sum_{b\ne qr}|I_b|\ll_K V'(q/S)^K .
\]
此处对 $q$ 的加总为 $O_\epsilon(V|d|^\epsilon S^{-1/2+\epsilon} L^{-K+1/2})$。例如在 $q\asymp Q$ 用 $\sum(q,d)^{1/2}\ll Q\tau(d)$，再作几何求和。

在 $q\ge c_0S/L$，扩大后的有效范围 $S|b/q-r|\le C L$ 含 $O(qL/S)$ 个整数。相位对 $s/S$ 的二阶导数大小 $\asymp F$，故每个积分为 $O(V'L^{-1/2})$，$F\le1$ 时直接取绝对值。有效范围外分部积分，贡献 $\ll_K V'(1+qL/S)L^{-K}$。结合算术系数和 $q$ 的快速截断，得到对固定 $S,d$ 的合并估计
\[
\ll_{\epsilon,B,K}V|d|^\epsilon\left[L^{-K}+ S^{-1/2+\epsilon}L^{1/2}\right]. \tag{1}
\]

## 汇总与指数

第一项在 $S\le T$ 利用 $L^{-K}\ll (S/(T|d|))^K$ 按 $d,S$ 求和为 $O(1)$。在 $S>T$ 先按 $d$ 求和，只需 $O((1+S/T)^{1+\epsilon})$，再利用空间快降。第二项在 $S\ge H$ 按 $d$ 求和，至多
\[
\ll_\epsilon (1+S/T)^{-B}
 S^{-1/2+\epsilon}(S/H)^{1+\epsilon}\big(1+\sqrt{T/H}\big).
\]
在 $S<H$ 同一界也成立，时间权可另行提供任意次 $(S/H)$ 因子。最后按 $S$ 求和为 $O_\epsilon(T^{1+\epsilon}H^{-3/2})$。对固定的 $\eta>0$ 取足够小的 $\epsilon$ 得有界误差。上述对齐频率 $b=qr$ 的精确控制使主项后的误差为 $O(1)$，一级任意小幂的区块界本身不能给出该精度。对单个半径研究仍须控制未被时间平滑排除的 $d$。
