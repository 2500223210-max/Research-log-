"""Check the rational rule cover independently of polygon clipping, by vertical sections."""
from fractions import Fraction as F
from itertools import combinations
import importlib.util
import sys
from pathlib import Path

source = Path(__file__).with_name('verify-post-poisson-spacing.py')
if not source.exists():
    source = Path(__file__).resolve().parents[1] / 'team_arithmetic' / source.name
spec = importlib.util.spec_from_file_location('upstream_inputs', source)
upstream = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = upstream
spec.loader.exec_module(upstream)
Form = upstream.Form


def all_rules(target, mode):
    base = list(upstream.rules(target))
    u, v = Form(u=F(1)), Form(v=F(1))
    h = u-2*target
    k = 2+2*v-2*u
    b = v+k+h-u
    g = (3*h+k-2*u)/2
    d, e = 2*g, 4*g
    w = k+d+e-b
    p = 4*g+w/2-b
    common = [-h, v/2-target, 2*g-h, 4*g-b, F(1,100)-k+b,
              4*p-h, 4*p-e-w+b, 4*p-w+h,
              w+2*p-h+2*(e-b), w+2*p-h+2*(h+v-u)]
    # Require Y^2 mu <= const when a single shift coordinate is retained.
    single_c = [4*p-2*h-e+b, 4*p-h, 2*p+d-h]
    single_t = [6*p-2*h-e-d+b, 2*d-h, d+2*p-h]
    # testing each of the three possibilities for min(2p+d,h-d,h-2p)
    multi = [6*p-2*h-(2*p+d)-e+b, 6*p-2*h-(h-d)-e+b,
             6*p-2*h-(h-2*p)-e+b]
    a = 2*p
    gap = a+4*p+b-2*h-e
    phase = w+a-h
    curved = [gap-a-d,gap-h]
    for short in [a,d]:
        curved.extend([3*gap+2*short-3*h,gap+2*short-2*h,
                       2*short+2*gap-phase])
    conic = [gap-a-d,gap-h]
    for short in [a,d]:
        gamma = 2*short-2*h
        conic.extend([gap+2*short-2*h,2*short+2*gap-phase,
                      15*gap+6*gamma-7*h,10*gap+3*gamma-2*h-phase,
                      2*gamma+3*gap-h,gap-h,h+5*gap+2*gamma-phase])
    extra = [single_c,single_t,multi,curved,conic]
    return [r for _,r in base] + [common+r for r in extra[:mode]]


def vertical_cover(target, mode):
    rules = all_rules(target,mode)
    cuts = {F(0),F(1)}
    boundaries = set(f for r in rules for f in r)
    boundaries.update({Form(v=F(1)),Form(u=F(-1),v=F(1))})
    for line in boundaries:
        if not line.v and line.u:
            cuts.add(-line.c/line.u)
    for f,h in combinations(boundaries,2):
        det = f.u*h.v-f.v*h.u
        if det:
            x = (f.v*h.c-f.c*h.v)/det
            y = (f.c*h.u-f.u*h.c)/det
            if 0 <= y <= x <= 1:
                cuts.add(x)
    ordered = sorted(x for x in cuts if 0 <= x <= 1)
    # The good sets are closed. Any uncovered point gives an open gap on an
    # open vertical strip; all endpoint orders are constant inside each strip.
    for left,right in zip(ordered,ordered[1:]):
        x = (left+right)/2
        covered = []
        for rule in rules:
            low,high = F(0),x
            for f in rule:
                y0 = f.u*x+f.c
                if f.v > 0:
                    high = min(high,-y0/f.v)
                elif f.v < 0:
                    low = max(low,-y0/f.v)
                elif y0 > 0:
                    low,high = F(1),F(0)
                    break
            if low <= high:
                covered.append((low,high))
        top = F(0)
        for lo,hi in sorted(covered):
            if lo>top:
                return (x,(lo+top)/2)
            top = max(top,hi)
        if top < x:
            return (x,(x+top)/2)
    return None


for mode, threshold in enumerate((F(87,364),F(43,180),F(16,67),F(95,398),F(565,2368)),1):
    assert vertical_cover(threshold,mode) is None
    gap = vertical_cover(threshold-F(1,10**9),mode)
    assert gap is not None
    print(mode,threshold,'adjacent gap at',*(float(z) for z in gap))
