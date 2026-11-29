// Kernel for a row-major modular matrix. Default F101 uses uint16. FIELD43 uses bytes.
// Usage: kernel input rows columns output
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

#if defined(FIELD97)
using Entry = uint8_t;
constexpr unsigned prime = 97;
#elif defined(FIELD43)
using Entry = uint8_t;
constexpr unsigned prime = 43;
#else
using Entry = uint16_t;
constexpr unsigned prime = 101;
#endif

int main(int argc, char **argv) {
    if (argc != 5) return 1;
    int rows = std::atoi(argv[2]), columns = std::atoi(argv[3]);
    FILE *input = std::fopen(argv[1], "rb");
    if (!input) return 2;
    std::vector<std::vector<Entry>> matrix(rows, std::vector<Entry>(columns));
    for (auto &row : matrix) {
        if (std::fread(row.data(), sizeof(Entry), columns, input) != static_cast<size_t>(columns)) return 3;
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
        while (inverse * pivot[c] % prime != 1) ++inverse;
        for (int k = c; k < columns; ++k) pivot[k] = pivot[k] * inverse % prime;
        for (int j = row + 1; j < rows; ++j) {
            auto &other = matrix[j];
            if (!other[c]) continue;
            unsigned factor = prime - other[c];
            for (int k = c; k < columns; ++k) other[k] = (other[k] + factor * pivot[k]) % prime;
        }
        pivots.push_back(c);
    }
    FILE *output = std::fopen(argv[4], "wb");
    if (!output) return 4;
    for (int c : free_columns) {
        std::vector<Entry> vector(columns, 0);
        vector[c] = 1;
        for (int i = static_cast<int>(pivots.size()) - 1; i >= 0; --i) {
            uint64_t sum = 0;
            for (int k = pivots[i] + 1; k < columns; ++k)
                sum += matrix[i][k] * static_cast<unsigned>(vector[k]);
            vector[pivots[i]] = (prime - sum % prime) % prime;
        }
        std::fwrite(vector.data(), sizeof(Entry), columns, output);
    }
    std::fclose(output);
    std::printf("rank %zu, nullity %zu\n", pivots.size(), free_columns.size());
}
