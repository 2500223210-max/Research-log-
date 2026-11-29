"""Print and check the 349 squarefree real quartics used for the exact q=405 fiber."""
from itertools import combinations, combinations_with_replacement
from hashlib import sha256


def supports():
    accepted, triples, codes, products = [], set(), [], set()
    weights = [3**i for i in range(28)]
    for candidate in combinations(range(28),4):
        if len({a % 14 for a in candidate}) != 4:
            continue
        partials = list(combinations(candidate,3))
        if any(partial in triples for partial in partials):
            continue
        code = sum(weights[a] for a in candidate)
        additional = [code + prior for prior in codes] + [2*code]
        if any(product in products for product in additional):
            continue
        accepted.append(candidate)
        triples.update(partials)
        products.update(additional)
        codes.append(code)
        if len(accepted) == 349:
            break
    assert len(accepted) == 349
    assert all(len(set(a).intersection(b)) <= 2 for a,b in combinations(accepted,2))
    sums = {tuple(sorted(a+b)) for a,b in combinations_with_replacement(accepted,2)}
    assert len(sums) == 349*350//2
    return accepted


if __name__ == '__main__':
    import sys
    result = ''.join(' '.join(map(str,term))+'\n' for term in supports()).encode()
    sys.stdout.buffer.write(result)
    print('349 supports; SHA256',sha256(result).hexdigest(),file=sys.stderr)
