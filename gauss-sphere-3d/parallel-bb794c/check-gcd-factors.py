"""Check the local Euler factors counting lifts of a primitive Gaussian direction."""
from math import gcd, isqrt
from functools import lru_cache


@lru_cache(None)
def sums_two_squares(num):
    if num < 0:
        return []
    out = []
    for x in range(isqrt(num) + 1):
        y = isqrt(num - x*x)
        if x*x + y*y == num:
            out.append((x, y))
    return out


def primitive_lift_data(t, d, h, m, x, y):
    # c is any lift of M^{-1}(x+iy) mod H, b=(y_gauss-Mc)/H.
    inv = pow(m, -1, h) if h > 1 else 0
    cx, cy = x*inv % h, y*inv % h
    bx, by = (x-m*cx)//h, (y-m*cy)//h
    k, ell = (1+cx*cx+cy*cy)//h, (d+bx*bx+by*by)//m
    assert 2*t == h*ell + m*k + 2*(cx*bx+cy*by)
    return cx, cy, bx, by, k, ell


def direct(g, h, m, lift):
    cx, cy, bx, by, k, ell = lift
    return sum((h*(u*u+v*v)+2*(cx*u+cy*v)+k) % g == 0 and
               (m*(u*u+v*v)-2*(bx*u+by*v)+ell) % g == 0
               for u in range(g) for v in range(g))


def local(p, s, t, d, h, m, x, y):
    q, n = p**s, t*t-d
    if p == 2:
        return 2 if s == 1 and h % 2 else 0
    if h % p == 0:
        return sum((v*v+n) % q == 0 for v in range(q))
    alpha = t*h-m
    div = gcd(gcd(x, y), q)
    if alpha % div:
        return 0
    if div == q:
        chi4 = 1 if p % 4 == 1 else -1
        return (q//p)*(p-chi4)
    nx, ny, nq, na = x//div, y//div, q//div, alpha//div
    if (nx*nx+ny*ny) % p == 0:
        return div if na % p else 0
    return div * sum((v*v+nx*nx+ny*ny+na*na) % nq == 0 for v in range(nq))


def main():
    total = 0
    by_prime = {}
    for t in range(3, 19):
        for d in range(1, min(3*t, t*t-1)+1):
            for h in range(1, 7):
                for m in range(1, 7):
                    if gcd(h,m) != 1:
                        continue
                    for x,y in sums_two_squares(2*t*h*m-m*m-h*h*d):
                        lift = primitive_lift_data(t,d,h,m,x,y)
                        for p,s in ((2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(5,2),(7,1)):
                            value = local(p,s,t,d,h,m,x,y)
                            actual = direct(p**s,h,m,lift)
                            assert value == actual, (p,s,t,d,h,m,x,y,value,actual)
                            by_prime[p,s] = by_prime.get((p,s),0)+int(value>0)
                            total += 1
    print(total, "exact checks of prime power lift counts")
    print("positive counts by (prime, exponent):", by_prime)


if __name__ == "__main__":
    main()
