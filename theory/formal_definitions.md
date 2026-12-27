# Formal Mathematical Foundations & Model Specification

## 1. Probability Space, Ulam–Harris Binary Tree, and Filtrations

Let $\mathcal{T} := \bigcup_{n=0}^{\infty} \{0, 1\}^n$ denote the infinite rooted binary Ulam–Harris tree, with root $\emptyset$, generation-$n$ vertex set $\mathcal{T}_n := \{0, 1\}^n$ ($|\mathcal{T}_n| = 2^n$), parent-to-daughter edges $u \mapsto u0, u1$, and subtree $\mathcal{T}_h(u) := \{uw : w \in \{0, 1\}^h\}$ of depth $h$ rooted at $u \in \mathcal{T}$.

We work on a complete probability space $(\Omega, \mathcal{F}, \mathbb{P}_{k_0})$ carrying a $\mathbb{Z}_{\ge 0}$-valued stochastic process $(Z_u)_{u \in \mathcal{T}}$ representing discrete copy numbers, initialized deterministically at $Z_\emptyset = k_0 \in \mathbb{N} := \{1, 2, \dots\}$. Define the **tree filtration**
$$\mathcal{F}_n := \sigma\big(Z_u : u \in \bigcup_{m=0}^n \mathcal{T}_m\big), \qquad n \ge 0.$$

### Joint Daughter Transition Kernels and Inheritance Classes

At each generation $n \ge 0$, conditional on $\mathcal{F}_n$, the daughter pairs $\{(Z_{u0}, Z_{u1})\}_{u \in \mathcal{T}_n}$ are **mutually independent across distinct parents $u \in \mathcal{T}_n$**, with each pair $(Z_{u0}, Z_{u1})$ drawn from a Markov transition kernel $\widetilde{Q}(Z_u, \cdot)$ on $\mathbb{Z}_{\ge 0}^2$. Let $Q(k, j) := \widetilde{Q}(k, \{j\} \times \mathbb{Z}_{\ge 0})$ denote the first-daughter marginal.

We strictly distinguish two nested classes of single-daughter kernels $Q(k, \cdot)$ on $\mathbb{Z}_{\ge 0}$ with **absorbing zero** ($Q(0, \{0\}) = 1$):

1. **Broad Mean-Preserving Class ($\mathcal{M}_{\mathrm{mp}}$):** Every $Q(k, \cdot)$ is a probability measure on $\mathbb{Z}_{\ge 0}$ with $\sum_{j=0}^{\infty} j\, Q(k, j) = k$ and $Q(0, \{0\}) = 1$. (No upper support bound or symmetry is assumed.)
2. **Strict Symmetric Copy-Conserving Class ($\mathcal{M}_{\mathrm{sc}} \subset \mathcal{M}_{\mathrm{mp}}$):** Every division satisfies:
   - **Conservation:** $Z_{u0} + Z_{u1} = 2 Z_u$ almost surely (so $\mathrm{supp}(Q(k, \cdot)) \subseteq \{0, 1, \dots, 2k\}$ and sisters are **negatively correlated** whenever $\mathrm{Var}(Z_{u0} \mid Z_u = k) > 0$: $\mathrm{Cov}(Z_{u0}, Z_{u1} \mid Z_u = k) = -\mathrm{Var}(Z_{u0} \mid Z_u = k)$).
   - **Symmetry:** $Q(k, j) = Q(k, 2k - j)$ for all $0 \le j \le 2k$ (which implies $\mathbb{E}[Z_{u0} \mid Z_u = k] = k$).
   - **Absorption at Zero:** $Q(0, \{0\}) = 1$ (so $\widetilde{Q}(0, \{(0, 0)\}) = 1$).

### Four Parametric Models in $\mathcal{M}_{\mathrm{sc}}$

- **Model $C_0$ (Deterministic Symmetric Inheritance):** $Q_{C_0}(k, \{k\}) = 1$; $\mathrm{Var}(Z_{u0} \mid k) = 0$.
- **Model $C_1(v)$ (Parametric Error-Prone Inheritance, $v \in (0, 1/2]$):** Given $Z_u = k$, let $\xi_1, \dots, \xi_k$ be i.i.d. on $\{0, 1, 2\}$ with $\mathbb{P}(\xi_i = 0) = \mathbb{P}(\xi_i = 2) = v/2$ and $\mathbb{P}(\xi_i = 1) = 1 - v$, and set $Z_{u0} = \sum_{i=1}^k \xi_i$, $Z_{u1} = 2k - Z_{u0}$. Then $\mathbb{E}[Z_{u0} \mid k] = k$, $\mathrm{Var}(Z_{u0} \mid k) = v k$, and the one-copy PGF is
  $$f_v(s) := \mathbb{E}[s^{\xi_1}] = \frac{v}{2} + (1 - v) s + \frac{v}{2} s^2.$$
- **Model $E$ (Independent Random Binomial Inheritance):** $Q_E(k, j) = \binom{2k}{j} 2^{-2k}$, $\mathrm{Var}(Z_{u0} \mid k) = k/2$. Crucially, **$E \equiv C_1(1/2)$ identically in distribution**, since $f_{1/2}(s) = \frac{1}{4} + \frac{1}{2}s + \frac{1}{4}s^2 = \left(\frac{1+s}{2}\right)^2$ and the sum of $k$ i.i.d. $\mathrm{Bin}(2, 1/2)$ variables is $\mathrm{Bin}(2k, 1/2)$.
- **Model $E_{\mathrm{corr}}(\rho)$ (Correlated Beta-Binomial Inheritance, $\rho \in (0, 1]$):** $Q(k, \cdot) = \mathrm{BetaBin}(2k, \alpha, \alpha)$ with $\rho = \frac{1}{2\alpha + 1}$, giving $\mathrm{Var}(Z_{u0} \mid k) = \frac{k}{2}\big(1 + (2k - 1)\rho\big)$.

