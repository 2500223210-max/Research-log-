"""Exact convolution lengths and a numerical integral check of the shifted theta sixth moment."""
from math import gcd
import numpy as np


def sixth(length, third, numerator, denominator, beta):
    size = 2 * length**2 + third**2 + 1
    fft_size = 1 << (size-1).bit_length()
    x=np.arange(-length,length+1)
    k=np.arange(-third,third+1)
    wx=np.exp(-(x/length)**2*4)
    wk=np.exp(-(k/third)**2*4)*np.exp(2j*np.pi*((numerator*k*k % denominator)/denominator + beta*k))
    a=np.zeros(fft_size, complex)
    b=np.zeros(fft_size, complex)
    np.add.at(a,x*x,wx)
    np.add.at(b,k*k,wk)
    spectrum=np.fft.fft(a)**2*np.fft.fft(b)
    integral=np.vdot(spectrum,spectrum).real/fft_size
    if length==8 and third==8:
        conv=np.convolve(np.convolve(a[:length*length+1],a[:length*length+1]),b[:third*third+1])
        assert abs(np.vdot(conv,conv).real/integral-1)<2e-13
    return integral

for length,third,c in [(8,8,7),(16,16,17),(32,32,31),(48,48,47),(32,64,61),(20,80,37)]:
    values=[sixth(length,third,v,c,beta) for v in (1,2,5) if gcd(v,c)==1 for beta in (0, 0.2719)]
    scale=length**2*(third+c)+length**4/c
    print(f"L={length:2d} B={third:2d} c={c:2d} max shifted / scale = {max(values)/scale:.5f}; "
          f"untwisted / scale = {sixth(length,third,0,1,0)/scale:.5f}")
