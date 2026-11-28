# A compulsory real characteristic line for a one-sided projective core

Let X=RP^{n−1} be a one-sided hypersurface in an n-manifold M with normal line λ the tautological line on X. Consider any immersion of a neighborhood into oriented R^N, N=n(n+1)/2. Let ν be its normal bundle of rank q=n(n−1)/2; the argument applies more generally to a bundle map II:Sym²TM→ν whenever TM⊕ν is trivial. Write d=n−1, a=w₁(λ). No second fundamental form surjectivity is assumed.

For a covector ξ define the characteristic polynomial

    p(ξ)=det[S↦(II(S), S ξ): Sym²TM→ν⊕TM].

It is homogeneous of degree n and has coefficient orientation line P=det(ν⊕TM)⊗det(Sym²TM)*. Since the ambient is oriented and det(Sym²TM)=(det TM)^{n+1}, w₁(P)=(n+1)w₁(TM). On X, TX⊕1=nλ and TM|X=TX⊕λ, giving w₁(P)=(n+1)²a=(n+1)a modulo two.

Consider π:Y=P(T*X)→X. Let L be its tautological fibre line, b=w₁(L), and E=π*λ⊕L⊂π*T*M|X using any metric splitting. The coefficient of degree j in L and n−j in λ in p|E is a section of a line with first Stiefel–Whitney class

    w₁(P)+(n−j)a+jb  =  a  if j is even, and b if j is odd.

Thus the entire restriction p|E is a section of a rank-(n+1) bundle with top class a^{floor(n/2)+1} b^{ceil(n/2)}. The projective bundle theorem makes 1,b,…,b^{d−1} a basis over H*(X;F₂). This class is nonzero for n≥4. Consequently, at some x∈X and some nonzero tangent covector ζ, the whole **real projective line** P(span(dt,ζ)) is contained in the characteristic variety. Here dt denotes any local conormal generator and the statement has no sign choice.

## Common stress on the whole line for most n

On Y use the base metric to form H=ker L⊂π*TX; H⊕L=π*TX. By Sym²(H⊕L⊕1)=Sym²(nλ)=N·1 and tensor identities, in real KO:

    [ν]−[Sym²H] = [TX⊗L]+1−λ.

The left side has virtual rank d. If II:Sym²H→ν were injective throughout Y, its cokernel would have rank d and its degree n class would vanish. In fact

    w_n(ν−Sym²H) = a w_d((TX⊗L)⊗λ).

This uses w(ν−Sym²H)=w(TX⊗L)/(1+a) and the real top-class twist identity. Let χ(t)=Σ_{j=0}^{d} binom(n,j) a^j t^{d−j} be the Stiefel–Whitney polynomial of TX. Then w_d((TX⊗L)⊗λ)=χ(a+b), and χ(b)=0 by the projective-bundle relation. As a polynomial over F₂,

    χ(a+b)=(b^n+a^n)/(a+b)=Σ_{j=0}^{n−1}a^j b^{n−1−j}.

Subtract χ(b) and multiply by a. Since a^n=0, the result is

    Σ_{1≤j≤n−2, binom(n,j) even} a^{j+1} b^{n−1−j}.

The displayed terms are independent in the projective-bundle basis. For n≥4 this class is nonzero unless n=2^r−1: a zero binary digit below the leading one supplies j a power of two with binom(n,j) even, and j≤n−2. Thus, for these n, some x and L admit a *single* nonzero stress S∈Sym²H with II(S)=0. Both the core conormal and L annihilate S, giving the characteristic line with constant kernel vector.

These statements are topological requirements on formal second fundamental forms and give no non-embedding theorem by themselves. A common stress supported in H may have mixed signature.
