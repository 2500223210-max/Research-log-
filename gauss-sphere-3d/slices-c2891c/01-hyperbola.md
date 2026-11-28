# 二平方切片中的两项周期误差

以下推导不使用 GRH。取半整数 $X=N+1/2$，$R=\sqrt X$，$J=\lfloor R\rfloor$，$T_z=X-z^2$。在每个整数平方半径间移动端点，只改变体积 $O(R)$。设 $D$ 是 $4$ 的倍数且 $D\asymp R$。记 $\chi=\chi_{-4}$，
\[
\psi(t)=\{t\}-\tfrac12,qquad
H(t)=\sum_{1\le d\le t}\chi(d)-\tfrac12\quad(t\ge0).
\]
将 $H$ 按周期 $4$ 延拓。其在 $[1,3)\bmod 4$ 取 $1/2$，其余取 $-1/2$。两函数的连续周期平均均为零。

## 有限恒等式与主项

二平方表示数为 $r_2(n)=4\sum_{d|n}\chi(d)$（$n>0$）。固定 $z$，在配对 $db\le T_z$ 中按 $d\le D$、$d>D$ 分割。若 $d>D$，先固定 $b$；内和等于 $1/2+H(T_z/b)$，因为 $\sum_{d\le D}\chi(d)=0$。若 $d\le D$，用 $\lfloor t\rfloor=t-1/2-\psi(t)$。连同原点所在的轴，得到
\[
S(X)=\sum_{|z|\le J}
\left[1+4 T_z L_D+2\lfloor T_z/D\rfloor\right]+4(V-U),
\]
其中
\[
L_D=\sum_{d\le D}\chi(d)/d,qquad
U=\sum_{d\le D}\chi(d)\sum_{|z|\le J}\psi(T_z/d),qquad
V=\sum_{b\le X/D}\sum_{z^2\le X-bD}H(T_z/b).
\]
该式包括 $T_z<D$ 的切片；未截断内和或补加边界近似。

有 $L_D+1/(2D)=\pi/4+O(D^{-2})$。例如，
\[
\pi/4-L_D=\int_0^1 \frac{t^D}{1+t^2}\,dt
=\frac1{2(D+1)}+O\left(\int_0^1(1-t)t^Ddt\right).
\]
又 $\sum_{|z|\le J}(X-z^2)=4R^3/3+O(R)$，可直接代入 $J(J+1)(2J+1)/3$ 验证。因此
\[
S(X)-4\pi R^3/3=4(V-U)+O(R+R^3/D^2).
\]
在 $D\asymp R$，目标等价于 $V-U\ll_\varepsilon R^{1+\varepsilon}$（绝对值）。周期均值为零不推出对一列二次剩余取值时平均仍为零。

## 对切片方向加权

取 $w(t)=(1-t^2)_+$，定义 $S_w=\sum_{|v|\le R}w(v_3/R)$。坐标置换给出
\[
S_w-\tfrac23S=\tfrac13\sum_{|v|\le R}(1-|v|^2/R^2).
\]
积分也满足此式。右方径向帐篷函数的格点与积分之差为 $O(\log(2R))$。证明如下。取支于单位球的中心对称光滑核，质量为 1，在尺度 $h=1/(8R)$ 上卷积。因为 $X$ 是半整数，没有格点的距离在 $R\pm h$ 之间。每个内点处卷积只给二次多项式增加一个 $O(h^2/R^2)$ 常数，求和得 $O(Rh^2)$；积分保持。若 $f(y)=(1-|y|^2/R^2)_+$，则
\[
\widehat f(k)=\frac2{|k|}\int_0^R r(1-r^2/R^2)\sin(2\pi|k|r)\,dr\ll |k|^{-3}\quad(k\ne0).
\]
分部积分两次，端点和二阶导数的积分均一致有界。由格点壳计数和卷积核的快速衰减，非零频率之绝对值和为 $O(\log(2R))$。故去除 $S_w$ 的体积后，得到原误差的 $2/3$，允许 $O(\log(2R))$。这使切片权在 $z=\pm R$ 连续消失。

将前节的每个切片乘 $w(z/R)$ 即得 $U_w,V_w$。平滑主项与相应体积之差仍为 $O(R)$。这里 $\sum_z w(z/R)(X-z^2)$ 的求积误差为 $O(R)$，例如对支于 $[-R,R]$ 的分段多项式用二阶 Euler 求和，二阶导数的 $L^1$ 范数为 $O(R)$。

## 无条件消去短除数的不完整周期误差

对 $d\ge1$ 令 $u_d(z)=\psi((X-z^2)/d)$，$\bar u_d=d^{-1}\sum_{z\bmod d}u_d(z)$。对 $1\le B\le D$ 且 $B\le R$，
\[
\left|\sum_{d\le B}\chi(d)\left(\sum_z w(z/R)u_d(z)-R\widehat w(0)\bar u_d\right)\right|
\ll_\varepsilon R^{-1} B^{5/2+\varepsilon}.
\]
特别地，当 $B\le R^{4/5}$ 时该差值已处于目标尺度。仍须估计其完整周期均值、大除数，以及 $V_w$。

证明。离散函数 $t\mapsto\psi((N+1/2-t)/d)$ 在 $\mathbb Z/d$ 上的均值为零。其离散 Fourier 系数在 $0<|j|\le d/2$ 上为 $O(1/|j|)$，由一次离散差分得出。对 $z$ 作第二次离散 Fourier 变换后，使用完整 Gauss 和的初等界
\[
\left|\sum_{z\bmod d} e((jz^2+h z)/d)\right|\le(2d(j,d))^{1/2}.
\]
由 $\sum_{j\le d}(j,d)^{1/2}/j\ll_\varepsilon d^\varepsilon$，所有归一化系数均 $\ll_\varepsilon d^{-1/2+\varepsilon}$。对 $z\bmod d$ 用 Poisson 求和，由 $|\widehat w(s)|\ll(1+|s|)^{-2}$，除去 $h=0$，其余项为 $\ll_\varepsilon R d^{-1/2+\varepsilon}(d/R)^2$。求和即得。

文献背景见 [Bellotti–Kerr](https://arxiv.org/html/2610.29636v1)。这里未取得新的全局指数。
