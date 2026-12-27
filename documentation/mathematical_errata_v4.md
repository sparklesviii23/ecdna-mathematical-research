# Mathematical Errata Document — Version 4 (Theorem P3.3 Defect & Certified Replacement)

## 1. Exact Defect Identified (V3 Theorem P3.3, Step 3)
- **Location:** `backups/2026-12-27_v4_pre_p33_fix/ecdna-mathematical-research/proofs/dependent_inheritance_analysis.md`, line 46 (and propagated to `manuscript/manuscript.tex` lines 45, 126).
- **False Inequality:** Version 3 asserted
  $$\gamma^*(0.001) := \inf_{\theta > 0} \frac{\ln(0.04 \cdot 2^\theta + 1.9008\, e^{-0.001 \theta})}{\theta} > 0.270,$$
  and inferred $\limsup T_K^{\mathrm{tree}}(D_1(0.04)) / \ln K \le 1/0.270 \approx 3.704$.
- **Independent Numerical Contradiction (50-digit `mpmath`, `scripts/audit_all_numerical_claims.py`):**
  - $\theta = 3 \implies g(3) = 0.265100107789 < 0.270$
  - $\theta = 4 \implies g(4) = 0.232372014318 < 0.270$
  - $\theta = 5 \implies g(5) = 0.230829563371 < 0.270$
  - $\theta = 6 \implies g(6) = 0.248795975186 < 0.270$
  - $\theta = 7 \implies g(7) = 0.278140976442$
- **Root Cause:** Version 3 evaluated $g(\theta)$ only at $\theta = 7$ without certifying convexity or locating the global minimizer near $\theta \approx 4.65$ (where $g \approx 0.228$).
- **Secondary Logical Defect Identified During Re-Audit (Section 3 Item 11):** Coupling $(\ln Z_w)$ to an unconstrained additive BRW requires $Z_w \ge A_0$ at every step; particles taking consecutive $-\varepsilon$ steps could drop below $A_0$ unless restricted to a finite-depth macro-block starting above $A_1 := \lceil A_0 e^{h_0 \varepsilon} \rceil$.

## 2. Certified Analytical Replacement (V4 Theorem P3.3)
1. **Global Analytical Weighted AM–GM Certificate (Zero Numerical Optimizer):** With weights $p = 3/10$, $q = 7/10$, exact rational arithmetic certifies
   $$\left(\frac{0.04}{0.3}\right)^3 \left(\frac{1.9008}{0.7}\right)^7 = \frac{8}{3375}\left(\frac{2376}{875}\right)^7 \approx 2.580387 > 1.$$
   By Weighted AM–GM, for **every** $\theta \in \mathbb{R}$,
   $$0.04 \cdot 2^\theta + 1.9008\, e^{-0.001 \theta} \ge \exp\!\big((0.3 \ln 2 - 0.0007)\theta\big),$$
   formally verified in Lean 4 + Mathlib (`Research/NumericalCertificates.lean`: `p33_amgm_rational_cert` and `p33_weighted_amgm_global_bound`). Hence for **every** $\theta > 0$,
   $$g(\theta) \ge 0.3\ln 2 - 0.0007 = 0.2072441542\ldots > 0.200 > 0.1823215568\ldots = \ln(1.2).$$
2. **State-Assumption Repair (Macro-Block Starting at $A_1 := \lceil A_0 e^{h_0 \varepsilon} \rceil$):** Choosing a fixed macro-block depth $h_0$ (via Cramér's theorem at $\gamma = 0.200 < 0.207244 \le \gamma^*(0.001)$) so the expected number of descendants with displacement $\ge 0.200 h_0$ is $\ge 3$, and starting at $A_1 := \lceil A_0 e^{h_0 \varepsilon} \rceil$, guarantees that **every** surviving particle in the $h_0$-step block stays deterministically $\ge A_0$, closing the barrier gap completely and yielding
   $$\limsup_{K \to \infty} \frac{T_K^{\mathrm{tree}}(D_1(0.04))}{\ln K} \le \frac{1}{0.200} = 5.000 \;<\; 5.4848 \approx \frac{1}{\ln(1.2)} \le \liminf_{K \to \infty} \frac{T_K^{\mathrm{tree}}(D_3(0.04))}{\ln K} \qquad \text{a.s.}$$

## 3. Downstream Audit
Only Theorem P3.3 and its citations in `manuscript.tex`, `proofs/dependent_inheritance_analysis.md`, `documentation/issue_resolution_register.md`, and `results/theorem_status_table.json` depended on the false `0.270` bound. All have been updated to the certified `0.200` / `5.000 < 5.4848` bound, and a permanent regression test (`test_v4_erratum_p33_false_0270_and_certified_amgm`) has been added to `tests/test_property_based.py`.
