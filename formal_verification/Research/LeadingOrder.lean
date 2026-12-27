import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# Leading-Order Real-Valued Core Lemmas (Lemma P0.3 & Lemma 2.4)

Formalizes over `ℝ`:
1. Exact discrete PGF Riccati identity `f_v(1 + u) = 1 + u + (v / 2) * u^2`.
2. Reciprocal telescoping step `1 / u - 1 / (u + (v / 2) * u^2) < v / 2`.
3. Exact `m`-step discrete PGF upper bound `u_m < u_0 / (1 - (v * m / 2) * u_0)` (Lemma P0.3).
4. Exact Taylor inequality `(1 - t)^N ≤ 1 - N * t + (N * (N - 1) / 2) * t^2` for `t ∈ [0, 1]` (Lemma 2.4).
-/

namespace EcDNAResearch

/-- One-copy PGF of Model `C_1(v)`: `f_v(s) = v/2 + (1 - v) * s + (v/2) * s^2`. -/
noncomputable def pgfC1 (v s : ℝ) : ℝ :=
  v / 2 + (1 - v) * s + (v / 2) * s ^ 2

/-- **Exact PGF Riccati Identity (over `ℝ`):** `f_v(1 + u) = 1 + u + (v / 2) * u^2`. -/
theorem pgf_riccati_real (v u : ℝ) :
    pgfC1 v (1 + u) = 1 + u + (v / 2) * u ^ 2 := by
  unfold pgfC1; ring

/-- Iterative PGF excess `u_m := f_v^[m](1 + u_0) - 1`. -/
noncomputable def pgfIter (v u0 : ℝ) : ℕ → ℝ
  | 0     => u0
  | m + 1 => pgfIter v u0 m + (v / 2) * (pgfIter v u0 m) ^ 2

theorem pgfIter_pos {v u0 : ℝ} (hv : 0 < v) (hu0 : 0 < u0) (m : ℕ) :
    0 < pgfIter v u0 m := by
  induction m with
  | zero => exact hu0
  | succ m ih =>
    simp only [pgfIter]
    positivity

/-- **Exact Reciprocal Telescoping Step (over `ℝ`):**
    `1 / u - 1 / (u + (v / 2) * u^2) < v / 2` for all `v > 0, u > 0`. -/
theorem pgf_reciprocal_step_real {v u : ℝ} (hv : 0 < v) (hu : 0 < u) :
    1 / u - 1 / (u + (v / 2) * u ^ 2) < v / 2 := by
  have hden : 0 < u + (v / 2) * u ^ 2 := by positivity
  have h1 : 1 / u - 1 / (u + (v / 2) * u ^ 2) = (v / 2) / (1 + (v / 2) * u) := by
    field_simp
    ring
  rw [h1]
  have hgt : 1 < 1 + (v / 2) * u := by nlinarith
  have hpos : 0 < 1 + (v / 2) * u := by linarith
  rw [div_lt_iff₀ hpos]
  nlinarith

/-- **Lemma P0.3 (Exact `m`-step Discrete PGF Upper Bound over `ℝ`):**
    For `v > 0`, `u0 > 0`, `m ≥ 1`, and `(v * m / 2) * u0 < 1`,
    `pgfIter v u0 m < u0 / (1 - (v * m / 2) * u0)`. -/
theorem pgf_iter_upper_bound_real {v u0 : ℝ} (hv : 0 < v) (hu0 : 0 < u0) :
    ∀ m : ℕ, 0 < m → (v * (m : ℝ) / 2) * u0 < 1 →
      pgfIter v u0 m < u0 / (1 - (v * (m : ℝ) / 2) * u0) := by
  have hrecip : ∀ m : ℕ, 0 < m → 1 / u0 - 1 / pgfIter v u0 m < v * (m : ℝ) / 2 := by
    intro m hm
    induction m with
    | zero => omega
    | succ m ih =>
      cases m with
      | zero =>
        simpa [pgfIter] using pgf_reciprocal_step_real hv hu0
      | succ m' =>
        have ih' := ih (Nat.succ_pos m')
        have hstep := pgf_reciprocal_step_real hv (pgfIter_pos hv hu0 (m' + 1))
        change 1 / u0 - 1 / (pgfIter v u0 (m' + 1) + (v / 2) * (pgfIter v u0 (m' + 1)) ^ 2) <
          v * ((m' + 1 + 1 : ℕ) : ℝ) / 2
        push_cast at ih' ⊢
        linarith
  intro m hm hdom
  have hrec := hrecip m hm
  have hum : 0 < pgfIter v u0 m := pgfIter_pos hv hu0 m
  have h1 : 1 / u0 - v * (m : ℝ) / 2 < 1 / pgfIter v u0 m := by linarith
  have h2 : (1 - (v * (m : ℝ) / 2) * u0) / u0 = 1 / u0 - v * (m : ℝ) / 2 := by
    field_simp
  rw [← h2] at h1
  have hnum : 0 < 1 - (v * (m : ℝ) / 2) * u0 := by linarith
  rw [lt_div_iff₀ hnum]
  rw [div_lt_div_iff₀ hu0 hum] at h1
  nlinarith

/-- **Lemma 2.4 (Elementary Taylor Bound over `ℝ`):**
    For all `N : ℕ` and `t ∈ [0, 1]`, `(1 - t)^N ≤ 1 - N * t + (N * (N - 1) / 2) * t^2`. -/
theorem taylor_pgf_contraction_real (N : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    (1 - t) ^ N ≤ 1 - (N : ℝ) * t + ((N : ℝ) * ((N : ℝ) - 1) / 2) * t ^ 2 := by
  induction N with
  | zero => simp
  | succ N ih =>
    have h1t : 0 ≤ 1 - t := by linarith
    have hmul : (1 - t) ^ (N + 1) ≤
        (1 - t) * (1 - (N : ℝ) * t + ((N : ℝ) * ((N : ℝ) - 1) / 2) * t ^ 2) := by
      rw [pow_succ']
      exact mul_le_mul_of_nonneg_left ih h1t
    have hdiff : (1 - ((N + 1 : ℕ) : ℝ) * t + (((N + 1 : ℕ) : ℝ) * (((N + 1 : ℕ) : ℝ) - 1) / 2) * t ^ 2) -
                 (1 - t) * (1 - (N : ℝ) * t + ((N : ℝ) * ((N : ℝ) - 1) / 2) * t ^ 2)
                 = ((N : ℝ) * ((N : ℝ) - 1) / 2) * t ^ 3 := by
      push_cast; ring
    have hnonneg : 0 ≤ ((N : ℝ) * ((N : ℝ) - 1) / 2) * t ^ 3 := by
      have hN : 0 ≤ (N : ℝ) * ((N : ℝ) - 1) := by
        cases N with
        | zero => simp
        | succ k =>
          have hk : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
          push_cast; nlinarith
      positivity
    linarith

end EcDNAResearch
