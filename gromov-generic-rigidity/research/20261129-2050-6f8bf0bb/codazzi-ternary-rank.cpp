// rank over F_3 of a row-major little-endian int16 matrix on a little-endian host.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 3) return 1;
    int rows = std::atoi(argv[1]), cols = std::atoi(argv[2]);
    if (rows <= 0 || cols <= 0) return 1;
    int words = (cols + 63) / 64;
    std::vector<uint64_t> ones(size_t(rows) * words), twos(size_t(rows) * words);
    std::vector<int16_t> buffer(cols);
    std::vector<int> permutation(rows);
    for (int i = 0; i < rows; ++i) {
        permutation[i] = i;
        if (std::fread(buffer.data(), sizeof(int16_t), cols, stdin) != size_t(cols)) return 2;
        for (int j = 0; j < cols; ++j) {
            if (buffer[j] == 0) continue;
            if (buffer[j] != 1 && buffer[j] != 2) return 3;
            auto& plane = buffer[j] == 1 ? ones : twos;
            plane[size_t(i) * words + j / 64] |= uint64_t(1) << (j % 64);
        }
    }

    int rank = 0;
    for (int col = 0; col < cols; ++col) {
        uint64_t mask = uint64_t(1) << (col % 64);
        int pos = rank;
        while (pos < rows) {
            size_t index = size_t(permutation[pos]) * words + col / 64;
            if ((ones[index] | twos[index]) & mask) break;
            ++pos;
        }
        if (pos == rows) continue;
        std::swap(permutation[pos], permutation[rank]);
        size_t pivot = size_t(permutation[rank]) * words;
        auto* e1 = ones.data() + pivot;
        auto* e2 = twos.data() + pivot;
        if (e2[col / 64] & mask) std::swap(e1, e2);
        for (int i = rank + 1; i < rows; ++i) {
            size_t offset = size_t(permutation[i]) * words;
            auto* a = ones.data() + offset;
            auto* b = twos.data() + offset;
            bool subtract = a[col / 64] & mask;
            if (!subtract && !(b[col / 64] & mask)) continue;
            auto* c = subtract ? e2 : e1;
            auto* d = subtract ? e1 : e2;
            for (int t = col / 64; t < words; ++t) {
                uint64_t zero_ab = ~(a[t] | b[t]), zero_cd = ~(c[t] | d[t]);
                uint64_t result_one = (zero_ab & c[t]) | (a[t] & zero_cd) | (b[t] & d[t]);
                uint64_t result_two = (zero_ab & d[t]) | (b[t] & zero_cd) | (a[t] & c[t]);
                a[t] = result_one;
                b[t] = result_two;
            }
        }
        ++rank;
    }
    std::printf("rank mod 3 %d\n", rank);
}
