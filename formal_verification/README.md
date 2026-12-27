# Lean 4 + Mathlib Formal Verification Project (`formal_verification/`)

- **Toolchain:** `leanprover/lean4:v4.34.0-rc1` (`lean-toolchain`)
- **Mathlib Revision:** `de5ce8a9a66a4aa68a9bdbb35b63a06d34d9ca11` (`lake-manifest.json`)
- **Build Command:** `lake build Research`
- **Modules:**
  - `Research/Foundations.lean` — Inductive `CopyTree n k` with local conservation `l + r = 2 * k`.
  - `Research/Conservation.lean` — Structural `copyTree_leafCount`, `copyTree_conservation`, `copyTree_carrier_lower_bound`, `c0_tree_never_exceeds_k0`, `copyTree_maxLeaf_le_two_pow`, `greedy_daughter_monotone`, `copyTree_root_le_maxLeaf`.
  - `Research/FiniteDistributions.lean` — Exact `ℚ`-valued `FinDist M`, `SymCopyConserving k`, `finDist_markov_tail`, `symCopyConserving_mean`, `symCopyConserving_convex_order`, `binomDist k`.
  - `Research/LeadingOrder.lean` — Real-valued (`ℝ`) `pgf_riccati_real`, `pgf_reciprocal_step_real`, `pgf_iter_upper_bound_real` (Lemma P0.3), and `taylor_pgf_contraction_real` (Lemma 2.4).
  - `Research/Counterexamples.lean` — Verified `SymCopyConserving` counterexamples `ce1_sc_disproof`, `ce2_sc_disproof`, `ce3_no_first_order_dominance`, `ce4_noncommuting_periodic_operators` (`Matrix (Fin 2) (Fin 2) ℚ`), and `ce7_dep_non_identifiability` (`D_1(1/3)` vs `BetaBin(4, 1, 1)`).
  - `Research.lean` — Umbrella import + `#print axioms` audit on all 20 headline theorems (`audits/lake_build_audit.log`).
