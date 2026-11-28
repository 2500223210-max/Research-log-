"""Exact cover for a thin strip in log(t/c^(4/3)) and all inner endpoints."""
from fractions import Fraction as F
from pathlib import Path
import importlib.util
import sys


path=Path(__file__).with_name("verify-padic-cover.py")
spec=importlib.util.spec_from_file_location("padic_inputs",path)
upstream=importlib.util.module_from_spec(spec)
sys.modules[spec.name]=upstream
spec.loader.exec_module(upstream)
U,V=upstream.U,upstream.V
target=F(99,415)


def tests(u,v,rho,s=None,d=None,e=None,a=None):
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
    out=[]
    for q in (d,a):
        gamma=2*q-2*s
        need=(15*j+6*gamma-7*s)/4
        noise=10*j+3*gamma-2*s-z
        out.extend([2*gamma+3*j-s,j-s,2*s+gamma+2*j-z])
        # If need<=0, no strip is needed. The old standing conditions
        # cover beta=0. The tests below check the positive part when active.
        out.extend([need-a,need-d,j+need-a-d,2*a-2*d+need])
        for ell in (j,j+noise/5):
            out.extend([ell-s,9*ell+4*gamma-5*s,4*ell+gamma-z])
    return out


def rule(rho):
    common,_,_,_,standing,_,_=upstream.build(U,V,rho)
    return common+standing+tests(U,V,rho)


def coverage(rho):
    return upstream.covered(rho,extra_rules=[rule(rho)])[0]


def check_slopes():
    stages=[('a',dict(s=0,d=0,e=0,a=0)),('d',dict(s=0,d=0,e=0)),
            ('e',dict(s=0,d=0,e=0)),('s',dict(s=0)),('rho',{})]
    for name,fixed in stages:
        def row(off):
            opt=dict(fixed)
            rho=F(0)
            if name=='rho': rho=F(off)
            else: opt[name]=F(off)
            return tests(F(0),F(0),rho,**opt)
        slopes=[b-a for a,b in zip(row(0),row(1))]
        assert max(slopes)<0 if name=='rho' else min(slopes)>=0
        print(name,min(slopes),max(slopes))


if __name__=='__main__':
    check_slopes()
    assert coverage(target)
    assert not coverage(target-F(1,10**10))
    uv=F(271,415),F(73,830)
    assert [i for i,f in enumerate(tests(U,V,target)) if f(uv)==0]==[5]
    print('covered',target,'X',(1+target)/2,'critical',*uv)
    def ideal_rule(rho):
        common,_,_,_,standing,_,_=upstream.build(U,V,rho)
        return common+[standing[0]]
    ideal=F(83,348)
    assert upstream.covered(ideal,extra_rules=[ideal_rule(ideal)])[0]
    below=ideal-F(1,10**10)
    assert not upstream.covered(below,extra_rules=[ideal_rule(below)])[0]
    print('ideal full-set spacing benchmark',ideal,(1+ideal)/2)

