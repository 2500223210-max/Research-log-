# A cyclic finite certificate for the three opposite-pair products

In the four-label Gauss method take $b=20$ variables in each block and $s=231$ mixed quadrics per block pair. All three required quartic multiplication tests are surjective in characteristic zero. For $n=20M$ this proves the pointwise arbitrary-comparator Gauss conclusion for $r\le169\binom M2$, with leading coefficient $169/800=0.21125$ rather than $19/90$. This argument does not use an asymptotic freeness theorem. Arbitrary $n$ inherit the same coefficient by restriction to $20\lfloor n/20\rfloor$ variables as in four-label-gauss.md.

For three repeated labels the symmetric mixed subspace has dimension $210\le231$ and gives the existing $(3,1)$ witness. For $(2,1,1)$ split one of the singly occurring blocks into two subspaces of dimension ten and use the two rectangle spaces, each of dimension 200, and a symmetric mixed subspace on the remaining edge. The proof in four-label-gauss.md applies. The only new test is the four-distinct-label case.

Assign the twenty coordinate variables in each block weights $0,\ldots,19$ modulo 20. Each pair ambient space then has dimension 20 in every total weight. For edge $e$ and weight $u$ select $s_{e,u}=11+\operatorname{bit}_u(H_e)$ independent forms, where the six masks in edge order $12,13,14,23,24,34$ are
$$
              497481,626044,476022,260421,937267,867148.
$$
Each mask has eleven set bits, so the total is 231. Weight $w$ of the fourfold space has dimension 8000. Its source dimension is the sum of the three cyclic convolutions of the widths on opposite edges; these dimensions in ascending weight order are
$$
8005,8005,8005,8003,8005,8003,8004,8002,8005,8006,
8004,8003,8003,8003,8006,8003,8007,8002,8004,8005.
$$
In the following exact binary computation, seed 173 gives rank 8000 at every weight except weight 17, where it gives 7999. Seed 174 gives rank 8000 at weight 17 (its pivot-column hash using the repository routine is 361125990221426307). This proves all rank opens nonempty in the *same fixed weight-profile parameter space*. Each binary minor lifts to a nonzero integer polynomial in the entries of the corresponding homogeneous edge forms. The product of the twenty witness minors is nonzero over the reals. Thus the two different seeds create no simultaneous-realization assumption. The simultaneous four-block test in turn propagates over every four-subset of an arbitrary finite number of blocks by the same finite product argument. The pure-block stress argument of block-gauss.md is unchanged.

## Reproduction

Save the following listing as a temporary C++ source and add this note's directory to the compiler include path. It reuses only the matrix format and exact binary elimination function from jacobian_block_binary.cpp, blob 501ea2d89a14a1b61040c2a15a1a915fa761290d. Compile with C++17 and optimization; call with arguments 173 and 174 separately. Coordinate rows of each edge weight are ordered by the first of its two block indices' coordinate values. The fourth variable weight is determined by the other three. The three products enumerate edge pairs $(12,34),(13,24),(14,23)$.

```cpp
#include <random>
#define main oldmain
#include "jacobian_block_binary.cpp"
#undef main
int main(int argc,char**argv){
 const int b=20,H[6]={497481,626044,476022,260421,937267,867148};
 int E[6][20][20],s[6][20],offset[3][20];
 std::mt19937 rng(argc>1?atoi(argv[1]):173);
 for(int e=0;e<6;e++)for(int w=0;w<b;w++){
  int k=s[e][w]=11+((H[e]>>w)&1),rk;
  do{unsigned piv[20]={};rk=0;for(int i=0;i<b;i++){unsigned v=E[e][w][i]=rng()% (1<<k);
   while(v){int h=__builtin_ctz(v);if(piv[h])v^=piv[h];else{piv[h]=v;rk++;break;}}}}while(rk<k);
 }
 for(int w=0;w<b;w++){
  int ncols=0;for(int m=0;m<3;m++)for(int a=0;a<b;a++){offset[m][a]=ncols;ncols+=s[m][a]*s[5-m][(w-a+b)%b];}
  BitMatrix M(b*b*b,ncols);int row=0;
  for(int i=0;i<b;i++)for(int j=0;j<b;j++)for(int k=0;k<b;k++){
   int l=(w-i-j-k+3*b)%b;int v[]={i,j,k,l};Word* out=M.row(row++);
   for(int m=0;m<3;m++){int a=(i+v[m+1])%b,h=(w-a+b)%b,n=s[5-m][h];
    int left=E[m][a][i],right=E[5-m][h][m==0?k:j];
    for(int c=0;c<s[m][a];c++)if((left>>c)&1){
     int idx=offset[m][a]+c*n;
     for(int z=0;z<n;z++)if((right>>z)&1)out[(idx+z)/64]|=1ULL<<((idx+z)%64);
    }
   }
  }
  eliminate(M);cout<<"\n";
 }
}
 ```
