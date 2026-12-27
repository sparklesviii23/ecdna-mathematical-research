# Repaired Counterexample Validity Register & Assumption-Membership Table

Every counterexample below is exact over $\mathbb{Q}$ (except CE4/CE5 eigenvalues, computed symbolically and in 50-digit arithmetic), explicitly audited for membership in both the **broad mean-preserving class $\mathcal{M}_{\mathrm{mp}}$** and the **strict symmetric copy-conserving class $\mathcal{M}_{\mathrm{sc}}$**, and independently verified in Python and Lean 4.

---

## 1. Master Assumption-Membership Table

| ID | Target Claim Challenged | Parameters | Nonneg. | Norm. ($\sum p=1$) | Mean Pres. ($\mathbb{E}=k_0$) | Support $\subseteq \{0,\dots,2k_0\}$ | Symmetry $Q(k,j)=Q(k,2k-j)$ | Absorbing $0$ | Valid in $\mathcal{M}_{\mathrm{mp}}$? | Valid in $\mathcal{M}_{\mathrm{sc}}$? |
|---|---|---|---|---|---|---|---|---|---|---|
| **CE1-SC** *(new)* | Higher $\mathrm{Var} \Rightarrow$ higher crossing / hitting prob. | $k_0=3, K=4$ | YES | YES | YES ($3$) | **YES** ($\subseteq\{0..6\}$) | **YES** | YES | **YES** | **YES** |
| **CE1-MP** *(old CE1)* | Higher $\mathrm{Var} \Rightarrow$ higher crossing / hitting prob. | $k_0=2, K=3$ | YES | YES | YES ($2$) | **NO** ($8 > 4$) | **NO** | YES | **YES** | **NO** |
| **CE2-SC** *(new)* | Universal function $F(\mu, \sigma^2) = \mathbb{P}(Z_1 \ge K)$ | $k_0=3, K=5$ | YES | YES | YES ($3$) | **YES** ($\subseteq\{0..6\}$) | **YES** | YES | **YES** | **YES** |
| **CE2-MP** *(old CE2)* | Universal function $F(\mu, \sigma^2) = \mathbb{P}(Z_1 \ge K)$ | $k_0=2, K=3$ | YES | YES | YES ($2$) | YES ($\subseteq\{0..4\}$) | **NO** ($L_2$ asym.) | YES | **YES** | **NO** |
| **CE3** | Random $E$ first-order stochastically dominates $C_0$ | $k_0=1, n=1$ | YES | YES | YES ($1$) | **YES** ($\{0,1,2\}$) | **YES** | YES | **YES** | **YES** |
| **CE4** | Periodic phase ordering doesn't change stationary state | $2\times 2$ $A_1, A_2$ | YES | N/A (linear) | N/A | N/A | N/A | N/A | Linear periodic | Linear periodic |
| **CE5** | Negative time-averaged drift $\bar{s}<0 \Rightarrow$ boundedness | Hill ODE | N/A | N/A | N/A | N/A | N/A | N/A | Continuous Hill | Continuous Hill |
| **CE6-OST** *(new)* | Optional stopping equality without (H1) or (H2) | $k_0=1$ | YES | YES | YES ($1$) | YES ($\{0,2\}$) | YES | YES | **YES** | **YES** |

**Resolution of Defect #4:** The previous manuscript used `CE1-MP` and `CE2-MP` (which lie in $\mathcal{M}_{\mathrm{mp}} \setminus \mathcal{M}_{\mathrm{sc}}$) while defining $\mathcal{M}_{\mathrm{sc}}$ in Section 2. We now prove that **both variance monotonicity and variance determinacy FAIL even inside the strict symmetric copy-conserving class $\mathcal{M}_{\mathrm{sc}}$** via `CE1-SC` and `CE2-SC`!

---

## 2. Detailed Constructions

