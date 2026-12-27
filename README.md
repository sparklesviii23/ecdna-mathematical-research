# First-Passage Asymptotics, Second-Order Bounds, Joint-Limit Non-Universality, and Dependent-Inheritance Phase Transitions in Discrete Stochastic Trees

**Author:** Pomirleanu Vlad-Andrei  
**Manuscript:** [manuscript/manuscript.pdf](manuscript/manuscript.pdf) ([LaTeX source](manuscript/manuscript.tex))  
**Lean 4 + Mathlib Project (`v4.34.0-rc1`):** [formal_verification/Research.lean](formal_verification/Research.lean) (25 verified theorems across 8 Mathlib modules, 0 `sorry`, 0 warnings, 0 custom axioms)  
**One-Command Reproduction:** `./reproduce_all.sh`

---

## Overview

This repository contains the complete analytical proofs, counterexamples, Lean 4 + Mathlib formalization, numerical audits, automated regression tests, publication-quality figures, and compiled LaTeX manuscript for our study of discrete copy-number inheritance on proliferating binary trees with exact sister-cell copy conservation ($Z_{u0} + Z_{u1} = 2 Z_u$) and periodic nonnegative linear operators.

All results are formulated and proved as abstract, domain-independent probability theory.

## Summary of Principal Results

| Theorem | Core Mathematical Result | Mathematical Status | Formal Status (Lean 4 + Mathlib) | Numerical Status |
|---|---|---|---|---|
| **Thm. 2.1 (CE1-SC, CE2-SC, CE3)** | Universal mean preservation & convex-order dominance in $\mathcal{M}_{\mathrm{sc}}$ without FSD; disproof of variance monotonicity ($\mathrm{Var}=9/2 > 1$, lower crossing $1/4 < 1/2$ and ultimate hitting $1/2 < 3/4$) and variance determinacy ($1/9 \neq 1/4$ at equal mean $3$, variance $2$) strictly inside $\mathcal{M}_{\mathrm{sc}}$ | `PROVEN` / `DISPROVEN` | `FULLY FORMALLY VERIFIED` | `EXACTLY CHECKED` |
| **Thm. P0.1 (Leading Order)** | Zero-diffusion discrete proof that $T_K^{\mathrm{tree}}(C_1(v))/\sqrt{2K/(v\ln 2)} \to 1$ a.s., in $\mathbb{P}$, and in $L^p$ ($p \ge 1$) for fixed $v \in (0, 1/2], k_0 \in \mathbb{N}_+$, establishing $T_K^{\mathrm{tree}}(C_1(v))/T_K^{\mathrm{tree}}(E) \to 1/\sqrt{2v}$ (a.s., $\mathbb{P}$, ratio of expectations, expectation of ratio) | `PROVEN` | `PARTIALLY FORMALLY VERIFIED` | `NUMERICALLY SUPPORTED` |
| **Thm. P1.1 (Second Order, Level 2)** | Exponential left-tail lower bound $\mathbb{P}_{k_0}(T_K^{\mathrm{tree}} \le n_* - y) \le C_1 e^{-(2\ln 2)y}$ ($O_{\mathbb{P}}(1)$ lower remainder) and quantitative upper bound $T_K^{\mathrm{tree}} \le n_* + O_v(\sqrt{K}\ln\ln K/\ln K)$; exact $O(\ln K)$ Bramson-type constant remains open | `PROVEN` (Level 2); `STILL OPEN` (Levels 3–6) | `PARTIALLY FORMALLY VERIFIED` | `NUMERICALLY SUPPORTED` |
| **Thm. P2.1 & P2.2 (Joint Limits)** | Joint lower bound on $K_m v_m \to \infty$; matching convergence on $K_m v_m / (\ln(2/v_m))^2 \to \infty$; exact $K=k_0+1$ law $q(k_0,v)^{2^n-1}$; disproof of any 1-parameter universal crossover function $F(Kv)$ on $\mathcal{D}_0$ ($K_m \to \infty, v_m \downarrow 0, K_m v_m \to 0$) | `PROVEN` / `DISPROVEN` | `PARTIALLY FORMALLY VERIFIED` | `EXACTLY CHECKED` |
| **Thm. P3.1 (CE7-DEP)** | Finite-dimensional non-identifiability from $(\text{mean}, \text{variance}, \rho)$ inside $\mathcal{M}_{\mathrm{sc}}$ ($D_1(1/3)$ vs. $\mathrm{BetaBin}(4,1,1)$ at $k=2$: mean $2$, var $2$, $\mathbb{P}(Z_1=4) = 5/24 \neq 1/5$) | `PROVEN` | `FULLY FORMALLY VERIFIED` | `EXACTLY CHECKED` |
| **Thm. P3.2 & P3.3 (Dependent Phase Transition)** | Universal $\Theta(\ln K)$ collapse for all quadratic-variance $\mathcal{M}_{\mathrm{sc}}$ kernels ($\mathrm{Var}(Z_{u0} \mid k) \ge c_0 k^2$), and Lean-certified Weighted AM–GM separation of asymptotic leading constants ($D_1(0.04)$: $\limsup \le 5.000 < 5.4848 \le \liminf$ for $D_3(0.04)$) | `PROVEN` | `PARTIALLY FORMALLY VERIFIED` | `CERTIFIED COMPUTATIONALLY` |
| **Thm. 6.1 (Periodic Operators)** | Irreducibility (existence) vs. primitivity (convergence at Jordan rate $O(k^{m_2-1}|\lambda_2/\rho_1|^k)$), algebraic $\Theta(1/k)$ extinction at $\rho_V = \rho_0$, and noncommuting counterexample CE4 | `PROVEN` | `PARTIALLY FORMALLY VERIFIED` | `EXACTLY CHECKED` |

