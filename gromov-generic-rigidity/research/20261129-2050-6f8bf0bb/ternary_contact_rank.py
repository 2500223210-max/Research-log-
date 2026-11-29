"""Check the metric six-jet rank after deleting map two-jet columns."""
from ternary_generator_rank import metric_jacobian, monomials, rank

if __name__ == '__main__':
    matrix = metric_jacobian(6)
    terms = monomials(7)
    high_columns = [a*len(terms) + j for a in range(5)
                    for j, powers in enumerate(terms) if sum(powers) >= 3]
    full_rank = rank(matrix)
    high_rank = rank(matrix[:, high_columns])
    low_kernel_rank = matrix.shape[1] - len(high_columns) - full_rank + high_rank
    result = (matrix.shape, len(high_columns), full_rank, high_rank, low_kernel_rank)
    print('shape, high columns, full rank, high rank, two-jet variation dimension:', result)
    assert result == ((504, 600), 550, 504, 472, 18)
