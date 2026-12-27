"""
test_property_based.py
Automated Property-Based (Hypothesis) & Regression Test Suite covering P0–P3
and every previously discovered numerical/mathematical defect.
"""
import math
from fractions import Fraction
import numpy as np
from hypothesis import given, settings, strategies as st

from scripts.verify_all_mathematics import (
    build_c1_kernel_float64,
    build_d1_kernel_float64,
    check_class_membership,
    tree_dp_expected_float64,
    tree_dp_expected_from_rows,
)


@given(k=st.integers(min_value=1, max_value=20),
       v=st.floats(min_value=0.01, max_value=0.5, allow_nan=False, allow_infinity=False))
@settings(max_examples=30)
def test_c1_kernel_normalization_symmetry_and_moments(k, v):
    rows = build_c1_kernel_float64(k + 1, v)
    p = rows[k]
    js = np.arange(2 * k + 1, dtype=np.float64)
    assert math.isclose(float(p.sum()), 1.0, rel_tol=1e-12, abs_tol=1e-12)
    assert np.allclose(p, p[::-1], atol=1e-12)
    mean = float(np.sum(js * p))
    var = float(np.sum((js - mean) ** 2 * p))
    assert math.isclose(mean, float(k), rel_tol=1e-11, abs_tol=1e-11)
    assert math.isclose(var, v * k, rel_tol=1e-10, abs_tol=1e-10)


def test_p3_ce7_dep_non_identifiability_regression():
    D1 = {0: Fraction(5, 24), 1: Fraction(1, 6), 2: Fraction(1, 4), 3: Fraction(1, 6), 4: Fraction(5, 24)}
    D2 = {j: Fraction(1, 5) for j in range(5)}
    m1, m2 = check_class_membership(D1, 2), check_class_membership(D2, 2)
    assert m1["in_M_sc"] and m2["in_M_sc"]
    assert m1["mean"] == m2["mean"] == "2"
    assert m1["var"] == m2["var"] == "2"
    assert D1[4] != D2[4]


def test_p3_d1_logK_collapse_vs_E_sqrtK():
    eT_E, _ = tree_dp_expected_float64(40, 0.5)
    eT_D1, _ = tree_dp_expected_from_rows(build_d1_kernel_float64(40, 0.25), 40)
    assert eT_D1 >= math.log2(40)
    assert eT_D1 < eT_E


def test_p2_non_universality_at_identical_Kv():
    eT_E_2, _ = tree_dp_expected_float64(2, 0.5)
    eT_C_2, _ = tree_dp_expected_float64(2, 0.005)
    eT_E_20, _ = tree_dp_expected_float64(20, 0.5)
    eT_C_20, _ = tree_dp_expected_float64(20, 0.0005, max_n=600)
    assert abs((eT_C_2 / eT_E_2) - (eT_C_20 / eT_E_20)) > 0.5


def test_p0_lemma_pgf_riccati_bound():
    for v in [0.5, 0.2, 0.05]:
        for m in [5, 15, 30]:
            u0 = 0.5 * (2.0 / (v * m))
            u = u0
            for _ in range(m):
                u = u + 0.5 * v * u * u
            assert u < u0 / (1.0 - 0.5 * v * m * u0)


def test_p1_taylor_pgf_contraction():
    for N in [0, 1, 2, 5, 16]:
        for t in [0.0, 0.05, 0.25, 0.5, 1.0]:
            assert (1.0 - t) ** N <= 1.0 - N * t + 0.5 * N * (N - 1) * t * t + 1e-15


def test_theorem5_jordan_equality_decay():
    M = np.array([[1.0, 0.25], [0.0, 1.0]])
    u500 = np.linalg.matrix_power(M, 500) @ np.array([1.0, 1.0])
    assert math.isclose(500.0 * (u500[1] / (u500[0] + u500[1])), 4.0, rel_tol=0.02)


def test_v4_erratum_p33_false_0270_and_certified_amgm():
    """Permanent regression test for V3 P3.3 false >0.270 bound and V4 certified Weighted AM-GM bound."""
    # 1. Confirm V3 claimed lower bound 0.270 is strictly violated at theta = 5
    g5 = math.log(0.04 * (2.0 ** 5) + 1.9008 * math.exp(-0.005)) / 5.0
    assert g5 < 0.232 < 0.270
    # 2. Certify V4 exact rational Weighted AM-GM prefactor > 1
    pref10 = (Fraction(4, 30) ** 3) * (Fraction(19008, 7000) ** 7)
    assert pref10 > 1
    # 3. Verify global lower bound > 0.200 > ln(1.2)
    amgm_lb = 0.3 * math.log(2.0) - 0.0007
    assert amgm_lb > 0.207 > 0.200 > math.log(1.2)
    assert (1.0 / 0.200) < (1.0 / math.log(1.2))
