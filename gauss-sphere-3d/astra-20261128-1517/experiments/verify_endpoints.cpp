#include <cmath>
#include <cstdint>
#include <iostream>
int main() {
    for (int n : {24250590,31505776}) {
        int64_t total=0;
        for (int x=0; x*x<=n; ++x) {
            int rem=n-x*x;
            for (int y=0; y*y<=rem; ++y) {
                int r=rem-y*y;
                int z=static_cast<int>(std::sqrt(r));
                while ((z+1)*(z+1)<=r) ++z;
                while (z*z>r) --z;
                total+=(int64_t)(x?2:1)*(y?2:1)*(2*z+1);
            }
        }
        std::cout<<n<<" "<<total<<"\n";
    }
}
