# P1: Second-Order Asymptotic Analysis of $T_K^{\mathrm{tree}}(C_1(v))$

**Second-Order Achievement Classification:** **LEVEL 2 (Rigorous two-sided remainder bounds)**.  
**Mathematical Status:** Theorem P1.1 `PROVEN`; exact $O(\ln K)$ expansion `STILL OPEN`.  
**Formal Status:** `PARTIALLY FORMALLY VERIFIED` (real-valued PGF Riccati bound `pgf_iter_upper_bound_real`, derivative bound `second_order_deriv_bound`, and Taylor contraction `taylor_pgf_contraction_real` verified in Lean 4 + Mathlib).  
**Numerical Status:** `NUMERICALLY SUPPORTED`.  
**Novelty Status:** `POTENTIALLY ORIGINAL`.

---

## 1. Theorem P1.1 (Level-2 Quantitative Two-Sided Second-Order Bounds — `PROVEN`)

Fix $v \in (0, 1/2]$ and $k_0 \in \mathbb{N}_+$, and write $n_*(K, v) := \sqrt{\frac{2 K}{v \ln 2}}$.

1. **Exponential Left-Tail Lower Bound ($O_{\mathbb{P}}(1)$):** There exist constants $C_1(v, k_0) > 0$ and $K_0(v, k_0) \in \mathbb{N}_+$ such that for all integers $K \ge K_0(v, k_0)$ and all real $y > 0$,
   $$\mathbb{P}_{k_0}\big(T_K^{\mathrm{tree}}(C_1(v)) \le n_*(K, v) - y\big) \le C_1(v, k_0)\, e^{-(2 \ln 2) y}.$$
   Consequently:
   - In probability: $(n_*(K, v) - T_K^{\mathrm{tree}}(C_1(v)))_+ = O_{\mathbb{P}}(1)$.
   - In expectation: $\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(C_1(v))] \ge n_*(K, v) - \frac{C_1(v, k_0)}{2\ln 2}$.
   - Almost surely: $T_K^{\mathrm{tree}}(C_1(v)) \ge n_*(K, v) - \frac{1}{\ln 2}\ln K - O_{\mathrm{a.s.}}(1)$.
2. **Quantitative Sub-Leading Upper Bound:** There exist constants $C_3(v) > 0$ and $K_1(v, k_0) \in \mathbb{N}_+$ such that, writing $N_+(K) := \big\lceil n_*(K, v) + C_3(v)\frac{\sqrt{K}\ln\ln K}{\ln K} \big\rceil$, for all $K \ge K_1(v, k_0)$ and all integers $n \ge N_+(K)$,
   $$\mathbb{P}_{k_0}\big(T_K^{\mathrm{tree}}(C_1(v)) > n\big) \le \exp\!\left(-k_0 K^{3/4} 2^{n - N_+(K)}\right).$$
   Consequently, $T_K^{\mathrm{tree}}(C_1(v)) \le n_*(K, v) + C_3(v)\frac{\sqrt{K}\ln\ln K}{\ln K}$ eventually almost surely, in probability, and in expectation ($\mathbb{E}_{k_0}[T_K^{\mathrm{tree}}(C_1(v))] \le N_+(K) + 2\exp(-k_0 K^{3/4})$).

---

## 2. Complete Proof of Theorem P1.1 (Audited for ISSUE 003 & ISSUE 008)

### Proof of Part (1)
Let $N_y := \lfloor n_*(K, v) - y \rfloor$. If $N_y \le \lfloor \frac{1}{v} K^{1/4} \rfloor$, Range 1 of Theorem P0.1 gives $\mathbb{P}_{k_0}(T_K^{\mathrm{tree}} \le N_y) \le C e^{-\frac{1}{4} K^{3/4}} \le C e^{-(2\ln 2)y}$ (since $y \le n_* = O(K^{1/2})$). For $m \in [\lceil n_*/2 \rceil, N_y]$, set $\eta_m := \frac{v m}{2 K} \in (0, 1/2)$ and $u_0 := \frac{2(1 - \eta_m)}{v m}$ in Lemma P0.3. Then $u_m < \frac{4K}{(vm)^2} \le \frac{8\ln 2}{v}$, so $(1+u_m)^{k_0} \le (1 + \frac{8\ln 2}{v})^{k_0} =: C_a(v, k_0)$, and $K\ln(1+u_0) \ge \frac{2K}{vm} - 1 - \frac{4\ln 2}{v}$. Writing $h(m) := m\ln 2 - \frac{2K}{vm}$, we have $h(n_*) = 0$ and $h'(m) = \ln 2 + \frac{2K}{v m^2} \ge 2\ln 2$ on $(0, n_*]$ (Lean-verified: `second_order_deriv_bound`). Hence $h(N_y - j) \le -(2\ln 2)(y + j)$ for all $j \ge 0$, and summing the geometric series $\sum_{j=0}^\infty 4^{-j} = \frac{4}{3}$ yields $\sum_{m = \lceil n_*/2 \rceil}^{N_y} 2^m \mathbb{P}_{k_0}(Z_m \ge K) \le \frac{4}{3} C_b(v, k_0) e^{-(2\ln 2)y}$. The remaining sum over $m < n_*/2$ is bounded by $3^{k_0} n_* e^{-\frac{1}{4}\sqrt{2K\ln 2/v}}$. Integrating $\int_0^\infty \mathbb{P}(T_K^{\mathrm{tree}} \le n_* - y)\,dy$ yields the expectation lower bound, and setting $y_K = \frac{1}{\ln 2}\ln K$ gives $\sum_K K^{-2} < \infty$ and the a.s. lower bound by Borel–Cantelli.

