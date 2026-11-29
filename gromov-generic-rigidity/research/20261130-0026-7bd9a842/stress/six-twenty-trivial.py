"""Replay one weight-zero cyclic sector at order 31 with higher Monge terms."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'sixfold'))
import cyclic19 as c
c.configure()
r=c.reference
phases=r.g.powers(tuple((i+1)%6 for i in range(6)))
ch=int(sys.argv[2]) if len(sys.argv)>2 else 0
trans=[(p,pow(r.g.root(6),ch*i,c.P)) for i,p in enumerate(phases)]
degree=int(sys.argv[1]); extra=r.extra_operators('cyc',degree)
print("result",r.calculate(31,(0,),trans,verbose=True,extra=extra),flush=True)
