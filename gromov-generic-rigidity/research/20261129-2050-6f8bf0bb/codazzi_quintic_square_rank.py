"""Certify independence of x_l Q_i Q_j for the (12,16) graph."""
from itertools import combinations_with_replacement
import numpy as np
from codazzi_quotient_gradient import basis, echelon

k,m,p=12,16,101
rng=np.random.Generator(np.random.PCG64(20261129+100*k+m))
Q=rng.integers(0,p,(m,len(basis(k,2))),dtype=np.int32)
x=rng.integers(0,p,(1700,k),dtype=np.int32)
x[:,0]=1
xs=np.stack([x[:,i]*x[:,j] for i,j in basis(k,2)],axis=1)
y=xs@Q.T%p
yy=np.stack([y[:,i]*y[:,j]%p for i,j in combinations_with_replacement(range(m),2)],axis=1)
matrix=(x[:,:,None]*yy[:,None,:]%p).reshape(len(x),-1)
_,piv=echelon(matrix)
print(matrix.shape,len(piv))
assert len(piv)==matrix.shape[1]
