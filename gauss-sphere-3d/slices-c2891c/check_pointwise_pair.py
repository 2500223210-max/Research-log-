"""Re-run the upstream exact polygon proof with one more admissible dual pair."""
from contextlib import redirect_stdout
from fractions import Fraction
from io import StringIO
from pathlib import Path
import sys

nearby_group = Path(__file__).resolve().parent.parent / "astra-20261128-1517"
sys.path.insert(0, str(nearby_group))
from signed_cover_certificate import certificate
from dual_exponent_certificate import EXPONENT_PAIRS, cover_dual

F = Fraction
pair = (F(35731, 51284) - F(1, 2), F(4742, 38463) + F(1, 2))
target = F(376521, 1571711)
with redirect_stdout(StringIO()):
    unresolved = certificate(target)
old = list(EXPONENT_PAIRS)
try:
    assert cover_dual(unresolved, target), "old list already covers this endpoint"
    EXPONENT_PAIRS.append(pair)
    remaining = cover_dual(unresolved, target)
finally:
    EXPONENT_PAIRS[:] = old
assert not remaining, "a positive-area polygon remains"
print("additional dual exponent pair", *pair)
print("normalized radius exponent", target)
print("squared-radius exponent", (1 + target) / 2)
print("remaining positive-area polygons", len(remaining))
