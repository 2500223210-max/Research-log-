"""Independent numerical checks of the plane transforms and modular fiber counts."""
import itertools
import math

import numpy as np
from scipy.integrate import quad


def bump(value):
    if abs(value) >= 1.0:
        return 0.0
    return math.exp(-1.0 / (1.0 - value * value))


def bump_derivative(value):
    if abs(value) >= 1.0:
        return 0.0
    return -2.0 * value * bump(value) / (1.0 - value * value) ** 2


def radial_test(radius):
    return bump((radius - 1.5) / 0.6)


def radial_test_derivative(radius):
    return bump_derivative((radius - 1.5) / 0.6) / 0.6


def area_kernel(distance):
    if distance <= 0.0:
        return 0.0
    function = radial_test(distance)
    derivative = radial_test_derivative(distance)
    return -(function + derivative / math.tanh(distance)) / (2.0 * math.pi)


def normal_kernel(distance):
    if distance <= 0.0:
        return 0.0
    return radial_test(distance) / (2.0 * math.pi * math.tanh(distance))


def integrate_over_plane(distance, displacement, kernel):
    # displace every inner point along its plane normal by displacement, leaving
    # the original area fixed as in the definition of the derivative period.
    def polar_integrand(polar):
        cosh_separation = (
            math.cosh(distance) * math.cosh(displacement) * math.cosh(polar)
            - math.sinh(distance) * math.sinh(displacement)
        )
        separation = math.acosh(max(1.0, cosh_separation))
        return kernel(separation) * 2.0 * math.pi * math.sinh(polar)

    return quad(polar_integrand, 0.0, 3.0, epsabs=2e-12, limit=200)[0]


def check_plane_kernels():
    worst_even = 0.0
    worst_odd = 0.0
    for signed_distance in np.linspace(-2.2, 2.2, 35):
        even = integrate_over_plane(signed_distance, 0.0, area_kernel)
        worst_even = max(worst_even, abs(even - radial_test(abs(signed_distance))))
        step = 2e-5
        plus = integrate_over_plane(signed_distance, step, normal_kernel)
        minus = integrate_over_plane(signed_distance, -step, normal_kernel)
        odd = (plus - minus) / (2.0 * step)
        expected_odd = math.copysign(radial_test(abs(signed_distance)), signed_distance)
        worst_odd = max(worst_odd, abs(odd - expected_odd))
    assert worst_even < 3e-9 and worst_odd < 3e-6
    return worst_even, worst_odd


def check_fibers():
    rows = []
    for modulus in (3, 5, 7, 9, 15):
        entries = np.array(
            [point for point in itertools.product(range(modulus), repeat=4)
             if (point[0] * point[1] - point[2] ** 2 - point[3] ** 2) % modulus == 1],
            dtype=int,
        )
        best_ratio = 0.0
        # Include regular, singular, diagonal, and imprimitive trace conditions.
        for coefficients in itertools.product(range(4), repeat=4):
            content = math.gcd(modulus, *coefficients)
            linear = np.array(
                [coefficients[0], coefficients[1], 2 * coefficients[2], 2 * coefficients[3]]
            )
            multiplicity = np.bincount((entries @ linear) % modulus, minlength=modulus)
            best_ratio = max(best_ratio, max(multiplicity) / (modulus ** 2 * content))
        rows.append((modulus, len(entries), best_ratio))
    return rows


if __name__ == "__main__":
    even_error, odd_error = check_plane_kernels()
    print(f"35 plane inversions each: even error {even_error:.3g}, odd error {odd_error:.3g}")
    for modulus, total, ratio in check_fibers():
        print(f"b={modulus}, det-one Hermitian residues={total}, max observed fiber/(b² gcd)={ratio:.4f}")
