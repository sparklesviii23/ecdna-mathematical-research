# P3: Generalized Dependent Inheritance — Non-Identifiability and Universal $\Theta(\ln K)$ Phase Transition

**Mathematical Status:** Theorems P3.1, P3.2, and P3.3 `PROVEN` (V4 certified replacement for Theorem P3.3; see `documentation/mathematical_errata_v4.md`).  
**Formal Status:** Theorem P3.1 `FULLY FORMALLY VERIFIED` at $k = 2, \rho = 1/3$ (`ce7_dep_non_identifiability`); Theorems P3.2–P3.3 `PARTIALLY FORMALLY VERIFIED` (`copyTree_maxLeaf_le_two_pow`, `greedy_daughter_monotone`, `copyTree_bounded_ratio_maxLeaf`, `p33_amgm_rational_cert`, `p33_weighted_amgm_global_bound`).  
**Numerical Status:** `CERTIFIED COMPUTATIONALLY` (50-digit `mpmath` + exact rational + Lean 4 Weighted AM–GM).  
**Novelty Status:** `POTENTIALLY ORIGINAL`.

---

## 1. Independent Resolution of Identifiability Questions A–E

Consider kernels $Q \in \mathcal{M}_{\mathrm{sc}}$ satisfying $\mathbb{E}[Z_{u0} \mid Z_u = k] = k$ and $\mathrm{Var}(Z_{u0} \mid Z_u = k) = \frac{k}{2}(1 + (2k - 1)\rho)$ for a fixed $\rho \in (0, 1)$.

- **Question A (Finite-Dimensional Law):** **NOT determined** (Theorem P3.1, `CE7-DEP`).
- **Question B (Asymptotic Order of $T_K^{\mathrm{tree}}$):** **DETERMINED** — universal $\Theta(\ln K)$ scaling (Theorem P3.2).
- **Question C (Unique Asymptotic Coefficient $\lim T_K^{\mathrm{tree}} / \ln K$):** **NOT determined** (Theorem P3.3 — certified separation $5.000 < 5.4848$ between $D_1(0.04)$ and $D_3(0.04)$).
- **Questions D & E (Limiting Distribution & Second-Order Correction):** **NOT determined** (corollaries of Theorem P3.3).

---

## 2. Theorem P3.1 (Finite-Dimensional Non-Identifiability — `PROVEN` / `FULLY FORMALLY VERIFIED` at $k=2,\rho=1/3$)

For every $k \ge 2$ and $\rho \in (0, 1)$, $D_1(\rho) := (1 - \rho)\mathrm{Bin}(2k, 1/2) + \rho\,\mathrm{Unif}\{0, 2k\}$ and $\mathrm{BetaBin}(2k, \alpha, \alpha)$ ($\alpha = \frac{1-\rho}{2\rho}$) both belong to $\mathcal{M}_{\mathrm{sc}}$ with identical mean $k$, identical variance $\frac{k}{2}(1 + (2k-1)\rho)$, and identical pairwise copy correlation $\rho$, yet distinct distributions. At $k = 2, \rho = 1/3$ ($\alpha = 1$), $\mathbb{P}_{D_1}(Z_1 = 4) = 5/24 \neq 1/5 = \mathbb{P}_{\mathrm{BetaBin}(4,1,1)}(Z_1 = 4)$ (`ce7_dep_non_identifiability`). $\square$

---

## 3. Theorem P3.2 (Universal $\Theta(\ln K)$ Collapse Under Quadratic Variance — `PROVEN`)

Let $Q \in \mathcal{M}_{\mathrm{sc}}$ satisfy $\mathrm{Var}(Z_{u0} \mid Z_u = k) \ge c_0 k^2$ for all $k \ge k_*$ ($c_0 \in (0, 1]$, $k_* \in \mathbb{N}_+$) with non-absorbing $\{1, \dots, k_* - 1\}$. Then for every $k_0 \in \mathbb{N}_+$ and $C(c_0) := \frac{4}{c_0 \ln(1 + \sqrt{c_0/2})}$:
1. $T_K^{\mathrm{tree}}(Q) \ge \lceil \log_2(K / k_0) \rceil$ deterministically for all $K > k_0$ (`copyTree_maxLeaf_le_two_pow`).
2. $\limsup_{K \to \infty} T_K^{\mathrm{tree}}(Q) / \ln K \le C(c_0)$ almost surely, in probability, and in expectation.

