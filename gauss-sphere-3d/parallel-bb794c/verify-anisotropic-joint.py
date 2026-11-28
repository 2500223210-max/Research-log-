"""Exact joint certificate for the two unequal ratio strips.

By default the other group's seven-rule baseline is read from the sibling
slices-c2891c directory in the repository. A local copy's path may instead
be supplied as the first argument. No scientific packages are needed.
"""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import importlib.util
import sys


here=Path(__file__).resolve().parent


def load_module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    mod=importlib.util.module_from_spec(spec)
    sys.modules[name]=mod
    spec.loader.exec_module(mod)
    return mod


old=load_module("padic_geometry_certificate",here/"verify-padic-cover.py")
source=(Path(sys.argv[1]) if len(sys.argv)>1
        else here.parent/"slices-c2891c"/"verify-3985-6437.py")
neighbor=load_module("other_teams_seven_rules",source)


def extra_tests(u,v,rho,s=None,d=None,e=None,a=None,equal=False):
    if s is None: s=u-2*rho
    k=2+2*v-2*u
    b=v+k+s-u
    g=(3*s+k-2*u)/2
    if d is None: d=2*g
    if e is None: e=4*g
    w=k+d+e-b
    p=4*g+w/2-b
    if a is None: a=2*p
    j=a+4*p+b-2*s-e
    z=w+a-s
    budget=a+d-j
    gamma_t,gamma_c=2*d-2*s,2*a-2*s
    caps=(a,d,e+w-b-4*p,w-s-4*p)
    tests=[]
    for gamma in (gamma_t,gamma_c):
        tests.extend([2*gamma+3*j-s,j-s,2*s+gamma+2*j-z])
        if equal:
            lower=[gamma-cap for cap in (*caps,budget/2)]
        else:
            lower=[q-cap for q in (gamma_t,gamma_c) for cap in (*caps,budget)]
            lower.append((gamma_t+gamma_c-budget)/2)
        for tilde in lower:
            tests.append(15*j+2*gamma+4*tilde-7*s)
            for length in (j,j+(10*j+3*tilde-2*s-z)/5):
                tests.extend([length-s,9*length+2*gamma+2*tilde-5*s,
                              4*length+tilde-z])
    return tests


def box_rule(rho,equal):
    common,_,_,_,standing,_,_=old.build(old.U,old.V,rho)
    return common+standing+extra_tests(old.U,old.V,rho,equal=equal)


def section(rules,u):
    intervals=[]
    for tests in rules:
        lo,hi=F(0),u
        for f in tests:
            val=f.u*u+f.c
            if f.v>0: hi=min(hi,-val/f.v)
            elif f.v<0: lo=max(lo,-val/f.v)
            elif val>0: break
            if lo>hi: break
        else: intervals.append((lo,hi))
    top=F(0)
    for lo,hi in sorted(intervals):
        if lo>top: return (top+lo)/2
        top=max(top,hi)
    return None if top>=u else (top+u)/2


def audit(rho,equal):
    rules=[rule for _,rule in neighbor.conditions(rho)]+[box_rule(rho,equal)]
    edges=[edge for rule in rules for edge in old.piece(rule)]
    cuts={F(0),F(1),*(p[0] for x,y,_ in edges for p in (x,y))}
    for (x,y,f),(z,w,h) in combinations(edges,2):
        point=old.cross(f,h)
        if point is not None and x<=point<=y and z<=point<=w:
            cuts.add(point[0])
    cuts=sorted(cuts)
    grid=sorted(set(cuts)|{(x+y)/2 for x,y in zip(cuts,cuts[1:])})
    for u in grid:
        v=section(rules,u)
        if v is not None:
            assert all(any(f((u,v))>0 for f in rule) for rule in rules)
            return len(grid),(u,v)
    return len(grid),None


def slopes(equal):
    stages=[('a',dict(s=0,d=0,e=0,a=0)),('d',dict(s=0,d=0,e=0)),
            ('e',dict(s=0,d=0,e=0)),('s',dict(s=0)),('rho',{})]
    for name,fixed in stages:
        def row(offset):
            options=dict(fixed)
            rho=F(0)
            if name=='rho': rho=F(offset)
            else: options[name]=F(offset)
            return extra_tests(F(0),F(0),rho,equal=equal,**options)
        deriv=[b-a for a,b in zip(row(0),row(1))]
        assert max(deriv)<0 if name=='rho' else min(deriv)>=0
        print(name,min(deriv),max(deriv))


if __name__=='__main__':
    for equal,target in ((True,F(3491,14659)),(False,F(3661,15373))):
        slopes(equal)
        count,gap=audit(target,equal)
        assert gap is None
        assert audit(target-F(1,10**10),equal)[1] is not None
        print('equal' if equal else 'unequal','rho',target,'X',(1+target)/2,'fibers',count)
    pt=(F(10430,15373),F(1554,15373))
    target=F(3661,15373)
    tight=[name for name,rs in neighbor.conditions(target) if max(f(pt) for f in rs)==0]
    assert tight==['I','dual-index shift with first correction']
    assert max(f(pt) for f in box_rule(target,False))==0
