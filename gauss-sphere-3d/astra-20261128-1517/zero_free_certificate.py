"""Verify partial zero-free-half-plane consequences with exact rational arithmetic."""
from fractions import Fraction as F
from signed_cover_certificate import u, v, initial, subtract

def uncovered(sigma,theta):
    t=2*theta-1
    regions=[initial]
    rules=[[u/2-t],[sigma*u-v-t],[1+sigma*v-u-t]]
    for k,l in [(F(1,14),F(11,14)),(F(1,30),F(13,15)),(F(1,6),F(2,3)),
                (F(1,62),F(57,62)),(F(13,84),F(55,84))]:
        rules.append([2*k+(l-2*k-F(1,2))*u+(1+2*k-l)*v-t])
    for k,l in [(F(13,84),F(55,84)),(F(1,6),F(2,3))]:
        val=((1-k-2*l)*u+(k+3*l-1)*v+2*k+2*l)/(2*(2*k+l+2))
        rules.append([v/2-t,(1+v-u)/2-t,val-t])
    p=u-2*t
    z=2+2*v-2*u
    d=2+3*v-3*u+p
    x=z+p
    g=x/2-2*t
    for L in (d,p):
        rules.append([-p,v/2-t,2*g-p,4*g-L,4*g-p,4*g-d,
                      10*g-(2*p+d+L-x),4*g-(x-p-L)])
    for rule in rules:regions=subtract(regions,rule)
    return regions

if __name__=='__main__':
    for sigma,theta in [(F(9,16),F(5,8)),(F(3,4),F(77,120)),(F(7,8),F(115,176))]:
        left=uncovered(sigma,theta)
        print(sigma,theta,'remaining regions:',len(left))
        if left:raise SystemExit(1)
