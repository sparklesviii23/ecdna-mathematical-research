# Archived Exploratory Derivation Notes & Unsuccessful Attempts

This log preserves exploratory calculations and unsuccessful proof attempts removed from the formal proof documents (resolving ISSUE 010).

1. **Serial Splitting Attempt for Theorem P0.1 Upper Bound (Unsuccessful — Factor-of-2 Loss):**
   Growing the tree for $r$ generations to obtain $M_r \ge 2^r k_0 / K$ carriers and then running single lineages of length $m$ balances $r \ln 2 = \frac{2K}{v m}$, giving $\min(r + m) = 2\sqrt{2K / (v \ln 2)}$ (exact factor of 2 loss from discarding branching during the $m$ fluctuation steps). Replaced by coarse-grained supercritical Galton–Watson (macro-depth $h$).
2. **Single-Lineage Warmup Attempt for Joint Limit $K_m v_m \to \infty$ (Partial — $K_m v_m^3 \to \infty$):**
   Using Paley–Zygmund on a single lineage to reach $A_0 = C_h / v$ required $v m_{\mathrm{warm}} \asymp C_h / v \implies m_{\mathrm{warm}} \asymp C_h / v^2$, which is $o(n_*)$ only when $K_m v_m^3 \to \infty$. Replaced by $m_0 = \lceil \log_2 A_0(v) \rceil$ doubling with $p_0(v) \ge (v/2)^{2^{m_0}-1}$, sharpening the proved joint upper-bound domain to $K_m v_m / (\ln(2/v_m))^2 \to \infty$ (still leaving $1 \ll K_m v_m \lesssim (\ln(2/v_m))^2$ open; ISSUE 001).
3. **Fixed-$K$ Crossover Counterexample (Invalid Scope — ISSUE 002):**
   An earlier draft contrasted $K_m \equiv 2$ against $K_m = m^2$ at $K_m v_m = 1/m$, violating the joint-limit domain $K_m \to \infty$. Replaced by $K_m = \lfloor \ln m \rfloor \to \infty$ ($S = O((\ln m)^{3/2})$) vs. $K_m = m^2 \to \infty$ ($S = \Omega(m)$) at identical $K_m v_m = 1/m \to 0$.
4. **Greedy-Path Comparison for Asymptotic Non-Identifiability in P3 (Insufficient):**
   Comparing the greedy maximum path of $D_1(\rho)$ ($\frac{1}{\rho\ln 2}$) against $D_3(\rho)$ ($\frac{1}{\ln(1+\sqrt{\rho})}$) failed because $\rho\ln 2 < \ln(1+\sqrt{\rho})$ on $(0, 1)$. Replaced by an additive BRW coupling (Biggins 1979) on the full binary tree of $D_1(0.04)$, yielding $\limsup T_K / \ln K \le 3.71 < 5.48 \le \liminf T_K(D_3(0.04)) / \ln K$ (ISSUE 007).
