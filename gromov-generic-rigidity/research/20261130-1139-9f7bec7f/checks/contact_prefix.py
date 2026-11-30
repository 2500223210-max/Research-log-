"""Measure all contact ranks by adding nested AA columns to one raw Jacobian.

The two-endpoint column identity appears in why-the-test-graph-is-exceptional.md.
Use graph_jacobians.py --sides joint to assemble the two original endpoints.
"""
import argparse
from array import array
from collections import defaultdict
from itertools import combinations_with_replacement
from math import comb
from pathlib import Path
from subprocess import PIPE, Popen
from tempfile import TemporaryDirectory

from graph_jacobians import P, derivatives, emit_column, monomials


def main(n, order, executable):
    anchor = n - 2
    first, _ = derivatives(n, order, 0)
    slots = list(combinations_with_replacement(range(n), 2))
    rows = [
        (alpha, slot)
        for degree in reversed(range(order + 1))
        for alpha in monomials(n, degree)
        for slot in slots
    ]
    row_id = {row: index for index, row in enumerate(rows)}
    inputs = [
        alpha
        for degree in reversed(range(order + 2))
        for alpha in monomials(n, degree)
    ]
    grades = defaultdict(list)
    for (alpha, slot), index in row_id.items():
        if slot == (anchor, anchor):
            grades[alpha[anchor]].append(index)

    column_count = len(first) * len(inputs)
    marks = {column_count: "F"}
    for degree in reversed(range(order + 1)):
        column_count += len(grades[degree])
        marks[column_count] = str(degree)

    with TemporaryDirectory() as directory:
        checkpoints = Path(directory) / "prefix.txt"
        checkpoints.write_text("".join(f"{key} {value}\n" for key, value in marks.items()))
        output_path = Path(directory) / "ranks.txt"
        with output_path.open("wb") as results, Popen(
            [str(executable), str(checkpoints)], stdin=PIPE, stdout=results
        ) as process:
            try:
                process.stdin.write(array("i", [len(rows), column_count]).tobytes())
                for alpha in inputs:
                    for component in first:
                        emit_column(process.stdin, row_id, n, component, alpha)
                for degree in reversed(range(order + 1)):
                    for index in grades[degree]:
                        process.stdin.write(array("i", [1, index, 1]).tobytes())
            finally:
                process.stdin.close()
            if process.wait():
                raise RuntimeError("echelon failed")
        output = output_path.read_text()

    seen = set()
    single_defect = comb(order, n) if order >= n else 0
    for line in output.splitlines():
        fields = line.split()
        if fields[0] != "prefix":
            continue
        position, label, rank = int(fields[1]), fields[3], int(fields[5])
        assert marks[position] == label and label not in seen
        defect = single_defect
        if label != "F" and order - int(label) >= n:
            defect -= comb(order - int(label), n)
        assert rank == len(rows) - defect
        seen.add(label)
        print(f"n={n} J={order} contact={label} raw_F_plus_nested_AA_rank={rank} defect={defect}")
    assert seen == set(marks.values())
    print(output.splitlines()[-1])


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("n", type=int)
    parser.add_argument("order", type=int)
    parser.add_argument("--echelon", default="echelon")
    args = parser.parse_args()
    if args.n < 3 or not 0 <= args.order < P - 1:
        parser.error(f"use n >= 3 and 0 <= order < {P - 1}")
    main(args.n, args.order, Path(__file__).resolve().with_name(args.echelon))