---

## Repository Structure

```text
ecdna-mathematical-research/
├── manuscript/
│   ├── manuscript.tex                  # Complete LaTeX source
│   └── manuscript.pdf                  # Compiled publication-ready PDF
├── theory/
│   └── formal_definitions.md           # Probability spaces, filtrations, M_mp vs M_sc
├── proofs/
│   ├── asymptotic_speedup_proof.md     # P0: Complete zero-diffusion leading-order proof
│   ├── second_order_analysis.md        # P1: Level-2 two-sided second-order bounds
│   ├── joint_limit_analysis.md         # P2: Joint-limit domains & disproof of universal F(Kv)
│   ├── dependent_inheritance_analysis.md # P3: Non-identifiability & Theta(ln K) collapse
│   └── theorems_and_proofs.md          # Complete analytical proof appendix
├── counterexamples/
│   └── counterexample_collection.md    # CE1-SC, CE2-SC, CE3, CE4, CE5, CE6-OST, CE7-DEP
├── formal_verification/
│   ├── lean-toolchain                  # Pinned leanprover/lean4:v4.34.0-rc1
│   ├── lakefile.lean                   # Lake + Mathlib build configuration
│   ├── lake-manifest.json              # Pinned Mathlib rev de5ce8a9...
│   ├── Research.lean                   # Umbrella module + #print axioms audit (25 theorems)
│   ├── Research/                       # 8 verified Mathlib modules
│   └── audits/lake_build_audit.log     # Clean build & axiom audit log
├── scripts/
│   ├── verify_all_mathematics.py       # SymPy, mpmath, exact Fraction, DP & MC suite
│   ├── audit_all_numerical_claims.py   # Global numerical inequality certification
│   └── generate_figures.py             # Vector PDF + 300-DPI PNG figure generator
├── tests/
│   └── test_property_based.py          # 8 automated Hypothesis & regression tests
├── results/
│   ├── theorem_status_table.json       # 4-dimension machine-readable theorem status
│   ├── theorem_status_table.csv
│   ├── lean_verification_matrix.json   # 14-column semantic verification coverage matrix
│   ├── numerical_claims_audit.csv      # Global numerical inequality audit
│   └── phase5_verification_results.json
├── figures/                            # Publication-quality vector PDFs & PNGs (fig1–fig4)
├── literature/
│   ├── verified_bibliography.bib       # Verified BibTeX bibliography (OpenAlex DOIs)
│   └── literature_comparison_matrix.md
├── documentation/
│   ├── mathematical_errata_v4.md       # V4 errata & certified Weighted AM–GM replacement
│   ├── issue_resolution_register.md    # Permanent issue-resolution register
│   ├── adversarial_referee_report.md   # Independent multi-pass referee reports
│   ├── novelty_and_originality_audit.md
│   ├── numerical_error_analysis.md
│   ├── before_and_after_comparison.md
│   ├── unresolved_problem_register.md
│   ├── executive_summary_1page.md
│   └── plain_language_explanation.md
├── presentation/
│   ├── presentation_10min.md
│   └── presentation_20min_technical.md
├── research_logs/
│   └── exploratory_derivation_log.md   # Archived unsuccessful/exploratory attempts
├── execution_logs/                     # Saved execution & pytest logs
├── requirements.txt
└── reproduce_all.sh                    # One-command full reproduction script
```

---

## Reproduction Instructions

### Prerequisites
- **Lean 4 & Lake:** `leanprover/lean4:v4.34.0-rc1` (via `elan`)
- **Python 3.11+ & `uv`:** `numpy`, `sympy`, `mpmath`, `matplotlib`, `pytest`, `hypothesis`
- **LaTeX:** `tectonic` (or `pdflatex` + `bibtex`)

### Run Complete Pipeline
```bash
chmod +x reproduce_all.sh
./reproduce_all.sh
```

This single command:
1. Builds all 8 Lean 4 + Mathlib modules (`lake build Research`) and audits `#print axioms` on all 25 headline theorems.
2. Runs the symbolic, exact-rational, 50-digit `mpmath`, and binary-tree DP verification suite (`scripts/verify_all_mathematics.py`) plus the global numerical inequality audit (`scripts/audit_all_numerical_claims.py`).
3. Executes all 8 automated `pytest`/`hypothesis` regression tests (`tests/test_property_based.py`).
4. Regenerates all 4 publication-quality vector figures (`figures/fig1–fig4.{pdf,png}`) and compiles `manuscript/manuscript.pdf`.

---

## License & Citation

All code, formal proofs, and documentation in this repository are provided for open academic inspection and independent peer review. If citing this work, please reference the manuscript in `manuscript/manuscript.pdf` and the verified Lean 4 formalization in `formal_verification/`.
