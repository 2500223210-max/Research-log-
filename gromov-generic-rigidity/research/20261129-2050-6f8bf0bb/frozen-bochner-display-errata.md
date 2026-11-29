# Display correction for positive-fourth-metric-gram.md

The frozen blob 75ae79adcfd3ddaf82ea94a94e0aecdba65cabb7 has damaged display delimiters and parentheses in the equation following “Apply Δ once to this identity and evaluate at p”. The correct equation is

$$
\begin{aligned}
2 A_0^{ab} A_0^{cd}\langle F_{iac},F_{jbd}\rangle
={}&(\Delta D^{uv})Q_{uvij}
+2 A_0^{ab}(\partial_aD^{uv})(\partial_b Q_{uvij})\\
&-A_0^{ab}\bigl(\langle R_{ia},F_{jb}\rangle+\langle F_{ia},R_{jb}\rangle\bigr).
\end{aligned}
$$

Indices a,b,c,d,u,v are summed where repeated in each term. The equation is evaluated at p using ordinary graph coordinates, constant Δ with coefficient A₀=A(p), D=A₀−A(x), R=ΔF and the signed ambient inner product. It follows by applying Δ to T_ij=D^{uv}Q_uvij, retaining both product-rule terms on the Hessian Gram and using D(p)=0. The frozen mathematical argument and its assumptions are otherwise unchanged.
