import Mathlib.Data.Rat.Defs
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Finite Rational Probability Distributions (`FinDist`) & Class `M_sc` (`SymCopyConserving`)

Defines exact `ℚ`-valued probability distributions on `{0, ..., M}` using Mathlib `Finset.range`,
proves Markov's inequality, universal mean preservation and convex-order dominance for all
`SymCopyConserving k` kernels, and instantiates `Bin(2k, 1/2)` as a verified member of `M_sc`.
-/

namespace EcDNAResearch

open Finset BigOperators

/-- A finite probability distribution on `{0, ..., M}` with exact `ℚ` probabilities. -/
structure FinDist (M : ℕ) where
  prob : ℕ → ℚ
  nonneg : ∀ j ∈ range (M + 1), 0 ≤ prob j
  sum_one : ∑ j ∈ range (M + 1), prob j = 1

def FinDist.mean {M : ℕ} (d : FinDist M) : ℚ :=
  ∑ j ∈ range (M + 1), (j : ℚ) * d.prob j

def FinDist.variance {M : ℕ} (d : FinDist M) (mu : ℚ) : ℚ :=
  ∑ j ∈ range (M + 1), ((j : ℚ) - mu) ^ 2 * d.prob j

def FinDist.tailProb {M : ℕ} (d : FinDist M) (K : ℕ) : ℚ :=
  ∑ j ∈ range (M + 1), if K ≤ j then d.prob j else 0

/-- **Markov's Inequality for Every `FinDist M`:** `(K : ℚ) * P(Z ≥ K) ≤ E[Z]`. -/
theorem finDist_markov_tail {M : ℕ} (d : FinDist M) (K : ℕ) :
    (K : ℚ) * d.tailProb K ≤ d.mean := by
  unfold FinDist.tailProb FinDist.mean
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j hj
  have hp : 0 ≤ d.prob j := d.nonneg j hj
  by_cases hK : K ≤ j
  · simp only [hK, ↓reduceIte]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast hK) hp
  · simp only [hK, ↓reduceIte, mul_zero]
    exact mul_nonneg (Nat.cast_nonneg j) hp

/-- **Strict Symmetric Copy-Conserving Class `M_sc`:**
    Supported on `{0, ..., 2k}` with exact symmetry `prob (2k - j) = prob j`. -/
structure SymCopyConserving (k : ℕ) extends FinDist (2 * k) where
  symm : ∀ j ≤ 2 * k, prob (2 * k - j) = prob j

/-- **Universal Mean Preservation in `M_sc`:** Every `d : SymCopyConserving k` has `d.mean = k`. -/
theorem symCopyConserving_mean {k : ℕ} (d : SymCopyConserving k) :
    d.mean = (k : ℚ) := by
  unfold FinDist.mean
  have hrev : ∑ j ∈ range (2 * k + 1), (j : ℚ) * d.prob j =
              ∑ j ∈ range (2 * k + 1), ((2 * k - j : ℕ) : ℚ) * d.prob j := by
    rw [← Finset.sum_range_reflect (fun j => (j : ℚ) * d.prob j) (2 * k + 1)]
    apply Finset.sum_congr rfl
    intro j hj
    have hjle : j ≤ 2 * k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
    have hsub : 2 * k + 1 - 1 - j = 2 * k - j := by omega
    rw [hsub, d.symm j hjle]
  have hsum : (∑ j ∈ range (2 * k + 1), (j : ℚ) * d.prob j) +
              (∑ j ∈ range (2 * k + 1), ((2 * k - j : ℕ) : ℚ) * d.prob j) = 2 * (k : ℚ) := by
    rw [← Finset.sum_add_distrib]
    have hpt : ∑ j ∈ range (2 * k + 1), ((j : ℚ) * d.prob j + ((2 * k - j : ℕ) : ℚ) * d.prob j) =
               ∑ j ∈ range (2 * k + 1), (2 * (k : ℚ)) * d.prob j := by
      apply Finset.sum_congr rfl
      intro j hj
      have hjle : j ≤ 2 * k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
      have hcast : ((2 * k - j : ℕ) : ℚ) = 2 * (k : ℚ) - (j : ℚ) := by
        rw [Nat.cast_sub hjle]; push_cast; ring
      rw [hcast]; ring
    rw [hpt, ← Finset.mul_sum, d.sum_one, mul_one]
  linarith

