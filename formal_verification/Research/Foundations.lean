import Mathlib.Data.Rat.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Foundations & Inductive Copy-Conserving Binary Tree

Defines the inductive binary inheritance tree `CopyTree n k` where every internal
division carries an explicit local daughter-pair conservation proof `l + r = 2 * k`.
-/

namespace EcDNAResearch

/-- A depth-`n` binary inheritance tree rooted at copy number `k`, where EVERY
    internal division satisfies exact daughter-pair conservation `l + r = 2 * k`. -/
inductive CopyTree : ℕ → ℕ → Type where
  | leaf (k : ℕ) : CopyTree 0 k
  | node {n k l r : ℕ} (hcons : l + r = 2 * k)
      (left : CopyTree n l) (right : CopyTree n r) : CopyTree (n + 1) k

def CopyTree.leafCount : {n k : ℕ} → CopyTree n k → ℕ
  | _, _, .leaf _     => 1
  | _, _, .node _ l r => l.leafCount + r.leafCount

def CopyTree.leafSum : {n k : ℕ} → CopyTree n k → ℕ
  | _, _, .leaf k     => k
  | _, _, .node _ l r => l.leafSum + r.leafSum

def CopyTree.maxLeaf : {n k : ℕ} → CopyTree n k → ℕ
  | _, _, .leaf k     => k
  | _, _, .node _ l r => max l.maxLeaf r.maxLeaf

def CopyTree.carrierCount : {n k : ℕ} → CopyTree n k → ℕ
  | _, _, .leaf k     => if k > 0 then 1 else 0
  | _, _, .node _ l r => l.carrierCount + r.carrierCount

/-- Symmetric deterministic inheritance `C_0`: every split is `(k, k)`. -/
def CopyTree.isC0 : {n k : ℕ} → CopyTree n k → Prop
  | _, _, .leaf _ => True
  | _, k, .node (l := l) (r := r) _ lt rt => l = k ∧ r = k ∧ lt.isC0 ∧ rt.isC0

end EcDNAResearch
