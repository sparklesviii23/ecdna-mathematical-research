# P0: Repaired Leading-Order First-Passage Theorem and Complete Discrete Proof

**Proof Status:** `PROVEN`  
**Formal Verification Status:** `PARTIALLY FORMALLY VERIFIED` (discrete tree conservation, carrier lower bound, kernel normalization/moments, convex order, and PGF Riccati algebraic identity verified in Lean 4 + Mathlib; analytic Berry–Esseen/Borel–Cantelli steps proved on paper)  
**Numerical Status:** `NUMERICALLY SUPPORTED` (exact DP + closed-form checks in `results/phase5_verification_results.json`)  
**Novelty Status:** `G. Potentially original theorem` (state-dependent variance + exact negative sister correlation in discrete time without diffusion approximation)

---

## 1. Explicit Parameter Domains, Boundary Cases, and Dependency Ordering

- **Integer Domains:** $\mathbb{N}_0 := \{0, 1, 2, \dots\}$ and $\mathbb{N}_+ := \{1, 2, \dots\}$.
- **Admissible Parameters:** $k_0 \in \mathbb{N}_+$, $K \in \mathbb{N}_+$ with $K > k_0$, and $v \in (0, 1/2]$.
- **Degenerate Boundary Cases (Explicitly Excluded from Asymptotic Ratios):**
  - If $k_0 = 0$, absorption at $0$ gives $Z_u = 0$ a.s. for all $u \in \mathcal{T}$, hence $T_K^{\mathrm{tree}} = \infty$ a.s. for all $K \ge 1$.
  - If $K \le k_0$, then $T_K^{\mathrm{tree}} = 0$ deterministically.
  - If $v = 0$, $C_1(0) = C_0$ is deterministic, so $T_K^{\mathrm{tree}}(C_0) = \infty$ deterministically for all $K > k_0$.
- **Acyclic Constant Selection Order:** Given fixed $(v, k_0, \varepsilon)$ with $\varepsilon \in (0, 1/2)$, constants are chosen in strict non-circular order:
  $$\delta := \frac{\varepsilon}{4} \;\longrightarrow\; h = h(\delta) \;\longrightarrow\; \Delta = \Delta(v, \delta, h) \;\longrightarrow\; A_0 = A_0(v, \delta, h) \;\longrightarrow\; (m_0, p_0, p_h) \;\longrightarrow\; K_0 = \max(K_1, K_2).$$

---

## 2. Main Theorem (P0 — Complete Modes of Convergence)

Write $n_*(K, v) := \sqrt{\frac{2 K}{v \ln 2}}$.

### Theorem P0.1 (`PROVEN`)
For every fixed $v \in (0, 1/2]$ and every fixed $k_0 \in \mathbb{N}_+$:
1. **Almost-Sure and In-Probability Convergence:** On the probability space carrying the infinite binary tree $\mathcal{T}$ (so $T_K^{\mathrm{tree}}(C_1(v))$ is defined simultaneously for all $K \in \mathbb{N}_+$),
   $$\frac{T_K^{\mathrm{tree}}(C_1(v))}{n_*(K, v)} \xrightarrow[K \to \infty]{\text{a.s.}} 1, \qquad \frac{T_K^{\mathrm{tree}}(C_1(v))}{n_*(K, v)} \xrightarrow[K \to \infty]{\mathbb{P}} 1.$$
2. **Convergence in $L^p$ and of Expectations ($p \ge 1$):**
   $$\lim_{K \to \infty} \mathbb{E}_{k_0}\!\left[\left|\frac{T_K^{\mathrm{tree}}(C_1(v))}{n_*(K, v)} - 1\right|^p\right] = 0, \qquad \lim_{K \to \infty} \frac{\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(C_1(v))]}{n_*(K, v)} = 1.$$