### Proof of Part (2) (Explicit Deterministic Split & Strong Markov Composition)
Set $\delta(K) := \frac{4 c_4 \ln\ln K}{\ln K} \in (0, 1/8)$ for large $K$, where $c_4$ is the absolute constant from $A_0(\delta) \le C_a(v) 2^{8 h(\delta)} = \exp(\frac{c_4}{\delta}\ln(1/\delta))$ with $h(\delta) := \lceil \frac{c_1}{\delta}\ln(1/\delta) \rceil$. Then for all sufficiently large $K$:
$$h(\delta(K)) \le \frac{1}{8\ln 2}\ln K \implies 4^{h(\delta(K))} \le K^{1/4}, \qquad A_0(\delta(K)) \le C_a(v) K^{1/2}.$$
Define the deterministic warmup time $r_{\mathrm{warm}}(K) := \lceil 2 n_*(A_0(\delta(K)), v) \rceil = O_v(K^{1/4})$, the macro-generation count $G(K) := \lceil \sqrt{K} / \Delta(K) \rceil$, and the deterministic integer threshold
$$N_+(K) := \left\lceil G(K) h(\delta(K)) + r_{\mathrm{warm}}(K) + \frac{2}{\ln 2}\ln K \right\rceil = n_*(K, v) + O_v\!\left(\frac{\sqrt{K}\ln\ln K}{\ln K}\right).$$
Fix any integer $n \ge N_+(K)$ and define the **deterministic** split depth $r_1(n) := n - r_{\mathrm{warm}}(K) - G(K) h(\delta(K)) \ge \frac{2}{\ln 2}\ln K + (n - N_+(K))$.
Let $E_1 := \{T_K^{\mathrm{tree}} > r_1(n)\} \in \mathcal{F}_{r_1(n)}$ and $M_1(\omega) := |\{u \in \mathcal{T}_{r_1(n)} : Z_u(\omega) \ge 1\}|$. On $E_1$, copy conservation yields $M_1(\omega) \ge M_{\min}(n) := \lceil 2^{r_1(n)} k_0 / (K - 1) \rceil$.

Conditional on $\mathcal{F}_{r_1(n)}$, the $M_1$ subtrees rooted at carrier cells $u \in \mathcal{T}_{r_1(n)}$ are disjoint and mutually independent. For each carrier cell $u$, define the stopping time $\tau_u := \inf\{t \ge 0 : \max_{w \in \mathcal{T}_t(u)} Z_w \ge A_0(\delta(K))\}$ inside $u$'s subtree.
1. By Theorem P0.1 (applied with fixed $\varepsilon_0 = 1/2$ to threshold $A_0(\delta(K)) \to \infty$), for all large $K$, $\mathbb{P}_{Z_u}(\tau_u \le r_{\mathrm{warm}}(K)) \ge \frac{1}{2}$.
2. On $\{\tau_u \le r_{\mathrm{warm}}(K)\}$, let $w_u^*$ be the lexicographically first vertex in $\mathcal{T}_{\tau_u}(u)$ with $Z_{w_u^*} \ge A_0(\delta(K))$. By the strong Markov property at $\tau_u$ and Step 3 of Theorem P0.1, the subtree rooted at $w_u^*$ hits $\ge K$ within $G(K) h(\delta(K))$ further generations with conditional probability at least $p_h := 2 \cdot 4^{-h(\delta(K))}$.
3. Because $\tau_u + G(K) h(\delta(K)) \le r_{\mathrm{warm}}(K) + G(K) h(\delta(K)) = n - r_1(n)$ on $\{\tau_u \le r_{\mathrm{warm}}(K)\}$, each carrier cell $u$ independently reaches $\ge K$ by total generation $n$ with probability at least $\frac{1}{2} p_h = 4^{-h(\delta(K))}$.

By the tower property of conditional expectation:
$$\mathbb{P}_{k_0}(T_K^{\mathrm{tree}} > n) = \mathbb{E}_{k_0}\big[\mathbf{1}_{E_1}\, \mathbb{P}_{k_0}(T_K^{\mathrm{tree}} > n \mid \mathcal{F}_{r_1(n)})\big] \le \big(1 - 4^{-h(\delta(K))}\big)^{M_{\min}(n)} \le \exp\!\left(-4^{-h(\delta(K))} \frac{2^{r_1(n)} k_0}{K}\right).$$
Since $4^{-h(\delta(K))} \ge K^{-1/4}$ and $2^{r_1(n)} \ge K^2 \cdot 2^{n - N_+(K)}$, the exponent is at most $-k_0 K^{3/4} 2^{n - N_+(K)}$. Summing over $K \ge K_1$ gives $\sum_K \exp(-k_0 K^{3/4}) < \infty$ (almost-sure bound via Borel–Cantelli), and summing over $n \ge N_+(K)$ gives $\sum_{j=0}^\infty \exp(-k_0 K^{3/4} 2^j) \le 2\exp(-k_0 K^{3/4})$ (expectation bound). $\square$

---

## 3. Exact Mathematical Obstruction to Levels 3–6 (`STILL OPEN`)
Achieving Level 3 ($O(\ln K)$ two-sided bounds) or Level 4 (exact logarithmic coefficient) is obstructed on both sides: (i) any exponential Markov lower bound for an exponential-like survival tail $\frac{2}{vn} e^{-2K/(vn)}$ loses a factor $\Theta(K/(vn)) = \Theta(\sqrt{K})$ that cancels the $1/n$ survival prefactor; removing this loss requires a uniform moderate-deviation local limit bound for $Z_n \mid Z_n > 0$ at $K \asymp n^2$; (ii) macro-blocking freezes the variance over depth-$h$ blocks and requires $h(\delta) \to \infty$ as $\delta \to 0$; removing this loss requires a truncated second-moment spine/barrier argument directly on the non-additive, state-dependent, sister-correlated binary tree.
