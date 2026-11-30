#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <map>
#include <string>
#include <vector>

// Sparse columns over F_1009. Ten bits hold one nonzero coefficient.
using Entry = std::uint32_t;
using Column = std::vector<Entry>;
constexpr int prime = 1009;
constexpr unsigned shift = 10;
constexpr Entry mask = (1u << shift) - 1u;
constexpr int max_rows = 1 << (32-shift);

Entry pack(int row,int coefficient) {
    return (static_cast<Entry>(row) << shift) | static_cast<Entry>(coefficient);
}
int row_of(Entry entry) { return static_cast<int>(entry >> shift); }
int value_of(Entry entry) { return static_cast<int>(entry & mask); }

bool read_word(int &number) {
    std::int32_t value;
    if (!std::cin.read(reinterpret_cast<char*>(&value), sizeof(value))) return false;
    number = value;
    return true;
}
int main(int argc, char** argv) {
    // Optional column-prefix ranks; checkpoint input: prefix_count and label.
    std::map<int, std::string> checkpoints;
    if (argc > 2) return 2;
    if (argc == 2) {
        std::ifstream input(argv[1]);
        if (!input) return 2;
        int prefix;
        std::string label;
        while (input >> prefix >> label) {
            if (prefix < 1 || !checkpoints.emplace(prefix, label).second) return 2;
        }
        if (!input.eof()) return 2;
    }
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);
    int rows, column_count;
    if (!read_word(rows) || !read_word(column_count) || rows<=0 || rows>max_rows) return 2;
    std::vector<Column> basis(rows);
    std::vector<int> inverse(prime);
    inverse[1] = 1;
    for (int i=2; i<prime; ++i)
        inverse[i] = prime - (prime/i)*inverse[prime%i] % prime;
    int rank=0;
    std::int64_t stored=0, reductions=0;
    for (int j=0; j<column_count; ++j) {
        int length;
        if (!read_word(length)) return 2;
        Column col, next;
        int last=-1;
        for (int i=0; i<length; ++i) {
            int r,c;
            if (!read_word(r) || !read_word(c) || r<=last || r>=rows || c<=0 || c>=prime) return 3;
            last=r;
            col.push_back(pack(r,c));
        }
        while (!col.empty()) {
            const int r=row_of(col.front()), factor=value_of(col.front());
            auto &pivot=basis[r];
            if (pivot.empty()) {
                pivot.reserve(col.size());
                for (Entry e:col)
                    pivot.push_back(pack(row_of(e),value_of(e)*inverse[factor]%prime));
                stored+=pivot.size();
                ++rank;
                break;
            }
            ++reductions;
            next.clear();
            next.reserve(std::max(col.size(),pivot.size()));
            std::size_t u=1,v=1;
            while (u<col.size() || v<pivot.size()) {
                if (v==pivot.size() || (u<col.size() && row_of(col[u])<row_of(pivot[v]))) {
                    next.push_back(col[u++]);
                } else if (u==col.size() || row_of(pivot[v])<row_of(col[u])) {
                    next.push_back(pack(row_of(pivot[v]),prime-(factor*value_of(pivot[v]))%prime));
                    ++v;
                } else {
                    int c=(value_of(col[u])+prime*prime-factor*value_of(pivot[v]))%prime;
                    if (c) next.push_back(pack(row_of(col[u]),c));
                    ++u;
                    ++v;
                }
            }
            col.swap(next);
        }
        auto mark=checkpoints.find(j+1);
        if (mark != checkpoints.end())
            std::cout << "prefix " << j+1 << " label " << mark->second
                      << " rank " << rank << std::endl;
    }
    std::cout << "rows " << rows << " columns " << column_count << " rank " << rank
              << " stored " << stored << " reductions " << reductions << '\n';
    return 0;
}
