#!/usr/bin/env python3
"""
generate_figures.py
Generates 4 corrected, publication-quality vector PDF + 300-DPI PNG figures:
  1. fig1_counterexamples_ce1_ce3.{pdf,png}: Repaired strict M_sc counterexamples CE1-SC, CE2-SC, CE3.
  2. fig2_asymptotic_speedup_and_noncommutativity.{pdf,png}: Theorem 2.1 (fixed-v large-K convergence to 1)
     and Theorem 2.2 (fixed-K small-v non-commutativity).
  3. fig3_lineage_vs_tree_survival.{pdf,png}: Lineage extinction vs deterministic binary-tree copy conservation.
  4. fig4_periodic_noncommuting_and_jordan.{pdf,png}: CE4 noncommuting periodic phase reversal & Theorem 5
     Jordan-block 1/k algebraic decay at rho_V = rho_0.
"""
import json
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

BASE = Path(__file__).resolve().parent.parent
FIGS = BASE / "figures"
FIGS.mkdir(exist_ok=True)
RES = json.loads((BASE / "results" / "phase5_verification_results.json").read_text())

plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "font.size": 10,
    "axes.titlesize": 11,
    "axes.labelsize": 10,
    "legend.fontsize": 8.5,
    "axes.spines.top": False,
    "axes.spines.right": False,
})


def make_fig1():
    fig, axes = plt.subplots(1, 2, figsize=(10.5, 4.2))
    # Panel A: CE1-SC & CE2-SC strictly inside M_sc
    ax = axes[0]
    labels = ["CE1-SC: S_A\n(Var=1)", "CE1-SC: S_B\n(Var=4.5)", "CE2-SC: S_1\n(Var=2)", "CE2-SC: S_2\n(Var=2)"]
    probs = [0.5, 0.25, 1.0 / 9.0, 0.25]
    colors = ["#2b5c8f", "#c0392b", "#7f8c8d", "#16a085"]
    bars = ax.bar(labels, probs, color=colors, width=0.58, edgecolor="black", linewidth=0.7)
    for b, p in zip(bars, probs):
        ax.text(b.get_x() + b.get_width() / 2, p + 0.02, f"{p:.3f}", ha="center", va="bottom", fontsize=9, fontweight="bold")
    ax.set_ylim(0, 0.62)
    ax.set_ylabel("One-step crossing probability P(Z_1 >= K)")
    ax.set_title("A. Strict M_sc Counterexamples (k0=3; K=4 for CE1, K=5 for CE2)")
    ax.grid(axis="y", alpha=0.25)

    # Panel B: CE3 convex order vs FSD
    ax = axes[1]
    ks = [0, 1, 2, 3]
    p_c0 = [1.0, 1.0, 0.0, 0.0]
    p_e = [1.0, 0.75, 0.25, 0.0]
    ax.step(ks, p_c0, where="post", label="C_0 (deterministic k=1)", color="#2b5c8f", linewidth=2.2)
    ax.step(ks, p_e, where="post", label="E = Bin(2, 1/2)", color="#c0392b", linewidth=2.2, linestyle="--")
    ax.scatter([1, 2], [0.75, 0.25], color="#c0392b", zorder=5)
    ax.scatter([1, 2], [1.0, 0.0], color="#2b5c8f", zorder=5)
    ax.annotate("P(Z_1 >= 1): 0.75 < 1", xy=(1, 0.75), xytext=(1.15, 0.82), fontsize=8.5,
                arrowprops=dict(arrowstyle="->", lw=0.8))
    ax.annotate("P(Z_1 >= 2): 0.25 > 0", xy=(2, 0.25), xytext=(1.95, 0.42), fontsize=8.5,
                arrowprops=dict(arrowstyle="->", lw=0.8))
    ax.set_xticks([0, 1, 2, 3])
    ax.set_ylim(-0.05, 1.12)
    ax.set_xlabel("Threshold K")
    ax.set_ylabel("Tail probability P(Z_1 >= K)")
    ax.set_title("B. CE3: Convex Order Without First-Order Dominance (k0=1)")
    ax.legend(loc="lower left", frameon=False)
    ax.grid(alpha=0.25)

    fig.tight_layout()
    fig.savefig(FIGS / "fig1_counterexamples_ce1_ce3.pdf", bbox_inches="tight")
    fig.savefig(FIGS / "fig1_counterexamples_ce1_ce3.png", dpi=300, bbox_inches="tight")
    plt.close(fig)


