"""Stream the n=19 once-Codazzi matrix, or verify the 152 quartic supports."""
import argparse
from contextlib import redirect_stdout
from hashlib import sha1, sha256
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
BASE = 'fd17268e33934ef7377c65d1f6a0994f1357fb58'
SOLVER = '073bd173fb3bb7eee8ba23ecb789cde95d3faba7'


def checked(name, blob):
    data = (HERE / name).read_bytes()
    if sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest() != blob:
        raise RuntimeError('Unexpected parent blob for ' + name)
    return data.decode()


def replace_one(source, before, after):
    if source.count(before) != 1:
        raise RuntimeError('Frozen generator substitution is not unique: ' + before)
    return source.replace(before, after)


def adjust(model, monomials, indices, C, D):
    C[0] = [a == b for a,b in monomials[2]]
    # Keep source direction 18 free of cubic coefficients; impose the flat trace on the other 18.
    for i,triple in enumerate(monomials[3]):
        if 18 in triple:
            D[i] = 0
    for k in range(18):
        row = indices[3][tuple(sorted((17,17,k)))]
        D[row] = -sum(D[indices[3][tuple(sorted((a,a,k)))]] for a in range(17)) % 3
    for data in (C,D):
        if model == 'torus':
            for i in range(9):
                data[:,indices[2][i+9,i+9]] = data[:,indices[2][i,i]]
                data[:,indices[2][i,i+9]] = 0
        elif model in ('circle','double'):
            for block in range(1 if model == 'circle' else 2):
                for i,j in combinations(range(4*block,4*block+4),2):
                    data[:,indices[2][i+9,j+9]] = data[:,indices[2][i,j]]
                    data[:,indices[2][j,i+9]] = -data[:,indices[2][i,j+9]] % 3


def generate(model):
    checked('codazzi-ternary-rank.cpp', SOLVER)
    source = checked('quartic-codazzi-certificate.py', BASE)
    source = replace_one(source, 'prime = 101', 'prime = 3')
    if model == 'adjacent':
        source = replace_one(source, 'generator_count = n + 1', 'generator_count = n + 2')
    source = replace_one(source, '    contractions =', '    adjust(model, monomials, indices, quadrics, lifted_cubics)\n    contractions =')
    source = replace_one(source, 'row.tofile(output)', 'output.write(row.tobytes())')
    namespace = {'__name__':'frozen_generator','model':model,'adjust':adjust}
    exec(compile(source,'quartic-codazzi-certificate.py','exec'),namespace)
    with redirect_stdout(sys.stderr):
        namespace['generate'](19,'/dev/stdout')


def sidon():
    # 0,...,8 and 9,...,17 are paired; 18 is a singleton real direction.
    def group(i):
        return i % 9 if i < 18 else 9
    candidates = [x for x in combinations(range(19),4) if len(set(map(group,x))) == 4]
    candidates.sort(key=lambda x:sha256(bytes((0,*x))).digest())
    accepted, codes, products = [], [], set()
    for x in candidates:
        code = sum(3**i for i in x)
        additions = [code + other for other in codes] + [2*code]
        if any(value in products for value in additions):
            continue
        accepted.append(x)
        codes.append(code)
        products.update(additions)
        if len(accepted) == 152:
            break
    assert len(accepted) == 152
    assert len({tuple(sorted(a+b)) for a,b in combinations_with_replacement(accepted,2)}) == 152*153//2
    data = ''.join(' '.join(map(str,x))+'\n' for x in accepted).encode()
    sys.stdout.buffer.write(data)
    print('152 supports; SHA256', sha256(data).hexdigest(), file=sys.stderr)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('case', choices=['circle','double','torus','adjacent','sidon'])
    case = parser.parse_args().case
    sidon() if case == 'sidon' else generate(case)
