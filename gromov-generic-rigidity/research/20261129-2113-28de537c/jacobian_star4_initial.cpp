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
        int k=i;while(k<rows&&!A[k*cols+j])++k;if(k==rows)continue;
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
struct Term{array<int,4> dir;array<int,5> shape;};
int mod(int x){return (x%P+P)%P;}
void all(int M,int rep){
 int K=M-4;Stream rng;vector<vector<Term>> G(M+1);
 for(int d=3;d<=M;d++)for(int j=0;j<rep;j++){Term v;for(int &x:v.dir)x=rng.next();for(int &x:v.shape)x=rng.next();G[d].push_back(v);}
 vector<array<int,4>> pows;vector<int> deg,parent,letter;map<array<int,4>,int> index;
 for(int k=0;k<=K;k++)for(int i=0;i<=k;i++)for(int j=0;j<=k-i;j++)for(int l=0;l<=k-i-j;l++){
  array<int,4> a={i,j,l,k-i-j-l};int id=pows.size();index[a]=id;pows.push_back(a);deg.push_back(k);
  int h=0;while(h<4&&!a[h])h++;if(h<4)a[h]--;parent.push_back(h<4?index.at(a):0);letter.push_back(h%4);
 }
 vector<int> fac(M+1,1);for(int d=1;d<=M;d++)fac[d]=fac[d-1]*d%P;
 int NC=pows.size(),L=M-2,ns=10*(M+1);vector<Byte>A(ns*L*NC,0);int sample=0;
 for(int a=0;a<5;a++)for(int b=a+1;b<5;b++)for(int z=1;z<=M+1;z++,sample++){
  array<int,4>rho{},eta{};vector<int> active;
  for(int i=0;i<4;i++)if(i!=a-1&&i!=b-1)active.push_back(i);
  rho[active[0]]=1;rho[active[1]]=z;
  if(a){eta[a-1]=1;eta[b-1]=-1;}else{rho[active[2]]=-1-z;eta[b-1]=1;}
  array<int,5> tvec{};int ii=0;
  for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){if(i==0&&j==1)continue;tvec[ii++]=rho[i]*eta[j]+rho[j]*eta[i];}
  array<int,5> ell{};for(int i=0;i<4;i++){ell[0]+=rho[i];ell[i+1]=rho[i];}
  for(int d=3;d<=M;d++)for(Term g:G[d]){
   int t=0;for(int i=0;i<5;i++)t+=tvec[i]*g.shape[i];t=mod(t)*fac[d]%P;if(!t)continue;
   array<int,5> e{};for(int i=0;i<4;i++){e[0]+=g.dir[i];e[i+1]=g.dir[i];}
   auto eval=[&](int s){int val=0;for(int i=0;i<5;i++){
     int u=mod((i?1:-1)*ell[i]*ell[i]);
     for(int j=0;j<5;j++)if(j!=i)u=u*mod(ell[j]+s*e[j])%P;
     val+=u;
    }return mod(val);};
   int vp=eval(1),vn=eval(-1),q3=mod(51*(vp-vn)),q4=mod(51*(vp+vn));
   vector<int> poly(NC*(K+1),0);poly[0]=1;
   for(int c=0;c<NC;c++){
    int k=deg[c],level=7+k-d;
    int* co=&poly[c*(K+1)];
    if(c){int* pr=&poly[parent[c]*(K+1)];int h=letter[c];
      co[0]=mod(rho[h]*pr[0]);for(int u=1;u<=k;u++)co[u]=mod(rho[h]*pr[u]+g.dir[h]*pr[u-1]);}
    if(level<3||level>M)continue;
    int v=(d-3<=k?q3*co[d-3]:0)+(d>=4&&d-4<=k?q4*co[d-4]:0);
    Byte& out=A[((sample*L+(level-3))*NC)+c];out=(out+t*v)%P;
   }
  }
 }
 for(int m=8;m<=M;m++){
  int nco=0;while(nco<NC&&deg[nco]<=m-4)nco++;
  for(int low=3;low<=4;low++){
   vector<Byte>B((size_t)ns*(m-low+1)*nco);
   for(int s=0;s<ns;s++)for(int l=low;l<=m;l++)copy_n(&A[(s*L+l-3)*NC],nco,&B[(s*(m-low+1)+l-low)*nco]);
   auto e=elim(B,ns*(m-low+1),nco);
   cout<<"M="<<m<<" low="<<low<<" ncols="<<nco<<" rank="<<e.cols.size()<<" checksum="<<e.det<<"\n"<<flush;
  }
 }
}
int main(int argc,char**argv){all(argc>1?atoi(argv[1]):14,argc>2?atoi(argv[2]):3);}
