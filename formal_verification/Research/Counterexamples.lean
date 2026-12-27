import Research.FiniteDistributions
import Mathlib.Data.Matrix.Basic

/-!
# Formal Counterexamples Inside `M_sc` (CE1-SC, CE2-SC, CE3, CE4, CE7-DEP)

Every counterexample is instantiated as a verified `SymCopyConserving` distribution over `ℚ`
(or `Matrix (Fin 2) (Fin 2) ℚ` for CE4) with zero `sorry` and zero custom axioms.
-/

namespace EcDNAResearch

open Finset BigOperators

-- CE1-SC (k0 = 3, K = 4, strict M_sc)
def ce1_SA : SymCopyConserving 3 where
  prob := fun j => if j = 2 ∨ j = 4 then (1 / 2 : ℚ) else 0
  nonneg := fun j _ => by split_ifs <;> norm_num
  sum_one := by simp [Finset.sum_range_succ]; norm_num
  symm := fun j hj => by
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

def ce1_SB : SymCopyConserving 3 where
  prob := fun j => if j = 0 ∨ j = 6 then (1 / 4 : ℚ) else if j = 3 then (1 / 2 : ℚ) else 0
  nonneg := fun j _ => by split_ifs <;> norm_num
  sum_one := by simp [Finset.sum_range_succ]; norm_num
  symm := fun j hj => by
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

theorem ce1_sc_disproof :
    ce1_SA.mean = 3 ∧ ce1_SB.mean = 3 ∧
    ce1_SA.variance 3 < ce1_SB.variance 3 ∧
    ce1_SB.tailProb 4 < ce1_SA.tailProb 4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [FinDist.mean, FinDist.variance, FinDist.tailProb, ce1_SA, ce1_SB, Finset.sum_range_succ] <;>
    norm_num

-- CE2-SC (k0 = 3, K = 5, strict M_sc)
def ce2_S1 : SymCopyConserving 3 where
  prob := fun j => if j = 0 ∨ j = 6 then (1 / 9 : ℚ) else if j = 3 then (7 / 9 : ℚ) else 0
  nonneg := fun j _ => by split_ifs <;> norm_num
  sum_one := by simp [Finset.sum_range_succ]; norm_num
  symm := fun j hj => by
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

def ce2_S2 : SymCopyConserving 3 where
  prob := fun j => if j = 1 ∨ j = 5 then (1 / 4 : ℚ) else if j = 3 then (1 / 2 : ℚ) else 0
  nonneg := fun j _ => by split_ifs <;> norm_num
  sum_one := by simp [Finset.sum_range_succ]; norm_num
  symm := fun j hj => by
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

theorem ce2_sc_disproof :
    ce2_S1.mean = 3 ∧ ce2_S2.mean = 3 ∧
    ce2_S1.variance 3 = ce2_S2.variance 3 ∧
    ce2_S1.tailProb 5 ≠ ce2_S2.tailProb 5 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [FinDist.mean, FinDist.variance, FinDist.tailProb, ce2_S1, ce2_S2, Finset.sum_range_succ] <;>
    norm_num

-- CE3 (No first-order stochastic dominance of E over C_0 at k0 = 1)
theorem ce3_no_first_order_dominance :
    (binomDist 1).tailProb 1 < 1 ∧ 0 < (binomDist 1).tailProb 2 := by
  constructor
  · simp [FinDist.tailProb, binomDist, Finset.sum_range_succ, Nat.choose]; norm_num
  · simp [FinDist.tailProb, binomDist, Finset.sum_range_succ, Nat.choose]

-- CE4 (Noncommuting 2x2 periodic operators in Matrix (Fin 2) (Fin 2) ℚ)
def matA1 : Matrix (Fin 2) (Fin 2) ℚ :=
  Matrix.of fun i j => if i = 0 ∧ j = 0 then 1 else if i = 1 ∧ j = 1 then 4 else 0

def matA2 : Matrix (Fin 2) (Fin 2) ℚ :=
  Matrix.of fun i j => if i = 0 ∧ j = 0 then 2 else 1

theorem ce4_noncommuting_periodic_operators : matA2 * matA1 ≠ matA1 * matA2 := by
  intro h
  have h01 := congrFun (congrFun h 0) 1
  simp [matA1, matA2, Matrix.mul_apply] at h01

-- CE7-DEP (Theorem P3.1: Non-identifiability from mean, variance, and pairwise correlation rho = 1/3 at k = 2)
def ce7_D1 : SymCopyConserving 2 where
  prob := fun j =>
    if j = 0 ∨ j = 4 then (5 / 24 : ℚ)
    else if j = 1 ∨ j = 3 then (1 / 6 : ℚ)
    else if j = 2 then (1 / 4 : ℚ) else 0
  nonneg := fun j _ => by split_ifs <;> norm_num
  sum_one := by simp [Finset.sum_range_succ]; norm_num
  symm := fun j hj => by
    match j with
    | 0 | 1 | 2 | 3 | 4 => rfl
    | _ + 5 => omega

def ce7_D2 : SymCopyConserving 2 where
  prob := fun j => if j ≤ 4 then (1 / 5 : ℚ) else 0
  nonneg := fun j _ => by split_ifs <;> norm_num
  sum_one := by simp [Finset.sum_range_succ]; norm_num
  symm := fun j hj => by
    match j with
    | 0 | 1 | 2 | 3 | 4 => rfl
    | _ + 5 => omega

theorem ce7_dep_non_identifiability :
    ce7_D1.mean = 2 ∧ ce7_D2.mean = 2 ∧
    ce7_D1.variance 2 = 2 ∧ ce7_D2.variance 2 = 2 ∧
    ce7_D1.tailProb 4 ≠ ce7_D2.tailProb 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [FinDist.mean, FinDist.variance, FinDist.tailProb, ce7_D1, ce7_D2, Finset.sum_range_succ] <;>
    norm_num

end EcDNAResearch
