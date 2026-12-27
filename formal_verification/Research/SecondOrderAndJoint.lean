import Research.LeadingOrder

/-!
# Second-Order & Joint-Limit Real-Analytic Core Lemmas

Formalizes over `ℝ`:
1. `second_order_deriv_bound`: For `0 < m` with `m^2 ≤ 2K / (v * c)`,
   `c + 2K / (v * m^2) ≥ 2 * c` (used in Theorem P1.1 geometric-series lower bound).
2. `pgf_iter_u0_one_bound`: For `v > 0`, `m ≥ 1`, and `v * m ≤ 1`,
   `pgfIter v 1 m < 2` (used in Theorem P2.2 disproof of universal `F(Kv)` on `D_0`).
-/

namespace EcDNAResearch

/-- **Theorem P1.1 Derivative Lower Bound:**
    If `0 < v`, `0 < K`, `0 < c`, `0 < m`, and `m^2 ≤ 2 * K / (v * c)`,
    then `2 * c ≤ c + 2 * K / (v * m^2)`. -/
theorem second_order_deriv_bound {v K c m : ℝ}
    (hv : 0 < v) (hc : 0 < c) (hm : 0 < m)
    (hle : m ^ 2 ≤ 2 * K / (v * c)) :
    2 * c ≤ c + 2 * K / (v * m ^ 2) := by
  have hvc : 0 < v * c := mul_pos hv hc
  have hvm2 : 0 < v * m ^ 2 := by positivity
  have h1 : m ^ 2 * (v * c) ≤ 2 * K := (le_div_iff₀ hvc).mp hle
  have h2 : c ≤ 2 * K / (v * m ^ 2) := by
    rw [le_div_iff₀ hvm2]
    linarith
  linarith

/-- **Theorem P2.2 `u_0 = 1` PGF Bound:**
    For `v > 0`, `m ≥ 1`, and `v * m ≤ 1`, `pgfIter v 1 m < 2`. -/
theorem pgf_iter_u0_one_bound {v : ℝ} {m : ℕ}
    (hv : 0 < v) (hm : 0 < m) (hvm : v * (m : ℝ) ≤ 1) :
    pgfIter v 1 m < 2 := by
  have hdom : (v * (m : ℝ) / 2) * 1 < 1 := by linarith
  have hlt := pgf_iter_upper_bound_real hv (by norm_num : (0 : ℝ) < 1) m hm hdom
  have hden : (1 : ℝ) / 2 ≤ 1 - (v * (m : ℝ) / 2) * 1 := by linarith
  have hdiv : 1 / (1 - (v * (m : ℝ) / 2) * 1) ≤ 2 := by
    rw [div_le_iff₀ (by linarith)]
    linarith
  linarith

end EcDNAResearch
