// Read the little-endian int16 matrix from stdin on a little-endian host.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 4) return 1;
    const int rows = std::atoi(argv[1]), cols = std::atoi(argv[2]);
    const int nuisance = std::atoi(argv[3]), prime = 101;
    if (rows <= 0 || cols <= 0 || nuisance < 0 || nuisance > cols) return 1;
    std::vector<std::int16_t> matrix(static_cast<std::size_t>(rows) * cols);
    if (std::fread(matrix.data(), sizeof(std::int16_t), matrix.size(), stdin) != matrix.size()) return 2;
    int rank = 0;
    for (int col = 0; col < cols; ++col) {
        if (col == nuisance) std::printf("nuisance rank %d\n", rank);
        int pivot = rank;
        while (pivot < rows && !matrix[pivot * cols + col]) ++pivot;
        if (pivot == rows) continue;
        auto* active = matrix.data() + rank * cols;
        auto* selected = matrix.data() + pivot * cols;
        for (int j = col; j < cols; ++j) std::swap(active[j], selected[j]);
        int inverse = 1;
        while (inverse * active[col] % prime != 1) ++inverse;
        for (int j = col; j < cols; ++j) active[j] = active[j] * inverse % prime;
        for (int i = rank + 1; i < rows; ++i) {
            auto* other = matrix.data() + i * cols;
            int factor = prime - other[col];
            if (factor == prime) continue;
            for (int j = col; j < cols; ++j)
                other[j] = (other[j] + factor * active[j]) % prime;
        }
        ++rank;
    }
    std::printf("total rank %d\n", rank);
}
