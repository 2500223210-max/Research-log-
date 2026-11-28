"""Check the two periodic square-index inversions against the cubic density."""
import math
from verify_returned_moduli import chi4, e_mod, gauss, kloo


def test():
    error = 0.0
    count = 0
    for modulus in range(3, 55):
        if modulus % 4 == 2:
            continue
        units = [a for a in range(modulus) if math.gcd(a, modulus) == 1]
        cubic = {a: gauss(-a, 0, modulus)**3 / modulus**3 for a in units}
        for index in [-9, -1, 0, 1, 7, 12]:
            if modulus % 2:
                inverses = [chi4(modulus)*kloo(index, pow(4,-1,modulus)*k*k, modulus)
                            for k in range(modulus)]
                factor = 1/modulus**2
                step = 1
            else:
                inverses = [kloo(index, k*k, modulus, twisted=True)
                            for k in range(modulus//2)]
                factor = 4j/modulus**2
                step = 2
            for t in [-7, 0, 1, 8]:
                original = sum(cubic[a] * e_mod(a*(t*t-index), modulus) for a in units)
                reconstructed = factor * sum(c*e_mod(-step*k*t,modulus)
                                              for k,c in enumerate(inverses))
                error = max(error,abs(reconstructed-original))
                count += 1
    assert error < 1e-11, error
    print(f"{count} full periodic inversions; max absolute error {error:.3g}")


if __name__ == "__main__":
    test()
