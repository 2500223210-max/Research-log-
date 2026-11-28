"""Use finite-field lines and the explicit rational mass for independent checks."""
from fractions import Fraction
from math import gcd

def chi(m):
    return (0, 1, 0, -1)[m % 4]

def mass(m):
    """Stabilizer-weighted mass for m odd, on the even-trace quotient."""
    return Fraction(2-chi(m),4) * sum(chi(d)*(m//d) for d in range(1, m+1, 2) if m % d == 0)

def sigma(m):
    return sum(d for d in range(1, m+1) if m % d == 0)

def admissible(a, b, c, d, p):
    """A = [[a,b+ic],[b-ic,d]]. w=(1,x+iy), or w=(0,1)."""
    answer = int(b%p==0 and c%p==0 and d%(p*p)==0)
    for x in range(p):
        for y in range(p):
            aw0=(a+b*x-c*y,b*y+c*x)
            aw1=(b+d*x,-c+d*y)
            norm=a+2*(b*x-c*y)+d*(x*x+y*y)
            if not any(v % p for v in (*aw0,*aw1)) and norm % (p*p)==0:
                answer+=1
    return answer

def main():
    checks=0
    for p in [3,7,11]:
        for m in range(1,100,2):
            expected=mass(p*p*m)
            if m % p:
                expected+=p*mass(m)
            elif m % (p*p)==0:
                expected+=p*p*mass(m//(p*p))
            assert (1+p*p)*mass(m)==expected
            checks+=1
        for v in range(5):
            for u in [1,2,4]:
                for a in range(v+3):
                    k,h=p**a,u*p**(v+2-a)
                    # Congruence of diag(k,h) by [[1,z],[0,1]].
                    for x,y in [(0,0),(2,-1),(-3,2)]:
                        count=admissible(k+h*(x*x+y*y),x*h,y*h,h,p)
                        if min(a,v+2-a)==0:
                            expected=1
                        elif min(a,v+2-a)>=2:
                            expected=p*p+1
                        elif v==0:
                            expected=p+1
                        else:
                            expected=1
                        assert count==expected, (p,k,h,count,expected)
                        checks+=1
    for a in [5,13,17,25,29,37,41,53,61,65,85,125]:
        for m in range(1,80,2):
            if gcd(m,a)==1:
                assert mass(m*a)==sigma(a)*mass(m)
                checks+=1
    print(f'{checks} mass and explicit isotropic-line checks passed')
if __name__=='__main__':
    main()
