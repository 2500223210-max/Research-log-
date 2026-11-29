"""Two independent displacements of the restricted Hessian at (n,q,m)=(5,12,6)."""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import numpy as np

here = Path(__file__).resolve().parent
spec = spec_from_file_location("quinary", here/"quinary-middle-rank.py")
q = module_from_spec(spec)
spec.loader.exec_module(q)
matrix, top, h, selected, pairs = q.build(6,7,3)
with TemporaryDirectory() as tmp:
    path = Path(tmp)
    run(["g++","-O3","-march=native",here/"quinary-kernel.cpp","-o",path/"kernel"],check=True)
    for key, data in (("h", h),("J",matrix)):
        data.astype(np.uint16).tofile(path/"input")
        run([path/"kernel",path/"input",*map(str,data.shape),path/key],check=True)
    Q = np.fromfile(path/"h",dtype=np.uint16).reshape(-1,10).T.astype(np.int32)
    kernel = np.fromfile(path/"J",dtype=np.uint16).reshape(-1,matrix.shape[1])
factors = [1+(i==j) for i,j in pairs]
changes = (kernel[:,selected].astype(np.int32)*factors) @ Q % 101
for i in range(len(changes)):
    for j in range(i):
        tested = np.hstack([changes[i],changes[j]])
        if q.rank_small(tested)==6:
            print(i,j,tested.tolist())
            raise SystemExit
raise RuntimeError("two directions not found")
