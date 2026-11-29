// Exact rank of the native-order uint16 matrix from six_eighteen_stress_matrix.py.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <vector>

int main(int argc, char** argv) {
    constexpr unsigned prime = 101;
    constexpr int height = 6552, width = 3612;
    if (argc != 2) return 2;
    auto* input = std::fopen(argv[1], "rb");
    if (!input) return 2;
    std::vector<std::vector<uint16_t>> rows(height, std::vector<uint16_t>(width));
    for (auto& row : rows) {
        if (std::fread(row.data(), sizeof(uint16_t), width, input) != width) return 2;
        if (*std::max_element(row.begin(), row.end()) >= prime) return 2;
    }
    if (std::fgetc(input) != EOF) return 2;
    std::fclose(input);
    int rank = 0;
    for (int col = 0; col < width; ++col) {
        int pivot = rank;
        while (pivot < height && rows[pivot][col] == 0) ++pivot;
        if (pivot == height) continue;
        std::swap(rows[rank], rows[pivot]);
        auto& leading = rows[rank];
        unsigned inverse = 1;
        while ((inverse * leading[col]) % prime != 1) ++inverse;
        for (int j = col; j < width; ++j) leading[j] = (leading[j] * inverse) % prime;
        for (int i = rank + 1; i < height; ++i) {
            auto& row = rows[i];
            unsigned value = row[col];
            if (!value) continue;
            for (int j = col; j < width; ++j)
                row[j] = (row[j] + (prime - value) * leading[j]) % prime;
        }
        ++rank;
    }
    std::printf("rank %d of %d columns\n", rank, width);
    return rank == width ? 0 : 1;
}
