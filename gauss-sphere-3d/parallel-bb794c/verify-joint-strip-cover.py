"""Independent exact vertical sweep of the two teams' seven closed rules.

In a repo checkout run without arguments. Alternatively give the neighboring
seven-rule script and this team's verify-strip-cover.py, in that order.
"""
from fractions import Fraction as F
from itertools import combinations
import importlib.util
from pathlib import Path
import sys

def load_file(label, path):
    spec = importlib.util.spec_from_file_location(label, path)
    mod = importlib.util.module_from_spec(spec)
    sys.modules[label] = mod
    spec.loader.exec_module(mod)
    return mod

here = Path(__file__).resolve().parent
neighbor_path = sys.argv[1] if len(sys.argv) > 1 else here.parent/'slices-c2891c'/'verify-3985-6437.py'
strip_path = sys.argv[2] if len(sys.argv) > 2 else here/'verify-strip-cover.py'
neighbor = load_file('slices_joint_certificate', neighbor_path)
strip = load_file('our_strip_certificate', strip_path)
impl = strip.upstream

def plane_tuple(f):
    return f.u, f.v, f.c

def section(rules, u):
    intervals = []
    for forms in rules:
        lo, hi = F(0), u
        for f in forms:
            intercept = f.u*u + f.c
            if f.v > 0:
                hi = min(hi, -intercept/f.v)
            elif f.v < 0:
                lo = max(lo, -intercept/f.v)
            elif intercept > 0:
                break
            if hi < lo:
                break
        else:
            intervals.append((lo, hi))
    reached = F(0)
    for lo, hi in sorted(intervals):
        if lo > reached:
            return (reached+lo)/2
        reached = max(reached, hi)
    if reached < u:
        return (reached+u)/2
    return None

def audit(rho):
    rules = dict(neighbor.conditions(rho))
    assert sorted(map(plane_tuple,rules['ratio strip'])) == sorted(map(plane_tuple,strip.rule(rho)))
    forms = list(rules.values())
    edges = [e for region in forms for e in impl.piece(region)]
    cuts = {F(0), F(1)}
    for a,b,_ in edges:
        cuts.update([a[0],b[0]])
    for (a,b,f),(c,d,g) in combinations(edges,2):
        xy = impl.cross(f,g)
        if xy is not None and a <= xy <= b and c <= xy <= d:
            cuts.add(xy[0])
    cuts = sorted(cuts)
    grid = sorted(set(cuts) | {(x+y)/2 for x,y in zip(cuts,cuts[1:])})
    for u in grid:
        v = section(forms,u)
        if v is not None:
            assert all(any(f((u,v))>0 for f in reg) for reg in forms)
            return len(grid), (u,v)
    return len(grid), None

if __name__ == '__main__':
    target = F(1533,6437)
    n, hole = audit(target)
    assert hole is None
    print('covered radius increment',target,'squared radius',(1+target)/2,'tested vertical fibers',n)
    n, hole = audit(target-F(1,10**10))
    assert hole is not None
    print('uncovered below target, exact witness',hole)
