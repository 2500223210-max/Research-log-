"""Check the exact continuous marked integral and rational Bernoulli means."""
import math

import numpy as np
from scipy.integrate import quad

CATALAN = 0.91596559417721901505


def rho_table(limit):
    rho = np.zeros(limit + 1)
    rho[1::2] = 1.0
    prime = np.ones(limit + 1, dtype=bool)
    for p in range(2, limit + 1):
        if prime[p]:
            prime[2*p::p] = False
            if p % 2:
                rho[p::p] *= 1 - (1 if p % 4 == 1 else -1) / p
    return rho


def weight(x):
    argument = x / math.sqrt(2)
    if argument < 0.04:
        return 1.0
    if argument < 0.8:
        theta = 2 * sum(math.exp(-math.pi*(n+0.5)**2/argument) for n in range(5)) / math.sqrt(argument)
        return 1 - theta**2
    correction = 2 * sum((-1)**n*math.exp(-math.pi*argument*n*n) for n in range(1, 7))
    return -correction * (2 + correction)


def check_integral(t, d):
    s = math.sqrt(t*t-d)
    y = (t+s)/math.sqrt(d)
    rho = rho_table(math.ceil(22*y))
    def integrand(x):
        # For a given x=m/sqrt(d), admissible h satisfy x/Y <= h <= x*Y.
        return (weight(x)+2*weight(2*x))*rho[math.ceil(x/y):math.floor(x*y)+1].sum()
    breaks = sorted({0.0, 22.0} | {h/y for h in range(1,len(rho),2) if h/y<22} |
                    {h*y for h in range(1,len(rho),2) if h*y<22})
    ans = math.sqrt(d)*sum(quad(integrand,a,b)[0] for a,b in zip(breaks,breaks[1:]))
    print('integrated partition',t,d,ans,s)
    assert abs(ans-s) < 1.e-10


def check_means():
    height = 1000000
    rho = rho_table(height)
    h = np.arange(height+1)
    for q, ratio in [(1,1), (2,-.5), (3, .2), (4,-.125), (5,0), (9,1/45), (15,0)]:
        frac = h % q / q
        empirical = (rho*(frac**2-frac+1/6)).sum()/height
        expected = ratio/(12*CATALAN)
        print('Bernoulli mean',q,empirical,expected)
        assert abs(empirical-expected) < 5.e-6


if __name__ == '__main__':
    check_integral(7,8)
    check_integral(24,72)
    check_integral(31,1)
    check_means()
