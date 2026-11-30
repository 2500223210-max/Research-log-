#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>

using Entry = std::pair<int,int>;
using Column = std::vector<Entry>;
constexpr int prime = 1009;

bool read_word(int &number) {
    std::int32_t value;
    if (!std::cin.read(reinterpret_cast<char*>(&value), sizeof(value))) return false;
    number = value;
    return true;
}
int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);
    int rows, column_count;
    if (!read_word(rows) || !read_word(column_count)) return 2;
    std::vector<Column> basis(rows);
    std::vector<int> inverse(prime);
    inverse[1] = 1;
    for (int i=2; i<prime; ++i)
        inverse[i] = prime - (prime/i)*inverse[prime%i] % prime;
    int rank=0;
    long long stored=0, reductions=0;
    for (int j=0; j<column_count; ++j) {
        int length;
        if (!read_word(length)) return 2;
        Column col, next;
        for (int i=0; i<length; ++i) {
            int r,c;
            if (!read_word(r) || !read_word(c) || r<0 || r>=rows || c<=0 || c>=prime) return 3;
            col.emplace_back(r,c);
        }
        if (!std::is_sorted(col.begin(),col.end())) return 4;
        while (!col.empty()) {
            const int r=col.front().first, factor=col.front().second;
            auto &pivot=basis[r];
            if (pivot.empty()) {
                for (auto &e:col) e.second=e.second*inverse[factor]%prime;
                pivot.swap(col);
                stored+=pivot.size();
                ++rank;
                break;
            }
            ++reductions;
            next.clear();
            next.reserve(std::max(col.size(),pivot.size()));
            std::size_t u=1,v=1;
            while (u<col.size() || v<pivot.size()) {
                if (v==pivot.size() || (u<col.size() && col[u].first<pivot[v].first)) {
                    next.push_back(col[u++]);
                } else if (u==col.size() || pivot[v].first<col[u].first) {
                    next.emplace_back(pivot[v].first, prime-(factor*pivot[v].second)%prime);
                    ++v;
                } else {
                    int c=(col[u].second+prime*prime-factor*pivot[v].second)%prime;
                    if (c) next.emplace_back(col[u].first,c);
                    ++u;
                    ++v;
                }
            }
            col.swap(next);
        }
    }
    std::cout << "rows " << rows << " columns " << column_count << " rank " << rank
              << " stored " << stored << " reductions " << reductions << '\n';
    return 0;
}