## 2. Lineage-Level vs. Population-Level Observables and Stopping Times

Let $U = (U_1, U_2, \dots) \in \{0, 1\}^{\mathbb{N}}$ be a uniformly random infinite ray independent of $(Z_u)$, and define the **single-lineage process** $Z_n := Z_{U_1 \dots U_n}$ with natural filtration $\mathcal{G}_n := \sigma(Z_0, \dots, Z_n)$. Because $Q(k, j) = Q(k, 2k - j)$, $(Z_n)_{n \ge 0}$ is a time-homogeneous Markov chain with transition kernel $Q$ (for $C_1(v)$, a critical Galton–Watson branching process with offspring PGF $f_v$).

For any integer threshold $K > k_0$, define the following distinct $(\mathcal{G}_n)$- and $(\mathcal{F}_n)$-stopping times (with $\inf \emptyset := +\infty$):

1. **Lineage First-Passage Time:** $\tau_K^{\mathrm{lin}} := \inf\{n \ge 0 : Z_n \ge K\} \in \mathbb{N}_0 \cup \{\infty\}$, and **Lineage Extinction Time:** $\tau_0^{\mathrm{lin}} := \inf\{n \ge 0 : Z_n = 0\}$.
2. **Full-Tree (Population Maximum) First-Passage Time:**
   $$T_K^{\mathrm{tree}} := \inf\Big\{n \ge 0 : \max_{u \in \mathcal{T}_n} Z_u \ge K\Big\} \in \mathbb{N}_0 \cup \{\infty\}.$$
3. **Population Fraction-$p$ Crossing Time ($p \in (0, 1]$):**
   $$T_{K,p}^{\mathrm{pop}} := \inf\Big\{n \ge 0 : \frac{1}{2^n}\sum_{u \in \mathcal{T}_n} \mathbf{1}\{Z_u \ge K\} \ge p\Big\} \in \mathbb{N}_0 \cup \{\infty\}.$$

## 3. Modes of Convergence & Limiting Regimes

Throughout this work, we explicitly distinguish:
- **Almost-sure convergence** ($X_K \xrightarrow{\text{a.s.}} c$), defined on a single probability space carrying the full tree $\mathcal{T}$ (so $T_K^{\mathrm{tree}}$ is defined simultaneously for all $K \ge 1$).
- **Convergence in probability** ($X_K \xrightarrow{\mathbb{P}} c$).
- **Convergence in $L^p$ and of expectations** ($\mathbb{E}[|X_K - c|^p] \to 0$, $\mathbb{E}[X_K] \to c$), which requires uniform integrability / tail summability beyond convergence in probability.
- **Fixed-$v$ large-$K$ limit** ($v \in (0, 1/2]$ fixed, $K \to \infty$) vs. **fixed-$K$ small-$v$ limit** ($K > k_0$ fixed, $v \downarrow 0$) vs. **joint limits** ($K \to \infty, v \downarrow 0$ simultaneously).

## 4. Proof That the Unqualified Speedup Conjecture Is Mathematically Ill-Posed

**Proposition 1.1 (`MATHEMATICALLY ILL-POSED`).** *The unqualified statement "random inheritance universally reduces the expected hitting time to $K > k_0$ relative to symmetric inheritance" is mathematically ill-posed.*

**Proof.**
1. Under $C_0$, $Z_u = k_0 < K$ deterministically for all $u \in \mathcal{T}$, so $T_K^{\mathrm{tree}}(C_0) = \tau_K^{\mathrm{lin}}(C_0) = \infty$ a.s. Neither the difference $\mathbb{E}[T_K(C_0)] - \mathbb{E}[T_K(E)]$ nor the ratio $\mathbb{E}[T_K(C_0)]/\mathbb{E}[T_K(E)]$ is a finite real number.
2. Along a single lineage of $E$, $(Z_n)$ is a nonnegative martingale with $\mathbb{P}_{k_0}(\tau_K^{\mathrm{lin}} < \infty) \le k_0/K < 1$ (Theorem 3.1), so $\mathbb{P}_{k_0}(\tau_K^{\mathrm{lin}} = \infty) \ge 1 - k_0/K > 0$, whence $\mathbb{E}_{k_0}[\tau_K^{\mathrm{lin}}(E)] = +\infty = \mathbb{E}_{k_0}[\tau_K^{\mathrm{lin}}(C_0)]$.
3. The three observables $\tau_K^{\mathrm{lin}}$, $T_K^{\mathrm{tree}}$, and $T_{K,p}^{\mathrm{pop}}$ have qualitatively different finiteness properties under $E$: $T_K^{\mathrm{tree}}(E) < \infty$ a.s., $\mathbb{P}(\tau_K^{\mathrm{lin}}(E) = \infty) \ge 1 - k_0/K > 0$, and $T_{K,p}^{\mathrm{pop}}(E) = \infty$ deterministically for all $p > k_0/K$ (since $\sum_{u \in \mathcal{T}_n} Z_u = 2^n k_0 \implies \frac{1}{2^n}\sum_{u \in \mathcal{T}_n} \mathbf{1}\{Z_u \ge K\} \le \frac{k_0}{K}$). $\square$
