#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Word=uint64_t;
struct BitMatrix {
 int nr,nc,words; vector<Word> data;
 BitMatrix(int m,int n):nr(m),nc(n),words((n+63)/64),data((size_t)m*words,0){}
 Word *row(int i){return data.data()+(size_t)i*words;}
};
void xorAt(Word* p,const Word* v,int nwords,int offset){
 int shift=offset%64,start=offset/64;
 for(int k=0;k<nwords;k++){
   Word w=v[k];p[start+k]^=w<<shift;
   if(shift&&(w>>(64-shift)))p[start+k+1]^=w>>(64-shift);
 }
}
void outer(Word* dest,const Word* left,const Word* right,int s,int unit,int off){
 for(int k=0;k<unit;k++){
  Word w=left[k];while(w){int bit=__builtin_ctzll(w),a=64*k+bit;
   xorAt(dest,right,unit,off+a*s); w&=w-1;
  }
 }
}
void eliminate(BitMatrix& M){
 int m=M.nr,n=M.nc,nw=M.words;
 vector<int> ri(m);for(int i=0;i<m;i++)ri[i]=i;
 vector<Word> tab(256*nw);
 int r=0,c=0; uint64_t hash=1469598103934665603ULL;
 auto add=[&](Word *d,const Word *s,int beg){for(int w=beg;w<nw;w++)d[w]^=s[w];};
 auto bit=[](const Word* data,int i){return (data[i/64]>>(i%64))&1;};
 while(r<m&&c<n){
  int piv[8];int count=0,beg=c/64;
  while(count<8&&r+count<m&&c<n){
   int p=r+count;
   for(;p<m;p++){
    Word *d=M.row(ri[p]);
    for(int k=0;k<count;k++)if(bit(d,piv[k]))add(d,M.row(ri[r+k]),beg);
    if(bit(d,c))break;
   }
   if(p==m){c++;continue;}
   swap(ri[p],ri[r+count]);Word* s=M.row(ri[r+count]);
   for(int k=0;k<count;k++){Word* d=M.row(ri[r+k]);if(bit(d,c))add(d,s,beg);}
   hash=(hash^(uint64_t)c)*1099511628211ULL; piv[count++]=c++;
  }
  if(!count)break;
  for(int mask=1;mask<(1<<count);mask++){
   int k=__builtin_ctz(mask);const Word *a=&tab[(mask&(mask-1))*nw], *b=M.row(ri[r+k]);Word *z=&tab[mask*nw];
   for(int w=beg;w<nw;w++)z[w]=a[w]^b[w];
  }
  for(int j=r+count;j<m;j++){
    Word* d=M.row(ri[j]);int mask=0;for(int k=0;k<count;k++)mask|=int(bit(d,piv[k]))<<k;
    if(mask)add(d,&tab[mask*nw],beg);
  }
  r+=count;
 }
 cout<<" "<<m<<"x"<<n<<":"<<r<<","<<hash<<flush;
}
void run(int b,int seed){
 int s=1;while(3*s*s<b*b*b*b)s++;
 int unit=(s+63)/64;vector<Word>E((size_t)6*b*b*unit,0);
 auto edge=[&](int pair,int i,int j){return &E[((size_t)pair*b*b+i*b+j)*unit];};
 int64_t q=seed;
 for(int p=0;p<6;p++)for(int a=0;a<s;a++)for(int ij=0;ij<b*b;ij++){
    int v=(ij==a);if(ij>=s){q=48271*q%2147483647;v=q%2;}
    if(v)edge(p,ij/b,ij%b)[a/64]|=Word(1)<<(a%64);
 }
 vector<array<int,2>> pairs;vector<array<int,3>> tris;vector<int> idx(b*b);
 for(int i=0;i<b;i++)for(int j=i;j<b;j++){
  idx[i*b+j]=idx[j*b+i]=pairs.size();pairs.push_back({i,j});
  for(int k=j;k<b;k++)tris.push_back({i,j,k});
 }
 int h=pairs.size();cout<<b<<" "<<s<<" seed "<<seed<<flush;
 {
  BitMatrix A(tris.size()*b,h*s);
  for(int t=0;t<(int)tris.size();t++)for(int j=0;j<b;j++){
   auto v=tris[t];Word *d=A.row(t*b+j);
   for(int k=0;k<3;k++){if(k&&v[k-1]==v[k])continue;
    int i=v[k],x=v[(k+1)%3],y=v[(k+2)%3];xorAt(d,edge(0,i,j),unit,idx[x*b+y]*s);}
  }
  eliminate(A);
 }
 {
  BitMatrix A(h*b*b,h*s+s*s);
  for(int t=0;t<h;t++)for(int y=0;y<b;y++)for(int z=0;z<b;z++){
   int i=pairs[t][0],j=pairs[t][1];Word* d=A.row((t*b+y)*b+z);
   xorAt(d,edge(3,y,z),unit,t*s);
   outer(d,edge(0,i,y),edge(1,j,z),s,unit,h*s);
   if(i!=j)outer(d,edge(0,j,y),edge(1,i,z),s,unit,h*s);
  }
  eliminate(A);
 }
 {
  BitMatrix A(b*b*b*b,3*s*s);
  for(int i=0;i<b;i++)for(int j=0;j<b;j++)for(int k=0;k<b;k++)for(int l=0;l<b;l++){
   Word* d=A.row(((i*b+j)*b+k)*b+l);
   outer(d,edge(0,i,j),edge(5,k,l),s,unit,0);
   outer(d,edge(1,i,k),edge(4,j,l),s,unit,s*s);
   outer(d,edge(2,i,l),edge(3,j,k),s,unit,2*s*s);
  }
  eliminate(A);
 }
 cout<<endl;
}
int main(int argc,char** argv){for(int i=1;i<argc;i++)run(atoi(argv[i]),17);}
