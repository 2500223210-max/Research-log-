# 三阶匹配后的靶矩阵能否不再调用标量方程

本条复核 `3679c4cdb041fc9789623958729d2ef79b5a91f4` 的最后一个局部接口。原稿用 \(v=f^t(C^tC-I)f/2\) 再进一次标量核，推理正确。固定源前一版 `6a48e5ef7857bd6329b8c575b2305a77d8b7b4c1` 已提到 Christoffel 恒等式。以下把可替换这一次调用的纯导数版本写全，连只在一点匹配的情形也适用。

**标点判据。** 在一点有 \(j^3g=j^3(Cf+c)\)、\(j^2m_g=j^2m_f\)，且 \(\{f_i,f_{ij}\}\) 张满靶。这里 \(f,g\) 的靶同维，\(C\) 是标点处选出的一个实方阵。则 \(C\in O(q)\)。不要求邻域中有预先给定的 \(C(x)\)，也不需要在证明中求它的导数。

置 \(S=C^tC-I,\ h_{ij}=\langle f_i,S f_j\rangle\)。取 \(C\) 为这一固定数值的常矩阵。按一至三阶匹配展开给 \(j^2h=0\)。由对称性
\[
  2\langle f_{ij},S f_k\rangle=
  \partial_i h_{jk}+\partial_j h_{ik}-\partial_k h_{ij}=0 .
\]
加上 \(h_{ik}=0\)，满框即给 \(Sf_k=0\)。设
\[
 X=\langle f_{ij},S f_{kl}\rangle,\quad
 Y=\langle f_{ik},S f_{jl}\rangle,\quad
 Z=\langle f_{il},S f_{jk}\rangle .
\]
在 \(\partial_{kl}h_{ij}\) 中，两个三阶对一阶的项已消去，剩 \(Y+Z\)。类似地 \(\partial_{jl}h_{ik}=X+Z\)，\(\partial_{jk}h_{il}=X+Y\)。三式皆零，得 \(2X=0\)，所有指标允许重复。至此 \(S\) 对满框任两列的双线性配对均零，故 \(S=0\)。

**二阶压力例。** \(n=3,q=5\) 取源 \((x,y,z)\)，图
\[
 f_\kappa=\bigl(\sin(\kappa x)/\kappa,\,\sin y,\,z,\,
 (1-\cos(\kappa x))/\kappa,\,1-\cos y\bigr),\quad \kappa>0 .
\]
所有 \(\kappa\) 的度量都是普通平度量，原点一、二阶框满五维。对不同的 \(\kappa,\lambda>0\)，在原点 \(j^2f_\lambda=j^2(C f_\kappa)\)，其中 \(C=\operatorname{diag}(1,1,1,\lambda/\kappa,1)\) 不正交。这里第三阶没有相同的匹配。这个例子表明上面的标点判据不能仅凭二阶仿射匹配和满框作同样的推断。

**对所审证明的作用。** 完整度量伙伴在好邻域内经有限核已得到三阶及以上匹配。现有文字的二次函数证明与上面的标点判据分别能处理其正交步骤。后者只用一次有限标量闭合，不能把前面一般标量子式所需的全维阶数也改成三。
