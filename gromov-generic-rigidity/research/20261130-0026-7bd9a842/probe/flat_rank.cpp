// Exact row elimination for restrictions to one translated flat per coordinate pair.
// Build with c++ -O3 -std=c++17 flat_rank.cpp -o /tmp/flat_rank
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>

using Exponent = std::uint64_t;
constexpr unsigned prime = 251;
constexpr int bits = 5;
struct Entry { int col; unsigned char val; };
struct Flat { int i, j; std::array<unsigned, 32> ai{}, aj{}; };

void list_terms(int n, int pos, int degree, Exponent term, std::vector<Exponent>& result) {
    if (pos == n-1) {
        result.push_back(term | (Exponent(degree) << (bits*pos)));
        return;
    }
    for (int k = degree; k >= 0; --k)
        list_terms(n, pos+1, degree-k, term | (Exponent(k) << (bits*pos)), result);
}

int main(int argc, char** argv) {
    if (argc < 3) return 2;
    const int n = std::atoi(argv[1]), d = std::atoi(argv[2]);
    if (n < 3 || n > 12 || d < 0 || d >= 32) return 2;
    std::int64_t state = argc > 3 ? std::atoll(argv[3]) : 381;
    auto offset = [&]() {
        state = (state * 48271) % 2147483647;
        return unsigned(1 + state % (prime-1));
    };
    std::vector<Flat> flats;
    for (int i=0; i<n; ++i) for (int j=i+1; j<n; ++j) {
        Flat flat;
        flat.i=i; flat.j=j;
        const unsigned ai=offset(), aj=offset();
        flat.ai[0]=flat.aj[0]=1;
        for (int k=1; k<=d; ++k) {
            flat.ai[k]=flat.ai[k-1]*ai%prime;
            flat.aj[k]=flat.aj[k-1]*aj%prime;
        }
        flats.push_back(flat);
    }
    std::vector<Exponent> terms;
    for (int deg=d; deg>=0; --deg) list_terms(n,0,deg,0,terms);
    std::unordered_map<Exponent, int> index;
    for (std::size_t col=0; col<terms.size(); ++col) index.emplace(terms[col], int(col));
    std::vector<unsigned char> work(terms.size());
    std::vector<std::vector<Entry>> pivot(terms.size());
    std::array<unsigned,prime> inverse{};
    unsigned char mult[prime][prime]{};
    for (unsigned a=1; a<prime; ++a) for (unsigned b=1; b<prime; ++b) {
        mult[a][b]=a*b%prime;
        if (mult[a][b]==1) inverse[a]=b;
    }
    std::size_t rank=0, rows=0;
    for (int shell=0; shell<=d && rank<terms.size(); ++shell) {
        std::vector<Exponent> restricted;
        list_terms(n-2,0,d-shell,0,restricted);
        for (const Flat& flat : flats) {
            for (Exponent beta : restricted) {
                ++rows;
                Exponent base=0;
                for (int a=0, b=0; a<n; ++a) if (a!=flat.i && a!=flat.j) {
                    base |= ((beta>>(bits*b++)) & 31) << (bits*a);
                }
                const int largest=index.at(base);
                for (int k=0; k<=shell; ++k) for (int l=0; l<=shell-k; ++l) {
                    Exponent term=base | (Exponent(k)<<(bits*flat.i)) | (Exponent(l)<<(bits*flat.j));
                    work[index.at(term)]=flat.ai[k]*flat.aj[l]%prime;
                }
                for (int k=largest; k>=0; --k) {
                    unsigned coeff=work[k];
                    if (!coeff) continue;
                    if (pivot[k].empty()) {
                        unsigned scale=inverse[coeff];
                        for (int c=0; c<=k; ++c) if (work[c]) {
                            pivot[k].push_back({c,mult[scale][work[c]]});
                            work[c]=0;
                        }
                        ++rank;
                        break;
                    }
                    for (const Entry& e : pivot[k]) {
                        unsigned val=work[e.col]+prime-mult[coeff][e.val];
                        work[e.col]=val>=prime ? val-prime : val;
                    }
                }
                if (rank==terms.size()) break;
            }
            if (rank==terms.size()) break;
        }
        if (std::getenv("PROBE_PROGRESS"))
            std::cerr<<"shell "<<shell<<" rank "<<rank<<'/'<<terms.size()<<std::endl;
    }
    std::cout<<"n="<<n<<" degree="<<d<<" tested_rows="<<rows
             <<" columns="<<terms.size()<<" rank_mod_251="<<rank<<std::endl;
    return 0;
}