3. **Speedup Ratios (Separating Ratio of Expectations from Expectation of Ratio):** Since $E \equiv C_1(1/2)$, on any joint probability space carrying both trees:
   $$\frac{T_K^{\mathrm{tree}}(C_1(v))}{T_K^{\mathrm{tree}}(E)} \xrightarrow[K \to \infty]{\text{a.s., } \mathbb{P}} \frac{1}{\sqrt{2 v}}, \qquad \lim_{K \to \infty} \frac{\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(C_1(v))]}{\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(E)]} = \frac{1}{\sqrt{2 v}}, \qquad \lim_{K \to \infty} \mathbb{E}_{k_0}\!\left[\frac{T_K^{\mathrm{tree}}(C_1(v))}{T_K^{\mathrm{tree}}(E)}\right] = \frac{1}{\sqrt{2 v}}.$$

---

## 3. Complete Repaired Proof (All P0 Defects 3.1–3.6 Resolved)

Fix $v \in (0, 1/2]$, $k_0 \in \mathbb{N}_+$, and $\varepsilon \in (0, 1/2)$.

### Part I: Discrete Lower Bound (Exact Integer Rounding & Identical Marginals)

**Lemma P0.2 (Identical Marginal Law Across $\mathcal{T}_m$).** *For every $m \in \mathbb{N}_0$ and every $u \in \mathcal{T}_m$, $Z_u \stackrel{d}{=} Z_m$, where $(Z_m)_{m \ge 0}$ is the critical Galton–Watson process with one-copy PGF $f_v(s) = \frac{v}{2} + (1 - v) s + \frac{v}{2} s^2$.*  
*Proof.* By induction on $m$: at $m = 0$, $Z_\emptyset = k_0 = Z_0$. For any $u \in \mathcal{T}_m$, symmetry $Q(k, j) = Q(k, 2k - j)$ ensures $Z_{u0} \stackrel{d}{=} Z_{u1}$ given $Z_u = k$, with conditional PGF $(f_v(s))^k$. Hence both $Z_{u0}$ and $Z_{u1}$ have the same marginal distribution as $Z_{m+1}$. $\square$

**Lemma P0.3 (Exact Discrete PGF Riccati Bound).** *For $m \in \mathbb{N}_+$ and $u_0 \in (0, \frac{2}{v m})$, let $u_j := f_v^{\circ j}(1 + u_0) - 1$. Then $u_{j+1} = u_j + \frac{v}{2} u_j^2$ for all $j \ge 0$ and $u_m < \frac{u_0}{1 - \frac{v m}{2} u_0}$.*  
*Proof.* Direct expansion gives $f_v(1 + u) = 1 + u + \frac{v}{2} u^2$ (formally verified in Lean 4). Taking reciprocals: $\frac{1}{u_j} - \frac{1}{u_{j+1}} = \frac{v/2}{1 + (v/2)u_j} < \frac{v}{2}$. Summing $j = 0, \dots, m - 1$ gives $\frac{1}{u_0} - \frac{1}{u_m} < \frac{v m}{2}$, and inverting yields $u_m < \frac{u_0}{1 - \frac{v m}{2} u_0}$. $\square$

