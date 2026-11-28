# 四平方计数给出的两条卷积方程

令 $f(z)=\sum_{k\in\mathbb Z}z^{k^2}$，$g(z)=f(z^4)$，$|z|<1$。记 $r_j(n)$ 为有序带符号的 $j$ 平方表示数，且 $r_j(0)=1$。本节给出两个卷积核的联合下界，可用于三平方误差的反演。

## 可用初等除数和精确计算的两个输出

取 $U=f^3$，则 $fU=\sum r_4(n)z^n$，$gU=\sum b(n)z^n$。对 $n>0$，
$$
r_4(n)=8\sum_{d\mid n,\ 4\nmid d}d,\qquad
b(n)=
\begin{cases}
(1-j/4)r_4(n),&n\equiv j\pmod4,\quad j=1,2,3,\\
r_4(n/4),&4\mid n .
\end{cases}
$$
这里 $b(0)=1$。第二个输出计数第四个坐标为偶数的表示。若 $n\equiv j\ne0\pmod4$，恰有 $j$ 个坐标为奇，由对称性得到比例。当 $4\mid n$ 且第四个坐标为偶时，所有坐标都为偶。

## 两个卷积核的联合下界

对 $z=e^{-t+i\alpha}$，$0<t\le1$、$\alpha\in\mathbb R$，有绝对常数 $c>0$ 使
$$
\max(|f(z)|,|g(z)|)\ge c t^{-1/4}.
\tag{1}
$$
写 $z=e^{\pi i\tau}$，$y=\operatorname{Im}\tau=t/\pi$，以 $\theta_j(\tau)$ 表示标准的零点 theta 常数。奇偶拆分给出 $f=\theta_3$、$2g-f=\theta_4$。由 Jacobi 恒等式 $\theta_2^4=\theta_3^4-\theta_4^4$，三个绝对值的最大值至多为 $2^{1/4}\max(|\theta_3|,|\theta_4|)$。模变换仅置换 $y^{1/4}|\theta_j|$ ($j=2,3,4$)。把 $\tau$ 变换到标准基本域 $w$，则 $v=\operatorname{Im} w\ge\sqrt3/2$。在那里
$$
|\theta_3(w)|\ge 1-2\sum_{m\ge1}e^{-\pi v m^2}
\ge 1-\frac{2e^{-\pi\sqrt3/2}}{1-e^{-\pi\sqrt3/2}}>0.
$$
因此 $y^{1/4}\max_j |\theta_j(\tau)|$ 有正的绝对下界。这证明 (1)。

只用 $f$ 则 $f(-e^{-t})=\sqrt{\pi/t}\sum_{m\in\mathbb Z}e^{-\pi^2(m+1/2)^2/t}$，逆乘子在 $t\to0$ 指数增长。第二条方程消除了这个病态方向。

## 加权平方和估计与点态问题

任取复系数多项式 $V(z)=\sum v_n z^n$，记 $a_n=[z^n]fV$，$b_n'=[z^n]gV$。圆周 Parseval 和 (1) 给出
$$
\sum_{n\ge0}|v_n|^2e^{-2tn}
\ll t^{1/2}\sum_{n\ge0}(|a_n|^2+|b_n'|^2)e^{-2tn}.
\tag{2}
$$
在相关幂级数收敛时同样成立。对 $V=f^3/(1-z)-\frac{4\pi}{3}\sum_{n\ge0} n^{3/2}z^n$，左侧就是所求误差 $E(n)$ 的指数加权二阶矩。右侧的输出由显式除数和的部分和与已知光滑幂函数的平方移位和给出。要求控制某一个 $n$ 的系数，还需要以下精确式中的带相位消去：
$$
v_n e^{-tn}=\frac1{2\pi}\int_{-\pi}^{\pi}e^{-in\alpha}
\frac{\overline f(z)(fV)(z)+\overline g(z)(gV)(z)}{|f(z)|^2+|g(z)|^2}\,d\alpha .
$$
(2) 自身只能给平方平均信息。用绝对值估计以上积分会丢失随 $n$ 变化的相位。

参考：[Jacobi 四平方公式](https://dlmf.nist.gov/27.13)，[theta 常数的恒等式及模变换](https://dlmf.nist.gov/20.7)。
