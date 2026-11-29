"""Generate the fixed 28-dimensional phase witnesses, or check their small certificates."""
import argparse
from contextlib import redirect_stdout
from hashlib import sha1
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import sys
import numpy as np

HERE = Path(__file__).resolve().parent
N = 28
PROOFS = {
    'quartic-codazzi-certificate.py': 'fd17268e33934ef7377c65d1f6a0994f1357fb58',
    'nested-codazzi-certificate.py': 'ebbdc53f49041b77b7232e129378a055428bfb02',
    'codazzi-ternary-rank.cpp': '073bd173fb3bb7eee8ba23ecb789cde95d3faba7',
}


def checked(name):
    raw = (HERE / name).read_bytes()
    digest = sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()
    if digest != PROOFS[name]:
        raise RuntimeError(f'{name}: expected git blob {PROOFS[name]}, found {digest}')
    return raw.decode()


def monomial_data():
    monomials = [list(combinations_with_replacement(range(N), d)) for d in range(5)]
    indices = [{x: i for i, x in enumerate(basis)} for basis in monomials]
    return monomials, indices


def protection(model, indices):
    """Triples (first column, second column, factor) enforce v[second]=factor*v[first]."""
    def pair(a, b):
        return indices[2][tuple(sorted((a, b)))]
    ties, zeros = [], []
    if model == 'real':
        zeros = [pair(a, b) for a, b in combinations(range(24, 28), 2)]
    elif model == 'torus':
        for a in range(14):
            ties.append((pair(a,a), pair(a+14,a+14), 1))
            zeros.append(pair(a,a+14))
    else:
        for block in range(3 if model == 'three' else 1):
            for i, j in combinations(range(4*block, 4*block+4), 2):
                if model == 'circle':
                    x, y, X, Y = 20+2*i, 20+2*j, 21+2*i, 21+2*j
                else:
                    x, y, X, Y = i, j, i+14, j+14
                ties.extend(((pair(x,y), pair(X,Y), 1), (pair(x,Y), pair(X,y), -1)))
    return ties, zeros


def adjust_data(model, monomials, indices, annihilator, cubic, quartic=None):
    t = 15 if model in ('real', 'circle') else 14
    annihilator[0] = [a == b for a, b in monomials[2]]
    for k, triple in enumerate(monomials[3]):
        if triple[-1] >= t:
            cubic[k] = 0
    for k in range(t):
        row = indices[3][tuple(sorted((t-1,t-1,k)))]
        cubic[row] = -sum(cubic[indices[3][tuple(sorted((a,a,k)))]] for a in range(t-1)) % 3
    if quartic is not None:
        for u,v in sorted(monomials[2], key=lambda pair: pair.count(27)):
            row = indices[4][tuple(sorted((27,27,u,v)))]
            quartic[row] = -sum(quartic[indices[4][tuple(sorted((a,a,u,v)))]] for a in range(27)) % 3
    ties, zeros = protection(model, indices)
    for data in ([annihilator, cubic] if quartic is None else [annihilator, cubic, quartic]):
        data[:, zeros] = 0
        for first, second, factor in ties:
            data[:, second] = factor * data[:, first] % 3


def replace_once(source, before, after):
    if source.count(before) != 1:
        raise RuntimeError('The frozen source did not contain exactly one requested replacement: '+before)
    return source.replace(before, after)


def compile_generator(model, name):
    # The parent generators are immutable. All deviations for this experiment are explicit here.
    source = replace_once(checked(name), 'prime = 101', 'prime = 3')
    if name.startswith('quartic-'):
        label = '    contractions ='
        inject = '    adjust_data(model, monomials, indices, quadrics, lifted_cubics)\n'
        source = replace_once(source, 'row.tofile(output)', 'output.write(row.tobytes())')
    else:
        label = '    first ='
        inject = '    adjust_data(model, monomials, indices, annihilator, cubic_jet, quartic_jet)\n'
        loop = 'for j, k in combinations(range(m), 2):'
        source = replace_once(source, loop, loop + '\n                if a < j: continue')
        source = replace_once(source, "row.astype('<i2').tofile(out)", "out.write(row.astype('<i2').tobytes())")
    source = replace_once(source, label, inject + label)
    namespace = {'__name__': 'frozen_generator', 'model': model, 'adjust_data': adjust_data}
    exec(compile(source, str(HERE / name), 'exec'), namespace)
    return namespace['generate']


