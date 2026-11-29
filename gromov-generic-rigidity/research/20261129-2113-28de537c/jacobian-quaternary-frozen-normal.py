"""Exact restricted conormal ranks, using the pinned existing four-variable oracle."""
from hashlib import sha256
from pathlib import Path
import sys

oracle = Path(__file__).with_name("jacobian_quaternary_contact.py")
source = oracle.read_bytes()
expected = "556258e4268aa31e2ce58fb184d0cb65f0d41dc41826dbe598f3178f483966ba"
if sha256(source).hexdigest() != expected:
    raise RuntimeError("The source oracle differs from the verified version.")
prefix, marker, _ = source.decode().partition(" # Leading scalar stress coefficient")
old_loop = " for k in reversed(range(M+1)):"
if not marker or prefix.count(old_loop) != 1:
    raise RuntimeError("Unable to locate the restriction of the conormal equations.")
# T_0,T_1,T_2 are zero. Only b slots of degree >=3 are tested.
prefix = prefix.replace(old_loop, " for k in reversed(range(3,M+1)):")
space = {}
exec(compile(prefix, str(oracle), "exec"), space)
for order in map(int, sys.argv[1:] or ("13",)):
    if order < 3 or order > 14:
        raise ValueError("Verified arithmetic range is 3 through 14.")
    space["compute"](M=order, seed=17, nt=8)
