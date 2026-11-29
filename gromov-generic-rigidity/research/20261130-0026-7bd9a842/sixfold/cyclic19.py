"""Six-source twenty-target F_97 cubic certificate with a nineteen-weight grading.

Call cyclic19.py with the order and sector 0, 1, 2 or 4. Sector 0 computes
six rotation characters. Replace the sector with check for an independent
calculation in the sparse original implementation (tested at order 15).
"""
from functools import lru_cache
from itertools import combinations_with_replacement
import sys
from time import monotonic
import numpy as np
from scipy import sparse

import byte_field as page
from byte_field import kerninfo, modmult
import certificate as reference

m = reference.m
P = m.P
pairs = tuple(combinations_with_replacement(range(6), 2))


def configure():
    weights = [1, 8, 7, 18, 11, 12]
    m.weights = [(i,) for i in weights]
    m.weight = lambda exponent: (sum(i*j for i,j in zip(exponent, weights)) % 19,)
    m.wsum = lambda *values: (sum(i[0] for i in values) % 19,)
    m.sub = lambda weight, *indices: ((weight[0] - sum(weights[i] for i in indices)) % 19,)

    @lru_cache(None)
    def level(degree):
        out = {(i,): [] for i in range(19)}
        for monomial in m.ff.mono(degree):
            out[m.weight(monomial)].append(monomial)
        return out

    m.level = level


def rows_shift(degree, weight, slot, new_slot, coordinate, change, monomials):
    lookup = m.idx(degree + change, m.sub(weight, *new_slot))
    return np.asarray([lookup.get(m.shift(u, coordinate, change), -1)
                       for u in monomials], dtype=np.int32)


