# P2: Joint-Parameter Limiting Behavior and Disproof of 1-Parameter Universal Crossover

**Mathematical Status:** Theorem P2.1 `PROVEN` (explicit split domains); Theorem P2.2 `DISPROVEN` (non-existence of any 1-parameter universal crossover function $F(Kv)$ on the strict joint domain $K_m \to \infty, v_m \downarrow 0$); intermediate band $1 \ll K_m v_m \lesssim (\ln(2/v_m))^2$ and critical window $K_m v_m \to c \in (0, \infty)$ `STILL OPEN`.  
**Formal Status:** `PARTIALLY FORMALLY VERIFIED` (`pgf_iter_upper_bound_real` and `pgf_iter_u0_one_bound` verified over $\mathbb{R}$ in Lean 4 + Mathlib).  
**Numerical Status:** `EXACTLY CHECKED` (non-universality) / `NUMERICALLY SUPPORTED` (joint scaling).  
**Novelty Status:** `POTENTIALLY ORIGINAL`.

---

## 1. Theorem P2.1 (Explicit Joint-Limit Domains — Resolving ISSUE 001)

Let $(K_m, v_m)_{m \ge 1}$ be any sequence with $K_m \in \mathbb{N}_+$, $K_m \to \infty$, $v_m \in (0, 1/2]$, and fixed $k_0 \in \mathbb{N}_+$. Write $n_*(K_m, v_m) := \sqrt{\frac{2 K_m}{v_m \ln 2}}$.

1. **Joint Diffusive Lower Bound (Domain: $K_m v_m \to \infty$):** If $K_m v_m \to \infty$, then for every $\varepsilon \in (0, 1/2)$,
   $$\lim_{m \to \infty} \mathbb{P}_{k_0}\!\left(\frac{T_{K_m}^{\mathrm{tree}}(C_1(v_m))}{n_*(K_m, v_m)} \ge 1 - \varepsilon\right) = 1.$$
2. **Matching Joint Convergence (Domain: $K_m v_m / (\ln(2/v_m))^2 \to \infty$):** If $K_m v_m / (\ln(2/v_m))^2 \to \infty$, then for every $p \ge 1$,
   $$\frac{T_{K_m}^{\mathrm{tree}}(C_1(v_m))}{n_*(K_m, v_m)} \xrightarrow[m \to \infty]{\mathbb{P}, \, L^p} 1, \qquad \lim_{m \to \infty} \sqrt{2 v_m}\, \frac{\mathbb{E}_{k_0}[T_{K_m}^{\mathrm{tree}}(C_1(v_m))]}{\mathbb{E}_{k_0}[T_{K_m}^{\mathrm{tree}}(E)]} = 1.$$
3. **Unresolved Intermediate Domain (`STILL OPEN`):** Whether matching upper-bound convergence extends to the narrow logarithmic band $1 \ll K_m v_m \lesssim (\ln(2/v_m))^2$ or admits an explicit limit in the critical window $K_m v_m \to c \in (0, \infty)$ remains open.

### Proof of Theorem P2.1
**Part (1):** Write $\alpha_m := K_m v_m \to \infty$, $\eta_m := \alpha_m^{-1/4} \to 0$, and $N_- := \lfloor (1 - \varepsilon) n_*(K_m, v_m) \rfloor$. Splitting $1 \le m \le N_-$ at $\lfloor \alpha_m^{1/4} / v_m \rfloor$ and applying Lemma P0.3 identically to Theorem P0.1 yields
$$\mathbb{P}_{k_0}(T_{K_m}^{\mathrm{tree}} \le N_-) \le 3^{k_0} n_*(K_m, v_m) \exp\!\left(-\frac{\varepsilon}{2} \sqrt{\frac{2 \ln 2\, \alpha_m}{v_m^2}}\right) \to 0,$$
since $\sqrt{\alpha_m}/v_m \to \infty$ dominates $\ln(\sqrt{\alpha_m}/v_m)$ uniformly for $v_m \in (0, 1/2]$.

**Part (2):** Fix $\delta := \varepsilon / 4$ and $h = h(\delta) \in \mathbb{N}_+$ (independent of $K_m, v_m$) with $2^h \mathbb{P}(\mathcal{N}(0,1) \ge (1-\delta/2)\sqrt{2h\ln 2}) \ge 4$. Along a single lineage at depth $h$, $\mathbb{P}_1(Y_{h,1} \neq 1) \le 2^h v_m$, so $\rho_{v_m, h} = \mathbb{E}[|Y_{h,1} - 1|^3] \le 2^{4h} v_m$, and Berry–Esseen gives error $\le C_h / \sqrt{a v_m}$. Hence BOTH Berry–Esseen conditions hold uniformly for all $a \ge A_0(v_m) := \lceil C'_h / v_m \rceil$. Setting $m_0 := \lceil \log_2 A_0(v_m) \rceil$ gives $2^{m_0} \le 2 A_0(v_m) = O_h(1/v_m)$ and $p_0(v_m) := \mathbb{P}_1(Z_{m_0} \ge A_0(v_m)) \ge (v_m/2)^{2^{m_0}-1} \ge \exp(-\frac{C''_h}{v_m}\ln(2/v_m))$. For $n \ge N_+ - 1 := \lceil(1+\varepsilon)n_*(K_m, v_m)\rceil - 1$, $r_1(n) = n - m_0 - G h \ge \frac{\varepsilon}{4} n_*(K_m, v_m) + (n - N_+ + 1)$, so by the tower-property bound of Theorem P0.1,
$$\mathbb{P}_{k_0}(T_{K_m}^{\mathrm{tree}} > n) \le \exp\!\left(-p_h k_0 \exp\!\left(\frac{\varepsilon\ln 2}{4}\sqrt{\frac{2 K_m}{v_m \ln 2}} - \frac{C''_h}{v_m}\ln(2/v_m) - \ln K_m + (n - N_+ + 1)\ln 2\right)\right).$$
Because $\frac{\sqrt{K_m / v_m}}{(1/v_m)\ln(2/v_m)} = \frac{\sqrt{K_m v_m}}{\ln(2/v_m)} \to \infty$ by hypothesis, the inner exponent diverges to $+\infty$, yielding convergence in probability and uniform integrability in $L^p$ for all $p \ge 1$. $\square$

