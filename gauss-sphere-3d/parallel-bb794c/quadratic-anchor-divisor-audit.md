# Divisor audit for the quadratic-time continuous dyads

Use the [root group's quadratic-time anchor](quadratic-time-anchor.md), \(S=R^2\), \(a\asymp S\), \(h\in I\subset[R^2,(R+1)^2]\). In a dyad \(T\), put \(U=\min(T,R)\) after removing the previously bounded polylogarithmic spectral dyads. The central kernel restricts \(lm\asymp Sn\) and costs a rapidly decreasing factor outside \(|k|=|2an-lm|\ll Sn/U\). After replacing an oversize divisor by \(4(a^2-h)/l\) and swapping harmonic indices, \(l\ll S\).

Since \(l\mid4(a^2-h)\) and \(k\equiv 2an\bmod l\), actually \(l\mid k^2-4n^2h\). Outside the equality case the latter nonzero integer has polynomial size and therefore only \(O_\epsilon(R^\epsilon)\) possible divisors. For each \(l\), solve \(lm\equiv-k\bmod 2n\). If soluble, the step is \(2n/(l,2n)\); writing \(m\asymp Sn/l\) bounds its harmonic sum by
\[
 O\!\left((l,2n)/n+l/(Sn)\right)\ll((k,2n)+1)/n .
\]
Solubility forces \((l,2n)\mid k\), and each \(m\) fixes \(a\). For \(M=Sn/U\gg n\), \(\sum_{|k|\le M} (k,2n)\ll M\tau(2n)\), including \(k=0\) with the usual convention. Thus there is \(O_\epsilon(R^\epsilon S/U)\) per \(h,n\), before the additional harmonic weight \(1/n\) and dyadic factor \(T/S\). Larger \(k\)-boxes double this estimate at most linearly before the rapid kernel. Noncomparable \(lm,Sn\) are estimated using the original logarithmic kernel and the harmonic coefficient weights, rather than the progression bound whose initial-value term requires comparability.

At equality \(k=\pm2n\sqrt h\) one must have an integral square \(h\), of which \(I\) contains \(O(1)\). Disregard the divisor restriction but retain solubility. Since
\[
 \sum_{l\ll S}(l,2n)\ll S\tau(2n),\qquad
 \sum_{l\ll S} l/(Sn)\ll S/n ,
\]
the contribution per \(n\) is \(O_\epsilon(SR^\epsilon/n)\). The two cases after external weights are \(O_\epsilon(R^{1+\epsilon}T/U)\) and \(O_\epsilon(TR^\epsilon)\). The actual physical transform gives \(T\le R^{1+\eta}\) with arbitrary tails and arbitrary small \(\eta\), so the stated target follows. The arithmetic calculation by itself only gives \(O_\epsilon((R+T)R^\epsilon)\) without that truncation.

For the fixed-form check, [Templier and Tsimerman, Theorem 1](https://arxiv.org/pdf/1106.1139) applies with negative shift \(-h\), including square \(h\), and has zero main term. Its stated parameters include \(\theta=7/64\) and \(\delta=1/4-(1-2\theta)/16\), so \(2\delta+\theta=131/256\). The bare normalized \((a,h)\)-sum has size \(O_{f,\epsilon}(R^{131/256+\epsilon})\). The fixed-parameter spherical sine multiplier contributes the further \(R^{-1}\), giving \(O_{f,\epsilon}(R^{-125/256+\epsilon})\). Neither statement controls the full varying cuspidal family.
