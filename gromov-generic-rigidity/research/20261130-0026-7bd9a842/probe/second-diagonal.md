# 第二条对角线的首关系精确阶

设 $n\ge7$、$p=n(n+1)/2$、$q=p-n+2$、$e=n-2$，固定源参数。记 $A$ 为一般普通首端的每个光滑实现针对任意同度量光滑伙伴的标点局部合同门槛，$K_0$ 为一般完整有限度量映射第一次亏秩的阶。则有

* 对一切 $n\ge29$，$K_0=n+1$，而 $n+1\le A\le n+2$。
* 对 $11\le n\le28$，$n+1\le K_0,A\le n+2$。
* $(n,q)=(7,23),(8,30)$ 的两个阶都等于 $n+2$，见 [seven-twenty-three.md](seven-twenty-three.md)、[eight-thirty.md](eight-thirty.md)。
* $n=9,10$ 在 $n+2$ 已有关系，故 $n+1\le K_0\le n+2$；当前可得 $n+1\le A\le n+3$。

**低阶。** [boolean-cubic-mates.md](boolean-cubic-mates.md) 给 $a_n=0$，且一般的每个普通 $n$ 阶 jet 都可由有非合同解析同度量伙伴的首端实现。其双点 Hermite 输入可由 [cubic-double-points-induction.md](cubic-double-points-induction.md) 的两个满秩基例及初等升维给出。对本线的两个阶都得到下界 $n+1$。

**首关系。** 按 [uniform-hyperplane-symbols.md](uniform-hyperplane-symbols.md) 的 $B_k=\binom{n+k}{n}$ 与 $D_k=\binom{n+k-1}{n-1}$，一般实际余维满足
$$
 a_k\ge L_k=eB_k-(n+e)D_k+q(q+1)/2+S_e(k;D).
$$
当 $k=n+1$ 时 BR 分子只有两项，得
$$
 S_e(n+1;D)
 = n\binom{2n-2}{n+1}-n\binom{2n-2}{n+2}
 = \frac{5n}{n+2}\binom{2n-2}{n+1}.
$$
代回便有
$$
 \frac{L_{n+1}-q(q+1)/2}{B_{n+1}}
 =\frac{n^3-29n^2+2n+8}{2(n+2)(2n-1)(2n+1)}.
$$
$n\ge29$ 时分子为 $n^2(n-29)+2n+8>0$。故 $K_0=n+1$。这一步使用真正的末层符号修正；首次亏秩仍不足以推出本阶全系数张成。

**普通刚性上界。** 若 $n+1,n+2$ 两层均未读出全部二阶法行，二者各落在一个常超平面内，可随层变化。由 $a_n=0$ 及任意超平面的 BR 界，
$$
 a_{n+2}\le S_{e-1}(n+1;D)+S_{e-1}(n+2;D).
$$
设 $\Delta=L_{n+2}-S_{e-1}(n+1;D)-S_{e-1}(n+2;D)$。将 $S_h(n+2;D)$ 写为
$$
 \binom{n+1}{2}\binom{n+h}{n+1}
 -n^2\binom{n+h}{n+2}
 +\binom{n+1}{2}\binom{n+h}{n+3},
$$
并对 $S_{e-1}(n+1;D)$ 用上一节的两项式。通分即得
$$
 \frac{\Delta-q(q+1)/2}{B_{n+2}}=
 \frac{5n^3-49n^2-50n+16}{8(n+1)(2n-1)(2n+1)} .
$$
令 $x=n-11$，分子化为 $5x^3+116x^2+687x+192$，所以对所有 $n\ge11$ 一致有 $\Delta>0$。这也独立验证了先前结合有限表和 $n\ge27$ 概率尾界的论证。一旦其中一层读出完整 $J$，高阶普通切像包含与中心化恢复对任意同度量伙伴都适用。

    from math import comb as C
    for n in range(9, 27):
        e = n - 2
        q = n * (n + 1) // 2 - e
        k = n + 2
        def S(h, t):
            return sum((h-j)*C(n+j-1,j)*C(t-j-1,n-j-1) for j in range(h))
        lower = e*C(n+k,n) - (n+e)*C(n+k-1,n-1) + q*(q+1)//2 + S(e,k)
        print(n, lower, lower - S(e-1,k-1) - S(e-1,k))

依 $n=9,\ldots,26$ 顺序，差为

    -4186, -5944, 11989, 163846, 1028442, 5316106, 25157313, 113304123,
    494706816, 2115269190, 8911388511, 37135496988, 153478498248,
    630272340711, 2575234199106, 10479679559757, 42506200387699, 171943120409740.

九、十维的 $L_{n+2}$ 分别为 55601、248716，均为正。继续至 $K=n+3$，比较 $L_{n+3}$ 与 $\sum_{j=n+1}^{n+3} S_{e-1}(j;D)$，九维为 $239711-169407=70304$，十维为 $1030376-733380=296996$。故这两维均有 $A\le n+3$，而第 $n+2$ 阶的累计检验不足。