def pivots(matrix, return_kernel=False):
    matrix = matrix.copy() % 3
    rows, cols = matrix.shape
    used = []
    for j in range(cols):
        i = len(used)
        choices = np.flatnonzero(matrix[i:,j])
        if not len(choices):
            continue
        k = i + choices[0]
        matrix[[i,k]] = matrix[[k,i]]
        matrix[i] = matrix[i] * matrix[i,j] % 3
        others = np.flatnonzero(matrix[:,j])
        others = others[others != i]
        matrix[others] = (matrix[others] - matrix[others,j,None]*matrix[i]) % 3
        used.append(j)
        if len(used) == rows:
            break
    if not return_kernel:
        return used, matrix
    free = sorted(set(range(cols)) - set(used))
    kernel = np.zeros((cols,len(free)), dtype=int)
    kernel[free] = np.eye(len(free), dtype=int)
    kernel[used] = -matrix[:len(used),free]
    return kernel % 3


def inputs(model):
    monomials, indices = monomial_data()
    rng = np.random.default_rng(83411)
    pairs = len(monomials[2])
    C = rng.integers(0,3,(29,pairs))
    D = rng.integers(0,3,(len(monomials[3]),pairs))
    E = rng.integers(0,3,(len(monomials[4]),pairs))
    adjust_data(model, monomials, indices, C, D, E)
    return monomials, indices, C, E


def small(model, mode):
    monomials, indices, C, E = inputs(model)
    pairs = len(monomials[2])
    if mode == 'restricted':
        t = 15 if model in ('real','circle') else 14
        low = list(combinations_with_replacement(range(t),2))
        high = list(combinations_with_replacement(range(t),4))
        where = {x:i for i,x in enumerate(high)}
        columns = [indices[2][x] for x in low]
        multiples = [[where[tuple(sorted(a+b))] for b in low] for a in low]
        for c in C[:,columns]:
            for positions in multiples:
                row = np.zeros(len(high), dtype='<i2')
                row[positions] = c
                sys.stdout.buffer.write(row.tobytes())
        print(len(C)*len(low),len(high),file=sys.stderr)
        return
    n_ann = len(pivots(C)[0])
    sampled = E[[j for j in range(500) if monomials[4][j].count(27)<2]]
    n_high = len(pivots(sampled)[0])
    print('annihilator rank, sampled high lift rank:', n_ann, n_high)
    if mode == 'small':
        return
    ties, zeros = protection(model, indices)
    P = []
    for u,v,sign in ties:
        c = np.zeros(pairs, dtype=int)
        c[u],c[v] = -sign,1
        P.append(c)
    for u in zeros:
        c = np.zeros(pairs,dtype=int)
        c[u] = 1
        P.append(c)
    P = np.array(P).T
    H = pivots(C,True)
    identity = np.eye(pairs,dtype=int)
    family = np.column_stack([P,H,identity])
    Y = family[:,pivots(family)[0]]
    _, inverse = pivots(np.column_stack([Y,identity]))
    d,r = P.shape[1], H.shape[1]
    U = Y[:,d:r]
    E2 = E[[indices[4][tuple(sorted((a,b,16,16)))] for a,b in monomials[2]]]
    assert not (E2@P % 3).any() and not (C@Y[:,:r] % 3).any()
    block = inverse[:,pairs:]@E2@U % 3
    A,T = block[d:r],block[r:]
    accumulated = []
    for _ in range((len(A)+28)//29+2):
        accumulated.extend(T)
        T = T@A % 3
    print('observability rows, columns, rank:',len(accumulated),len(A),len(pivots(np.array(accumulated))[0]))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('model', choices=['real','circle','three','torus'])
    parser.add_argument('mode', choices=['matrix','small','observe','restricted'])
    args = parser.parse_args()
    for name in PROOFS:
        checked(name)
    if args.mode == 'matrix':
        with redirect_stdout(sys.stderr):
            compile_generator(args.model,'quartic-codazzi-certificate.py')(N,'/dev/stdout')
            compile_generator(args.model,'nested-codazzi-certificate.py')(N,'/dev/stdout',8120)
    else:
        small(args.model,args.mode)
