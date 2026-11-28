import sympy as s
a,b=s.symbols('a b')
q=-2*a+b
g11=-2*a+4*a*a+a*a*q
g12=a*b*(1+q)
g22=b-2*b*b+b*b*q
P=5+350*a-1533*a**2+2160*a**3-960*a**4
A=-a*(576*a**4-1620*a**3+32*a**2*b+1437*a**2+a*b-416*a-10)/3
D=a**3*(32*a+1)/3
print('residual',s.factor(g11*A.diff(a)+g12*(A.diff(b)+D.diff(a))+g22*D.diff(b)-A+D-P*g11))
checks=[P,2*P+2*a*(1-a)**2*P.diff(a),2*P-a*(1-a)*(3*a-2)*P.diff(a)]
from math import comb
for f in checks:
    p=s.Poly(f,a); n=p.degree()
    print('Sturm',p.count_roots(0,1),'endpoints',p.eval(0),p.eval(1))
    for k in [1,2,4,8,16,32,64]:
        lower=None
        for j in range(k):
            h=s.Poly(p.as_expr().subs(a,(a+j)/k),a)
            B=[sum(h.nth(t)*s.Rational(comb(i,t),comb(n,t)) for t in range(i+1)) for i in range(n+1)]
            low=min(B);lower=low if lower is None else min(lower,low)
        if lower>0:
            print('Bernstein pieces, min',k,lower)
            break