**Integer Rounding Check (Defect 3.1):** Define the integer threshold $N_- := \lfloor (1 - \varepsilon) n_*(K, v) \rfloor \in \mathbb{N}_0$. Because $T_K^{\mathrm{tree}} \in \mathbb{N}_0 \cup \{\infty\}$, $\{T_K^{\mathrm{tree}} \le (1 - \varepsilon) n_*\} = \{T_K^{\mathrm{tree}} \le N_-\}$. By Boole's union bound over $m \in \{1, \dots, N_-\}$ and $u \in \mathcal{T}_m$ together with Lemma P0.2 (no sister independence used):
$$\mathbb{P}_{k_0}(T_K^{\mathrm{tree}} \le (1 - \varepsilon) n_*) = \mathbb{P}_{k_0}(T_K^{\mathrm{tree}} \le N_-) \le \sum_{m=1}^{N_-} 2^m \, \mathbb{P}_{k_0}(Z_m \ge K).$$
For every $m \in \{1, \dots, N_-\}$ and $u_0 \in (0, \frac{2}{vm})$, Markov's inequality on $(1+u_0)^{Z_m}$ and Lemma P0.3 yield $\mathbb{P}_{k_0}(Z_m \ge K) \le (1 + u_m)^{k_0} (1 + u_0)^{-K}$. With $\eta := K^{-1/4}$ ($K \ge 16 \implies \eta \le 1/2$):
- **Range 1 ($1 \le m \le \lfloor \frac{1}{v} K^{1/4} \rfloor$):** Set $u_0 = K^{-1/4}$. Then $\frac{v m}{2} u_0 \le \frac{1}{2}$, so $u_m < 2 K^{-1/4} \le 1$ and $\ln(1 + u_0) \ge \frac{1}{2} K^{-1/4}$, giving $2^m \mathbb{P}_{k_0}(Z_m \ge K) \le 2^{k_0} \exp(\frac{\ln 2}{v} K^{1/4} - \frac{1}{2} K^{3/4})$.
- **Range 2 ($\lfloor \frac{1}{v} K^{1/4} \rfloor + 1 \le m \le N_-$):** Set $u_0 = \frac{2(1-\eta)}{vm} < 2 K^{-1/4} = 2\eta \le 1$. Then $u_m < \frac{2}{\eta v m} < 2$, so $(1+u_m)^{k_0} < 3^{k_0}$, and $\ln(1+u_0) \ge u_0(1 - u_0/2) \ge u_0(1 - \eta) = \frac{2(1-\eta)^2}{vm}$. Since $g(m) := m \ln 2 - \frac{2K(1-\eta)^2}{vm}$ is strictly increasing in $m > 0$ and $N_- \le (1-\varepsilon)n_*$,
  $$g(m) \le g((1-\varepsilon)n_*) = \left((1-\varepsilon) - \frac{(1-\eta)^2}{1-\varepsilon}\right)\sqrt{\frac{2K\ln 2}{v}}.$$
  Choosing $K_1(v, \varepsilon)$ large enough that $(1-\varepsilon) - \frac{(1-\eta)^2}{1-\varepsilon} \le -\frac{\varepsilon}{2}$ and $\frac{\ln 2}{v} K^{1/4} - \frac{1}{2} K^{3/4} \le -\frac{\varepsilon}{2}\sqrt{\frac{2K\ln 2}{v}}$ for all $K \ge K_1$, summing at most $N_- \le n_*$ terms yields:
  $$\mathbb{P}_{k_0}\big(T_K^{\mathrm{tree}}(C_1(v)) \le (1 - \varepsilon) n_*\big) \le 3^{k_0} n_* \exp\!\left(-\frac{\varepsilon}{2}\sqrt{\frac{2K\ln 2}{v}}\right) \qquad (\forall K \ge K_1). \tag{LB}$$

---

### Part II: Discrete Upper Bound (Explicit Conditioning & Exact Integer Rounding)

