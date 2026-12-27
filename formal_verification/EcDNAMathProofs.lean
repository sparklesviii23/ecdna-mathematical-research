/-
  EcDNAMathProofs.lean
  Substantive Lean 4 (v4.36.0) formalization deriving properties directly from
  explicit mathematical structures:
    - `CopyTree n k`: inductive binary inheritance tree carrying explicit local
      daughter-pair conservation proofs (`l + r = 2 * k`) at every internal node.
    - `FinDist M`: finite probability distributions on {0, ..., M} with explicit
      nonnegativity (`Nat` weights) and normalization proofs (`sumUpTo weight M = denom`).
    - `SymCopyConserving k`: strict symmetric copy-conserving class M_sc
      (support ⊆ {0, ..., 2k}, normalization, and symmetry `weight (2k - j) = weight j`).

  Zero `sorry`, zero `admit`, zero `native_decide`, zero custom axioms.
-/

namespace EcDNAMath

-- ============================================================================
-- 1. Finite Sums & Binomial Coefficients
-- ============================================================================

def choose : Nat → Nat → Nat
  | _, 0         => 1
  | 0, _ + 1     => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def sumUpTo (f : Nat → Nat) : Nat → Nat
  | 0     => f 0
  | n + 1 => sumUpTo f n + f (n + 1)

def sumUpToInt (f : Nat → Int) : Nat → Int
  | 0     => f 0
  | n + 1 => sumUpToInt f n + f (n + 1)

theorem sumUpTo_add (f g : Nat → Nat) (n : Nat) :
    sumUpTo (fun j => f j + g j) n = sumUpTo f n + sumUpTo g n := by
  induction n with
  | zero => simp [sumUpTo]
  | succ n ih => simp [sumUpTo, ih]; omega

theorem sumUpTo_mul_left (c : Nat) (f : Nat → Nat) (n : Nat) :
    sumUpTo (fun j => c * f j) n = c * sumUpTo f n := by
  induction n with
  | zero => simp [sumUpTo]
  | succ n ih => simp [sumUpTo, ih, Nat.mul_add]

theorem sumUpTo_le (f g : Nat → Nat) (n : Nat) (h : ∀ j, j ≤ n → f j ≤ g j) :
    sumUpTo f n ≤ sumUpTo g n := by
  induction n with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ n ih =>
    simp only [sumUpTo]
    have h1 := ih (fun j hj => h j (Nat.le_trans hj (Nat.le_succ n)))
    have h2 := h (n + 1) (Nat.le_refl (n + 1))
    omega

theorem sumUpTo_congr (f g : Nat → Nat) (n : Nat) (h : ∀ j, j ≤ n → f j = g j) :
    sumUpTo f n = sumUpTo g n := by
  induction n with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ n ih =>
    simp only [sumUpTo]
    rw [ih (fun j hj => h j (Nat.le_trans hj (Nat.le_succ n))), h (n + 1) (Nat.le_refl _)]

theorem sumUpTo_rev (f : Nat → Nat) (N : Nat) :
    sumUpTo (fun j => f (N - j)) N = sumUpTo f N := by
  have hgen : ∀ a b : Nat, a ≤ b →
      sumUpTo (fun j => f (b - j)) (b - a) + (if a = 0 then 0 else sumUpTo f (a - 1)) =
      sumUpTo f b := by
    intro a b hab
    induction b generalizing a with
    | zero =>
      have ha0 : a = 0 := by omega
      subst ha0; simp [sumUpTo]
    | succ b ihb =>
      by_cases ha : a = b + 1
      · subst ha; simp [sumUpTo]; omega
      · have hsub : b + 1 - a = (b - a) + 1 := by omega
        have hshift : ∀ (g : Nat → Nat) (m : Nat),
            sumUpTo g (m + 1) = g 0 + sumUpTo (fun j => g (j + 1)) m := by
          intro g m
          induction m with
          | zero => simp [sumUpTo]
          | succ m ihm =>
            change sumUpTo g (m + 1) + g (m + 2) = g 0 + (sumUpTo (fun j => g (j + 1)) m + g (m + 2))
            rw [ihm]; omega
        rw [hsub, hshift]
        have heq_fn : (fun j => f (b + 1 - (j + 1))) = (fun j => f (b - j)) := by
          funext j; congr 1; omega
        rw [heq_fn]
        have hrec := ihb a (by omega)
        simp only [sumUpTo]
        have : b + 1 - 0 = b + 1 := by omega
        rw [this]; omega
  simpa using hgen 0 N (Nat.zero_le N)

