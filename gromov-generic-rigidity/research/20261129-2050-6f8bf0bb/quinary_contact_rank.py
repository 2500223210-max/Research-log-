"""Order-23 five-dimensional partner certificate, using the sibling deformation module.
Run with OPENBLAS_NUM_THREADS=3 python quinary_contact_rank.py.
"""
import numpy as np, math, time
from quinary_deformation_rank import constraints, rank, prod, blocks, mono, idx, rot, P
K = 23
sign = [1, 1, -1, 1, -1]

def top_basis():
    K = 23
    ch = 0
    depth = 4
    tm = time.monotonic()
    A = constraints(K, ch, keep=True)
    mat = [A]
    N = A.shape[1]
    V = rank(A.copy(), basis=True)
    families = [[V]]
    print('base', K, ch, V.shape[1], time.monotonic() - tm, flush=True)
    for k in range(1, depth + 1):
        states = None
        for block in families[-1]:
            rem, newstates = constraints(K, ch, preset=block, forcing=states, keep=True)
            assert not np.any(rem)
            states = newstates
        D, _ = constraints(K, ch, preset=np.zeros_like(block), forcing=states, keep=True)
        del states, newstates
        st = sum((a.shape[1] for a in mat))
        mat.append(D)
        W = rank(np.column_stack(mat), basis=True, basis_last=st)
        count = W.shape[1]
        sequence = [np.zeros((N, count), dtype=np.int16) for _ in range(k + 1)]
        sequence[k] = W[:N]
        pos = N
        for j, fam in enumerate(families):
            nc = fam[0].shape[1]
            v = W[pos:pos + nc]
            pos += nc
            for ci, block in enumerate(fam):
                a = k - 1 - j + ci
                sequence[a] = (sequence[a] + prod(block, v)) % P
        families.append(sequence)
        print('ADIC', k, K, ch, count, time.monotonic() - tm, flush=True)
    assert count == 464
    return sequence[0][:len(blocks(18, 0))]

def key(u):
    return sum((v << 5 * i for i, v in enumerate(u)))

def M0():
    out = [{} for i in range(3)]
    ini = (1,) * 5
    out[0][ini] = 1
    out[2][ini] = 3
    for d in (0, 2):
        for i in range(5):
            j = (i + d) % 5
            c = sign[i] if d == 0 else 3 * (sign[i] + sign[j])
            if not c:
                continue
            u = [int(x > 1) for x in range(5)]
            u[i] += 1
            u[j] += 1
            k = tuple(u)
            out[1][k] = (out[1].get(k, 0) - 51 * c) % P
    return out

def symbols(vec):
    S = [np.zeros(len(mono(K)), dtype=np.int64) for _ in range(3)]
    T = M0()
    for x, orbit in zip(vec, blocks(K - 5, 0)):
        for o in orbit:
            for d in range(3):
                for m, cf in T[d].items():
                    S[d][idx(K)[tuple((a + b for a, b in zip(o, m)))]] += int(x) * cf
    return [f % P for f in S]

def setup():
    J = mono(K)
    order = np.argsort([key(u) for u in J])
    W = np.array([key(J[i]) for i in order])
    facts = [math.factorial(i) % P for i in range(K + 1)]
    fac = np.array([math.prod((facts[z] for z in J[i])) % P for i in order])
    return (order, W, fac)

def matrices(t, ch, parts):
    glyph = pow(95, ch, P)
    pw = [pow(glyph, i, P) for i in range(5)]
    u = [orb[0] for orb in blocks(K - t, ch)]
    v = mono(t)
    orb = blocks(t, ch)
    mv = np.array([key(x) for x in v])
    ix = {m: i for i, m in enumerate(v)}
    n = len(v)
    scalar = np.array([ix[o[0]] for o in orb])
    fixed = np.array([len(o) == 1 for o in orb])
    edgeidx = []
    for i in range(5):
        rk = np.array([key(rot(z, -i)) for z in u])
        edgeidx.append(np.searchsorted(parts[0], rk[:, None] + mv))
    mats = []
    for T in parts[1]:
        edge = np.zeros((len(u), n), dtype=np.int32)
        q = np.zeros((len(u), len(orb)), dtype=np.int32)
        for i in range(5):
            ind = edgeidx[i]
            edge += pw[i] * T[1][ind]
            z = pw[i] * T[0][ind[:, scalar]]
            if i and fixed.any():
                z[:, fixed] = 0
            q += z
        mats.append(np.column_stack((edge % P, q % P)).astype(np.float32))
    return mats
if __name__ == '__main__':
    V = top_basis()
    rng = np.random.default_rng(20261129)
    ncon = 5
    Y = V.astype(np.int64) @ rng.integers(0, P, size=(V.shape[1], ncon), dtype=np.int64) % P
    order, keys, fac = setup()
    Ts = []
    for ci in range(ncon):
        S = symbols(Y[:, ci])
        Ts.append([(fac * v[order] % P).astype(np.int32) for v in S])
    for t in range(1, 11):
        ranks = []
        for ch in range(5):
            M = matrices(t, ch, (keys, Ts))
            N = M[0].shape[1]
            count = min(ncon, (N + M[0].shape[0] - 1) // M[0].shape[0] + 1)
            rr = rank(np.vstack(M[:count]))
            ranks.append((rr, N))
        print(t, ranks, flush=True)
        assert all((a == b for a, b in ranks))
