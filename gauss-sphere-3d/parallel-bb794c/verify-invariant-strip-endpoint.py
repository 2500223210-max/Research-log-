"""Strict-with-epsilon certificate for the conservative invariant-strip endpoint."""
from fractions import Fraction as F
import importlib.util
from pathlib import Path
from types import FunctionType
import sys

here=Path(__file__).resolve().parent
source=here/'verify-invariant-strip.py'
if not source.is_file():
    source=here.parent/'root_notes'/'verify-invariant-strip.py'
spec=importlib.util.spec_from_file_location('root_invariant_strip',source)
root=importlib.util.module_from_spec(spec);spec.loader.exec_module(root)
r=F(7577,31817)
v0=tuple(F(n,31817) for n in (96,544,192))
root.witnesses = [v0]+[tuple(F(n,10**6) for n in row) for row in [
 (3638,15315,5057),(3604,14704,5778),(3316,14852,5688),
 (3772,14531,5732),(3786,14009,6006),(3621,15175,5224)]]
polys,count,worst=root.test(r)
assert worst[0]==0
pt=tuple(F(n,31817) for n in (21574,3210))
assert [i for i,x in enumerate(root.new_rows(*pt,r,widths=v0)) if x==0]==[1,2,24,27,34]
assert max(root.new_rows(*pt,r,widths=v0))==0
print('closed endpoint',r,'squared radius exponent',(1+r)/2,'vertices',count)

# Use the same widths chosen at each vertex at BOTH endpoints of the eta interval.
# This proves feasibility throughout by affine interpolation, with strict slack for every eta>0.
original_new=root.new_rows
eta=F(1,10**6)
def shifted_variables(*args,**kwargs):
    s,d,e,a,w,b,p,j,z=root.variables(*args,**kwargs)
    return s,d,e,a,w,b,p,j-eta,z
local=dict(original_new.__globals__)
local['variables']=shifted_variables
shifted=FunctionType(original_new.__code__,local,original_new.__name__,original_new.__defaults__)
def two_endpoints(u,v,rho,delta,widths):
    old=original_new(u,v,rho,delta,widths)
    x,f,h=widths
    new=shifted(u,v,rho,delta,(x,f,h+eta/2))
    # Feasible width witnesses for exact zero loss must ALSO be strictly feasible after the shrink.
    # An infeasible closed row is made positive in the max-score used by root.test.
    return new+[F(1) if a>0 else F(-1) for a in old]
root.new_rows=two_endpoints
polys,count,worst=root.test(r)
assert worst[0]<0
print('simultaneous strict endpoint at j-eta, h+eta/2; eta=',eta,'largest residual',worst[0])
