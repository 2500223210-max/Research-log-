"""Exact certificate for the r shift after one-axis Poisson."""
from fractions import Fraction as F
from check_sharp_spacing import base, remaining as curvature_remaining


def extra(rho):
    u=base.Form(u=F(1))
    v=base.Form(v=F(1))
    s=u-2*rho
    k=2+2*v-2*u
    b=v+k+s-u
    g=(k+s)/2-2*rho
    d,e=2*g,4*g
    w=k+d+e-b
    p=4*g+w/2-b
    return [
        -s, v/2-rho, 2*g-s, 4*g-b, F(1,100)-k+b,
        5*d-3*s, 10*p-3*e, 4*p-s-d, 8*g-b, 2*p-w+e,
        4*p-s-d-2*e+b, w+2*p-e+2*(e-b),
        w+2*p-e+2*(s+v-u),
    ]


def rem(rho):
    return base.subtract(curvature_remaining(rho),extra(rho))


if __name__=='__main__':
    left,right=F(23,100),F(24,100)
    for _ in range(35):
        mid=(left+right)/2
        if rem(mid):
            left=mid
        else:
            right=mid
    rho=right.limit_denominator(100000)
    point=[x.limit_denominator(100000) for x in rem(left)[0][0]]
    print(rho,(1+rho)/2,point)
    print([(i, form(point)) for i,form in enumerate(extra(rho)) if form(point)==0])
    assert not rem(rho)
    assert rem(rho-F(1,10**10))