theorem sumUpToInt_add (f g : Nat → Int) (n : Nat) :
    sumUpToInt (fun j => f j + g j) n = sumUpToInt f n + sumUpToInt g n := by
  induction n with
  | zero => simp [sumUpToInt]
  | succ n ih => simp [sumUpToInt, ih]; omega

theorem sumUpToInt_le (f g : Nat → Int) (n : Nat) (h : ∀ j, j ≤ n → f j ≤ g j) :
    sumUpToInt f n ≤ sumUpToInt g n := by
  induction n with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ n ih =>
    simp only [sumUpToInt]
    have h1 := ih (fun j hj => h j (Nat.le_trans hj (Nat.le_succ n)))
    have h2 := h (n + 1) (Nat.le_refl (n + 1))
    omega

theorem sumUpToInt_congr (f g : Nat → Int) (n : Nat) (h : ∀ j, j ≤ n → f j = g j) :
    sumUpToInt f n = sumUpToInt g n := by
  induction n with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ n ih =>
    simp only [sumUpToInt]
    rw [ih (fun j hj => h j (Nat.le_trans hj (Nat.le_succ n))), h (n + 1) (Nat.le_refl _)]

theorem sumUpToInt_rev (f : Nat → Int) (N : Nat) :
    sumUpToInt (fun j => f (N - j)) N = sumUpToInt f N := by
  have hgen : ∀ a b : Nat, a ≤ b →
      sumUpToInt (fun j => f (b - j)) (b - a) + (if a = 0 then 0 else sumUpToInt f (a - 1)) =
      sumUpToInt f b := by
    intro a b hab
    induction b generalizing a with
    | zero =>
      have ha0 : a = 0 := by omega
      subst ha0; simp [sumUpToInt]
    | succ b ihb =>
      by_cases ha : a = b + 1
      · subst ha; simp [sumUpToInt]; omega
      · have hsub : b + 1 - a = (b - a) + 1 := by omega
        have hshift : ∀ (g : Nat → Int) (m : Nat),
            sumUpToInt g (m + 1) = g 0 + sumUpToInt (fun j => g (j + 1)) m := by
          intro g m
          induction m with
          | zero => simp [sumUpToInt]
          | succ m ihm =>
            change sumUpToInt g (m + 1) + g (m + 2) = g 0 + (sumUpToInt (fun j => g (j + 1)) m + g (m + 2))
            rw [ihm]; omega
        rw [hsub, hshift]
        have heq_fn : (fun j => f (b + 1 - (j + 1))) = (fun j => f (b - j)) := by
          funext j; congr 1; omega
        rw [heq_fn]
        have hrec := ihb a (by omega)
        simp only [sumUpToInt]
        have : b + 1 - 0 = b + 1 := by omega
        rw [this]; omega
  simpa using hgen 0 N (Nat.zero_le N)

theorem sumUpToInt_const_mul (w : Nat → Nat) (c : Int) (n : Nat) :
    sumUpToInt (fun j => (w j : Int) * c) n = (sumUpTo w n : Int) * c := by
  induction n with
  | zero => simp [sumUpToInt, sumUpTo]
  | succ n ih => simp only [sumUpToInt, sumUpTo, ih, Int.natCast_add, Int.add_mul]

