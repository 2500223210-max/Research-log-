"""Exact linear certificate for the four-variable terminal in the arithmetic draft."""
from fractions import Fraction as F
from itertools import combinations


def evaluate(form, u, i):
    return form[0] + form[1] * u + form[2] * i


def vertices(forms):
    ans = set()
    for (a,b,c), (d,e,f) in combinations(forms, 2):
        det = b*f - c*e
        if det:
            u, i = (c*d - a*f)/det, (a*e-b*d)/det
            if all(evaluate(x, u, i) >= 0 for x in forms):
                ans.add((u, i))
    return sorted(ans)


for rho,kappa,lam in [(F(23,96),F(13,84),F(55,84)),(F(13,54),F(1,6),F(2,3))]:
    nu = 1-kappa-lam
    G = 1-4*rho
    switch = 2*rho+6*G
    assert switch == 4-10*rho-4*G/nu
    # Variables are u and i. Each form denotes an affine expression >= 0.
    forms = [(-rho,F(0),F(1)),(F(0),F(1,2),F(-1)),
             (-(2-6*rho),F(1),F(0)),(4-4*rho,F(-3),F(-2)),
             (1-3*rho,F(0),F(-1))]
    for branch, constraint in [('single',(switch,F(-1),F(0))),
                               ('double',(-switch,F(1),F(0)))]:
        values=[]
        for u,i in vertices(forms+[constraint]):
            v=u/2-i
            s=u-2*rho
            g=1-i-3*rho
            b=2-3*i-u/2-2*rho
            k0=2+2*v-2*u
            if branch=='single':
                slack=[s-2*g,k0-2*g,nu*b-2*kappa*(i-rho)-2*g]
            else:
                slack=[s-6*g,3*b-20*g,k0-b-2*g,s+2*b-k0-8*g,
                       -(k0+6*g-b+2*(s+v-u))]
            values.append(slack)
        print(rho, branch, 'slack minima',*[str(min(row[j] for row in values)) for j in range(len(values[0]))])
        assert all(t>=0 for row in values for t in row)
