import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Certified Analytical Numerical Inequalities (V4 — Theorem P3.3)

Replaces the uncertified V3 bound (`> 0.270`, false at `θ = 5`) with a globally
certified Weighted AM–GM inequality proved over `ℝ` for ALL `θ : ℝ`:
  `0.04 * 2^θ + 1.9008 * exp(-0.001 * θ) ≥ exp((0.3 * log 2 - 0.0007) * θ)`.
-/

namespace EcDNAResearch

/-- Exact rational certificate for the Weighted AM–GM prefactor `(0.04/0.3)^3 * (1.9008/0.7)^7 > 1`. -/
theorem p33_amgm_rational_cert :
    (1 : ℝ) < ((4 / 100 : ℝ) / (3 / 10 : ℝ)) ^ 3 * ((19008 / 10000 : ℝ) / (7 / 10 : ℝ)) ^ 7 := by
  norm_num

/-- **Globally Certified Weighted AM–GM Lower Bound for Theorem P3.3:**
    For EVERY `θ : ℝ`,
    `0.04 * 2^θ + 1.9008 * exp(-0.001 * θ) ≥ exp((0.3 * log 2 - 0.0007) * θ)`. -/
theorem p33_weighted_amgm_global_bound (θ : ℝ) :
    Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ) ≤
      (4 / 100 : ℝ) * (2 : ℝ) ^ θ + (19008 / 10000 : ℝ) * Real.exp (-(1 / 1000 : ℝ) * θ) := by
  set p : ℝ := 3 / 10
  set q : ℝ := 7 / 10
  set a : ℝ := ((4 / 100 : ℝ) / p) * (2 : ℝ) ^ θ
  set b : ℝ := ((19008 / 10000 : ℝ) / q) * Real.exp (-(1 / 1000 : ℝ) * θ)
  have hp : 0 ≤ p := by norm_num [p]
  have hq : 0 ≤ q := by norm_num [q]
  have hpq : p + q = 1 := by norm_num [p, q]
  have ha : 0 ≤ a := by
    dsimp [a, p]
    exact mul_nonneg (by norm_num) (Real.rpow_nonneg (by norm_num) θ)
  have hb : 0 ≤ b := by
    dsimp [b, q]
    exact mul_nonneg (by norm_num) (le_of_lt (Real.exp_pos _))
  have hamgm := Real.geom_mean_le_arith_mean2_weighted hp hq ha hb hpq
  have hrhs : p * a + q * b =
      (4 / 100 : ℝ) * (2 : ℝ) ^ θ + (19008 / 10000 : ℝ) * Real.exp (-(1 / 1000 : ℝ) * θ) := by
    dsimp [a, b, p, q]; ring
  rw [hrhs] at hamgm
  -- Rewrite `a^p * b^q` as `prefactor * exp((0.3 * log 2 - 0.0007) * θ)`
  have hc1 : (0 : ℝ) ≤ (4 / 100 : ℝ) / p := by norm_num [p]
  have hc2 : (0 : ℝ) ≤ (19008 / 10000 : ℝ) / q := by norm_num [q]
  have ha_pow : a ^ p = ((4 / 100 : ℝ) / p) ^ p * Real.exp (p * Real.log 2 * θ) := by
    dsimp [a]
    rw [Real.mul_rpow hc1 (Real.rpow_nonneg (by norm_num) θ)]
    congr 1
    rw [Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 2), ← Real.exp_mul]
    congr 1; ring
  have hb_pow : b ^ q = ((19008 / 10000 : ℝ) / q) ^ q * Real.exp (q * (-(1 / 1000 : ℝ) * θ)) := by
    dsimp [b]
    rw [Real.mul_rpow hc2 (le_of_lt (Real.exp_pos _))]
    congr 1
    rw [← Real.exp_mul]; congr 1; ring
  have hpref : (1 : ℝ) ≤ ((4 / 100 : ℝ) / p) ^ p * ((19008 / 10000 : ℝ) / q) ^ q := by
    have h10 : (1 : ℝ) ≤ (((4 / 100 : ℝ) / p) ^ p * ((19008 / 10000 : ℝ) / q) ^ q) ^ (10 : ℕ) := by
      rw [mul_pow, ← Real.rpow_natCast (((4 / 100 : ℝ) / p) ^ p) 10,
          ← Real.rpow_natCast (((19008 / 10000 : ℝ) / q) ^ q) 10,
          ← Real.rpow_mul hc1, ← Real.rpow_mul hc2]
      have hp10 : p * (10 : ℕ) = (3 : ℕ) := by norm_num [p]
      have hq10 : q * (10 : ℕ) = (7 : ℕ) := by norm_num [q]
      rw [hp10, hq10, Real.rpow_natCast, Real.rpow_natCast]
      exact le_of_lt p33_amgm_rational_cert
    have hnonneg : 0 ≤ ((4 / 100 : ℝ) / p) ^ p * ((19008 / 10000 : ℝ) / q) ^ q :=
      mul_nonneg (Real.rpow_nonneg hc1 p) (Real.rpow_nonneg hc2 q)
    exact le_of_pow_le_pow_left₀ (by norm_num : (10 : ℕ) ≠ 0) hnonneg (by simpa using h10)
  have hlhs : Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ) ≤ a ^ p * b ^ q := by
    rw [ha_pow, hb_pow]
    have hprod :
        ((4 / 100 : ℝ) / p) ^ p * Real.exp (p * Real.log 2 * θ) *
          (((19008 / 10000 : ℝ) / q) ^ q * Real.exp (q * (-(1 / 1000 : ℝ) * θ))) =
        (((4 / 100 : ℝ) / p) ^ p * ((19008 / 10000 : ℝ) / q) ^ q) *
          Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ) := by
      have hexp : Real.exp (p * Real.log 2 * θ) * Real.exp (q * (-(1 / 1000 : ℝ) * θ)) =
          Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ) := by
        rw [← Real.exp_add]; congr 1; dsimp [p, q]; ring
      calc ((4 / 100 : ℝ) / p) ^ p * Real.exp (p * Real.log 2 * θ) *
            (((19008 / 10000 : ℝ) / q) ^ q * Real.exp (q * (-(1 / 1000 : ℝ) * θ)))
          = (((4 / 100 : ℝ) / p) ^ p * ((19008 / 10000 : ℝ) / q) ^ q) *
              (Real.exp (p * Real.log 2 * θ) * Real.exp (q * (-(1 / 1000 : ℝ) * θ))) := by ring
        _ = (((4 / 100 : ℝ) / p) ^ p * ((19008 / 10000 : ℝ) / q) ^ q) *
              Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ) := by rw [hexp]
    rw [hprod]
    calc Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ)
        = 1 * Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ) := by ring
      _ ≤ (((4 / 100 : ℝ) / p) ^ p * ((19008 / 10000 : ℝ) / q) ^ q) *
            Real.exp (((3 / 10 : ℝ) * Real.log 2 - (7 / 10000 : ℝ)) * θ) :=
          mul_le_mul_of_nonneg_right hpref (le_of_lt (Real.exp_pos _))
  exact le_trans hlhs hamgm

end EcDNAResearch
