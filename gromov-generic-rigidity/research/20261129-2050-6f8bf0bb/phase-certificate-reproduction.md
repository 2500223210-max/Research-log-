# Reproducing the fixed-domain phase certificates from this directory

The self-contained repository driver integral-circle-certificates.py (git blob bb118c83bb151038487252927c8a71621d9d7d25) accepts model real, circle, three, or torus and mode matrix, small, observe, or restricted. It verifies the git blob hashes of each of the following sibling files before doing any computations. It does not invoke git, fetch data, or depend on any pre-existing temporary file.

| sibling | verified git blob |
|---|---|
| quartic-codazzi-certificate.py | fd17268e33934ef7377c65d1f6a0994f1357fb58 |
| nested-codazzi-certificate.py | ebbdc53f49041b77b7232e129378a055428bfb02 |
| codazzi-ternary-rank.cpp | 073bd173fb3bb7eee8ba23ecb789cde95d3faba7 |

On a Linux little-endian machine, run the following in this directory, using Bash, Python with NumPy, and a C++ compiler. The tested Python and NumPy versions were 3.12.14 and 2.3.5. Set the model to any of the four accepted names. This pipe streams the full integer matrix directly into the rank solver; the only temporary file is the executable compiled by the commands.

~~~bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
c++ -std=c++17 -O3 -march=native codazzi-ternary-rank.cpp -o "$work/rank3"
model=circle
OPENBLAS_NUM_THREADS=1 python3 integral-circle-certificates.py "$model" matrix \
  | "$work/rank3" 31262 31465
OPENBLAS_NUM_THREADS=1 python3 integral-circle-certificates.py "$model" observe
~~~

The first generator prints “23142 31465” on stderr for the base block; the driver appends all 8120 nested Hall rows to stdout. The final complete matrix has 31262 rows regardless of that intermediate diagnostic. Rank solver output is “rank mod 3 30856”. To verify the byte digest alone, pipe the same matrix stream to sha256sum. Each stream is exactly 1,967,317,660 bytes of little-endian signed int16 entries, not compressed. The output is intended for a pipe to the binary solver or a binary file, not a terminal display. Allow several minutes for a large run and roughly a gigabyte of available RAM per concurrent verification (the NumPy generator caches inner-bracket derivatives; the compiled solver retains two bit planes). Running models sequentially avoids resource contention.

| model | SHA256 of the direct driver output | independently rerun full rank |
|---|---|---:|
| circle | a17e65449fe242949e7f28859a7a00910d93ff5117ef465d38fc518bb62ad9cd | 30856 |
| three | cf45d0fd7fb46fe76e4683b0c9cd4ebc3db5f6206560e337e65abd872d02ed47 | 30856 |
| torus | ca2113eb5b46ec2b6888e29f39fecf88eff3d10251e46f647c83a4ce4172151e | 30856 |

The full streams for these three models were regenerated from the public driver and fed directly to the solver, in addition to the exploratory runs. The small checks and observability checks were rerun from the driver for all four models. “small” computes initial annihilator rank and the rank of 499 sampled high lift rows. “observe” additionally computes row/column counts and rank of the line-pencil observability matrix. “restricted” produces another binary matrix on stdout: feed it to the same solver with arguments 3480 3060 for real/circle or 3045 2380 for three/torus. Its reported ranks are 3060 or 2380. The line-pencil observability ranks in real,circle,three,torus order are 371,365,341,349, all full columns. These finite-field calculations bound ordinary real ranks from below; the applicable structural upper bounds and the compatible real harmonic lift are in integral-phase-fibers.md.

The driver leaves the frozen generators untouched. Its compile_generator checks each replacement occurs exactly once and makes only the following in-memory changes: use prime 3 (including the random coefficient range), insert the shared adjust_data routine before any contractions, apply Hall filtering a≥j in the nested loop, and write binary row bytes using ordinary buffered writes so POSIX pipes need no seek. The complete supported-coordinate, harmonic trace and protected quadratic substitutions are defined explicitly in adjust_data and protection; the RNG order and initial seed 83411 are unchanged. The original two frozen secant/quantitative notes were also checked to end with a single newline, with no literal EOF terminator or embedded control characters.

The additional phase-sidon-quartics.py (git blob d3289b1723b21ce1024411ff5cd07e18488c2b6c) needs only Python's standard library; run it without arguments. It prints the 349 supports used in phase-torus-entire-high-target.md to stdout and their SHA256 to stderr. That final entire-fiber result uses the proved nonvanishing on a one-parameter interpolation and does not claim a huge unexecuted product-rank test on the zero-parameter fixed RNG seed.
