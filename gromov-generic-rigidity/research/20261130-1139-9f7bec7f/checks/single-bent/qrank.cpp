// Rank of sparse integer columns over Q. Input indices are zero-based.
#include <gmpxx.h>

#include <iostream>
#include <map>
#include <vector>

using SparseColumn = std::map<int, mpz_class>;

void remove_content(SparseColumn& column) {
    mpz_class content = 0;
    for (const auto& [index, coefficient] : column) {
        mpz_gcd(content.get_mpz_t(), content.get_mpz_t(), coefficient.get_mpz_t());
        if (content == 1) return;
    }
    if (content > 1) {
        for (auto& [index, coefficient] : column) coefficient /= content;
    }
}

void cancel_pivot(SparseColumn& column, const SparseColumn& pivot_column) {
    const mpz_class coefficient = column.begin()->second;
    const mpz_class pivot = pivot_column.begin()->second;
    mpz_class divisor;
    mpz_gcd(divisor.get_mpz_t(), coefficient.get_mpz_t(), pivot.get_mpz_t());
    const mpz_class left = pivot / divisor;
    const mpz_class right = coefficient / divisor;
    if (left != 1) {
        for (auto& [index, value] : column) value *= left;
    }
    for (const auto& [index, value] : pivot_column) {
        auto position = column.try_emplace(index, 0).first;
        position->second -= right * value;
        if (position->second == 0) column.erase(position);
    }
    remove_content(column);
}

int main() {
    std::ios::sync_with_stdio(false);
    int row_count, column_count;
    if (!(std::cin >> row_count >> column_count) || row_count < 0 || column_count < 0) return 1;
    std::vector<SparseColumn> basis(row_count);
    int rank = 0;
    for (int column_index = 0; column_index < column_count; ++column_index) {
        int length;
        if (!(std::cin >> length) || length < 0) return 1;
        SparseColumn column;
        for (int k = 0; k < length; ++k) {
            int index;
            mpz_class coefficient;
            if (!(std::cin >> index >> coefficient) || index < 0 || index >= row_count) return 1;
            if (coefficient != 0) {
                if (!column.emplace(index, coefficient).second) return 1;
            }
        }
        while (!column.empty()) {
            auto& pivot_column = basis[column.begin()->first];
            if (pivot_column.empty()) {
                pivot_column = std::move(column);
                ++rank;
                break;
            }
            cancel_pivot(column, pivot_column);
        }
    }
    std::cout << rank << '\n';
}
