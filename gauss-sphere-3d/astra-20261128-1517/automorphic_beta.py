import contextlib,io
from fractions import Fraction as F
from signed_cover_certificate import subtract,u,v
from signed_cover_certificate import certificate

def certify(t):
    with contextlib.redirect_stdout(io.StringIO()):rem=certificate(t)
    p=u-2*t;d=2+3*v-3*u+p;x=2+2*v-2*u+p;g=x/2-2*t
    for L in (d,p):
        zhi=x-p+6*g-L
        zlo=x-p-L
        for S,other in [(p,d),(d,p)]:
          for k,l in [(F(13,84),F(55,84)),(F(1,6),F(2,3)),(F(1,2),F(1,2)),(F(1,14),F(11,14)),(F(1,30),F(13,15))]:
            rem=subtract(rem,[-p,v/2-t,2*g-p,4*g-L,F(1,100)-zlo,l*zhi+(k-l)*S-other+4*g])
    for L in (d,p):
        zhi=x-p+6*g-L
        zlo=x-p-L
        for S,O in [(p,d),(d,p)]:
            zcut=F(12,5)*S
            k,l=F(13,84),F(55,84)
            rem=subtract(rem,[-p,v/2-t,2*g-p,4*g-L,F(1,100)-zlo,zhi-3*S,
                l*zcut+(k-l)*S-O+4*g,
                F(13,18)*zhi-F(2,3)*S-O+4*g])
    return rem
if __name__=='__main__':
    low,hi=F(23,100),F(49,204)
    for j in range(54):
        mid=(low+hi)/2
        if certify(mid):low=mid
        else:hi=mid
    t=hi.limit_denominator(100000)
    print(float(hi),t,(1+t)/2,'exact left',len(certify(t)))
    for poly in certify(low):
        print([[float(n) for n in pt] for pt in poly])
