"""Parameter coverage for a one-coordinate thickness gain, with both teams' rules."""
from fractions import Fraction as F
from pathlib import Path
import sys
import importlib.util

def load(label, path):
    spec=importlib.util.spec_from_file_location(label,path)
    mod=importlib.util.module_from_spec(spec)
    sys.modules[label]=mod
    spec.loader.exec_module(mod)
    return mod

here=Path(__file__).resolve().parent
neighbor=load('joint7',sys.argv[1] if len(sys.argv)>1 else here.parent/'slices-c2891c'/'verify-3985-6437.py')
strip=load('previous_strip',sys.argv[2] if len(sys.argv)>2 else here/'verify-strip-cover.py')
U,V=strip.U,strip.V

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
    ga,gd=2*a-2*s,2*d-2*s
    checks=[]
    for gamma in (ga,gd):
        noise=10*j+3*gamma-2*s-z
        checks.extend([15*j+6*gamma-7*s,2*gamma+3*j-s,j-s,2*s+gamma+2*j-z])
        for ell in (j,j+noise/5):
            need=4*ell+ga-z
            # All rules apart from the last determinant-thickness condition are retained.
            checks.extend([ell-s,9*ell+4*gamma-5*s,4*ell+gd-z])
            checks.extend([need-a,need-d,need+j-a-d])
    return checks

def new_rule(rho):
    common,_,_,_,standing,_,_=strip.upstream.build(U,V,rho)
    return common+standing+tests(U,V,rho)

def leftover(rho):
    result=neighbor.uncovered(rho)
    return neighbor.subtract(result,new_rule(rho))

def monotonicity():
    for variable,flags in [('a',dict(a=0,d=0,e=0,s=0)),('d',dict(d=0,e=0,s=0)),
                           ('e',dict(d=0,e=0,s=0)),('s',dict(s=0)),('rho',{})]:
        def terms(t):
            args=flags.copy()
            rho=F(0)
            if variable=='rho':
                rho=F(t)
            else:
                args[variable]=F(t)
            return tests(F(0),F(0),rho,**args)
        slopes=[v-u for u,v in zip(terms(0),terms(1))]
        print(variable,min(slopes),max(slopes))
        assert (max(slopes)<0 if variable=='rho' else min(slopes)>=0)

if __name__=='__main__':
    monotonicity()
    target = F(1583,6647)
    uv = F(266,391), F(678,6647)
    assert not leftover(target)
    assert leftover(target-F(1,10**10))
    active = [i for i,f in enumerate(new_rule(target)) if f(uv)==0]
    assert active == [28]
    print('covered',target,'squared-radius exponent',(1+target)/2,'critical',*uv)
