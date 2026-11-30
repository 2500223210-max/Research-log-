"""Check the real algebraic bend of the full four-variable, nine-target graph.

Parameter a=tan(theta/4) makes every entry rational. Both ends use this same
coordinate change and the comparison of second derivatives divides by dt/da.
"""
from itertools import combinations_with_replacement

import sympy as sp


x, y, a, b = sp.symbols("x y a b", real=True)
axes = x, y, a, b
c_half = (1 - a**2) / (1 + a**2)
s_half = 2*a / (1 + a**2)
c = sp.factor(c_half**2 - s_half**2)
s = sp.factor(2*c_half*s_half)
t = sp.cancel(s/c)
rho = 1/c
v = [
    rho * (c**2 - s**2) / sp.sqrt(5),
    rho * 2*c*s / sp.sqrt(5),
    2*rho*c_half / sp.sqrt(5),
    -2*rho*s_half / sp.sqrt(5),
]
v = [sp.factor(value) for value in v]
# The original last four coordinates are Bx, By, ABx, ABy.
old = sp.Matrix([x, y, t, b, t*x*y, b*x, b*y, t*b*x, t*b*y])
bend = []
for i in (0, 2):
    bend.extend([b*(x*v[i] - y*v[i+1]), b*(y*v[i] + x*v[i+1])])
new = sp.Matrix([*old[:5], *bend])
f = old.jacobian(axes)
g = new.jacobian(axes)

# Keep each fixed source polynomial coefficient separate while simplifying the
# one-variable rational functions. The factors sqrt(5) cancel in the metric.
def coeffs_vanish(expression):
    terms = sp.Poly(expression, x, y, b).terms()
    return all(sp.cancel(coeff) == 0 for _, coeff in terms)

for i, j in combinations_with_replacement(range(4), 2):
    assert coeffs_vanish(g[:, i].dot(g[:, j]) - f[:, i].dot(f[:, j]))
print("All ten ordinary metric slots agree identically on the rational cover.")

dt = sp.factor(t.diff(a))
def deriv_t(value):
    return sp.factor(value.diff(a)/dt)

second_old = [deriv_t(deriv_t(value)) for value in old]
assert all(value == 0 for value in second_old)
d2v = [deriv_t(deriv_t(value)) for value in v]
d2g2 = sum(value**2 for value in d2v) * b**2 * (x**2 + y**2)
assert coeffs_vanish(d2g2 - 9*b**2*(x**2 + y**2)/(4*(1+t**2)**3))
print("At x=y=A=B=1, the old AA row is zero; the new squared length is 9/16.")

