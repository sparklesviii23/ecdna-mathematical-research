# Numerical Error Analysis & Independent Implementation Audit

## 1. Two Independent Implementations of the Exact Binary-Tree Recursion
To verify the exact sister-correlated binary-tree DP
$$q_n(k) = \mathbf{1}\{k < K\}\sum_{j=\max(0,2k-K+1)}^{\min(2k,K-1)} Q(k, j)\, q_{n-1}(j)\, q_{n-1}(2k - j),$$
we implemented two completely independent pipelines in `scripts/verify_all_mathematics.py`:
- **Implementation A (50-digit arbitrary precision):** `mpmath` (`mp.mp.dps = 50`) using exact discrete polynomial convolution for $C_1(v)$ without normalization clipping.
- **Implementation B (IEEE-754 `float64`):** `numpy.convolve` with explicit row normalization (`cur /= cur.sum()`) and probability clipping `np.clip(q_new, 0.0, 1.0)`.

### Precision Audit Results
- **Floating-Point Error (K = 6, v = 0.5, n = 0..24):** Maximum absolute discrepancy between 50-digit `mpmath` and `float64` across all 25 generations is **$5.22 \times 10^{-18}$** (zero catastrophic cancellation, zero probability-normalization drift).
- **Closed-Form Benchmark at $K = k_0 + 1 = 2$ (Theorem 2.2(1)):** Comparing `float64` DP against the exact analytical formula $q_n(1) = (1 - v)^{2^n - 1}$:
  - $v = 0.5$: max tail diff $= 0.0$ ($\mathbb{E}[T_2] = 1.6328430180$)
  - $v = 0.1$: max tail diff $= 5.55 \times 10^{-17}$ ($\mathbb{E}[T_2] = 3.3526516396$)
  - $v = 0.01$: max tail diff $= 2.22 \times 10^{-16}$ ($\mathbb{E}[T_2] = 6.3776766134$)
  - $v = 0.001$: max tail diff $= 4.27 \times 10^{-14}$ ($\mathbb{E}[T_2] = 9.6429583546$)
- **Truncation Error Analysis:** For $\mathbb{E}[T_K] = \sum_{n=0}^\infty q_n(k_0)$, terminating when $q_n(k_0) < 10^{-12}$ (with super-exponential tail decay $q_{n+1} \lesssim q_n^2$ in the tree) bounds the omitted tail sum by $< 2 \times 10^{-12}$.
- **Independent Monte Carlo Cross-Check (20,000 trees, seed `20261227`):** For $K = 4, k_0 = 1, v = 0.5$, MC yields $q_4(1) = 0.26095$ vs exact DP $0.26256$ (difference $0.00161$, within $0.52$ standard errors of $\sqrt{0.2626\cdot 0.7374 / 20000} = 0.00311$).
- **Overflow Bug Caught & Fixed (ISS-09):** During audit of Theorem 5 ($\rho_V = \rho_0$), evaluating `[[2, 0.5], [0, 2]]**1000` in float64 approached IEEE-754 overflow ($2^{1000} \approx 1.07\times 10^{301}$). Normalizing the spectral radius to $1.0$ (`[[1, 0.25], [0, 1]]`) eliminated overflow while preserving the exact theoretical ratio $\rho_0 / b = 4.0$ ($k \cdot f_k = 3.96825$ at $k = 1000$).
