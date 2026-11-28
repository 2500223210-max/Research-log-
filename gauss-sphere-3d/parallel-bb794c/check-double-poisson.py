"""Finite high-accuracy quadrature spot-check of the two-dimensional Poisson identity."""
import numpy as np


def exponential(t):
    return np.exp(2j * np.pi * t)

def bump(t):
    out = np.zeros_like(t, dtype=float)
    keep = abs(t) < 1
    out[keep] = np.exp(1 - 1 / (1 - t[keep] ** 2))
    return out

def quadrature(left, right, nodes):
    step = (right - left) / nodes
    return left + step * (np.arange(nodes) + 0.5), np.full(nodes, step)

def check(d=3, n=16, radius=8):
    k, c = np.meshgrid(np.arange(1, 2*n), np.arange(-2*n, 2*n))
    x0 = d*k + c*c
    x = np.maximum(x0, 1)
    def amplitude(x, y):
        return bump((x/n-1)/0.45) * bump(y/np.sqrt(n)) * bump(((x-y*y)/n-0.7)/0.65)
    direct = np.sum(amplitude(x, c) * exponential(radius*np.sqrt(x)))
    xx, wx = quadrature(n*0.55, n*1.45, 4096)
    yy, wy = quadrature(-np.sqrt(n), np.sqrt(n), 2048)
    h, v = np.arange(-100, 111), np.arange(-90, 91)
    xweight = wx * exponential(radius*np.sqrt(xx))
    integral = (exponential(-np.outer(h, xx)/d) * xweight) @ amplitude(xx[:,None], yy[None,:]) @ (exponential(-np.outer(yy, v)/d) * wy[:,None])
    gauss = sum(exponential((h[:,None]*r*r+r*v[None,:])/d) for r in range(d))
    dual = np.sum(integral * gauss) / d**2
    return direct, dual, abs(direct-dual)

if __name__ == '__main__':
    for modulus in [1, 3, 4, 5]:
        direct, dual, error = check(modulus)
        print(f'd={modulus}, direct={direct:.9f}, dual={dual:.9f}, absolute difference={error:.3g}')
