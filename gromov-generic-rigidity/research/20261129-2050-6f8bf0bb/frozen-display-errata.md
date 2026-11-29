# Display corrections to three frozen research notes

Some displayed formulas in three earlier files lost TeX characters during transfer. The following readings refer to the frozen Git blobs; they leave the version boundaries visible.

*arbitrary-leaf-directions.md*, f20878264224b26d5259fb8c5808de476911396b. Write e(u)=(du,A∂²u), with E spanned by the e(Fᵃ). The diagonal rows give
$$
 V_{ii}=\sum_b a_b W^b_{ii}\pmod {O(|x|^{D-1})},\qquad
 \sum_b[\partial_{jj}(a_bW^b_{ii})-\partial_{ii}(a_bW^b_{jj})]=0
 \pmod {O(|x|^{D-3})}.
$$
The chosen term and the multiplier on a coefficient are
$$
 W^b=x_p^3x_s^6\Bigl(1+\sum_{h\ne p,s}x_h^9\Bigr),\qquad
 \gamma_i(\gamma_i-1)\beta_j(\beta_j-1+2\gamma_j)
 -\gamma_j(\gamma_j-1)\beta_i(\beta_i-1+2\gamma_i).
$$

*displaced-flat-majorization.md*, c14cd8e690625d7a874d1a0d927a3234919c985f. The estimating formulas are
$$
 h^{-1}\sum_i(y-A_i)_+\le \max_{z\ge0}(yz-cz^{3/2})+O(h^{-1/2})
 =y^3/6+O(h^{-1/2}),\qquad
 h^{-1}\sum_i\phi_\epsilon(A_i)\le \int_0^u x\phi_\epsilon(x)\,dx+o(1).
$$
The exponential bound reads
$$
 \exp\!\left(h\left[-kC+\int_0^u x\phi_\epsilon(x)\,dx
 +\log\!\left(\tfrac12\int_0^2 e^{kx-\phi_\epsilon(x)}\,dx\right)+o(1)\right]\right).
$$
The final bound is
$$
 \limsup_{h\to\infty}\delta(h)/h^{3/2}
 \le [\log 2-1/2+u^2/4-ku^3/6+\log Z]/k .
$$

*six-eighteen-first-order.md*, 4fa08d9ad5280ea9b9df79b0ee64b8ca0c9956f2. The two displays should read
$$
 T_C=\sum_{i\in C}\frac{v_i^{\otimes2}}{\prod_{j\in C,\,j\ne i}(i-j)}
             \prod_{j\in C,\,j\ne i}\ell_j,\qquad
 \sum_p(\eta^T W_p\tau)\,p^T T(\tau+p)p=0 .
$$