theorem choose_gt_zero {n k : Nat} (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k with | zero => omega | succ _ => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k' => simp only [choose]; rw [ih (by omega), ih (by omega)]

theorem choose_self (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [choose, ih, choose_gt_zero (Nat.lt_succ_self n)]

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih]; omega

theorem choose_symm (n : Nat) : ∀ k : Nat, k ≤ n → choose n (n - k) = choose n k := by
  induction n with
  | zero =>
    intro k hk
    have hk0 : k = 0 := by omega
    subst hk0; rfl
  | succ n ih =>
    intro k hk
    cases k with
    | zero => simp [choose, choose_self]
    | succ k' =>
      by_cases hkn : k' = n
      · subst hkn; simp [choose, choose_self, choose_gt_zero (Nat.lt_succ_self k')]
      · have hsub : n + 1 - (k' + 1) = (n - (k' + 1)) + 1 := by omega
        rw [hsub]; simp only [choose]
        have h2 : (n - (k' + 1)) + 1 = n - k' := by omega
        rw [h2, ih (k' + 1) (by omega), ih k' (by omega)]; omega

theorem sum_choose (n : Nat) : sumUpTo (fun j => choose n j) n = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hsplit : ∀ m : Nat, sumUpTo (fun j => choose (n + 1) j) (m + 1) =
        sumUpTo (fun j => choose n j) m + sumUpTo (fun j => choose n j) (m + 1) := by
      intro m
      induction m with
      | zero => simp [sumUpTo, choose]
      | succ m ihm =>
        change sumUpTo (fun j => choose (n + 1) j) (m + 1) + choose (n + 1) (m + 2) =
               (sumUpTo (fun j => choose n j) m + choose n (m + 1)) +
               (sumUpTo (fun j => choose n j) (m + 1) + choose n (m + 2))
        rw [ihm]; simp only [choose]; grind
    rw [hsplit n]
    have hs : sumUpTo (fun j => choose n j) (n + 1) = sumUpTo (fun j => choose n j) n := by
      simp [sumUpTo, choose_gt_zero (Nat.lt_succ_self n)]
    rw [hs, ih, Nat.pow_succ]; omega

theorem mul_choose_succ (N r : Nat) :
    (r + 1) * choose (N + 1) (r + 1) = (N + 1) * choose N r := by
  induction N generalizing r with
  | zero => cases r with | zero => rfl | succ _ => simp [choose]
  | succ N ihN =>
    cases r with
    | zero =>
      change 1 * choose (N + 2) 1 = (N + 2) * choose (N + 1) 0
      simp [choose, choose_one]; omega
    | succ r' =>
      have h1 := ihN r'
      have h2 := ihN (r' + 1)
      have e0 : choose (N + 2) (r' + 2) = choose (N + 1) (r' + 1) + choose (N + 1) (r' + 2) := rfl
      have e1 : choose (N + 1) (r' + 1) = choose N r' + choose N (r' + 1) := rfl
      rw [e0, Nat.mul_add]
      have ha : (r' + 2) * choose (N + 1) (r' + 1) = (r' + 1) * choose (N + 1) (r' + 1) + choose (N + 1) (r' + 1) := by grind
      rw [ha, h1, h2, e1]; grind

theorem sum_j_jm1_choose (n : Nat) :
    sumUpTo (fun j => j * (j - 1) * choose n j) n = n * (n - 1) * 2 ^ (n - 2) := by
  cases n with
  | zero => rfl
  | succ n1 =>
    cases n1 with
    | zero => rfl
    | succ m =>
      have hterm2 : ∀ r : Nat, (r + 2) * (r + 1) * choose (m + 2) (r + 2) =
          (m + 2) * (m + 1) * choose m r := by
        intro r
        have h1 := mul_choose_succ (m + 1) (r + 1)
        have h2 := mul_choose_succ m r
        calc (r + 2) * (r + 1) * choose (m + 2) (r + 2)
            = (r + 1) * ((r + 2) * choose (m + 2) (r + 2)) := by grind
          _ = (r + 1) * ((m + 2) * choose (m + 1) (r + 1)) := by rw [h1]
          _ = (m + 2) * ((r + 1) * choose (m + 1) (r + 1)) := by grind
          _ = (m + 2) * ((m + 1) * choose m r) := by rw [h2]
          _ = (m + 2) * (m + 1) * choose m r := by grind
      have hshift2 : ∀ t : Nat, sumUpTo (fun j => j * (j - 1) * choose (m + 2) j) (t + 2) =
          sumUpTo (fun r => (m + 2) * (m + 1) * choose m r) t := by
        intro t
        induction t with
        | zero =>
          simp only [sumUpTo]
          have h0 : 0 * (0 - 1) * choose (m + 2) 0 = 0 := by simp
          have h1 : 1 * (1 - 1) * choose (m + 2) 1 = 0 := by simp
          rw [h0, h1]; simpa using hterm2 0
        | succ t iht =>
          change sumUpTo (fun j => j * (j - 1) * choose (m + 2) j) (t + 2) +
                 (t + 3) * (t + 3 - 1) * choose (m + 2) (t + 3) =
                 sumUpTo (fun r => (m + 2) * (m + 1) * choose m r) t +
                 (m + 2) * (m + 1) * choose m (t + 1)
          rw [iht]
          have hs : (t + 3) - 1 = t + 2 := by omega
          rw [hs, hterm2 (t + 1)]
      rw [hshift2 m, sumUpTo_mul_left, sum_choose m]; simp

-- ============================================================================
-- 2. Substantive Binary Inheritance Tree (`CopyTree`) & Derived Conservation
-- ============================================================================

/-- A depth-`n` binary inheritance tree rooted at copy number `k`, where EVERY
    internal division carries an explicit proof of daughter-pair conservation
    `l + r = 2 * k`. -/
inductive CopyTree : Nat → Nat → Type where
  | leaf (k : Nat) : CopyTree 0 k
  | node {n k l r : Nat} (hcons : l + r = 2 * k)
      (left : CopyTree n l) (right : CopyTree n r) : CopyTree (n + 1) k

def CopyTree.leafCount : {n k : Nat} → CopyTree n k → Nat
  | _, _, .leaf _       => 1
  | _, _, .node _ l r   => l.leafCount + r.leafCount

def CopyTree.leafSum : {n k : Nat} → CopyTree n k → Nat
  | _, _, .leaf k       => k
  | _, _, .node _ l r   => l.leafSum + r.leafSum

def CopyTree.maxLeaf : {n k : Nat} → CopyTree n k → Nat
  | _, _, .leaf k       => k
  | _, _, .node _ l r   => max l.maxLeaf r.maxLeaf

def CopyTree.carrierCount : {n k : Nat} → CopyTree n k → Nat
  | _, _, .leaf k       => if k > 0 then 1 else 0
  | _, _, .node _ l r   => l.carrierCount + r.carrierCount

/-- Derived leaf count: any depth-n `CopyTree` has exactly `2^n` leaves. -/
theorem copyTree_leafCount {n k : Nat} (t : CopyTree n k) : t.leafCount = 2 ^ n := by
  induction t with
  | leaf _ => rfl
  | @node m _ _ _ _ l r ihl ihr =>
    simp only [CopyTree.leafCount, ihl, ihr, Nat.pow_succ]; omega

/-- **Substantive Conservation Theorem:** Derived directly from the local
    daughter-pair conservation `l + r = 2 * k` stored at every node of `CopyTree`. -/
theorem copyTree_conservation {n k : Nat} (t : CopyTree n k) : t.leafSum = 2 ^ n * k := by
  induction t with
  | leaf k => simp [CopyTree.leafSum]
  | @node m k l r hcons lt rt ihl ihr =>
    simp only [CopyTree.leafSum, ihl, ihr, Nat.pow_succ]
    calc 2 ^ m * l + 2 ^ m * r
        = 2 ^ m * (l + r) := by rw [← Nat.mul_add]
      _ = 2 ^ m * (2 * k) := by rw [hcons]
      _ = 2 ^ m * 2 * k   := by grind

/-- **Deterministic Carrier Lower Bound (used in Theorem 2.1 Upper Bound):**
    On any `CopyTree` where every leaf has `< K` copies (`t.maxLeaf < K`),
    the total copy sum is bounded above by `t.carrierCount * (K - 1)`. -/
theorem copyTree_leafSum_le_carriers {n k K : Nat} (t : CopyTree n k)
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
    have hl : lt.maxLeaf < K := by omega
    have hr : rt.maxLeaf < K := by omega
    have h1 := ihl hl
    have h2 := ihr hr
    rw [Nat.add_mul]; omega

/-- Combining derived conservation with `copyTree_leafSum_le_carriers`:
    if `t.maxLeaf < K`, then `2 ^ n * k ≤ t.carrierCount * (K - 1)`. -/
theorem copyTree_carrier_lower_bound {n k K : Nat} (t : CopyTree n k)
    (hmax : t.maxLeaf < K) : 2 ^ n * k ≤ t.carrierCount * (K - 1) := by
  rw [← copyTree_conservation t]
  exact copyTree_leafSum_le_carriers t hmax

/-- Symmetric C0 predicate on a `CopyTree`: every internal split is `(k, k)`. -/
def CopyTree.isC0 : {n k : Nat} → CopyTree n k → Prop
  | _, _, .leaf _ => True
  | _, k, .node (l := l) (r := r) _ lt rt => l = k ∧ r = k ∧ lt.isC0 ∧ rt.isC0

/-- **Derived C0 Impossibility:** In any C0 `CopyTree` rooted at `k < K`,
    every leaf has copy number strictly less than `K`. -/
theorem c0_tree_never_exceeds_k0 {n k K : Nat} (t : CopyTree n k)
    (hc0 : t.isC0) (hK : k < K) : t.maxLeaf < K := by
  induction t with
  | leaf k => simpa [CopyTree.maxLeaf] using hK
  | @node m k l r _ lt rt ihl ihr =>
    rcases hc0 with ⟨hl, hr, hlt, hrt⟩
    subst hl; subst hr
    simp only [CopyTree.maxLeaf]
    have h1 := ihl hlt hK
    have h2 := ihr hrt hK
    omega

-- ============================================================================
-- 3. Finite Probability Distributions (`FinDist`) & Class M_sc (`SymCopyConserving`)
-- ============================================================================

/-- A finite probability distribution supported on `{0, ..., M}` with exact
    nonnegative integer weights summing to `denom > 0`. -/
structure FinDist (M : Nat) where
  weight : Nat → Nat
  denom : Nat
  denom_pos : 0 < denom
  norm : sumUpTo weight M = denom

def FinDist.meanNum {M : Nat} (d : FinDist M) : Nat :=
  sumUpTo (fun j => j * d.weight j) M

def FinDist.secondMomNum {M : Nat} (d : FinDist M) : Nat :=
  sumUpTo (fun j => j * j * d.weight j) M

def FinDist.sqDev {M : Nat} (d : FinDist M) (mu : Nat) : Nat :=
  sumUpTo (fun j => (if j ≥ mu then j - mu else mu - j) ^ 2 * d.weight j) M

def FinDist.tailNum {M : Nat} (d : FinDist M) (K : Nat) : Nat :=
  sumUpTo (fun j => if j ≥ K then d.weight j else 0) M

/-- **Finite-Distribution Markov / Optional-Stopping Tail Inequality:**
    For EVERY `FinDist M` and threshold `K`, `K * tailNum(K) ≤ meanNum`. -/
theorem finDist_markov_tail {M : Nat} (d : FinDist M) (K : Nat) :
    K * d.tailNum K ≤ d.meanNum := by
  unfold FinDist.tailNum FinDist.meanNum
  rw [← sumUpTo_mul_left]
  apply sumUpTo_le
  intro j _
  by_cases hj : j ≥ K
  · simp [hj]; exact Nat.mul_le_mul_right _ hj
  · simp [hj]

/-- **Strict Symmetric Copy-Conserving Class `M_sc`:**
    A `FinDist (2 * k)` additionally satisfying exact symmetry `weight (2k - j) = weight j`. -/
structure SymCopyConserving (k : Nat) extends FinDist (2 * k) where
  symm : ∀ j : Nat, j ≤ 2 * k → weight (2 * k - j) = weight j

/-- **Universal Mean Preservation in `M_sc`:**
    EVERY kernel in `SymCopyConserving k` has exact mean `k` (`meanNum = k * denom`). -/
theorem symCopyConserving_mean {k : Nat} (d : SymCopyConserving k) :
    d.meanNum = k * d.denom := by
  unfold FinDist.meanNum
  have hrev : sumUpTo (fun j => j * d.weight j) (2 * k) =
              sumUpTo (fun j => (2 * k - j) * d.weight j) (2 * k) := by
    have h1 := sumUpTo_rev (fun j => j * d.weight j) (2 * k)
    have h2 : sumUpTo (fun j => (2 * k - j) * d.weight (2 * k - j)) (2 * k) =
              sumUpTo (fun j => (2 * k - j) * d.weight j) (2 * k) := by
      apply sumUpTo_congr; intro j hj; rw [d.symm j hj]
    exact h1.symm.trans h2
  have hsum : sumUpTo (fun j => j * d.weight j) (2 * k) +
              sumUpTo (fun j => (2 * k - j) * d.weight j) (2 * k) =
              (2 * k) * d.denom := by
    rw [← sumUpTo_add]
    have hpt : sumUpTo (fun j => j * d.weight j + (2 * k - j) * d.weight j) (2 * k) =
               sumUpTo (fun j => (2 * k) * d.weight j) (2 * k) := by
      apply sumUpTo_congr; intro j hj
      rw [← Nat.add_mul]
      have : j + (2 * k - j) = 2 * k := by omega
      rw [this]
    rw [hpt, sumUpTo_mul_left, d.norm]
  rw [← hrev] at hsum
  have h2 : (2 * k) * d.denom = 2 * (k * d.denom) := by grind
  omega

/-- **Universal 1-Step Convex-Order Dominance in `M_sc`:**
    EVERY kernel in `SymCopyConserving k` dominates `C_0` (point mass at `k`)
    in convex order for every discrete midpoint-convex function `φ : Nat → Int`. -/
theorem symCopyConserving_convex_order {k : Nat} (d : SymCopyConserving k)
    (φ : Nat → Int) (hconv : ∀ j, j ≤ 2 * k → 2 * φ k ≤ φ j + φ (2 * k - j)) :
    (d.denom : Int) * φ k ≤
    sumUpToInt (fun j => (d.weight j : Int) * φ j) (2 * k) := by
  let S := sumUpToInt (fun j => (d.weight j : Int) * φ j) (2 * k)
  have hrev : S = sumUpToInt (fun j => (d.weight j : Int) * φ (2 * k - j)) (2 * k) := by
    have h1 := sumUpToInt_rev (fun j => (d.weight j : Int) * φ j) (2 * k)
    have h2 : sumUpToInt (fun j => (d.weight (2 * k - j) : Int) * φ (2 * k - j)) (2 * k) =
              sumUpToInt (fun j => (d.weight j : Int) * φ (2 * k - j)) (2 * k) := by
      apply sumUpToInt_congr; intro j hj; rw [d.symm j hj]
    exact h1.symm.trans h2
  have h2S : S + S = sumUpToInt (fun j => (d.weight j : Int) * (φ j + φ (2 * k - j))) (2 * k) := by
    have hadd : S + S = sumUpToInt (fun j => (d.weight j : Int) * φ j) (2 * k) +
                        sumUpToInt (fun j => (d.weight j : Int) * φ (2 * k - j)) (2 * k) :=
      congrArg (S + ·) hrev
    rw [hadd, ← sumUpToInt_add]
    apply sumUpToInt_congr; intro j _; grind
  have hbound : sumUpToInt (fun j => (d.weight j : Int) * (2 * φ k)) (2 * k) ≤ S + S := by
    rw [h2S]; apply sumUpToInt_le; intro j hj
    exact Int.mul_le_mul_of_nonneg_left (hconv j hj) (Int.natCast_nonneg _)
  rw [sumUpToInt_const_mul, d.norm] at hbound
  have h2mul : (d.denom : Int) * (2 * φ k) = 2 * ((d.denom : Int) * φ k) := by grind
  rw [h2mul] at hbound
  change (d.denom : Int) * φ k ≤ S
  omega

-- ============================================================================
-- 4. Model E (`Bin(2k, 1/2)`) Instantiated as a Verified Member of `M_sc`
-- ============================================================================

def binomDist (k : Nat) : SymCopyConserving k where
  weight    := fun j => choose (2 * k) j
  denom     := 2 ^ (2 * k)
  denom_pos := Nat.two_pow_pos (2 * k)
  norm      := sum_choose (2 * k)
  symm      := fun j hj => choose_symm (2 * k) j hj

/-- Mean preservation of Model E derived directly from `SymCopyConserving`. -/
theorem binomDist_mean (k : Nat) : (binomDist k).meanNum = k * (binomDist k).denom :=
  symCopyConserving_mean (binomDist k)

/-- Exact variance `k / 2` of Model E (`2 * E[Z^2] = (2k^2 + k) * 2^(2k)`). -/
theorem binomDist_variance (k : Nat) :
    2 * (binomDist k).secondMomNum = (2 * k * k + k) * (binomDist k).denom := by
  unfold FinDist.secondMomNum binomDist
  simp only
  cases k with
  | zero => rfl
  | succ k' =>
    have hsplit : ∀ m : Nat, sumUpTo (fun j => j * j * choose (2 * (k' + 1)) j) m =
        sumUpTo (fun j => j * (j - 1) * choose (2 * (k' + 1)) j) m +
        sumUpTo (fun j => j * choose (2 * (k' + 1)) j) m := by
      intro m
      induction m with
      | zero => simp [sumUpTo]
      | succ m ihm =>
        simp only [sumUpTo]; rw [ihm]
        have hjj : (m + 1) * (m + 1) = (m + 1) * m + (m + 1) := by grind
        have hsub : m + 1 - 1 = m := by omega
        rw [hsub, hjj, Nat.add_mul]; omega
    rw [hsplit (2 * (k' + 1)), sum_j_jm1_choose (2 * (k' + 1))]
    have hmean := binomDist_mean (k' + 1)
    unfold FinDist.meanNum binomDist at hmean
    simp only at hmean
    rw [hmean]
    have h1 : 2 * (k' + 1) = (2 * k') + 2 := by omega
    have h2 : 2 * (k' + 1) - 1 = 2 * k' + 1 := by omega
    have h3 : 2 * (k' + 1) - 2 = 2 * k' := by omega
    rw [h2, h3]
    have hp : 2 ^ (2 * (k' + 1)) = 2 ^ (2 * k') * 4 := by rw [h1, Nat.pow_succ, Nat.pow_succ]; grind
    rw [hp]; grind

-- ============================================================================
-- 5. Repaired Strict Symmetric Copy-Conserving Counterexamples (`M_sc`)
-- ============================================================================

/-- CE1-SC Law S_A in `SymCopyConserving 3`: weights (1, 1)/2 on {2, 4}. -/
def ce1_SA : SymCopyConserving 3 where
  weight    := fun j => if j = 2 ∨ j = 4 then 1 else 0
  denom     := 2
  denom_pos := by omega
  norm      := by decide
  symm      := by
    intro j hj
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

/-- CE1-SC Law S_B in `SymCopyConserving 3`: weights (1, 2, 1)/4 on {0, 3, 6}. -/
def ce1_SB : SymCopyConserving 3 where
  weight    := fun j => if j = 0 ∨ j = 6 then 1 else if j = 3 then 2 else 0
  denom     := 4
  denom_pos := by omega
  norm      := by decide
  symm      := by
    intro j hj
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

/-- **CE1-SC Formally Verified Inside `M_sc`:**
    Both `ce1_SA` and `ce1_SB` belong to `SymCopyConserving 3` (equal mean 3),
    `Var(S_B) = 9/2 > 1 = Var(S_A)`, yet `P_{S_B}(Z_1 ≥ 4) = 1/4 < 1/2 = P_{S_A}(Z_1 ≥ 4)`. -/
theorem ce1_sc_membership_and_disproof :
    (ce1_SA.meanNum * ce1_SB.denom = ce1_SB.meanNum * ce1_SA.denom) ∧
    (ce1_SA.sqDev 3 * ce1_SB.denom < ce1_SB.sqDev 3 * ce1_SA.denom) ∧
    (ce1_SB.tailNum 4 * ce1_SA.denom < ce1_SA.tailNum 4 * ce1_SB.denom) := by
  decide

/-- CE2-SC Law S_1 in `SymCopyConserving 3`: weights (1, 7, 1)/9 on {0, 3, 6}. -/
def ce2_S1 : SymCopyConserving 3 where
  weight    := fun j => if j = 0 ∨ j = 6 then 1 else if j = 3 then 7 else 0
  denom     := 9
  denom_pos := by omega
  norm      := by decide
  symm      := by
    intro j hj
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

/-- CE2-SC Law S_2 in `SymCopyConserving 3`: weights (1, 2, 1)/4 on {1, 3, 5}. -/
def ce2_S2 : SymCopyConserving 3 where
  weight    := fun j => if j = 1 ∨ j = 5 then 1 else if j = 3 then 2 else 0
  denom     := 4
  denom_pos := by omega
  norm      := by decide
  symm      := by
    intro j hj
    match j with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | _ + 7 => omega

/-- **CE2-SC Formally Verified Inside `M_sc`:**
    Both `ce2_S1` and `ce2_S2` belong to `SymCopyConserving 3`, have IDENTICAL
    mean (`3`) AND IDENTICAL variance (`2`), yet `P_{S_1}(Z_1 ≥ 5) = 1/9 ≠ 1/4 = P_{S_2}(Z_1 ≥ 5)`. -/
theorem ce2_sc_membership_and_disproof :
    (ce2_S1.meanNum * ce2_S2.denom = ce2_S2.meanNum * ce2_S1.denom) ∧
    (ce2_S1.sqDev 3 * ce2_S2.denom = ce2_S2.sqDev 3 * ce2_S1.denom) ∧
    (ce2_S1.tailNum 5 * ce2_S2.denom ≠ ce2_S2.tailNum 5 * ce2_S1.denom) := by
  decide

/-- **CE3 (No First-Order Stochastic Dominance of `binomDist 1` over `C_0`):**
    `P_E(Z_1 ≥ 1) = 3/4 < 1` while `P_E(Z_1 ≥ 2) = 1/4 > 0`. -/
theorem ce3_no_first_order_dominance :
    (binomDist 1).tailNum 1 < (binomDist 1).denom ∧
    0 < (binomDist 1).tailNum 2 := by
  decide

/-- **CE4 (Noncommuting 2x2 Periodic Operators):** -/
def matMul2 (A B : Nat × Nat × Nat × Nat) : Nat × Nat × Nat × Nat :=
  let (a11, a12, a21, a22) := A
  let (b11, b12, b21, b22) := B
  (a11 * b11 + a12 * b21, a11 * b12 + a12 * b22,
   a21 * b11 + a22 * b21, a21 * b12 + a22 * b22)

theorem ce4_noncommuting_periodic_operators :
    matMul2 (2, 1, 1, 1) (1, 0, 0, 4) ≠ matMul2 (1, 0, 0, 4) (2, 1, 1, 1) := by
  intro h; simp [matMul2] at h

-- ============================================================================
-- 6. Discrete Asymptotic Core Algebraic Identities (Used in Theorem 2.1)
-- ============================================================================

/-- **Exact Algebraic PGF Identity (Lemma 2.3):**
    For `f_v(s) = (v/2) + (1 - v)*s + (v/2)*s^2` (scaled by `2 * D^3` with
    `v = vn / D`, `u = un / D`), `f_v(1 + u) = 1 + u + (v / 2) * u^2`. -/
theorem pgf_riccati_identity (vn un D : Int) :
    vn * D ^ 2 + 2 * (D - vn) * (D + un) * D + vn * (D + un) ^ 2 =
    2 * D ^ 3 + 2 * un * D ^ 2 + vn * un ^ 2 := by
  grind

-- ============================================================================
-- 7. Explicit Axiom Audit for Every Headline Theorem
-- ============================================================================

#print axioms copyTree_leafCount
#print axioms copyTree_conservation
#print axioms copyTree_carrier_lower_bound
#print axioms c0_tree_never_exceeds_k0
#print axioms finDist_markov_tail
#print axioms symCopyConserving_mean
#print axioms symCopyConserving_convex_order
#print axioms binomDist_mean
#print axioms binomDist_variance
#print axioms ce1_sc_membership_and_disproof
#print axioms ce2_sc_membership_and_disproof
#print axioms ce3_no_first_order_dominance
#print axioms ce4_noncommuting_periodic_operators
#print axioms pgf_riccati_identity

end EcDNAMath