1. **Macro-Block Parameters (Non-Circular):** Set $\delta := \varepsilon / 4 \in (0, 1/8)$ and $z_h := (1 - \delta/2)\sqrt{2h\ln 2}$. Fix $h = h(\delta) \in \mathbb{N}_+$ such that $2^h \mathbb{P}(\mathcal{N}(0, 1) \ge z_h) \ge 4$. Set $\Delta := (1 - \delta)\sqrt{\frac{v\ln 2}{2}} \cdot h$.
2. **Berry–Esseen Uniformity Across $a \ge A_0$:** Along a single lineage starting from $a \in \mathbb{N}_+$, $Z_h = \sum_{i=1}^a Y_{h,i}$ where $Y_{h,1}, \dots, Y_{h,a}$ are i.i.d. bounded on $\{0, \dots, 2^h\}$ with $\mathbb{E}[Y_{h,1}] = 1$, $\mathrm{Var}(Y_{h,1}) = v h > 0$, and $\rho_{v,h} = \mathbb{E}[|Y_{h,1} - 1|^3] \le 2^{3h}$. Choose $A_0 = A_0(v, \delta, h) \in \mathbb{N}_+$ so that for all $a \ge A_0$, $\frac{\Delta^2 + 1}{\sqrt{a v h}} \le \frac{\delta}{2}\sqrt{2h\ln 2}$ and $2^h \frac{C_{\mathrm{BE}} \rho_{v,h}}{(vh)^{3/2}\sqrt{a}} \le 1$ ($C_{\mathrm{BE}} = 0.4748$). Then for all $a \ge A_0$, $2^h \mathbb{P}_a(Z_h \ge \lceil(\sqrt{a} + \Delta)^2\rceil) \ge 3$.
3. **Uniform Survival of Coarse-Grained GW:** Set $G := \lceil \sqrt{K} / \Delta \rceil$ and $a_g := \lceil (\sqrt{A_0} + g \Delta)^2 \rceil$ ($g = 0, \dots, G$, so $a_G \ge K$). For any $u \in \mathcal{T}_{gh}$ with $Z_u \ge a_g$, linearity of expectation and coupling monotonicity ($Z_u \ge a_g \implies Z_h^{(Z_u)} \succeq_{\mathrm{st}} Z_h^{(a_g)}$) give $\mathbb{E}[N_u \mid \mathcal{F}_{gh}] \ge 3$ where $N_u = \sum_{w \in \mathcal{T}_h(u)} \mathbf{1}\{Z_w \ge a_{g+1}\} \in \{0, \dots, 2^h\}$. With $s_* := 1 - 2\cdot 4^{-h} \in (0, 1)$, Taylor's inequality $s_*^N \le 1 - N(1-s_*) + \frac{N(N-1)}{2}(1-s_*)^2$ yields $\mathbb{E}[s_*^{N_u} \mid \mathcal{F}_{gh}] \le s_*$ uniformly. By induction over disjoint conditionally independent subtrees, $\mathbb{P}_z(T_K^{\mathrm{tree}} \le G h) \ge p_h := 2\cdot 4^{-h} > 0$ for all $z \ge A_0$.
4. **Integer Rounding & Explicit Tower-Property Conditioning (Defects 3.1 & 3.2):** Set $m_0 := \lceil \log_2 A_0 \rceil$ and $p_0 := \mathbb{P}_1(Z_{m_0} \ge A_0) \ge (v/2)^{2^{m_0}-1} > 0$. Define the integer cutoff $N_+ := \lceil (1 + \varepsilon) n_*(K, v) \rceil \in \mathbb{N}_+$, so $\{T_K^{\mathrm{tree}} > (1+\varepsilon)n_*\} \subseteq \{T_K^{\mathrm{tree}} > N_+ - 1\}$.
   Since $\delta = \varepsilon/4$ and $\varepsilon \in (0, 1/2)$, $1 + \varepsilon - \frac{1}{1-\delta} = \frac{\varepsilon(3-\varepsilon)}{4-\varepsilon} > \frac{\varepsilon}{2}$. Choose $K_2(v, \varepsilon)$ so that $\frac{\varepsilon}{4} n_*(K, v) \ge m_0 + h + 2$ for all $K \ge K_2$. Then for **every integer** $n \ge N_+ - 1$, the integer warmup depth
   $$r_1(n) := n - m_0 - G h \ge \frac{\varepsilon}{4} n_* + (n - N_+ + 1) \ge 1.$$
   Let $E_1 := \{T_K^{\mathrm{tree}} > r_1(n)\} \in \mathcal{F}_{r_1(n)}$ and $M_1(\omega) := |\{u \in \mathcal{T}_{r_1(n)} : Z_u(\omega) \ge 1\}|$ ($\mathcal{F}_{r_1(n)}$-measurable). Define the **deterministic** integer $M_{\min}(n) := \lceil 2^{r_1(n)} k_0 / (K - 1) \rceil$. On $E_1$, every cell in $\mathcal{T}_{r_1(n)}$ has $Z_u \le K - 1$ while $\sum_{u \in \mathcal{T}_{r_1(n)}} Z_u = 2^{r_1(n)} k_0$, so $M_1(\omega) \ge M_{\min}(n)$ deterministically on $E_1$.
   By the tower property and conditional independence of the disjoint subtrees rooted at $\mathcal{T}_{r_1(n)}$ given $\mathcal{F}_{r_1(n)}$:
   $$\begin{aligned}
   \mathbb{P}_{k_0}(T_K^{\mathrm{tree}} > n)
     &= \mathbb{E}_{k_0}\big[\mathbf{1}_{E_1}\, \mathbb{P}_{k_0}(T_K^{\mathrm{tree}} > n \mid \mathcal{F}_{r_1(n)})\big] \\
     &\le \mathbb{E}_{k_0}\big[\mathbf{1}_{E_1}\, (1 - p_0 p_h)^{M_1}\big]
     \le \mathbb{E}_{k_0}\big[\mathbf{1}_{E_1}\, (1 - p_0 p_h)^{M_{\min}(n)}\big] \\
     &\le (1 - p_0 p_h)^{M_{\min}(n)}
     \le \exp\!\left(-p_0 p_h \, \frac{2^{r_1(n)} k_0}{K}\right) \qquad (\forall n \ge N_+ - 1).
   \end{aligned} \tag{UB}$$