def make_fig2():
    fig, axes = plt.subplots(1, 2, figsize=(10.5, 4.2))
    # Panel A: Theorem 2.1 fixed-v large-K convergence
    ax = axes[0]
    grid = RES["asymptotic_and_noncommuting_grid"]["fixed_v_large_K"]
    for v, col, mk in [(0.5, "#2b5c8f", "o"), (0.25, "#16a085", "s"), (0.1, "#c0392b", "^")]:
        pts = [r for r in grid if r["v"] == v]
        Ks = [r["K"] for r in pts]
        ratios = [r["ratio_E_T_over_n_star"] for r in pts]
        ax.plot(Ks, ratios, marker=mk, color=col, linewidth=2.0, label=f"v = {v}")
    ax.axhline(1.0, color="black", linestyle=":", linewidth=1.2, label="Theorem 2.1 limit = 1")
    ax.set_xlabel("Threshold K")
    ax.set_ylabel(r"$\mathbb{E}_1[T_K^{\mathrm{tree}}(C_1(v))] / \sqrt{2K/(v\ln 2)}$")
    ax.set_title("A. Theorem 2.1: Fixed-v Leading-Order Asymptotics")
    ax.set_ylim(0.75, 1.20)
    ax.legend(frameon=False)
    ax.grid(alpha=0.25)

    # Panel B: Theorem 2.2 fixed-K small-v non-commutativity
    ax = axes[1]
    nc = RES["asymptotic_and_noncommuting_grid"]["fixed_K10_small_v"]
    vs = [r["v"] for r in nc]
    actual = [r["actual_speedup"] for r in nc]
    pred = [r["fixed_v_limit_1_over_sqrt_2v"] for r in nc]
    ax.loglog(vs, pred, "k--", linewidth=1.8, label=r"Fixed-$v$ limit $1/\sqrt{2v}$")
    ax.loglog(vs, actual, "o-", color="#c0392b", linewidth=2.2, label=r"Exact DP speedup ($K=10$)")
    ax.invert_xaxis()
    ax.set_xlabel("Per-copy variance parameter v (decreasing ->)")
    ax.set_ylabel(r"$\mathbb{E}_1[T_{10}^{\mathrm{tree}}(C_1(v))] / \mathbb{E}_1[T_{10}^{\mathrm{tree}}(E)]$")
    ax.set_title("B. Theorem 2.2: Non-Commuting Limits (K=10, v -> 0)")
    ax.legend(frameon=False)
    ax.grid(True, which="both", alpha=0.25)

    fig.tight_layout()
    fig.savefig(FIGS / "fig2_asymptotic_speedup_and_noncommutativity.pdf", bbox_inches="tight")
    fig.savefig(FIGS / "fig2_asymptotic_speedup_and_noncommutativity.png", dpi=300, bbox_inches="tight")
    plt.close(fig)


def make_fig3():
    fig, ax = plt.subplots(figsize=(6.8, 4.0))
    ns = np.arange(0, 61)
    q = 0.0
    surv = []
    for _ in ns:
        surv.append(1.0 - q)
        q = ((1.0 + q) / 2.0) ** 2
    ax.plot(ns, surv, color="#c0392b", linewidth=2.2, label="Single-lineage survival P(Z_n > 0) -> 0")
    ax.plot(ns, np.ones_like(ns, dtype=float), color="#2b5c8f", linewidth=2.2, linestyle="--",
            label="Full binary-tree survival P(max Z_u >= 1) = 1")
    ax.set_xlabel("Generation n")
    ax.set_ylabel("Survival probability")
    ax.set_title("Lineage Extinction vs. Deterministic Full-Tree Copy Conservation (k0=1)")
    ax.set_ylim(-0.05, 1.1)
    ax.legend(frameon=False, loc="center right")
    ax.grid(alpha=0.25)
    fig.tight_layout()
    fig.savefig(FIGS / "fig3_lineage_vs_tree_survival.pdf", bbox_inches="tight")
    fig.savefig(FIGS / "fig3_lineage_vs_tree_survival.png", dpi=300, bbox_inches="tight")
    plt.close(fig)


def make_fig4():
    fig, axes = plt.subplots(1, 2, figsize=(10.5, 4.0))
    # Panel A: CE4 phase oscillation
    ax = axes[0]
    A1 = np.array([[1.0, 0.0], [0.0, 4.0]])
    A2 = np.array([[2.0, 1.0], [1.0, 1.0]])
    u = np.array([0.5, 0.5])
    high_fracs = [u[1]]
    for t in range(1, 13):
        u = (A1 if t % 2 == 1 else A2) @ u
        u = u / u.sum()
        high_fracs.append(u[1])
    ax.plot(range(13), high_fracs, "o-", color="#2b5c8f", linewidth=2.0)
    ax.axhline(0.5, color="gray", linestyle=":", linewidth=1.0)
    ax.set_xlabel("Step t (alternating A_1, A_2)")
    ax.set_ylabel("High-state fraction")
    ax.set_title("A. CE4: Opposite Phase Majority States (0.764 vs 0.447)")
    ax.set_ylim(0.3, 0.9)
    ax.grid(alpha=0.25)

    # Panel B: Theorem 5 Jordan-block 1/k algebraic decay at rho_V = rho_0
    ax = axes[1]
    ks = np.arange(1, 201)
    M_eq = np.array([[1.0, 0.25], [0.0, 1.0]])
    u = np.array([1.0, 1.0])
    fks = []
    for _ in ks:
        u = M_eq @ u
        fks.append(u[1] / (u[0] + u[1]))
    ax.plot(ks, ks * np.array(fks), color="#16a085", linewidth=2.2, label=r"$k \cdot f_k$ (exact)")
    ax.axhline(4.0, color="black", linestyle="--", linewidth=1.2, label=r"Theoretical limit $\rho_0 / b = 4$")
    ax.set_xlabel("Period index k")
    ax.set_ylabel(r"$k \cdot f_k$")
    ax.set_title(r"B. Theorem 5: Algebraic $\Theta(1/k)$ Decay at $\rho_V = \rho_0$")
    ax.legend(frameon=False)
    ax.grid(alpha=0.25)

    fig.tight_layout()
    fig.savefig(FIGS / "fig4_periodic_noncommuting_and_jordan.pdf", bbox_inches="tight")
    fig.savefig(FIGS / "fig4_periodic_noncommuting_and_jordan.png", dpi=300, bbox_inches="tight")
    plt.close(fig)


if __name__ == "__main__":
    make_fig1()
    make_fig2()
    make_fig3()
    make_fig4()
    print("Generated 4 corrected vector PDF + PNG figures.")
