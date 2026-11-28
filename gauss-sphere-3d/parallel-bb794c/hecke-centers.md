# 同一球余项作为有限环面上一组平移点的计数误差

记 $L=\mathbb Z^3$，$Q(x)=x\cdot x$。对奇素数 $p$，以下构造给出单位三维环面上一个正的离散概率测度 $\mu_p$。当 $1/6\le r\le1/3$ 时，以任意中心平移半径 $r$ 的球有无条件均方界
$$
 \int_{\mathbb T^3}|\mu_p(B_r+y)-|B_r||^2\,dy\ll p^{-5}.
 \tag{1}
$$
中心 $y=0$ 的值可以精确恢复原问题。若 $3R<p<6R$、$r=R/p$，则
$$
 \mu_p(B_r)-|B_r|=p^{-3}\big(N(R^2)-4\pi R^3/3\big).
 \tag{2}
$$
所以原猜想等价于此中心的 $O_\varepsilon(p^{-2+\varepsilon})$ 界。对每个 $R$ 选一个上述素数就够，Bertrand 定理保证存在。以下 (1) 与 (2) 均无须 GRH。

## 构造

$Q=0$ 在 $\mathbb P^2(\mathbb F_p)$ 给出一条非退化圆锥曲线，有 $p+1$ 个点。每条各向同性线 $\ell$ 选本原模 $p$ 的代表 $v\in L$ 并提升到 $Q(v)\equiv0\bmod p^2$；在 $v$ 上加 $pt$ 即可，因为 $2v\cdot t$ 模 $p$ 取遍剩余类。定义
$$
 L_{\ell,0}=\{x\in L : x\cdot v=0\bmod p\},\qquad
 L_\ell=L_{\ell,0}+\mathbb Z(v/p).
$$
它是与 $L$ 共体积 1 的正定整格。内积整性来自提升条件，体积由两个指数都是 $p$ 得出。每个这样的三维格都与 $L$ 等距。事实上 Minkowski 定理对半径略小于 $\sqrt2$ 的球给出非零长度平方为 1 的向量，沿此单位向量整正交分解；二维余格用同样论证，随后一维情形显然。因此也有 $L_\ell^*=L_\ell$。

定义子群 $H_\ell=p^{-1}L_\ell/L\subset\mathbb T^3$。因 $pL\subset L_\ell\subset p^{-1}L$，这个群有 $p^3$ 个元素，坐标分母整除 $p^2$。令 $\mu_p$ 为各 $H_\ell$ 上均匀概率的算术平均。当 $r<1/2$ 时，球可在环面上取为闭球，其在原点的点数严格满足 (2)：每个 $H_\ell$ 中落入球的点恰是 $p^{-1}L_\ell$ 的球内格点模 $L$ 的不同像，各子群单独便给出相同的数。这个恒等式包括落在球面的点。

## 有限 Fourier 乘子和精确壳层质量

对 $k\in\mathbb Z^3$，令 $m_p(k)=\#\{\ell: k/p\in L_\ell\}$。子群正交性与整自对偶性给出
$$
 \widehat\mu_p(k)=m_p(k)/(p+1).
$$
当 $k\not\equiv0\bmod p$ 时，所属线只能是 $\langle k\bmod p\rangle$，且所属的充要条件是 $p^2\mid Q(k)$。充分性由 $k=cv+pw$、$p\nmid c$ 代入提升条件得到 $w\cdot v=0\bmod p$。当 $k=px$、$x\not\equiv0\bmod p$ 时，$m_p(k)$ 是 $x^\perp$ 内的各向同性线数，至多为 2（非退化圆锥曲线与一条射影直线的交点数）。当 $k\equiv0\bmod p^2$ 时，$m_p(k)=p+1$。特别地，
$$
 \widehat\mu_p(k)=0\quad(0<|k|<p),\qquad
 0\le\widehat\mu_p(k)\le2/(p+1)\quad(k\notin p^2L).
$$
再对每个 $j\ge1$ 数对 $(\ell,k)$，利用 $L_\ell$ 都与 $L$ 等距，得
$$
 \sum_{Q(k)=p^2j}\widehat\mu_p(k)=r_3(j).
 \tag{3}
$$
这些壳之外乘子都为零。

## 平移均方

球的欧氏 Fourier 变换给出 $|\widehat{1_{B_r}}(k)|\ll(1+|k|)^{-2}$，对所指定的 $r$ 一致。用 Parseval，在 $k\notin p^2 L$ 部分以 $\widehat\mu_p(k)^2\le2\widehat\mu_p(k)/(p+1)$，再按 (3) 求和。所得至多为
$$
 \frac{2}{p+1}\sum_{j\ge1}\frac{C r_3(j)}{p^4j^2}\ll p^{-5}
$$
因为 $\sum_{v\in L\setminus\{0\}}|v|^{-4}<\infty$。$k\in p^2L\setminus\{0\}$ 的贡献为 $O(p^{-8})$。这证明 (1)。例如使误差超过 $p^{-2+\eta}$ 的平移中心所占测度为 $O(p^{-1-2\eta})$。原问题的中心固定在零。即便用其他总和为一的权重重组各子群，(3) 仍成立，因此只使用径向 Fourier 系数做进一步平均会保留原有的相位和。

参考：[Voight, Kneser's method of neighbors](https://jvoight.github.io/articles/kneser-033024.pdf)。本文的环面归一化、(1)–(3) 的计算如上。