def nonzero_weight(K, w, cut=3):
    old = {}
    previous_count = generated = 0
    start = monotonic()
    for d in range(K, cut - 1, -1):
        mon = m.basis(d, w)
        fresh = np.asarray([j for j, u in enumerate(mon) if all(u)], int)
        new_count = len(fresh)
        generated += new_count
        if not previous_count and (not new_count):
            continue
        lens = {slot: m.basis(d, m.sub(w, *slot)) for slot in pairs}
        up = {i: m.basis(d + 1, m.sub(w, i)) for i in range(6)}
        edge_residual = {}
        for i, j in pairs:
            if i == j:
                continue
            run = lens[i, j]
            residual = page.Field(len(run) + 1, previous_count)
            edge_residual[i, j] = residual
            if not previous_count:
                continue
            op = []
            for a, b, l, coe in m.operators(i, j):
                indices = rows_shift(d, w, (i, j), (a, b), l, 1, run)
                factor = np.asarray([(u[l] + 1) * coe % P for u in run], np.uint16)
                op.append((old[a, b], indices, factor))
            for rows in page.parts(len(run)):
                acc = np.zeros((len(rows), previous_count), np.uint32)
                for data, indices, fc in op:
                    acc += data.get(indices[rows]).astype(np.uint16) * fc[rows, None]
                residual.put(rows, acc % P)
            residual.cool()
            for o, indices, fc in op:
                o.cool()
            op = []
        for v in old.values():
            v.release()
        old = {}
        tangent_rhs = {}
        for i in range(6):
            run = up[i]
            rhs = page.Field(len(run) + 1, previous_count)
            tangent_rhs[i] = rhs
            if not previous_count:
                continue
            op = [(edge_residual[min(i, j), max(i, j)], rows_shift(d + 1, w, (i,), (min(i, j), max(i, j)), j, -1, run)) for j in range(6) if i != j]
            for rows in page.parts(len(run)):
                acc = np.zeros((len(rows), previous_count), np.uint16)
                for oo, indices in op:
                    acc += oo.get(indices[rows])
                rhs.put(rows, acc % P)
            rhs.cool()
            for oo, indices in op:
                oo.cool()
        edge_common = page.Field(len(mon) + 1, previous_count)
        if previous_count:
            for i in range(6):
                opp = (i + 3) % 6
                yes = np.asarray([k for k, u in enumerate(mon) if not u[i] and all(u[:i])], int)
                if len(yes):
                    where = m.idx(d + 1, m.sub(w, i))
                    ind = np.asarray([where[m.shift(mon[k], opp, 1)] for k in yes], int)
                    for rows in page.parts(len(yes)):
                        edge_common.put(yes[rows], -tangent_rhs[i].get(ind[rows]).astype(np.int16) % P)
                    tangent_rhs[i].cool()
            edge_common.cool()
        constraints = []
        for i in range(6):
            run = up[i]
            opp = (i + 3) % 6
            choose = np.array([k for k, u in enumerate(run) if not u[i]], int)
            where = m.idx(d, w)
            pick = np.asarray([where.get(m.shift(run[k], opp, -1), -1) for k in choose], int)
            for rows in page.parts(len(choose)):
                mat = (tangent_rhs[i].get(choose[rows]).astype(np.uint16) + edge_common.get(pick[rows])) % P
                if np.any(mat):
                    constraints.append(sparse.csr_matrix(mat, dtype=np.int32))
            tangent_rhs[i].cool()
            edge_common.cool()
        equation = sparse.vstack(constraints, format='csr') if constraints else reference.sol.empty(0, previous_count)
        constraints = []
        ker = reference.sol.nullspace(equation)
        del equation
        info = kerninfo(ker)
        survivors = ker.shape[1]
        print('pivot', d, previous_count, survivors, len(info[2]), len(info[3]), round(monotonic() - start, 1), flush=True)
        b = page.Field(len(mon) + 1, survivors)
        for rows in page.parts(len(mon)):
            b.put(rows, modmult(edge_common.get(rows), ker, *info))
        b.cool()
        edge_common.release()
        where = m.idx(d, w)
        good = {k: v for v, k in enumerate(fresh)}
        for i in range(6):
            opp = (i + 3) % 6
            for j in range(i, 6):
                run = lens[i, j]
                L = len(run)
                out = page.Field(L + 1, survivors + new_count)
                if i == j:
                    indices = rows_shift(d, w, (i, i), (i,), i, 1, run)
                    bi = np.asarray([where.get(m.shift(m.shift(u, i, 1), opp, -1), -1) for u in run], int)
                else:
                    bi = np.arange(L)
                    indices = bi
                for rows in page.parts(L):
                    vals = np.zeros((len(rows), survivors + new_count), np.uint8)
                    if i == j:
                        t = modmult(tangent_rhs[i].get(indices[rows]), ker, *info)
                        vals[:, :survivors] = (-t.astype(np.int16) - b.get(bi[rows])) % P
                        for z, place in enumerate(bi[rows]):
                            if place in good:
                                vals[z, survivors + good[place]] = P - 1
                    else:
                        t = modmult(edge_residual[i, j].get(rows), ker, *info)
                        if j == opp:
                            t = (t.astype(np.uint16) + b.get(rows)) % P
                            for z, place in enumerate(rows):
                                if place in good:
                                    vals[z, survivors + good[place]] = 1
                        vals[:, :survivors] = t
                    out.put(rows, vals)
                out.cool()
                b.cool()
                old[i, j] = out
                if i == j:
                    tangent_rhs[i].release()
                else:
                    edge_residual[i, j].release()
        b.release()
        del ker, info
        previous_count = survivors + new_count
        print('grade', d, previous_count, round(monotonic() - start, 1), flush=True)
    print('done', K, w, generated, previous_count, flush=True)
    return (generated, previous_count)


def zero_weight(order):
    rotation = tuple((i+1) % 6 for i in range(6))
    transforms = reference.g.powers(rotation)
    for character in range(6):
        sector = [(p, pow(reference.g.root(6), character*i, P))
                  for i, p in enumerate(transforms)]
        print("zero character", character, reference.calculate(order, (0,), sector), flush=True)


def independent_check(order):
    original = m.operators
    for name in ("quadratic", "partial", "cubic"):
        if name == "quadratic":
            m.operators = lambda i,j: []
        elif name == "partial":
            m.operators = lambda i,j: original(i,j) if (i+j) % 2 else []
        else:
            m.operators = original
        result = nonzero_weight(order, (1,))
        alternative = reference.calculate(order, (1,), [(reference.g.Id, 1)])
        assert result == alternative, (name, result, alternative)
        if name == "quadratic":
            assert result[0] == result[1]
        print(name, result, alternative, flush=True)


if __name__ == "__main__":
    configure()
    order = int(sys.argv[1])
    if sys.argv[2] == "check":
        independent_check(order)
    elif int(sys.argv[2]) == 0:
        zero_weight(order)
    else:
        nonzero_weight(order, (int(sys.argv[2]),))
