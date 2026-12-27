import Research.Conservation

/-!
# Dependent-Inheritance Bounded-Ratio Tree Bound (Theorem P3.3)

Derives `(t.maxLeaf : ℝ) ≤ α ^ n * (k : ℝ)` directly from `CopyTree n k` whenever
every internal division satisfies `(l : ℝ) ≤ α * k` and `(r : ℝ) ≤ α * k`.
-/

namespace EcDNAResearch

/-- Predicate asserting that every internal division in `t` has daughter ratio at most `α`. -/
def CopyTree.hasBoundedRatio (α : ℝ) : {n k : ℕ} → CopyTree n k → Prop
  | _, _, .leaf _ => True
  | _, k, .node (l := l) (r := r) _ lt rt =>
      (l : ℝ) ≤ α * (k : ℝ) ∧ (r : ℝ) ≤ α * (k : ℝ) ∧
      lt.hasBoundedRatio α ∧ rt.hasBoundedRatio α

/-- **Theorem P3.3 Deterministic Lower-Bound Engine:**
    If `0 ≤ α` and `t : CopyTree n k` has bounded ratio `α`, then
    `(t.maxLeaf : ℝ) ≤ α ^ n * (k : ℝ)`. -/
theorem copyTree_bounded_ratio_maxLeaf {n k : ℕ} {α : ℝ} (hα : 0 ≤ α)
    (t : CopyTree n k) (hb : t.hasBoundedRatio α) :
    (t.maxLeaf : ℝ) ≤ α ^ n * (k : ℝ) := by
  induction t with
  | leaf k => simp [CopyTree.maxLeaf]
  | @node m k l r _ lt rt ihl ihr =>
    rcases hb with ⟨hl, hr, hlt, hrt⟩
    simp only [CopyTree.maxLeaf, Nat.cast_max, pow_succ]
    have h1 : (lt.maxLeaf : ℝ) ≤ α ^ m * α * (k : ℝ) := by
      have ih1 := ihl hlt
      calc (lt.maxLeaf : ℝ) ≤ α ^ m * (l : ℝ) := ih1
        _ ≤ α ^ m * (α * (k : ℝ)) := mul_le_mul_of_nonneg_left hl (pow_nonneg hα m)
        _ = α ^ m * α * (k : ℝ) := by ring
    have h2 : (rt.maxLeaf : ℝ) ≤ α ^ m * α * (k : ℝ) := by
      have ih2 := ihr hrt
      calc (rt.maxLeaf : ℝ) ≤ α ^ m * (r : ℝ) := ih2
        _ ≤ α ^ m * (α * (k : ℝ)) := mul_le_mul_of_nonneg_left hr (pow_nonneg hα m)
        _ = α ^ m * α * (k : ℝ) := by ring
    exact max_le h1 h2

end EcDNAResearch
