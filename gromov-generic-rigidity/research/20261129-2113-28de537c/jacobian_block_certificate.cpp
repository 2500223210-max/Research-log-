#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Byte=uint8_t;
const int P=101;
struct Stream { int64_t s=17; int next(){s=48271*s%2147483647;return s%P;} };
struct Elim {vector<int> cols; int det;};
Elim elim(vector<Byte>& A,int rows,int cols) {
    int i=0,det=1; vector<int> piv;
    int inv[P]={}; for(int k=1;k<P;k++) for(int l=1;l<P;l++) if(k*l%P==1) inv[k]=l;
    vector<Byte> table(P*cols);
    for(int j=0;j<cols&&i<rows;j++) {
        int k=rows-1;while(k>=i&&!A[k*cols+j])--k;if(k<i)continue;
        if(k!=i){for(int l=j;l<cols;l++) swap(A[i*cols+l],A[k*cols+l]);det=P-det;}
        Byte* row=&A[i*cols]; int d=row[j];det=det*d%P;
        for(int l=j;l<cols;l++) row[l]=row[l]*inv[d]%P;
        for(int a=1;a<P;a++) {
            Byte* t=&table[a*cols];
            for(int l=j;l<cols;l++)t[l]=a*row[l]%P;
        }
        for(int k2=i+1;k2<rows;k2++) {
            Byte* next=&A[k2*cols];int a=next[j];if(!a)continue;
            Byte* t=&table[a*cols];
            for(int l=j;l<cols;l++){int v=next[l]-t[l];next[l]=v+(v<0?P:0);}
        }
        piv.push_back(j);i++;
    }
    return {piv,det};
}
#include <cmath>
void block(int b,int s){
 Stream rng; vector<vector<Byte>> M(6,vector<Byte>(s*b*b));
 auto val=[&](int pair,int a,int i,int j) -> int{return M[pair][a*b*b+i*b+j];};
 for(int k=0;k<6;k++)for(int a=0;a<s;a++)for(int l=0;l<b*b;l++)M[k][a*b*b+l]=l<s?(a==l):rng.next();
 vector<array<int,2>> pairs;vector<array<int,3>> tris;
 for(int i=0;i<b;i++)for(int j=i;j<b;j++){
  pairs.push_back({i,j});for(int k=j;k<b;k++)tris.push_back({i,j,k});
 }
 int h=pairs.size(),nt=tris.size(); cout<<b<<" "<<s;
 for(int which=0;which<3;which++){
  int nr=which==0?nt*b:(which==1?h*b*b:b*b*b*b);int nc=which==0?h*s:(which==1?h*s+s*s:3*s*s);
  vector<Byte>A(nr*nc);
  if(which==0){
   for(int t=0;t<nt;t++)for(int j=0;j<b;j++)for(int x=0;x<h;x++)for(int i=0;i<b;i++){
    auto v=pairs[x];array<int,3> test={v[0],v[1],i};sort(test.begin(),test.end());
    if(test==tris[t])for(int a=0;a<s;a++)A[(t*b+j)*nc+x*s+a]=val(0,a,i,j);
   }
  }else if(which==1){
   for(int t=0;t<h;t++)for(int y=0;y<b;y++)for(int z=0;z<b;z++){
    int i=pairs[t][0],j=pairs[t][1],off=((t*b+y)*b+z)*nc;
    for(int a=0;a<s;a++)A[off+t*s+a]=val(3,a,y,z);
    for(int a=0;a<s;a++)for(int c=0;c<s;c++){
      int v=val(0,a,i,y)*val(1,c,j,z);
      if(i!=j)v+=val(0,a,j,y)*val(1,c,i,z);
      A[off+h*s+a*s+c]=v%P;
    }
   }
  }else{
   for(int i=0;i<b;i++)for(int j=0;j<b;j++)for(int k=0;k<b;k++)for(int l=0;l<b;l++){
    int off=(((i*b+j)*b+k)*b+l)*nc;
    for(int a=0;a<s;a++)for(int c=0;c<s;c++){
     int ac=a*s+c;
     A[off+ac]=val(0,a,i,j)*val(5,c,k,l)%P;
     A[off+s*s+ac]=val(1,a,i,k)*val(4,c,j,l)%P;
     A[off+2*s*s+ac]=val(2,a,i,l)*val(3,c,j,k)%P;
    }
   }
  }
  auto e=elim(A,nr,nc);cout<<" | "<<nr<<" "<<nc<<" "<<e.cols.size()<<" "<<e.det<<flush;
 }
 cout<<endl;
}
int main(int argc,char**argv){for(int k=1;k<argc;k++){int b=atoi(argv[k]),s=1;while(3*s*s<b*b*b*b)s++;block(b,s);}}
