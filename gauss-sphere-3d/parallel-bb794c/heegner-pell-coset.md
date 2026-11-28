# 判别式 −4 的 Pell 频率与 Γ₀(H²) 的 Heegner 轨道

设 $D_0=1$，$r^2+1=H^2gv$，记 $p=Hg,s=Hv$，于是 $ps-r^2=1$。频率 $r/p$ 可写为模曲线上真 Heegner 点的横坐标。这里 $H$ 必为奇数，因 $4\nmid r^2+1$。

正定矩阵 $[[s,r],[r,p]]$ 的行列式为 1。相应的本原正定二元型判别式为 $-4$，其类数为 1，故矩阵等于 $\gamma\gamma^T$，其中 $\gamma\in\mathrm{SL}_2(\mathbf Z)$。每个矩阵恰对应四个 $\gamma$（右乘高斯整数单位）。由分式线性作用
$$
 \gamma i=(r+i)/p.
$$
两行在模 $H$ 下都是范数零的本原向量。对任一奇素数幂 $p_0^a\Vert H$，$-1$ 在该环中有两个平方根，且每行向量的坐标均为单位。相应两条零线必须不同，否则行列式被 $p_0$ 整除。故共有 $2^{\omega(H)}$ 个定向选项。

固定一组选项，取具有所需两行的 $\sigma\in\mathrm{SL}_2(\mathbf Z)$。它存在，因为可先局部选择、缩放行列式为 1，再用 CRT 和 $\mathrm{SL}_2(\mathbf Z)\to\mathrm{SL}_2(\mathbf Z/H)$ 满射提升。该组选项中的全部 $\gamma$ 恰是右陪集
$$
 \Gamma_{\rm diag}(H)\sigma,\quad
 \Gamma_{\rm diag}(H)=\left\{\begin{pmatrix}a&b\\c&d\end{pmatrix}: ad-bc=1,\ H\mid b,c\right\}.
$$
以 $E=\mathrm{diag}(1,H)$ 共轭得到 $E\Gamma_{\rm diag}(H)E^{-1}=\Gamma_0(H^2)$。于是
$$
 z'=E\gamma i=\frac{r+i}{H^2g}
$$
属于 $\Gamma_0(H^2)$ 作用在固定点 $E\sigma i$ 上的轨道。它满足本原方程
$$
 H^2g\,z'^2-2r\,z'+v=0.
$$
判别式 $4r^2-4H^2gv=-4$，故复乘判别式在此次共轭后仍为 $-4$。本原性由判别式排除所有奇公因子，而 $g,v$ 同偶将强制 $4\mid r^2+1$，亦不可能。首项被 $H^2$ 整除，正是水平 $H^2$ 的 Heegner 条件。时间相位 $e(tr/(Hg))=e(tH\Re z')$ 对应无穷尖点的整数 Fourier 模式 $tH$。在 $DG\asymp\sqrt t$ 的平衡块，其参数 $(tH)\Im z'=t/(Hg)\asymp\sqrt t$。原来 $r/(Hg)$ 的有界实支集在 $z'$ 上宽约 $1/H$，所以光滑局部化会同时引入主模式附近 $O(H t^\epsilon)$ 个频率；这与原模型的 $M$ 长度一致。该轨道表示尚未提供单点水平和的目标估计。
