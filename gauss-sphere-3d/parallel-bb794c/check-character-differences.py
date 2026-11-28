from cmath import exp, pi
from itertools import combinations_with_replacement

def legendre(x, p):
    if x % p == 0:
        return 0
    return 1 if pow(x, (p-1)//2, p) == 1 else -1

def local_character_sums():
    tested = 0
    for p in (3, 5, 7, 11, 13, 17, 19):
        ep = [exp(2j*pi*x/p) for x in range(p)]
        inv2, inv4 = pow(2,-1,p), pow(4,-1,p)
        for h in range(1,p):
            for m in range(1,p):
                exact = sum(legendre(x*(x+h),p)*ep[m*x%p] for x in range(p))
                z = (m*h*inv4)**2 % p
                kl = sum(ep[(v+z*pow(v,-1,p))%p] for v in range(1,p))
                assert abs(exact-ep[-m*h*inv2%p]*kl) < 1e-9
                tested += 1
    return tested

def check_square_degeneracy():
    tested = 0
    for p in (3,5,7,11):
        for order in range(1,6):
            for steps in combinations_with_replacement(range(p), order):
                multiplicity = [0]*p
                multiplicity[0] = 1
                for h in steps:
                    multiplicity = [multiplicity[x]+multiplicity[(x-h)%p] for x in range(p)]
                assert all(x%2==0 for x in multiplicity) == (0 in steps)
                tested += 1
    return tested

print(f"{local_character_sums()} Kloosterman identities checked")
print(f"{check_square_degeneracy()} prime and shift multisets checked")
