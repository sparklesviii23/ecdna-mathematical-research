import Research.Foundations

/-!
# Structural Conservation, Carrier Lower Bound, and Greedy Maximum Bounds

Derives global copy conservation, carrier lower bounds (used in Theorem P0.1),
`C_0` impossibility, and the deterministic `2^n * k` upper bound and greedy-path
monotonicity (used in Theorem P3.2) directly from `CopyTree`.
-/

namespace EcDNAResearch

theorem copyTree_leafCount {n k : ℕ} (t : CopyTree n k) : t.leafCount = 2 ^ n := by
  induction t with
  | leaf _ => rfl
  | @node m _ _ _ _ l r ihl ihr =>
    simp only [CopyTree.leafCount, ihl, ihr, pow_succ]
    ring

theorem copyTree_conservation {n k : ℕ} (t : CopyTree n k) : t.leafSum = 2 ^ n * k := by
  induction t with
  | leaf k => simp [CopyTree.leafSum]
  | @node m k l r hcons lt rt ihl ihr =>
    simp only [CopyTree.leafSum, ihl, ihr, pow_succ]
    calc 2 ^ m * l + 2 ^ m * r
        = 2 ^ m * (l + r) := by ring
      _ = 2 ^ m * (2 * k) := by rw [hcons]
      _ = 2 ^ m * 2 * k   := by ring

theorem copyTree_leafSum_le_carriers {n k K : ℕ} (t : CopyTree n k)
    (hmax : t.maxLeaf < K) : t.leafSum ≤ t.carrierCount * (K - 1) := by
  induction t with
  | leaf k =>
    simp only [CopyTree.leafSum, CopyTree.carrierCount, CopyTree.maxLeaf] at *
    by_cases hk : k > 0
    · simp [hk]; omega
    · have hk0 : k = 0 := by omega
      subst hk0; simp
  | @node m k l r _ lt rt ihl ihr =>
    simp only [CopyTree.leafSum, CopyTree.carrierCount, CopyTree.maxLeaf] at *
    have hl : lt.maxLeaf < K := lt_of_le_of_lt (le_max_left _ _) hmax
    have hr : rt.maxLeaf < K := lt_of_le_of_lt (le_max_right _ _) hmax
    have h1 := ihl hl
    have h2 := ihr hr
    rw [add_mul]; omega

/-- Deterministic carrier lower bound used in Theorem P0.1 Part II Step 4. -/
theorem copyTree_carrier_lower_bound {n k K : ℕ} (t : CopyTree n k)
    (hmax : t.maxLeaf < K) : 2 ^ n * k ≤ t.carrierCount * (K - 1) := by
  rw [← copyTree_conservation t]
  exact copyTree_leafSum_le_carriers t hmax

/-- Deterministic `C_0` impossibility derived from `CopyTree`. -/
theorem c0_tree_never_exceeds_k0 {n k K : ℕ} (t : CopyTree n k)
    (hc0 : t.isC0) (hK : k < K) : t.maxLeaf < K := by
  induction t with
  | leaf k => simpa [CopyTree.maxLeaf] using hK
  | @node m k l r _ lt rt ihl ihr =>
    rcases hc0 with ⟨hl, hr, hlt, hrt⟩
    subst hl; subst hr
    simp only [CopyTree.maxLeaf]
    exact max_lt (ihl hlt hK) (ihr hrt hK)

/-- Deterministic upper bound on maximum leaf copy number (Theorem P3.2 lower bound):
    every leaf in a depth-`n` `CopyTree` rooted at `k` has at most `2^n * k` copies. -/
theorem copyTree_maxLeaf_le_two_pow {n k : ℕ} (t : CopyTree n k) :
    t.maxLeaf ≤ 2 ^ n * k := by
  induction t with
  | leaf k => simp [CopyTree.maxLeaf]
  | @node m k l r hcons lt rt ihl ihr =>
    simp only [CopyTree.maxLeaf, pow_succ]
    have hl_le : l ≤ 2 * k := by omega
    have hr_le : r ≤ 2 * k := by omega
    have h1 : lt.maxLeaf ≤ 2 ^ m * 2 * k :=
      le_trans ihl (by calc 2 ^ m * l ≤ 2 ^ m * (2 * k) := Nat.mul_le_mul_left _ hl_le
                          _ = 2 ^ m * 2 * k := by ring)
    have h2 : rt.maxLeaf ≤ 2 ^ m * 2 * k :=
      le_trans ihr (by calc 2 ^ m * r ≤ 2 ^ m * (2 * k) := Nat.mul_le_mul_left _ hr_le
                          _ = 2 ^ m * 2 * k := by ring)
    exact max_le h1 h2

/-- One-step greedy maximum daughter monotonicity (core of Theorem P3.2):
    if `l + r = 2 * k`, then `k ≤ max l r`. -/
theorem greedy_daughter_monotone {k l r : ℕ} (hcons : l + r = 2 * k) :
    k ≤ max l r := by
  omega

/-- Deterministic lower bound on `maxLeaf` of any `CopyTree`: `k ≤ t.maxLeaf`. -/
theorem copyTree_root_le_maxLeaf {n k : ℕ} (t : CopyTree n k) :
    k ≤ t.maxLeaf := by
  induction t with
  | leaf k => exact le_refl k
  | @node m k l r hcons lt rt ihl ihr =>
    simp only [CopyTree.maxLeaf]
    have hm : k ≤ max l r := greedy_daughter_monotone hcons
    exact le_trans hm (max_le_max ihl ihr)

end EcDNAResearch
