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
void run(int n,int rArg){
    int N=n*(n+1)/2,Q=n*(n+1)*(n+2)*(n+3)/24;
    int j=1;while(j*(j+1)/2<=Q)j++;
    if(rArg>=0)j=N-rArg;
    int cols=j*(j+1)/2,r=N-j;
    vector<array<int,2>> mon;
    for(int a=0;a<n;a++)for(int b=a;b<n;b++)mon.push_back({a,b});
    map<array<int,4>,int> id;int count=0;
    for(int a=0;a<n;a++)for(int b=a;b<n;b++)for(int c=b;c<n;c++)for(int d=c;d<n;d++)id[{a,b,c,d}]=count++;
    vector<int> mul(N*N);
    for(int a=0;a<N;a++)for(int b=0;b<N;b++){array<int,4> t={mon[a][0],mon[a][1],mon[b][0],mon[b][1]};sort(t.begin(),t.end());mul[a*N+b]=id.at(t);}
    Stream st;vector<vector<pair<int,int>>> J(j);
    for(int a=0;a<j;a++){J[a].push_back({a,1});for(int l=j;l<N;l++)J[a].push_back({l,st.next()});}
    vector<Byte>A(Q*cols);vector<array<int,2>> U;int col=0;
    for(int a=0;a<j;a++)for(int b=a;b<j;b++,col++){
        U.push_back({a,b});for(auto [x,k]:J[a])for(auto [y,l]:J[b]){
            auto& z=A[mul[x*N+y]*cols+col];z=(z+k*l)%P;
        }
    }
    Elim e=elim(A,Q,cols);
    cout<<n<<" "<<r<<" "<<j<<" "<<Q<<" "<<cols<<" "<<e.cols.size()<<" "<<e.det;
    if(e.cols.size()!=size_t(Q)){cout<<endl;return;}
    vector<char> is(cols);for(int k:e.cols)is[k]=1;
    for(int trial=1;trial<=10;trial++){
        vector<int>v(cols);for(int k=0;k<cols;k++)if(!is[k])v[k]=st.next();
        for(int i=Q-1;i>=0;i--){int s=0;for(int k=e.cols[i]+1;k<cols;k++)s+=A[i*cols+k]*v[k];v[e.cols[i]]=(P-s%P)%P;}
        vector<Byte>S(j*j);for(int k=0;k<cols;k++){int a=U[k][0],b=U[k][1];S[a*j+b]=S[b*j+a]=v[k]*(a==b?2:1)%P;}
        Elim z=elim(S,j,j);
        if(z.cols.size()==size_t(j)){cout<<" "<<trial<<" "<<z.det<<endl;return;}
    }
    cout<<" singular"<<endl;
}
int main(int argc,char**argv){for(int k=1;k<argc;k++)run(atoi(argv[k]),-1);}
