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
using Exp=array<int,4>;
int md(int x){x%=P;return x<0?x+P:x;}
struct Layer{
 vector<Exp> ex; map<Exp,int> ix;
 vector<Byte> T;
};
struct Hterm{int normal,pair,factor,d;Exp gamma;};
void exact(int M,int seed,int ns){
 Stream st;st.s=seed;
 vector<Layer>L(M+2);int ncol=0;
 for(int k=0;k<=M+1;k++)for(int i=0;i<=k;i++)for(int j=0;j<=k-i;j++)for(int l=0;l<=k-i-j;l++){
  Exp a={i,j,l,k-i-j-l};int h=L[k].ex.size();L[k].ix[a]=h;L[k].ex.push_back(a);
  if(k<=M&&*min_element(a.begin(),a.end())>0)ncol++;
 }
 int pair[4][4],norm[10],pn=0,nn=0;
 vector<array<int,2>> pp;
 for(int i=0;i<4;i++)for(int j=i;j<4;j++){pair[i][j]=pair[j][i]=pn;pp.push_back({i,j});norm[pn++]=(i!=j&&(i!=0||j!=1))?nn++:-1;}
 vector<Hterm> terms;
 for(int a=0;a<5;a++)for(int d=3;d<=M;d++)for(int k=0;k<ns;k++){
   int ix=st.next()%L[d].ex.size();Exp h=L[d].ex[ix];int coef=st.next();
   for(int i=0;i<4;i++)for(int j=i;j<4;j++){
    int f=coef*(i==j?1:2)*h[i]*(h[j]-(i==j));if(!f)continue;
    auto gamma=h;gamma[i]--;gamma[j]--;terms.push_back({a,pair[i][j],md(f),d-2,gamma});
   }
 }
 vector<int> fact(M+3,1),inv(M+3,1);
 for(int k=1;k<M+3;k++){fact[k]=fact[k-1]*k%P;for(int a=1;a<P;a++)if(fact[k]*a%P==1)inv[k]=a;}
 vector<Byte> rows;int next=0;
 auto addr=[&](int k,int h,int i){return L[k].T.data()+((size_t)h*L[k].ex.size()+i)*ncol;};
 auto addrow=[&](const int* x){size_t off=rows.size();rows.resize(off+ncol);for(int c=0;c<ncol;c++)rows[off+c]=md(x[c]);};
 for(int k=M;k>=0;k--){
  int d=L[k].ex.size(),d1=L[k+1].ex.size();L[k].T.resize((size_t)10*d*ncol);
  vector<int> dif((size_t)5*d*ncol,0), dummy(ncol,0);
  auto diff=[&](int i,int j,int a){int u=norm[pair[i][j]];return u<0?dummy.data():dif.data()+((size_t)u*d+a)*ncol;};
  for(auto t:terms)if(k+t.d<=M){
   for(int a=0;a<d;a++){auto exp=L[k].ex[a], src=exp;int w=t.factor;
    for(int v=0;v<4;v++){src[v]+=t.gamma[v];w=w*fact[src[v]]%P*inv[exp[v]]%P;}
    int sa=L[k+t.d].ix.at(src);auto in=addr(k+t.d,t.pair,sa);int* out=dif.data()+((size_t)t.normal*d+a)*ncol;
    for(int c=0;c<ncol;c++)out[c]-=w*in[c];
   }
  }
  for(int& v:dif)v=md(v);
  vector<vector<int>> quot(4,vector<int>((size_t)d*ncol));
  for(int i=0;i<4;i++){
   int t=(i==3?2:3);
   vector<int> num((size_t)d1*ncol,0);
   for(int a=0;a<d1;a++){
    auto exp=L[k+1].ex[a];if(exp[i])continue;int* out=num.data()+(size_t)a*ncol;
    for(int j=0;j<4;j++)if(j!=i&&exp[j]){
     auto sub=exp;sub[j]--;auto h=diff(i,j,L[k].ix.at(sub));for(int c=0;c<ncol;c++)out[c]-=h[c];
    }
   }
   // Divide by the sum of the three coordinates on the i-th hyperplane.
   for(int pow=k+1;pow>=1;pow--)for(int a=0;a<d1;a++){
    auto exp=L[k+1].ex[a];if(exp[i]||exp[t]!=pow)continue;
    auto sub=exp;sub[t]--;int b=L[k].ix.at(sub);int* q=quot[i].data()+(size_t)b*ncol;
    auto z=num.data()+(size_t)a*ncol;for(int c=0;c<ncol;c++)q[c]=md(z[c]);
    for(int j=0;j<4;j++)if(j!=i&&j!=t){
      auto other=sub;other[j]++;int w=L[k+1].ix.at(other);
      auto to=num.data()+(size_t)w*ncol;for(int c=0;c<ncol;c++)to[c]-=q[c];
    }
   }
   for(int a=0;a<d1;a++){auto exp=L[k+1].ex[a];if(!exp[i]&&!exp[t])addrow(num.data()+(size_t)a*ncol);}
  }
  for(int a=0;a<d;a++){
   auto exp=L[k].ex[a];int first=-1;vector<int>s(ncol);
   for(int i=0;i<4;i++)if(!exp[i]){
    int* from=quot[i].data()+(size_t)a*ncol;
    if(first<0){copy_n(from,ncol,s.data());first=i;}
    else{vector<int>z(ncol);for(int c=0;c<ncol;c++)z[c]=from[c]-s[c];addrow(z.data());}
   }
   if(first<0)s[next++]=1;
   for(int h=0;h<10;h++)if(pp[h][0]!=pp[h][1]){
    int* di=diff(pp[h][0],pp[h][1],a);auto out=addr(k,h,a);
    for(int c=0;c<ncol;c++)out[c]=(s[c]+di[c])%P;
   }
  }
  for(int a=0;a<d;a++)for(int i=0;i<4;i++){
   auto exp=L[k].ex[a];exp[i]++;vector<int> val(ncol);
   for(int j=0;j<4;j++)if(i!=j&&exp[j]){
     auto sub=exp;sub[j]--;int b=L[k].ix.at(sub);auto in=addr(k,pair[i][j],b);
     for(int c=0;c<ncol;c++)val[c]-=in[c];
   }
   auto out=addr(k,pair[i][i],a);for(int c=0;c<ncol;c++)out[c]=md(val[c]);
  }
 }
 auto e=elim(rows,rows.size()/ncol,ncol);
 cout<<"M "<<M<<" seed "<<seed<<" rep "<<ns<<" residual "<<rows.size()/ncol<<" free "<<ncol<<" rank "<<e.cols.size()<<" conormal "<<ncol-e.cols.size()<<" checksum "<<e.det<<endl;
}
int main(int argc,char**argv){exact(argc>1?atoi(argv[1]):14,argc>2?atoi(argv[2]):17,argc>3?atoi(argv[3]):10);}