/-- **Universal 1-Step Convex-Order Dominance in `M_sc`:**
    Every `d : SymCopyConserving k` dominates `C_0` in convex order for all midpoint-convex `φ : ℕ → ℚ`. -/
theorem symCopyConserving_convex_order {k : ℕ} (d : SymCopyConserving k)
    (φ : ℕ → ℚ) (hconv : ∀ j ≤ 2 * k, 2 * φ k ≤ φ j + φ (2 * k - j)) :
    φ k ≤ ∑ j ∈ range (2 * k + 1), d.prob j * φ j := by
  let S := ∑ j ∈ range (2 * k + 1), d.prob j * φ j
  have hrev : S = ∑ j ∈ range (2 * k + 1), d.prob j * φ (2 * k - j) := by
    dsimp [S]
    rw [← Finset.sum_range_reflect (fun j => d.prob j * φ j) (2 * k + 1)]
    apply Finset.sum_congr rfl
    intro j hj
    have hjle : j ≤ 2 * k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
    have hsub : 2 * k + 1 - 1 - j = 2 * k - j := by omega
    rw [hsub, d.symm j hjle]
  have h2S : S + S = ∑ j ∈ range (2 * k + 1), d.prob j * (φ j + φ (2 * k - j)) := by
    calc S + S = (∑ j ∈ range (2 * k + 1), d.prob j * φ j) +
                 (∑ j ∈ range (2 * k + 1), d.prob j * φ (2 * k - j)) := congrArg (S + ·) hrev
      _ = ∑ j ∈ range (2 * k + 1), (d.prob j * φ j + d.prob j * φ (2 * k - j)) :=
          (Finset.sum_add_distrib).symm
      _ = ∑ j ∈ range (2 * k + 1), d.prob j * (φ j + φ (2 * k - j)) := by
          apply Finset.sum_congr rfl; intro j _; ring
  have hbound : 2 * φ k ≤ S + S := by
    rw [h2S]
    calc 2 * φ k = (∑ j ∈ range (2 * k + 1), d.prob j) * (2 * φ k) := by rw [d.sum_one, one_mul]
      _ = ∑ j ∈ range (2 * k + 1), d.prob j * (2 * φ k) := Finset.sum_mul _ _ _
      _ ≤ ∑ j ∈ range (2 * k + 1), d.prob j * (φ j + φ (2 * k - j)) := by
          apply Finset.sum_le_sum
          intro j hj
          have hjle : j ≤ 2 * k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
          exact mul_le_mul_of_nonneg_left (hconv j hjle) (d.nonneg j hj)
  linarith

/-- Model `E` (`Bin(2k, 1/2)`) instantiated as a verified member of `SymCopyConserving k`. -/
def binomDist (k : ℕ) : SymCopyConserving k where
  prob := fun j => (Nat.choose (2 * k) j : ℚ) / (2 : ℚ) ^ (2 * k)
  nonneg := fun j _ => div_nonneg (Nat.cast_nonneg _) (pow_nonneg (by norm_num) _)
  sum_one := by
    simp only [div_eq_mul_inv, ← Finset.sum_mul]
    have hsum : (∑ j ∈ range (2 * k + 1), (Nat.choose (2 * k) j : ℚ)) = (2 : ℚ) ^ (2 * k) := by
      exact_mod_cast Nat.sum_range_choose (2 * k)
    rw [hsum, mul_inv_cancel₀ (pow_ne_zero _ (by norm_num))]
  symm := fun j hj => by
    congr 1
    exact_mod_cast Nat.choose_symm hj

theorem binomDist_mean (k : ℕ) : (binomDist k).mean = (k : ℚ) :=
  symCopyConserving_mean (binomDist k)

end EcDNAResearch
