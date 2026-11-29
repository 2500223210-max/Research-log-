// Kernel over F_101 for a little-endian, row-major uint16 matrix.
// Usage: kernel input rows columns output
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char **argv) {
    if (argc != 5) return 1;
    int rows = std::atoi(argv[2]), columns = std::atoi(argv[3]);
    FILE *input = std::fopen(argv[1], "rb");
    if (!input) return 2;
    std::vector<std::vector<uint16_t>> matrix(rows, std::vector<uint16_t>(columns));
    for (auto &row : matrix) {
        if (std::fread(row.data(), 2, columns, input) != static_cast<size_t>(columns)) return 3;
    }
    std::fclose(input);
    std::vector<int> pivots, free_columns;
    for (int c = 0; c < columns; ++c) {
        int row = pivots.size(), hit = row;
        while (hit < rows && !matrix[hit][c]) ++hit;
        if (hit == rows) { free_columns.push_back(c); continue; }
        std::swap(matrix[hit], matrix[row]);
        auto &pivot = matrix[row];
        unsigned inverse = 1;
        while (inverse * pivot[c] % 101 != 1) ++inverse;
        for (int k = c; k < columns; ++k) pivot[k] = pivot[k] * inverse % 101;
        for (int j = row + 1; j < rows; ++j) {
            auto &other = matrix[j];
            if (!other[c]) continue;
            unsigned factor = 101 - other[c];
            for (int k = c; k < columns; ++k) other[k] = (other[k] + factor * pivot[k]) % 101;
        }
        pivots.push_back(c);
    }
    FILE *output = std::fopen(argv[4], "wb");
    if (!output) return 4;
    for (int c : free_columns) {
        std::vector<uint16_t> vector(columns, 0);
        vector[c] = 1;
        for (int i = static_cast<int>(pivots.size()) - 1; i >= 0; --i) {
            uint64_t sum = 0;
            for (int k = pivots[i] + 1; k < columns; ++k)
                sum += matrix[i][k] * static_cast<unsigned>(vector[k]);
            vector[pivots[i]] = (101 - sum % 101) % 101;
        }
        std::fwrite(vector.data(), 2, columns, output);
    }
    std::fclose(output);
    std::printf("rank %zu, nullity %zu\n", pivots.size(), free_columns.size());
}
