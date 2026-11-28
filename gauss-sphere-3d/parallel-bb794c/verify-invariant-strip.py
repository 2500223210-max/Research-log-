"""Exact six-parameter check for the curved strip cut by the first inverse coefficient.

Run beside verify-anisotropic-joint.py with the same optional neighboring certificate.
An optional second argument gives rho as a rational or finite decimal.
"""
from fractions import Fraction as F
import importlib.util
from pathlib import Path
import sys


here = Path(__file__).resolve().parent
source = here / "verify-anisotropic-joint.py"
if not source.exists():
    source = here.parent / "team_arithmetic" / source.name
spec = importlib.util.spec_from_file_location("anisotropic_inputs", source)
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
geo = previous.old
polygon = geo.old
U, V = geo.U, geo.V
prior = F(3661,15373)
rho = F(sys.argv[2]) if len(sys.argv)>2 else F(236,991)
default_widths = tuple(F(n, 15373) for n in (78,236,38))


def variables(u,v,rho,deficit=(0,0,0,0)):
    ds, dd, de, da = deficit
    s = u-2*rho-ds
    k = 2+2*v-2*u
    b = v+k+s-u
    g = (3*s+k-2*u)/2
    d,e = 2*g-dd,4*g-de
    w = k+d+e-b
    p = 4*g+w/2-b
    a = 2*p-da
    j,z = a+4*p+b-2*s-e, w+a-s
    return s,d,e,a,w,b,p,j,z


def new_rows(u,v,rho,deficit=(0,0,0,0),widths=default_widths):
    width_x,width_f,loss=widths
    s,d,e,a,w,b,p,j,z = variables(u,v,rho,deficit)
    jp = j+loss
    gt,gc = 2*d-2*s,2*a-2*s
    gb = gc-width_f
    rows = [d-a,gt-gc-width_x+width_f-loss,width_x+width_f+j-a-d,
            width_f-a,width_f-d,-j,jp-s,
            s+jp+width_x-z,4*p+loss+width_x-e-w+b,
            4*p+loss+width_x-w+s,2*jp-z,-width_x,-width_f,-loss,width_x+loss-width_f]
    for gamma in (gt,gc):
        rows += [gamma+jp,2*gamma+3*jp-s,2*s+gamma+2*jp-z,
                 15*j+6*gamma-7*s]
        for window in (j,j+(10*j+3*gb-2*s-z)/5):
            rows += [window-s,9*window+4*gamma-5*s,4*window+gb-z]
    return rows


def old_terminal(u,v,rho,deficit=(0,0,0,0)):
    s,d,e,a,*_ = variables(u,v,rho,deficit)
    return previous.extra_tests(u,v,rho,s=s,d=d,e=e,a=a)


# These rational witnesses suffice for all encountered vertices at rho=236/991.
# They may be interpolated separately on each convex polytope of actual dyads.
witnesses = [tuple(F(y,10**6) for y in x) for x in (
    (3075,16914,5958),(3346,14882,5645),(3606,14748,5727),(3622,15175,5225),
    (3637,15300,5074),(3758,14591,5684),(3771,14119,5932))]


def test(rho):
    zero,one = F(0),F(1)
    remaining=[[(zero,zero),(one,zero),(one,one)]]
    for _,rows in previous.neighbor.conditions(rho):
        remaining=polygon.subtract(remaining,rows)
    common,_,_,_,standing,_,_ = geo.build(U,V,rho)
    assert all(row(pt)<=0 for poly in remaining for pt in poly for row in common+standing)
    forms = old_terminal(U,V,rho)
    base = old_terminal(zero,zero,rho)
    drops=[]
    for i in range(4):
        changed=old_terminal(zero,zero,rho,tuple(one if j==i else zero for j in range(4)))
        drops.append([x-y for x,y in zip(base,changed)])
    assert min(min(row) for row in drops)>0
    count=0
    worst=None
    for poly in remaining:
        for index,form in enumerate(forms):
            if max(form(pt) for pt in poly)<=0:
                continue
            exposed=polygon.halfplane(poly,-form)
            for pt in exposed:
                slack=form(pt)
                for coord in range(-1,4):
                    delta=[zero]*4
                    if coord>=0:
                        delta[coord]=slack/drops[coord][index]
                    rows=min((new_rows(*pt,rho,delta,widths) for widths in witnesses),key=max)
                    for i,value in enumerate(rows):
                        if worst is None or value>worst[0]:
                            worst=(value,i,pt,delta,index)
                    count+=1
    return len(remaining),count,worst


if __name__=="__main__":
    polygons,cases,worst=test(rho)
    print("rho",rho,"squared-radius exponent",(1+rho)/2)
    print("outer polygons",polygons,"six-parameter vertices",cases)
    if worst:
        print("largest affine residual",worst[0],float(worst[0]),"row",worst[1])
        assert worst[0]<0, worst
