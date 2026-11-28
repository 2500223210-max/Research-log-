# 三维球问题：谱反演、条件指数考据与保留符号的双 Poisson 变换

本笔记取 \(R=\sqrt X\)、\(e(t)=\exp(2\pi i t)\) 和 \(D(R)=\#(\mathbb Z^3\cap B_R)-4\pi R^3/3\)。目标逐点界尚未证明。

## 已核实的条件结果

1. [Heath-Brown, §2, (3), (4) 及 Lemma 2 之后的说明](https://ora.ox.ac.uk/objects/uuid%3A4b17126d-c3a0-4827-8fa2-0ad82872d17e/files/me7f34dbccd8f722360ff3e424379cec9) 给出 GRH 允许取短族短和误差 \(E(U,K)\ll U^\varepsilon K^{1/2}\)。实际处理 \(K<1\) 时应取 \(1+K^{1/2}\)，或将这种极短壳单独并入 \(R^{1+\varepsilon}\)。代入后的算术边界误差为 \(R^\varepsilon(R+R^{3/2}\sqrt H)\)。其显示的解析估计 (3) 同时包含 \(RH^{-1/2}\) 和 \(R^{21/16}\)，在 \(H=R^{-1/2}\) 后后者仍然存在。文中称 \(5/4\) 是方法所能期待的极限，没有给出除去所有其他项的证明。[Chamizo–Iwaniec (1995), (5.3)](https://ems.press/content/serial-article-files/37876) 有同一固定项。
2. [Bellotti–Kerr, 引言、(4.3)、(4.13)](https://arxiv.org/html/2610.29636v1) 在引言中将 GRH 指数 \(5/4\) 归于 Heath-Brown。他们的 Lemma 4.1 对任一可用指数对 \((\kappa,\lambda)\) 给出
   \[
   |V_M(R)|/M\ll (RM)^\varepsilon\{M^{1/4}+R^{(1+\kappa)/4}M^{(-1+2\lambda-\kappa)/8}\}
   \]
   （固定平滑权，\(1\le M\le R^2\)）。若附加整个指数对猜想，则取 \((\kappa,\lambda)=(0,1/2)+O(\varepsilon)\) 及 \(H=R^{-1/2}\)，确得 \(5/4\)。通常的二次 Dirichlet GRH 未在这些工具中推出这个指数对。[Sussman 2022](https://link.springer.com/article/10.1007/s13324-022-00737-y) 也明确提醒，使用 Heath-Brown 的条件指数需另外处理解析误差。
3. 在实际的 Bourgain 指数对下，全部明示不等式可给出 \(R^{236/181+\varepsilon}\)。这是 [Jia–Luo–Song–Xiong 2026, §1.3、Proposition 7.1、§7.4](https://arxiv.org/html/2611.10606v1) 的推论。该文在二次特征上一致的广义 Lindelöf 假设下控制两个 Hurwitz 类数和，Gauss 恒等式 \(r_3(n)=12(N_-(4n)-2N_-(n))\) 给出球的结论。独立核算：解析项 \(R^{1+97/336}H^{-13/336}\) 与边界 \(R^{3/2}H^{1/2}\) 的交点为 \(H=R^{-71/181}\)，两者为 \(R^{236/181}\)。在平方半径变量中是 \(X^{118/181+\varepsilon}\)。这是可验证的界，不宣称是所能实现的最优条件指数。

## Mellin 反演的极限

置 \(Z_3(s)=\sum_{n\ge1}r_3(n)n^{-s}\)。单峰在 \(s=3/2\)，留数是 \(2\pi\)。Poisson 的 theta 反演给出
\[
 \pi^{-s}\Gamma(s) Z_3(s)
 =\pi^{s-3/2}\Gamma(3/2-s)Z_3(3/2-s).
\]
故对固定 \(\sigma\)，在大高度上绝对值中出现的代价为 \((|t|/\pi)^{3/2-2\sigma}(1+O_\sigma(|t|^{-1}))\)。临界线是 \(3/4\)，目标 \(1/2\) 位于其左。Dirichlet GRH 本身并无可应用到此 Epstein 函数的单一 Euler 乘积。在临界线上 [Blomer 的报告](https://ems.press/content/serial-article-files/46657) 给出三维固定格子的 \(O((1+|t|)^{1/2+\varepsilon})\)，其 sharpness 的定理要求维数至少四。

将函数方程代入带平滑高频窗的 Perron 反演，打开绝对收敛的对偶系数后，Stirling 给出的主相位为 \(t\log(\pi^2 n X/t^2)+2t\)（此处为弧度）。其正驻点为 \(t=\pi\sqrt{nX}\)，驻相值为 \(2\pi\sqrt{nX}\)。因此直接在高度 \(T\) 的反演中使用振荡，最后回到长度 \(n\asymp T^2/X\) 的有符号波和。沿竖线对绝对值积分会丢掉该信息。

可选择径向 Schwartz 概率密度 \(\rho\ge 0\)，令 \(\widehat\rho\) 支撑在单位球。比如取频域支撑在半单位球的径向 Schwartz 函数 \(g\)，再归一化 \(|g|^2\)。令 \(h=1/R\)。格点上将球示性函数换成 \(1_{B_R}*\rho_h\)，误差逐点为 \(\ll_A(1+R\,||v|-R|)^{-A}\)。因 \(r_3(n)\ll_\varepsilon n^{1/2+\varepsilon}\)，\(n\asymp R^2\) 时 \(R|\sqrt n-R|\asymp|n-R^2|\)，近边界总偏差 \(O_\varepsilon(R^{1+\varepsilon})\)，其余由核衰减控制。三维球的傅里叶变换给出
\[
D(R)=-\frac R\pi\sum_{n\le R^2}\frac{r_3(n)}n\widehat\rho(\sqrt n/R)\cos(2\pi R\sqrt n)
+O_\varepsilon(R^{1+\varepsilon}).
\]
其中正弦项的原系数是 \(r_3(n)/(2\pi^2 n^{3/2})\)，故绝对求和为 \(O_\varepsilon(R^\varepsilon)\)。一个固定平方类 \(n=fm^2\) 的余弦和绝对值至多 \(R^\varepsilon/\sqrt f\)，但不能在全部平方自由核上绝对求和并达到目标。

## 不对外层取绝对值的变换

以下给出函数恒等式与局部困难，模和消去未证明。

### 一次 Cauchy 之后的有理相位

在 \(j=a^2+b^2\) 层上，处理平滑波和 \(V_N\) 的 Cauchy 步骤可保留 \(\sum_{j,c,d} e(R(\sqrt{j+c^2}-\sqrt{j+d^2}))\) 的符号，幅度由原光滑窗口给出。取 \(u=d-c>0,t=j+c^2\)，固定 \(u\) 后两独立整数是 \(t,c\)。对这对变量做 Poisson，再作实线性代换
\[
 x=t,\qquad y=t+2uc+u^2,\qquad dt\,dc=(2u)^{-1}dx\,dy .
\]
若对偶指标是 \(h,k\)，两线性频率分别为 \(h-k/(2u)\) 与 \(k/(2u)\)，并有常因子 \(e(ku/2)\)。取 \(a=2uh-k, b=-k\)。正负驻点要求 \(a,b>0\)，且 \(a\equiv b\pmod{2u}\)。在驻点处总相位精确为
\[
 \frac{R^2u}{2}\bigg(\frac1a-\frac1b\bigg).
\]
在 \(c,d\asymp\sqrt N\)、\(j\asymp N\) 的块上，\(a,b\asymp uR/\sqrt N\)，\(a-b\asymp u^2R/N\)。Hessian 与 Jacobian 给出的名义局部尺度为 \(N^{3/2}/(uR)\)；当 \(u\ll\sqrt N\) 时幅度在 \(y-x\) 的方向上窄，不能直接断言这个尺度上的统一渐近或误差。二维积分表达式在这些窄区也成立。先对 \(u,h,k\) 中任一变量取绝对值，都有可能丢失所需相关。

### 在取 Cauchy 前展开二平方数

本分支给出一个完全平滑的模型块（其余 dyadic 区间与带 \(\chi_4\) 的长因子仍需分别处理）。利用 \(r_2(j)=4\sum_{d\mid j}\chi_4(d)\)，设短因子 \(d\asymp D\le\sqrt N\)，长因子 \(k\asymp K\)，\(DK\asymp N\)，第三坐标 \(c\asymp\sqrt N\)。令 \(U,V,B,W\) 是固定的紧支撑光滑权，\(W\) 支持在正实轴的紧区间。目标块为
\[
 S=\sum_{d,k,c}\chi_4(d)U(d/D)V(k/K)B(c/\sqrt N)W((dk+c^2)/N)e(R\sqrt{dk+c^2}).
\]
先在 \(k\) 上 Poisson，以 \(x=dk+c^2\) 作变量，再将 \(c\) 按模 \(d\) 分组后 Poisson。得到精确恒等式
\[
 S=\sum_d\frac{\chi_4(d)U(d/D)}{d^2}
 \sum_{h,v\in\mathbb Z}G(h,v;d)\iint
 W(x/N)B(y/\sqrt N)V((x-y^2)/(dK))
 e(R\sqrt x-hx/d-vy/d)\,dx\,dy,
\]
其中 \(G(h,v;d)=\sum_{r\bmod d}e((hr^2+vr)/d)\)。平滑性允许直接 Poisson 和求和换序。令 \(Y=R/\sqrt N\)，分部积分将重要范围限于 \(h\asymp dY\) 与 \(|v|\ll(1+d/\sqrt N)R^\varepsilon\)。在 \(h>0\) 的驻点 \(x_*=(Rd/(2h))^2\)，相位和二阶导数为
\[
 R\sqrt{x_*}-hx_*/d=R^2d/(4h),\qquad |F''(x_*)|=R/(4x_*^{3/2}).
\]
在 \(v=0\)、\(d\) 奇且平方自由、\((d,h)=1\) 这一支，Gauss 和的标准写法是 \(G(h,0;d)=\epsilon_d(h/d)\sqrt d\)，\(\epsilon_d=1\) 或 \(i\)，由 \(d\pmod4\) 决定。主幅度量级为 \(N^{5/4}R^{-1/2}D^{-3/2}\)。因此在可分离或有界导数的平滑权下，这一子族若满足
\[
 \left|\sum_{d\asymp D}\sum_{h\asymp DY}
   \chi_4(d)\epsilon_d (h/d)e(Xd/(4h))\,w(d/D,h/(DY))\right|
 \ll R^\varepsilon D^{3/2}Y^{1/2},
\]
便足以把该子族控制在 \(N R^\varepsilon\)。这没有处理全部子族，也不是从 GRH 推出的引理。即使固定 \(d=1\)，上面的逐块充分条件已经要求对倒数相位 \(e(X/(4h))\) 的一维和给出平方根界。因而值得保留不同模数以及原始波和实部之间的符号，单独证明所有子块的过强上界可能不必要。

有限精度复核见同目录的 `check-double-poisson.py`。在 \(N=16,R=8\) 固定平滑块下，取 \(d=1,3,4,5\)，原和与截断对偶数值积分的绝对差依次约为 \(2.8\times10^{-12},2.4\times10^{-10},1.5\times10^{-9},3.9\times10^{-9}\)。这项核对检查 Jacobian、Poisson 符号和 Gauss 和归一化，不检验关键大参数消去引理。

## 绝对值 Perron 积分的无条件下界

固定 \(\beta<3/2\) 并取 \(\beta\ne 3/2\)。有
\[
 \int_T^{2T}|Z_3(\beta+it)|\,dt\gg_\beta T .
\]
给出证明以免将这个障碍误解为现有上界尚弱。取 \(L=T/(\log T)^2\)，\(5T/4\le t_0\le 7T/4\)，并令
\[
 J(t_0)=\frac1i\int_{(\beta)}
 Z_3(s)\exp((s-\beta-it_0)^2/L^2)\,ds .
\]
沿垂直线的多项式增长允许移至 \(\Re s=2\)。跨越 \(3/2\) 的留数为 \(O_\beta(\exp(-c\log^4 T))\)。在新线上绝对展开并作高斯 Fourier 变换，得到
\[
 J(t_0)=\sqrt\pi L\sum_{n\ge1} r_3(n)n^{-\beta-it_0}
       \exp(-L^2(\log n)^2/4)
       +O_\beta(\exp(-c\log^4 T))
 =6\sqrt\pi L+o(1).
\]
选取两两间距 \(L\) 的 \(\asymp T/L\) 个中心，叠加后的高斯窗在实轴上有界；利用 \(Z_3\) 的多项式增长，所有窗口在 \([T,2T]\) 以外的总积分贡献为 \(o(1)\)。三角不等式证明所述下界。

对 \(0\le\delta<1/4\)，在上述引理中取 \(\beta=1-\delta\)，再用函数方程的 gamma 比值得
\[
 \int_T^{2T}\left|\frac{Z_3(1/2+\delta+it)}{1/2+\delta+it}\right|dt
 \gg_\delta T^{1/2-2\delta}.
\]
这给出在该线上先取绝对值的反演路线不可避免的损失。它并未限制保留 \(X^{it}\) 相位后的积分，也没有排除用专门选取的非恒定核。

## 对偶反演消去最大频段

设 \(w\in C_c^\infty((1/2,2))\)，\(V_M(R)=\sum r_3(n)w(n/M)e(R\sqrt n)\)，\(1\le M\le R^2\) 并写 \(Y=R/\sqrt M\)。令 \(F(t)=\int_0^\infty v w(v^2)e(tv)\,dv\)。在光滑波和自身应用三维径向 Poisson，可得
\[
 \frac{V_M(R)}M=O_A\big(M^{1/2}(1+R\sqrt M)^{-A}\big)
 +\frac1i\sum_{n\ge1}\frac{r_3(n)}{\sqrt n}
 \{F(\sqrt M(R+\sqrt n))-F(\sqrt M(R-\sqrt n))\}.
\]
因为 \(F\) 是 Schwartz 函数，第一个 \(F\) 项任意幂小。第二项限制在 \(|n-R^2|\ll YR^\varepsilon\)。无条件地逐项估计系数即给
\[
 |V_M(R)|/M\ll_{w,\varepsilon}R^\varepsilon(1+Y).
\]
故接近 \(R^2\) 的顶端频段可以处理。

在二次 Dirichlet GRH 下，还可得
\[
 |V_M(R)|/M\ll_{w,\varepsilon}R^\varepsilon(1+\sqrt Y).
\]
事实上，Gauss 公式、[Heath-Brown 的短族均值](https://ora.ox.ac.uk/objects/uuid%3A4b17126d-c3a0-4827-8fa2-0ad82872d17e/files/me7f34dbccd8f722360ff3e424379cec9) 及分部求和意味着对基点 \(U\asymp R^2\)、\(0<K\le cR\) 一致地有
\[
 \sum_{U<n\le U+K}\frac{r_3(n)}{\sqrt n}=2\pi K+O_\varepsilon(R^\varepsilon(1+\sqrt K)).
\]
各公因子 \(d\) 权重为 \(1/d\)、区间长度为 \(K/d^2\)；逐个余项总和 \(\ll R^\varepsilon\sum_{d\ll R}d^{-1}(1+\sqrt K/d)\)。主项由 Gauss 权重合计 \(112\)、每个允许模八类的均值 \(3\zeta(2)/(28\zeta(3))\)、公因子和 \(\sum d^{-3}\)、以及 \(1/\pi\) 给出 \(2\pi\)。个别 \(n/d^2=1\) 的例外可包含在 \(R^\varepsilon\) 项。对更长的 \(K\) 且仍在 \(U\asymp R^2\) 的范围，拆为 \(O(1+K/R)\) 个区间，累计误差为 \(O_\varepsilon(R^\varepsilon(1+\sqrt K+K/\sqrt R))\)。

对带通权 \(F(\sqrt M(R-\sqrt n))\) 分部求和，误差 \(\ll R^\varepsilon(1+\sqrt Y+Y/\sqrt R)\)，而 \(Y\le R\)。常数密度 \(2\pi\) 的积分任意幂小，因为换元 \(t=\sqrt M(R-\sqrt n)\) 之后，被积振幅是 \(t\) 的一次多项式乘以 \(F(t)\)，并且 \(\int_\mathbb R F(t)\,dt=\int_\mathbb R tF(t)\,dt=0\)：其 Fourier 原函数在原点附近恒为零。这样避免把局部均值当成误差。该控制在低频时尚不足，和 Bourgain 单块界相交的尺度为 \(M=R^{142/181}\)。

## 同一模数的二次互反：一个有条件的局部和

为避免将未完成的全波和估计写成结果，先严格给出下列独立子模型。设 \(X=R^2\) 为正整数、\(1\le M\le R^2\)、\(Y=R/\sqrt M\)、\(H=DY\)，\(1\le D\le\sqrt M\)。令 \(f\in C_c^\infty((1/2,2)^2)\)。对奇、平方自由的 \(h\)，及奇 \(d\) 且 \((d,h)=1\)，定义
\[
 T=\sum_{h\asymp H}^{\mathrm{odd,sf}}
   \sum_{d\asymp D}^{\mathrm{odd}}
   \chi_4(d)\epsilon_d (h/d)e(Xd/(4h))f(d/D,h/H).
\]
Jacobi 符号使非互素项自动消失。在二次 Dirichlet GRH 下，
\[
 |T|\ll_{f,\varepsilon}R^\varepsilon D(Y+\sqrt H).
 \tag{6}
\]
对于原模型的该子族，归一化 \(|V_M|/M\) 的尺度因子为 \(D^{-3/2}Y^{-1/2}\)，故这给出 \(O(R^\varepsilon(1+\sqrt{Y/D}))\)。

证明如下。按 \(d\bmod 4\) 和 \(h\bmod8\) 拆开，二次互反将 \((h/d)\) 换成 \((d/h)\) 乘固定符号。以 \(4h\) 为周期在 \(d\) 上 Poisson。对偶指标 \(j\) 上的完全和恰为
\[
 e_4((X+j)a\bar h)\,\tau(\chi_h)\,\chi_h((X+j)\bar4),\qquad
 a=d\bmod4,\quad \chi_h(t)=(t/h).
\]
逆元各取相应模数；\(\tau(\chi_h)=\epsilon_h\sqrt h\)。因此每一支等于常数倍的
\[
 \frac{D}{\sqrt H}\sum_{j\in\mathbb Z}c_{j\bmod4}\!
 \sum_{h\equiv b\ (8)}\mu^2(h)((X+j)/h) f_j(h/H).
\]
\(f_j\) 的任意阶导数均 \(\ll_{A,k,f}(1+|j|/Y)^{-A}\)，因为它来自对 \(f\) 第一个变量的 Fourier 变换，参数为 \(jD/(4h)\)。固定 \(h\bmod8\) 后，除 \(X+j\in\{0,\pm s^2,\pm 2s^2\}\) 的情形外，内和是对非主二次特征的平滑平方自由加权和，绝对值 \(\ll R^\varepsilon H^{1/2}(1+|j|/Y)^{-A}\)，可将 \(|j|\gg R^3\) 的尾项按平凡估计单独处理。此界用 Mellin 将 \(L(s,\psi)/L(2s,\psi^2)\) 移至 \(\Re s=1/2+\varepsilon\) 得到，不原始特征省略的 Euler 因子仅有 \(R^\varepsilon\) 代价。非例外 \(j\) 总贡献 \(\ll R^\varepsilon DY\)，例外 \(j\) 按平凡界给 \(\ll D\sqrt H(1+Y/R)\)：在 \(X+j\asymp X\) 的段上，这些平方或二倍平方的间距各为 \(\gg R\)，远端由快衰减得出。因 \(Y\le R\) 得 (6)。

此处特意只证明平方自由且无公因子的横频零模型。非平方自由 \(h=b^2\ell\) 可引入 \(e\mid b\) 分解互素性，此时 Fourier 中心变成 \(Xe/b^2\)，宽度为 \(eY/b^2\)，并需处理 \((b,\ell)\) 和坏素因子。一般先取 \(g=(d,h)\) 时 \(G(h,0;d)=gG(h/g,0;d/g)\)，而 \(Xd/(4h)\) 与 \(g\) 无关；短除数带 \(\chi_4\) 时，光滑大 \(g\) 块会因 \(\chi_4(g)\) 相消。以上提示并未覆盖非零横频、长除数携带 \(\chi_4\) 的分支和整个 dyadic 范围。

对非零横频 \(v\)，在 \((4h,d)=1\) 时，完整 Gauss 和另引入 \(e_d(-\overline{4h}v^2)\)。加性互反使它等于 \(e_{4h}(\bar d v^2)e(-v^2/(4hd))\)。接着在 \(d\) 上 Poisson 出现 Salié 型完全和，而非单一 Dirichlet 特征。相邻的可用文献是 [Duke–Friedlander–Iwaniec, Weyl Sums for Quadratic Roots](https://doi.org/10.1093/imrn/rnr112)，其输入为实二次根模数平均，需逐项核对判别式、模数范围和 Fourier 指数后方可使用；此处并未将其用于得出全问题的新指数。