### CE1-SC (Strict Symmetric Copy-Conserving Variance-Increased Slowdown — `FORMALLY VERIFIED`)
- **Domain:** $k_0 = 3$, $K = 4$, allowed symmetric support $\{0, 1, 2, 3, 4, 5, 6\}$.
- **Law $S_A \in \mathcal{M}_{\mathrm{sc}}$:** Weights $(\frac{1}{2}, \frac{1}{2})$ on $\{2, 4\}$ (and symmetric $\pm 1$ steps on $\{1, 2, 3\}$ for multi-step evolution).
  - Support $\subseteq \{0,\dots,6\}$, symmetric around $3$, mean $= 3$, **$\mathrm{Var}(S_A) = 1$**.
  - One-step crossing: $\mathbb{P}_{S_A}(Z_1 \ge 4) = \frac{1}{2}$.
  - Ultimate hitting probability (gambler's ruin on $\{0, 1, 2, 3, 4\}$): $\mathbb{P}_{S_A}(\tau_4^{\mathrm{lin}} < \infty) = \frac{3}{4}$.
- **Law $S_B \in \mathcal{M}_{\mathrm{sc}}$:** Weights $(\frac{1}{4}, \frac{1}{2}, \frac{1}{4})$ on $\{0, 3, 6\}$ (repeated when at $k = 3$).
  - Support $\subseteq \{0,\dots,6\}$, symmetric around $3$, mean $= 3$, **$\mathrm{Var}(S_B) = \frac{1}{4}(9) + \frac{1}{4}(9) = \frac{9}{2} = 4.5 > 1$**.
  - One-step crossing: $\mathbb{P}_{S_B}(Z_1 \ge 4) = \frac{1}{4} < \frac{1}{2}$.
  - Ultimate hitting probability: $\mathbb{P}_{S_B}(\tau_4^{\mathrm{lin}} < \infty) = \frac{1/4}{1/4 + 1/4} = \frac{1}{2} < \frac{3}{4}$ (overshoot $Z_{\tau_4} = 6$, matching $k_0 / 6 = 3/6 = 1/2$ by Theorem 3(1b)!).

### CE2-SC (Strict Symmetric Copy-Conserving Equal-Mean, Equal-Variance Non-Uniqueness — `FORMALLY VERIFIED`)
- **Domain:** $k_0 = 3$, $K = 5$, allowed symmetric support $\{0, 1, 2, 3, 4, 5, 6\}$.
- **Law $S_1 \in \mathcal{M}_{\mathrm{sc}}$:** Weights $(\frac{1}{9}, \frac{7}{9}, \frac{1}{9})$ on $\{0, 3, 6\}$. Mean $= 3$, **$\mathrm{Var}(S_1) = 2$**, $\mathbb{P}_{S_1}(Z_1 \ge 5) = \frac{1}{9}$.
- **Law $S_2 \in \mathcal{M}_{\mathrm{sc}}$:** Weights $(\frac{1}{4}, \frac{1}{2}, \frac{1}{4})$ on $\{1, 3, 5\}$. Mean $= 3$, **$\mathrm{Var}(S_2) = 2$**, $\mathbb{P}_{S_2}(Z_1 \ge 5) = \frac{1}{4} \neq \frac{1}{9}$.

### CE1-MP & CE2-MP (Broad Mean-Preserving Counterexamples Outside $\mathcal{M}_{\mathrm{sc}}$)
- Retained strictly as examples in $\mathcal{M}_{\mathrm{mp}} \setminus \mathcal{M}_{\mathrm{sc}}$ ($k_0=2, K=3$): `CE1-MP` compares $\{1, 3\}$ ($\mathrm{Var}=1$, crossing $1/2$) against $\{0, 8\}$ ($\mathrm{Var}=12$, crossing $1/4$; violates $j \le 2k_0$ and symmetry); `CE2-MP` compares $\{0, 2, 4\}$ against $\{0, 3\}$ (equal mean $2$, equal variance $2$, crossing $1/4$ vs. $2/3$; $L_2$ violates symmetry). Neither is used to challenge theorems restricted to $\mathcal{M}_{\mathrm{sc}}$.

### CE3 (Convex Order Does Not Imply First-Order Stochastic Dominance — `FORMALLY VERIFIED`)
- At $k_0 = 1, n = 1$, $E$ has $\mathbb{P}(Z_1^{(E)} \ge 1) = \frac{3}{4} < 1 = \mathbb{P}(Z_1^{(C_0)} \ge 1)$ while $\mathbb{P}(Z_1^{(E)} \ge 2) = \frac{1}{4} > 0 = \mathbb{P}(Z_1^{(C_0)} \ge 2)$. Both $E, C_0 \in \mathcal{M}_{\mathrm{sc}}$.

### CE4 (Noncommuting Periodic Operators — `FORMALLY VERIFIED` / `PROVEN`)
- $A_1 = \begin{pmatrix} 1 & 0 \\ 0 & 4 \end{pmatrix}$, $A_2 = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix}$ satisfy $M_{21} = A_2 A_1 = \begin{pmatrix} 2 & 4 \\ 1 & 4 \end{pmatrix} \neq \begin{pmatrix} 2 & 1 \\ 4 & 4 \end{pmatrix} = A_1 A_2 = M_{12}$. Both share $\rho_1 = 3 + \sqrt{5} \approx 5.2361$, but their unique Perron–Frobenius normalized eigenvectors have opposite majority high-state fractions: $0.4472$ (low-dominated) vs. $0.7639$ (high-dominated).

### CE5 (Negative Time-Averaged Selection Still Diverges in Hill Equation — `PROVEN`)
- $\lambda = 1$, $s_{\mathrm{on}} = 0.5$ ($T_{\mathrm{on}} = 2.6$), $s_{\mathrm{off}} = 0.25$ ($T_{\mathrm{off}} = 15.0$) has $\bar{s} = -0.1392 < 0$, yet $T_{\mathrm{on}} = 2.6 > \frac{2}{A}\arctan(B/A) \approx 2.4619$, giving $\mathrm{tr}(M_{\mathrm{Hill}}) \approx -24.1 < 2$ and finite-time moment divergence.

### CE6-OST (Failure of Optional Stopping Equality Without (H1) or (H2) — `PROVEN`)
- **Failure of (H1):** Under $C_0$ ($k_0 = 1, K = 2$), $\tau = \infty$ a.s., so $\mathbb{P}(\tau_2^{\mathrm{lin}} < \infty) = 0$.
- **Failure of (H2):** For a symmetric $\pm 1$ random walk on $\mathbb{Z}_{\ge 0}$ absorbed at $0$ starting at $k_0 = 1$ (no upper barrier, $K = \infty$), $\tau_0 < \infty$ a.s. and $Z_{\tau_0} = 0$, so $\mathbb{E}[Z_{\tau_0}] = 0 \neq 1 = \mathbb{E}[Z_0]$ because $(Z_{\tau_0 \wedge n})$ is not uniformly integrable.
