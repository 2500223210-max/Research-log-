"""Byte-backed row matrices and exact F_97 multiplication, with oneDNN or NumPy."""
from pathlib import Path
from tempfile import TemporaryDirectory
import mmap
import os
import numpy as np
root = TemporaryDirectory(prefix='rigidity-rank-', dir=os.environ.get('RIGIDITY_SCRATCH_DIR', '.'))
idx = 0

class Field:

    def __init__(self, n, m):
        global idx
        self.shape = (n, m)
        self.n = n
        self.m = m
        self.path = Path(root.name) / str(idx)
        idx += 1
        self.q = None
        if n * m:
            self.q = np.memmap(self.path, mode='w+', shape=(n, m), dtype=np.uint8)

    def get(self, ix):
        if self.q is None:
            return np.zeros((len(ix), self.m), np.uint8)
        return self.q[ix]

    def put(self, ix, data):
        if self.q is not None:
            self.q[ix] = data

    def cool(self):
        if self.q is not None:
            self.q.flush()
            self.q._mmap.madvise(mmap.MADV_DONTNEED)

    def release(self):
        if self.q is not None:
            self.q._mmap.close()
            self.q = None
        self.path.unlink(missing_ok=True)

    def __del__(self):
        try:
            self.release()
        except Exception:
            pass

def parts(n, bs=192):
    for i in range(0, n, bs):
        yield np.arange(i, min(i + bs, n), dtype=int)
import ctypes as ct, numpy as np
from scipy import sparse
import ctypes.util
name = ctypes.util.find_library('dnnl')
gemm = getattr(ct.CDLL(name), 'dnnl_gemm_u8s8s32', None) if name else None
ch = ct.c_char
i64 = ct.c_int64
ptr = ct.c_void_p
f32 = ct.c_float
if gemm is not None:
    gemm.argtypes = [ch, ch, ch, i64, i64, i64, f32, ptr, i64, ct.c_uint8, ptr, i64, ct.c_int8, f32, ptr, i64, ptr]
    gemm.restype = ct.c_int
zero = np.zeros(1, np.int32)
P = 97

def dot(A, B):
    A = np.ascontiguousarray(A, np.uint8)
    m, k = A.shape
    n = B.shape[1]
    assert k * 96 * 48 < 2 ** 31
    assert B.flags.c_contiguous and B.dtype == np.int8 and (k == len(B))
    out = np.zeros((m, n), np.int32)
    chunk = np.empty_like(out)
    for i in range(0, k, 3072):
        span = min(k - i, 3072)
        if gemm is None:
            chunk[:] = A[:, i:i + span].astype(np.float32) @ B[i:i + span].astype(np.float32)
            out += chunk
            continue
        ret = gemm(b'N', b'N', b'F', m, n, span, 1, A.ctypes.data + i, k, 0, B.ctypes.data + i * n, n, 0, 0, chunk.ctypes.data, n, zero.ctypes.data)
        assert ret == 0, ret
        out += chunk
    return (out % P).astype(np.uint8)

def kerninfo(K):
    s = K.tocsc()
    counts = np.diff(s.indptr)
    ids = np.flatnonzero(counts == 1)
    idr = s.indices[s.indptr[ids]]
    assert np.all(s.data[s.indptr[ids]] == 1)
    ac = np.flatnonzero(counts != 1)
    sub = s[:, ac].tocsr()
    ar = np.flatnonzero(sub.getnnz(axis=1))
    block = sub[ar].toarray().astype(np.int8)
    block[block > 48] -= 97
    return (idr, ids, ar, ac, block)

def modmult(a, K, idrows, idcols, actrows, actcols, kblock):
    out = np.empty((len(a), K.shape[1]), np.uint8)
    if len(idcols):
        out[:, idcols] = a[:, idrows]
    if len(actcols):
        src = a[:, actrows]
        out[:, actcols] = dot(src, kblock) if np.any(src) else 0
    return out
