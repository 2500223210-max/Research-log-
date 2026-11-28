# Exact joint completion of the square index and the ordinary index

There is a short finite calculation at the next, smaller-denominator stage of [the harmonic shell transform](39-harmonic-critical-shell-draft.md). This records the symmetry before deciding if the two archimedean tests possess the same symmetry. Let $4\mid c$, let $\chi=\chi_{-4}$ and use the convention
$$
 S_\chi(a,b;c)=\sum_{u\bmod c}^*\chi(u)e_c(au+b\overline u),\qquad
 \mathcal H_\sigma(r,k;c)=\sum_{\substack{b\bmod c\\ b\ {\rm odd}}}
                    \sum_{n\bmod c} S_\chi(\sigma b^2,n;c)e_c(rb+kn),
 \qquad \sigma\in\{1,-1\}.
$$
Here $n$ ranges over its full residue system. For $(k,c)>1$ the complete sum vanishes. For $(k,c)=1$ it equals
$$
 \boxed{\mathcal H_\sigma(r,k;c)
  =c\,\chi(-k)\sum_{b\bmod c,\ b\ {\rm odd}}
              e_c(-\sigma\overline k b^2+rb).}
$$
Indeed the $n$-sum imposes $\overline u=-k\bmod c$, and $\chi(u)=\chi(-k)$. Consequently
$$
 \mathcal H_{-\sigma}(r,-k;c)=-\mathcal H_{\sigma}(r,k;c),\qquad
 \mathcal H_{\sigma}(-r,k;c)=\mathcal H_{\sigma}(r,k;c).
$$
Both hold for every $c$ divisible by 4, including squareful moduli. Thus in a sum of both signs with arbitrary weights the effective weight at $(\sigma,k)$ is half the difference of the weights at $(\sigma,k)$ and $(-\sigma,-k)$. Opposite sign kernels alone do not imply that their weighted contributions cancel.

## The surviving small frequencies at 2

Translation $b\mapsto b+c/2$ forces $r$ even. Locally for $2^\nu\parallel c$, write $r=2j$; the CRT unit rescales $j$ without affecting parity. For any odd local quadratic coefficient $a$, translation after completing the square gives
$$
 \sum_{b\bmod 2^\nu,\ b\ {\rm odd}} e_{2^\nu}(ab^2+2jb)
 =e_{2^\nu}(-\bar a j^2)
   \sum_{w\bmod 2^\nu,\ w\equiv 1+j\bmod2}e_{2^\nu}(a w^2).
$$
At $\nu=2$ the rightmost sum is $2i^a$ for $j$ even and $2$ for $j$ odd. At $\nu=3$ it is $4e_8(a)$ for $j$ even and zero for $j$ odd. At $\nu\ge4$ the odd-$w$ sum vanishes by translation by $2^{\nu-2}$. The even-$w$ sum is twice the ordinary complete quadratic Gauss sum mod $2^{\nu-2}$, and is nonzero. In particular the aliases $k=\pm1$ survive for every even $r$ when $c$ has 2-adic valuation two. Elimination of these carriers requires the joint signs or another archimedean or arithmetic input.

For an additional restriction on $n\bmod 2^j$ one must expand that restriction into additive characters, which shifts $k$. A mod-4 character on $n$, the transfer of a power of its bad Hecke factor onto this index, and an unequal pair of Fourier test functions all have to be accounted for before applying the antisymmetry. This calculation is an exact finite part of the proposed transformation, not a cancellation assertion for the whole ball.
