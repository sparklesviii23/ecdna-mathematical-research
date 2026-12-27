# Remaining Open-Problem Register

1. **Exact Second-Order (Logarithmic) Expansion of $T_K^{\mathrm{tree}}(C_1(v))$ (`STILL OPEN`):**
   Theorem 2.1 establishes the exact leading-order asymptotic $T_K^{\mathrm{tree}}(C_1(v)) = (1 + o(1))\sqrt{2K / (v \ln 2)}$ a.s. and in $L^p$. Determining the exact second-order remainder (analogous to Bramson's $\frac{3}{2\sqrt{2}}\ln t$ correction for branching Brownian motion or Hu–Shi / Aïdékon for additive BRW) for the state-dependent sister-correlated tree remains open. All earlier heuristic $O(\ln K)$ claims have been withdrawn.
2. **Sharp Joint-Limit Crossover Law Along $K \to \infty, v \downarrow 0$ with $K v \to c \in (0, \infty)$ (`STILL OPEN`):**
   Theorem 2.1 resolves fixed $v > 0, K \to \infty$ ($\sqrt{2K/(v\ln 2)}$) and Theorem 2.2 resolves fixed $K > k_0, v \downarrow 0$ ($\Theta_K(\ln(1/v))$). Obtaining a single closed-form joint asymptotic bridging the intermediate scaling window $K v \to c \in (0, \infty)$ remains open.
3. **Full-Tree First-Passage Asymptotics Under Correlated Hub Inheritance $E_{\mathrm{corr}}(\rho)$ (`STILL OPEN`):**
   When $\mathrm{Var}(Z_{u0} \mid Z_u = k) = \frac{k}{2}(1 + (2k-1)\rho) = \Theta(k^2 \rho)$ (quadratic rather than linear in $k$), the square-root Lamperti scale is replaced by a logarithmic scale ($\ln Z_u$), and the exact binary-tree first-passage scaling for $\rho \in (0, 1)$ remains open.
4. **Full Mathlib Measure-Theoretic Formalization of Theorems P0.1, P1.1, P2.1, P3.2, and 6.1 (`STILL OPEN`):**
   Our 25 Lean 4 + Mathlib theorems verify the discrete tree, rational finite-distribution, counterexample, real PGF/Taylor, and Weighted AM–GM certificate cores cleanly (`v4.34.0-rc1`). Formalizing Berry–Esseen, Ulam–Harris strong Markov, Borel–Cantelli, Cramér's theorem, and real Jordan canonical form inside Mathlib remains open engineering work.