---

### Part III: All Modes of Convergence & Expectation of Ratio (Defect 3.5)

1. **a.s. & $\mathbb{P}$ Convergence:** Both (LB) and (UB) at $n = N_+ - 1$ are summable over $K \in \mathbb{N}_+$. Borel–Cantelli over rational $\varepsilon \downarrow 0$ yields $T_K^{\mathrm{tree}}(C_1(v)) / n_* \to 1$ a.s. and in probability.
2. **$L^p$ & Expectations ($p \ge 1$):** From (UB), summing $( (n+1)/n_* )^p \mathbb{P}_{k_0}(T_K^{\mathrm{tree}} > n)$ over $n \ge N_+ - 1$ converges to $0$ as $K \to \infty$, proving uniform integrability of $\{(T_K^{\mathrm{tree}}/n_*)^p\}_{K \ge K_2}$. Combined with convergence in probability to $1$, this yields $L^p$ and expectation convergence.
3. **Ratio of Expectations vs. Expectation of Ratio:** The ratio of expectations converges immediately by Part (2) applied to $C_1(v)$ and $E \equiv C_1(1/2)$. For the **expectation of the ratio** $\mathbb{E}_{k_0}[R_K]$ where $R_K := T_K^{\mathrm{tree}}(C_1(v)) / T_K^{\mathrm{tree}}(E)$: for $K > k_0$, $T_K^{\mathrm{tree}}(E) \ge 1$ deterministically (in fact $\ge \lceil \log_2(K/k_0) \rceil$). Let $B_K := \{T_K^{\mathrm{tree}}(E) \ge \frac{1}{2} n_*(K, 1/2)\}$. By (LB) for $E$, $\mathbb{P}_{k_0}(B_K^c) \le C n_* e^{-c\sqrt{K}}$. On $B_K$, $R_K \le \frac{2}{\sqrt{2v}} \frac{T_K(C_1(v))}{n_*(K,v)}$, which is uniformly integrable by Part (2). On $B_K^c$, since $T_K(E) \ge 1$, Cauchy–Schwarz gives
   $$\mathbb{E}_{k_0}[R_K \mathbf{1}_{B_K^c}] \le \mathbb{E}_{k_0}\big[T_K(C_1(v))^2\big]^{1/2} \mathbb{P}_{k_0}(B_K^c)^{1/2} = O(n_*) \cdot O(n_*^{1/2} e^{-(c/2)\sqrt{K}}) \to 0.$$
   Hence $\{R_K\}_{K > k_0}$ is uniformly integrable, so $R_K \xrightarrow{\mathbb{P}} 1/\sqrt{2v}$ implies $\mathbb{E}_{k_0}[R_K] \to 1/\sqrt{2v}$. $\square$
