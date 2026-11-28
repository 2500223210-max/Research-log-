# 分母截断长度的精确互反

2026-11-29 北京时间 00:04，原始推导。这里的等式处理的是壳层表象数，对任意整数 n≥1 无条件成立。记 $R=\sqrt n$，$D_q(n)=q^{-3}\sum_{a(q)}^*G(a,q)^3e(-an/q)$，$D_1(n)=1$。奇数 $q$ 取 $b(q)=1$，$4\mid q$ 取 $b(q)=2$，另一个剩余类的 $D_q$ 恒为零。引入正核

$$ F(t)=\frac{6t}{\pi}\sum_{j\ge1}\frac1{\sinh(\pi t j^2)},\qquad S_M(n)=\sum_{q\ge1}D_q(n)F\left(\frac{q}{b(q)M}\right),\qquad c(n)=\frac{r_3(n)}{2\pi\sqrt n}. $$

其两端满足 $F(0+)=1$（用 $\sum j^{-2}=\pi^2/6$ 和控制收敛），$F(t)\ll t e^{-\pi t}$ 对 $t\ge1$ 成立。对所有 $M>0$ 有精确互反式

$$ S_M(n)-c(n)=\frac{R}{M}\big[S_{n/M}(n)-c(n)\big]. \tag{1} $$

证明使用 [类数展开](working/circle-method.md) 中任选的参数 $T>1$。取 $f_T(u)=e^{-\pi T u^2}-T^{-1}e^{-\pi u^2/T}$，其对应权为 $W_T(t)=-2(1-T^{-1})^{-1}\sum_{j\ge1}f_T(j\sqrt{2t})$。若 $\Psi(t)=\sum_{m\ge1}W_T(mt)$，则 $\Psi(t/2)-\Psi(t)=\sum_{m\text{ odd}}W_T(mt/2)$。求完奇数 $m$ 的几何级数后，奇数模数权正好是

$$V_T(t)=\frac{F(t/T)-T^{-1}F(Tt)}{1-T^{-1}}.$$

偶数模数权是 $V_T(t/2)$。代回逐壳层的精确类数展开，取 $M=RT$，即得 (1)。换 $M\leftrightarrow n/M$ 得另一半；$M=R$ 时等式按代数恒等成立。

这个式子具体说明了不对称截断会发生什么。若 $M\gg n$，短侧 $n/M\ll1$，逐项指数衰减，因而 $S_M(n)=c(n)(1-R/M)+(R/M)S_{n/M}(n)$ 给出明确的首个修正项。把 $R$ 附近的原始模数拉向短侧时，会生成一个长侧模数；它在 (1) 中的系数已确定。对 $M>0$ 固定，把该关系乘以 $2\pi\sqrt n$ 并对 $n\le X$ 求和，还得到

$$\sum_{n\le X} r_3(n)(1-\sqrt n/M)=2\pi\sum_{n\le X}\sqrt n S_M(n)-\frac{2\pi}{M}\sum_{n\le X}nS_{n/M}(n).$$

这给出研究平滑和与尖锐端点之间关系的另一个入口。两侧均含有理频率，此等式本身不提供它们在端点的抵消。