**Proof.** Along the adapted greedy maximum daughter path $M_{n+1} := \max(Z_{u_n 0}, Z_{u_n 1}) = M_n + |Z_{u_n 0} - M_n| \ge M_n$ (`greedy_daughter_monotone`), reverse Markov for $M_n = k \ge k_*$ gives $\mathbb{P}(M_{n+1} \ge (1 + \sqrt{c_0/2})M_n \mid \mathcal{F}_n) \ge c_0 / 2$. Reaching $k_*$ takes $\sigma$ steps with exponential tail $\mathbb{P}(\sigma > t) \le e^{-c' t}$. Thereafter, stochastic domination by i.i.d. $\mathrm{Bernoulli}(c_0/2)$ increments and Hoeffding's inequality give $\mathbb{P}_{k_0}(T_K^{\mathrm{tree}} > n) \le \mathbb{P}(\sigma > \varepsilon n / 2) + \exp(-\frac{c_0^2}{16} n)$ for all $n \ge \max((1+\varepsilon)C(c_0)\ln K, \frac{32}{c_0^2}\ln K)$, which is summable in both $n$ and $K$. $\square$

---

## 4. Theorem P3.3 (Certified Asymptotic Leading-Constant Non-Identifiability — V4 Corrected & Certified — `PROVEN`)

*There exist two kernels $D_1(0.04), D_3(0.04) \in \mathcal{M}_{\mathrm{sc}}$ having **identical** conditional mean $k$ and **identical** conditional variance $\sigma^2(k) := \frac{k}{2}(1 + (2k-1)(0.04))$ for every $k \ge 4$, yet **strictly separated** asymptotic leading constants:*
$$\limsup_{K \to \infty} \frac{T_K^{\mathrm{tree}}(D_1(0.04))}{\ln K} \le 5.000 \;<\; 5.4848 < \frac{1}{\ln(1.2)} \le \liminf_{K \to \infty} \frac{T_K^{\mathrm{tree}}(D_3(0.04))}{\ln K} \qquad \text{almost surely.}$$

**Complete Proof (Zero Numerical Optimization, Zero Below-$A_0$ Barrier Gap):**
1. **Kernel $D_3(0.04) \in \mathcal{M}_{\mathrm{sc}}$ & Deterministic Lower Bound:** For $k \ge 4$, set $d_k := \lceil \sqrt{\sigma^2(k)} \rceil \le k$ and $p_k := \frac{\sigma^2(k)}{2 d_k^2} \in (0, 1/2]$, placing mass $(p_k, 1 - 2 p_k, p_k)$ on $\{k - d_k, k, k + d_k\}$ (matching $D_1(0.04)$ on $\{1,2,3\}$). Since $\sqrt{\sigma^2(k)}/k \to 0.2$, for any $\eta > 0$ we have $Z_{u0} \le (1.2 + \eta) Z_u$ for all $Z_u \ge k_\eta$. By `copyTree_bounded_ratio_maxLeaf`, $\max_{u \in \mathcal{T}_n} Z_u \le C_\eta (1.2 + \eta)^n$, giving $\liminf_{K \to \infty} T_K^{\mathrm{tree}}(D_3(0.04))/\ln K \ge \frac{1}{\ln(1.2)} = 5.4848149\ldots > 5.4848$.
2. **Certified Global Weighted AM–GM Lower Bound on the Coupled BRW Speed:** Fix $\varepsilon := 0.001$ and choose $A_0 \in \mathbb{N}_+$ so that for all $k \ge A_0$, $\mathbb{P}(\min(J, 2k - J) \ge e^{-\varepsilon} k \mid J \sim \mathrm{Bin}(2k, 1/2)) \ge 0.99$. Consider the auxiliary additive BRW with i.i.d. reproduction law across distinct parents: $1$ child at $+\ln 2$ w.p. $0.04$; $2$ children at $-\varepsilon$ w.p. $0.96 \times 0.99 = 0.9504$; and $0$ children w.p. $0.0096$. Its Laplace transform is $m(\theta) = 0.04 \cdot 2^\theta + 1.9008\, e^{-0.001 \theta}$. By Weighted AM–GM with $(p, q) = (3/10, 7/10)$ (`p33_amgm_rational_cert` and `p33_weighted_amgm_global_bound` in Lean 4 + Mathlib), for **every** $\theta > 0$:
   $$m(\theta) \ge \exp\!\big((0.3\ln 2 - 0.0007)\theta\big) \implies \gamma^*(\varepsilon) := \inf_{\theta > 0} \frac{\ln m(\theta)}{\theta} \ge 0.3\ln 2 - 0.0007 = 0.207244\ldots > 0.200.$$
3. **Finite-Depth Macro-Block Above $A_1 := \lceil A_0 e^{h_0 \varepsilon} \rceil$ (Preserving $Z_w \ge A_0$ Deterministically):** Because $\gamma := 0.200 < \gamma^*(\varepsilon)$, by Cramér's theorem applied to the many-to-one tilted walk of the auxiliary BRW, there exists a fixed integer $h_0 \in \mathbb{N}_+$ such that $\mathbb{E}[\sum_{|w|=h_0} \mathbf{1}\{S_w \ge 0.200 h_0\}] \ge 3$. Set $A_1 := \lceil A_0 e^{h_0 \varepsilon} \rceil$. For **any** cell $u$ with $Z_u \ge A_1$, every surviving particle in the coupled $h_0$-step BRW decreases $\ln Z$ by at most $h_0 \varepsilon$, so $Z_w \ge A_0$ holds **deterministically** at every intermediate step $0 \le t \le h_0$, validating the $\ge 0.99$ Binomial concentration coupling throughout the entire block. Moreover, every descendant with $S_w \ge 0.200 h_0$ satisfies $Z_w \ge e^{0.200 h_0} Z_u \ge A_1$. Applying `taylor_pgf_contraction_real` (Lemma 2.4) and copy-conservation boosting identically to Theorem P0.1 yields
   $$\limsup_{K \to \infty} \frac{T_K^{\mathrm{tree}}(D_1(0.04))}{\ln K} \le \frac{1}{0.200} = 5.000 < 5.4848 \qquad \text{almost surely.} \qquad \square$$
