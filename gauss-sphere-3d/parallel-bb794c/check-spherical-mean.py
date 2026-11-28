"""Check the exact spherical comparison by quadrature of the Jacobi weight."""
from math import exp, pi, sqrt
from scipy.integrate import quad


def chi4(value):
    return 1 if value % 4 == 1 else -1


def rho(h):
    result, candidate, v = 1., 3, h
    while candidate*candidate <= v:
        if v % candidate == 0:
            result *= 1-chi4(candidate)/candidate
            while v % candidate == 0:
                v //= candidate
        candidate += 2
    if v > 1:
        result *= 1-chi4(v)/v
    return result


def weight(u):
    a = pi*u/sqrt(2.)
    if a < .45:
        dual = sum(exp(-pi*pi*(k+.5)**2/a) for k in range(4))
        return 1.-4*pi*dual**2/a
    q = sum((1 if k % 2 == 0 else -1)*exp(-a*k*k) for k in range(1, 20))
    return -4*q*(1+q)


def compare(t, d):
    r = sqrt(t*t-d)
    scale = sqrt(d)
    first = (d/(t+r))/scale
    last = (t+r)/scale
    total = 0.
    for h in range(1, int(21/first)+1, 2):
        a, b = first*h, min(21,last*h)
        total += rho(h)*quad(lambda u: weight(u)+2*weight(2*u), a,b,
                             epsabs=2e-13,epsrel=2e-13)[0]
    return scale*total, r


for t,d in [(7,3),(15,40),(19.5,12.25),(25,390),(51,117)]:
    observed, expected = compare(t,d)
    relative = abs(observed-expected)/expected
    assert relative < 1e-11
    print(t,d, f"{observed:.12f}", f"{expected:.12f}", f"{relative:.2e}")
