"""Read two immutable Git trees. Run from the root of Research-log-."""
from collections import defaultdict
import re
import subprocess

REFS = ("806d42023de9cb5c217f64bd001cd0e51cc83744", "59a71ccb05370e3fd202f3d32b9f89f297117122")
ROOT = "gromov-generic-rigidity/lean/"
def git(*args):
    return subprocess.check_output(("git", *args), text=True)

def tree(ref):
    blobs = {}
    for line in git("ls-tree", "-r", ref, ROOT).splitlines():
        meta, name = line.split("\t")
        if name.endswith(".lean"):
            blobs[name[len(ROOT):-5].replace("/", ".")] = meta.split()[2]
    return blobs

def closure(blobs, roots):
    data, imports, pending = {}, {}, list(roots)
    while pending:
        module = pending.pop()
        if module in data: continue
        source = git("cat-file", "blob", blobs[module])
        data[module] = source
        imports[module] = re.findall(r"(?m)^\s*(?:public\s+|private\s+|meta\s+)*import\s+(GenericRigidity(?:\.[\w']+)*)", source)
        pending.extend(imports[module])
    return data, imports

def declarations(data):
    result = defaultdict(set)
    for module, source in data.items():
        stack = []
        for line in source.splitlines():
            # All namespace and section commands begin a line in the compared sources.
            s = line.strip()
            if re.match(r"^namespace\s", s):
                stack.append(s.split()[1])
            elif re.match(r"^(?:(?:noncomputable|public|private)\s+)?section(?:\s|$)", s):
                stack.append("")
            elif re.match(r"^end(?:\s|$)", s) and stack:
                stack.pop()
            m = re.match(r"^(?:@\[.*?\]\s*)*(?:(?:protected|noncomputable|public|unsafe|opaque)\s+)*(?:def|theorem|lemma|abbrev|structure|inductive|class|axiom|instance)\s+([\w'.]+)", s)
            if m and m[1] not in ("where","in"):
                result[".".join([t for t in stack if t] + [m[1]])].add(module)
    return result

a,b = map(tree, REFS)
(x,xi) = closure(a, ["GenericRigidity", "GenericRigidity.LocalRigidity"])
(y,yi) = closure(b, ["GenericRigidity"])
print("closure sizes",len(x),len(y),"common",len(x.keys() & y.keys()))
for k in sorted(x.keys() & y.keys()):
    if a[k] != b[k]:
        print("PATH",k,a[k],b[k])
        print("  imports only primary", sorted(set(xi[k])-set(yi[k])))
        print("  imports only candidate",sorted(set(yi[k])-set(xi[k])))
        print("  clients primary",sorted(m for m in x if k in xi[m]))
        print("  clients candidate",sorted(m for m in y if k in yi[m]))
dx,dy=map(declarations,(x,y))
for n in sorted(dx.keys() & dy.keys()):
    locs=dx[n]|dy[n]
    if len(locs)>1 and dx[n]!=dy[n]: print("NAME",n,sorted(dx[n]),sorted(dy[n]))