---

## 2. Formal Definition of a 1-Parameter Universal Crossover Function & Disproof (Resolving ISSUE 002)

**Definition 2.1.** Let $\mathcal{D}_0 := \{(K_m, v_m)_{m \ge 1} : K_m \in \mathbb{N}_+, K_m \to \infty, v_m \in (0, 1/2], v_m \downarrow 0, K_m v_m \to 0\}$ be the strict joint sub-diffusive domain. A function $F : (0, \infty) \to (0, \infty)$ is called a **1-parameter universal crossover function** for the speedup ratio $S(K, v) := \mathbb{E}_1[T_K^{\mathrm{tree}}(C_1(v))] / \mathbb{E}_1[T_K^{\mathrm{tree}}(E)]$ on $\mathcal{D}_0$ if $\lim_{m \to \infty} S(K_m, v_m) / F(K_m v_m) = 1$ for every sequence $(K_m, v_m) \in \mathcal{D}_0$.

### Theorem P2.2 (Non-Existence of Any 1-Parameter Universal Crossover Function on $\mathcal{D}_0$ — `DISPROVEN`)
*No 1-parameter universal crossover function $F : (0, \infty) \to (0, \infty)$ exists on $\mathcal{D}_0$. Moreover, for every $(K, v)$ with $K \ge 2$ and $K v \le 1$, $\mathbb{E}_1[T_K^{\mathrm{tree}}(C_1(v))] \ge K - 2\log_2 K - 4$.*

**Proof.**
1. **Deterministic-Rate Lower Bound for $K v \le 1$:** For any integer $m \le K$, we have $v m \le K v \le 1$, so setting $u_0 = 1$ in Lemma P0.3 gives $u_m < \frac{1}{1 - v m / 2} \le 2$ (Lean-verified over $\mathbb{R}$: `pgf_iter_u0_one_bound`). By Markov's inequality on $2^{Z_m}$, $\mathbb{P}_1(Z_m \ge K) \le (1 + u_m) 2^{-K} < 3 \cdot 2^{-K}$. Summing over $m = 1, \dots, N_0 := \lfloor K - 2\log_2 K \rfloor$ yields $\mathbb{P}_1(T_K^{\mathrm{tree}} \le N_0) \le \sum_{m=1}^{N_0} 2^m \cdot 3 \cdot 2^{-K} < 6 \cdot 2^{N_0 - K} \le \frac{6}{K^2}$, whence $\mathbb{E}_1[T_K^{\mathrm{tree}}(C_1(v))] \ge N_0 (1 - 6/K^2) \ge K - 2\log_2 K - 4$ for all $K \ge 4$.
2. **Two Admissible Sequences in $\mathcal{D}_0$ with Identical $K_m v_m = 1/m$:**
   - **Sequence 1:** $K_m^{(1)} := \lfloor \ln m \rfloor \to \infty$ and $v_m^{(1)} := \frac{1}{m K_m^{(1)}} \downarrow 0$ ($m \ge 10$), so $K_m^{(1)} v_m^{(1)} = \frac{1}{m} \to 0$. By the strong Markov bound across $K_m^{(1)} - 1$ unit increments (Theorem 2.2(2)), $\mathbb{E}_1[T_{K_m^{(1)}}^{\mathrm{tree}}(C_1(v_m^{(1)}))] \le K_m^{(1)} (\frac{\ln(m K_m^{(1)})}{\ln 2} + C) = O((\ln m)^2)$, while $\mathbb{E}_1[T_{K_m^{(1)}}^{\mathrm{tree}}(E)] = \Theta(\sqrt{\ln m})$. Hence $S(K_m^{(1)}, v_m^{(1)}) = O((\ln m)^{3/2})$.
   - **Sequence 2:** $K_m^{(2)} := m^2 \to \infty$ and $v_m^{(2)} := m^{-3} \downarrow 0$, so $K_m^{(2)} v_m^{(2)} = \frac{1}{m} \to 0$ (**identical** product). By Step 1, $\mathbb{E}_1[T_{m^2}^{\mathrm{tree}}(C_1(m^{-3}))] \ge m^2 - 4\log_2 m - 4 = \Omega(m^2)$, while $\mathbb{E}_1[T_{m^2}^{\mathrm{tree}}(E)] = \Theta(m)$. Hence $S(K_m^{(2)}, v_m^{(2)}) = \Omega(m)$.
3. **Contradiction:** If a universal $F$ existed on $\mathcal{D}_0$, then $S(K_m^{(2)}, v_m^{(2)}) / S(K_m^{(1)}, v_m^{(1)}) \to 1$, contradicting $\Omega(m / (\ln m)^{3/2}) \to +\infty$. Thus at least two scaling variables are mathematically necessary on $\mathcal{D}_0$. $\square$
