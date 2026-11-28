"""Exact six-point cover with symbolic monotonicity checks.

Run beside verify-post-poisson-spacing.py.  The only external inputs are
the older analytic rules from that script.  The convex pieces below are
computed by pairwise intersections of their defining half-planes.  Their
vertical union is then checked between exact intersections of polygon edges.
"""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import importlib.util
import sys


path = Path(__file__).with_name("verify-post-poisson-spacing.py")
spec = importlib.util.spec_from_file_location("post_poisson_inputs", path)
old = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = old
spec.loader.exec_module(old)
Form = old.Form
U, V = Form(u=F(1)), Form(v=F(1))
triangle = [-V, V-U, U-1]
target = F(565, 2368)


def build(u,v,rho,s=None,d=None,e=None,a=None,global_gap=False):
    if s is None: s = u-2*rho
    k = 2+2*v-2*u
    b = v+k+s-u
    g = (3*s+k-2*u)/2
    if d is None: d = 2*g
    if e is None: e = 4*g
    w = k+d+e-b
    p = 4*g+w/2-b
    if a is None: a = 2*p
    j = a+4*p+b-2*s-e
    z = w+a-s
    common = [-s,v/2-rho,2*g-s,4*g-b,F(1,100)-k+b,
              4*p-s,4*p-e-w+b,4*p-w+s,
              w+2*p-s+2*(e-b),w+2*p-s+2*(s+v-u)]
    c_only = [4*p-2*s-e+b,2*p+d-s]
    t_only = [6*p-2*s-e-d+b,2*p+d-s,2*d-s]
    farey = [4*p-2*s-e-d+b,6*p-3*s+d-e+b,8*p-3*s-e+b]
    standing = [j-a-d,j-s]
    curved = []
    conic = []
    for short in (d,a):
        gamma = 2*short-2*s
        standing.extend([j+gamma,2*short+2*j-z])
        curved.append(3*j+gamma-s)
        conic.extend([15*j+6*gamma-7*s,10*j+3*gamma-2*s-z,
                      2*gamma+3*j-s,j-s,2*s+gamma+2*j-z])
        if global_gap:
            conic.append(s+5*j+2*gamma-z)
    return common,c_only,t_only,farey,standing,curved,conic


def rules(rho,strict=F(0),global_gap=False):
    common,c,t,farey,standing,curved,conic=build(U,V,rho,global_gap=global_gap)
    return ([tests for _, tests in old.rules(rho)]
            + [common+extra for extra in (c,t,farey,standing+curved)]
            + [common+standing+[f+strict for f in conic]])


def cross(f,h):
    determinant = f.u*h.v-f.v*h.u
    if not determinant: return None
    return ((f.v*h.c-f.c*h.v)/determinant,
            (f.c*h.u-f.u*h.c)/determinant)


def piece(tests):
    bounds = triangle+tests
    vertices = set()
    for f,h in combinations(bounds,2):
        xy = cross(f,h)
        if xy is not None and all(k(xy)<=0 for k in bounds):
            vertices.add(xy)
    # zero-area pieces are unnecessary for covering a closed triangle
    if len(vertices)<3: return ()
    edges = []
    for f in bounds:
        if not(f.u or f.v): continue
        on = [pt for pt in vertices if f(pt)==0]
        if len(on)>1: edges.append((min(on),max(on),f))
    return tuple(edges)


def covered(rho,strict=F(0),global_gap=False):
    pieces = [edges for tests in rules(rho,strict,global_gap)
              if (edges:=piece(tests))]
    edges = [edge for poly in pieces for edge in poly]
    cuts = {F(0),F(1),*(pt[0] for x,y,f in edges for pt in (x,y))}
    for (x,y,f),(z,w,h) in combinations(edges,2):
        inter = cross(f,h)
        if inter is not None and x<=inter<=y and z<=inter<=w:
            cuts.add(inter[0])
    xs = sorted(cuts)
    for left,right in zip(xs,xs[1:]):
        x = (left+right)/2
        intervals = []
        for poly in pieces:
            ys = [-(f.u*x+f.c)/f.v for z,w,f in poly if z[0]<x<w[0]]
            if ys: intervals.append((min(ys),max(ys)))
        through = F(0)
        for lo,hi in sorted(intervals):
            if lo>through: return False,(x,(lo+through)/2)
            through = max(through,hi)
        if through<x: return False,(x,(through+x)/2)
    return True,None


def slope_table(global_gap=False):
    # Each stage releases all preceding coordinates to their upper endpoints.
    # Only the new inequalities are listed; common ones were checked upstream.
    names = ["j-a-d","j-s","j+gamma_d","2d+2j-z",
             "j+gamma_a","2a+2j-z"]
    for tag in ("d","a"):
        names.extend(f"{suff}_{tag}" for suff in
                     ("det6","det_noise","reference","j-s","local_noise"))
        if global_gap: names.append("global_noise_"+tag)
    stages = [("a",dict(s=0,d=0,e=0,a=0)),
              ("d",dict(s=0,d=0,e=0)),("e",dict(s=0,d=0,e=0)),
              ("s",dict(s=0)),("rho",{})]
    columns = []
    for name,overrides in stages:
        def row(offset):
            opts = dict(overrides)
            rho = F(0)
            if name=="rho": rho=F(offset)
            else: opts[name]=F(offset)
            # Use rational constants throughout, including division by 2.
            vals=build(F(0),F(0),rho,global_gap=global_gap,**opts)
            return vals[4]+vals[6]
        slopes = [b-a for a,b in zip(row(0),row(1))]
        if name!="rho": assert min(slopes)>=0,(name,slopes)
        else: assert max(slopes)<0,(name,slopes)
        columns.append(slopes)
    return list(zip(names,*columns))


if __name__=="__main__":
    critical=(F(21,32),F(53,592))
    for coarse in (True,False):
        for name,*coefficients in slope_table(coarse):
            print(name,*coefficients)
        assert covered(target,global_gap=coarse)[0]
        assert not covered(target-F(1,10**10),global_gap=coarse)[0]
        conic=build(U,V,target,global_gap=coarse)[6]
        assert [i for i,f in enumerate(conic) if f(critical)==0]==[1]
        print("adaptive gap" if not coarse else "common gap",
              "covered",target,"X",(1+target)/2,"critical",*critical)
