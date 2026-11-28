#include <algorithm>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using UInt = std::uint32_t;
using Wide = std::uint64_t;
constexpr UInt prime = 2013265921; // 15 * 2^27 + 1
constexpr UInt primitiveRoot = 31;

UInt multiply(UInt first, UInt second) {
    return Wide(first) * second % prime;
}

UInt power(UInt base, UInt exponent) {
    UInt value = 1;
    for (; exponent != 0; exponent /= 2) {
        if (exponent % 2 != 0) value = multiply(value, base);
        base = multiply(base, base);
    }
    return value;
}

void transform(std::vector<UInt>& values, bool inverse) {
    const std::size_t size = values.size();
    for (std::size_t i = 1, j = 0; i < size; ++i) {
        auto bit = size / 2;
        for (; (j & bit) != 0; bit /= 2) j ^= bit;
        j ^= bit;
        if (i < j) std::swap(values[i], values[j]);
    }
    for (std::size_t length = 2; length <= size; length *= 2) {
        UInt step = power(primitiveRoot, (prime - 1) / length);
        if (inverse) step = power(step, prime - 2);
        for (std::size_t start = 0; start < size; start += length) {
            UInt phase = 1;
            for (std::size_t j = 0; j < length / 2; ++j) {
                const UInt even = values[start + j];
                const UInt odd = multiply(values[start + j + length / 2], phase);
                const UInt total = even + odd;
                values[start + j] = total >= prime ? total - prime : total;
                values[start + j + length / 2] = even >= odd ? even - odd : even + prime - odd;
                phase = multiply(phase, step);
            }
        }
    }
    if (inverse) {
        const auto scale = power(size, prime - 2);
        for (auto& coefficient : values) coefficient = multiply(coefficient, scale);
    }
}

int main(int argc, char** argv) {
    if (argc != 3) throw std::invalid_argument("usage: theta-cube MAX_N OUTPUT.bin");
    const std::size_t limit = std::stoull(argv[1]);
    if (!limit || limit > ((1UL << 27) - 1) / 3) throw std::invalid_argument("unsupported MAX_N");
    std::size_t size = 1;
    while (size <= 3 * limit) size *= 2;
    std::vector<UInt> coefficients(size);
    coefficients[0] = 1;
    for (std::size_t j = 1; j * j <= limit; ++j) coefficients[j * j] = 2;
    transform(coefficients, false);
    for (auto& value : coefficients) value = multiply(multiply(value, value), value);
    transform(coefficients, true);
    // The lift is unique: for n<=limit, r_3(n)<=2(2 floor(sqrt(n))+1)^2 < prime.
    const std::size_t bound = 2 * std::size_t(std::pow(2 * std::floor(std::sqrt(limit)) + 1, 2));
    if (bound >= prime) throw std::overflow_error("coefficient range exceeds modulus");
    const UInt first[] = {1,6,12,8,6,24,24,0,12,30,24};
    for (std::size_t n = 0; n <= std::min<std::size_t>(limit, 10); ++n)
        if (coefficients[n] != first[n]) throw std::runtime_error("low coefficient check");
    for (std::size_t n = 1; n <= limit; ++n) {
        if (coefficients[n] > bound) throw std::runtime_error("lift bound");
        if (n % 4 == 0 && coefficients[n] != coefficients[n/4]) throw std::runtime_error("fourfold check");
        if (n % 8 == 7 && coefficients[n] != 0) throw std::runtime_error("excluded residue check");
    }
    std::ofstream output(argv[2], std::ios::binary);
    output.write(reinterpret_cast<const char*>(coefficients.data()), (limit + 1) * sizeof(UInt));
    if (!output) throw std::runtime_error("binary output failed");
    std::cout << "Verified and wrote " << limit + 1 << " exact coefficients.\n";
}

