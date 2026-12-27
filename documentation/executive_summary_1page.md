# One-Page Executive Summary

**Title:** First-Passage Asymptotics, Variance Impossibility, and Periodic Spectral Dynamics in Discrete Stochastic Inheritance Trees  
**Author:** Pomirleanu Vlad-Andrei  

## Central Resolution
We resolve the exact asymptotic first-passage conjecture on discrete sister-correlated binary inheritance trees ($Z_{u0} + Z_{u1} = 2 Z_u$) and repair ten mathematical, formal-verification, and reproducibility defects from earlier drafts:

1. **Exact Discrete Asymptotic Speedup (`PROVEN` — Theorem 4 / Theorem 2.1):** For every **fixed** $v \in (0, 1/2]$ and $k_0 \in \mathbb{N}$, without any heuristic diffusion approximation,
   $$\frac{T_K^{\mathrm{tree}}(C_1(v))}{\sqrt{2 K / (v \ln 2)}} \xrightarrow[K \to \infty]{\text{a.s., } \mathbb{P}, L^p} 1, \qquad \frac{T_K^{\mathrm{tree}}(C_1(v))}{T_K^{\mathrm{tree}}(E)} \xrightarrow[K \to \infty]{\text{a.s., } \mathbb{P}} \frac{1}{\sqrt{2 v}}, \qquad \lim_{K \to \infty} \frac{\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(C_1(v))]}{\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(E)]} = \frac{1}{\sqrt{2 v}}.$$
   The lower bound uses the exact discrete PGF Riccati recursion $f_v(1+u) = 1 + u + \frac{v}{2} u^2$; the matching upper bound uses a coarse-grained supercritical Galton–Watson process with Berry–Esseen and deterministic copy-conservation boosting.
2. **Non-Uniformity & Non-Commuting Limits (`PROVEN` — Theorem 2.2):** The $1/\sqrt{2v}$ limit is **not uniform** in $v$. At $K = k_0 + 1$, $\mathbb{P}_{k_0}(T_{k_0+1}^{\mathrm{tree}} > n) = q(k_0, v)^{2^n - 1}$ exactly, and for any fixed $K > k_0$, $\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(C_1(v))] = \Theta_K(\ln(1/v))$ as $v \downarrow 0$, so $\lim_{v \downarrow 0}\lim_{K \to \infty} \neq \lim_{K \to \infty}\lim_{v \downarrow 0}$.
3. **Withdrawal of Second-Order $O(\ln K)$ Claims (`WITHDRAWN` / `STILL OPEN`):** Unsupported logarithmic-delay claims from finite-$K$ numerical trends have been removed from all theorem statements and classified as open.
4. **Disproof of Variance Monotonicity & Determinacy Inside Strict $\mathcal{M}_{\mathrm{sc}}$ (`DISPROVEN` / `FORMALLY VERIFIED`):** Repaired counterexamples `CE1-SC` ($\mathrm{Var}=9/2 > 1$, lower crossing $1/4 < 1/2$ and ultimate hitting $1/2 < 3/4$) and `CE2-SC` (identical mean $3$, variance $2$, crossing $1/9 \neq 1/4$) lie strictly inside $\mathcal{M}_{\mathrm{sc}}$.
5. **Repaired Optional Stopping & Periodic Spectral Classification (`PROVEN`):** Restored explicit termination (H1) and uniform-integrability (H2) hypotheses (`CE6-OST`); distinguished irreducibility vs. primitivity, Jordan block rates $O(k^{m_2-1}|\lambda_2/\rho_1|^k)$, and algebraic $\Theta(1/k)$ extinction at $\rho_V = \rho_0$.
6. **Substantive Lean 4 + Mathlib & Independent Numerical Verification:** 25 theorems across 8 Mathlib modules (`v4.34.0-rc1`, 0 `sorry`, 0 warnings, 0 custom axioms), including `p33_amgm_rational_cert` and `p33_weighted_amgm_global_bound` certifying Theorem P3.3 ($5.000 < 5.4848$); 8/8 regression tests and global numerical claims audit pass.
