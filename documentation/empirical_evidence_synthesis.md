# Phase 7: Empirical Evidence Synthesis & Model-Assumption Audit

This document strictly separates **published aggregate empirical observations** from **abstract mathematical consequences**. Abstract copy-number thresholds $K$ in our mathematical theorems are **not** clinically validated resistance thresholds.

## 1. Aggregate Empirical Evidence Across Human Cancers
- **Glioblastoma (GBM):** Nathanson et al. (2014, *Science*, PMID `24310612`) and Turner et al. (2017, *Nature*, PMID `28178237`) documented high cell-to-cell FISH variance of extrachromosomal *EGFRvIII* amplicons in GBM39 cells and patient biopsies, reversible copy-number reduction under EGFR TKI exposure, and spontaneous relocation to chromosomal homogeneously staining regions (HSRs).
- **Small Cell Lung Cancer (SCLC):** Recent liquid-biopsy synthesis (*Trends in Molecular Medicine*, Jan 2025, PMID `39232927`) highlights frequent *MYC*-family ecDNA in SCLC associated with heterogeneity and detectable in circulating cell-free DNA.
- **Neuroblastoma & Pan-Cancer Catalogs:** Turner et al. (2017, *Nature*) reported double minutes in up to 31.7% of neuroblastomas in the Mitelman database; Lange et al. (2022, *Nature Genetics*, PMID `36123406`) and Bailey et al. (2024, *Nature*, PMID `39506150`) documented extreme right-skewed copy-number dispersion across pan-cancer cohorts; Hung et al. (2024, *Nature*, PMID `39506152`) demonstrated **coordinated (positively correlated)** co-segregation of distinct ecDNA species, directly falsifying universal independent-binomial segregation.

## 2. Explicit Audit of Model-Assumption Limitations
1. **Independent Segregation (`Bin(2k, 1/2)`):** Violated by coordinated hub co-segregation (Hung 2024; Xie 2026, *Nat Cell Biol*; Shibata 2026, *Nat Commun*), which increases single-division variance above $k/2$ via intra-class correlation $\rho > 0$.
2. **Measurement Error & Sampling Bias:** Interphase FISH spot-counting undercounts clustered ecDNA hubs (optical resolution limit); bulk WGS measures only population-averaged amplicon copy number, masking single-cell skewness and carrier-fraction dynamics.
3. **Cross-Sectional vs. Longitudinal Data:** Most public catalogs (e.g., AmpliconRepository, TCGA/PCAWG) are cross-sectional snapshots across distinct patients and cannot directly identify longitudinal within-tumor division rates or periodic environmental parameters.
4. **Population Averages vs. Individual-Cell Measurements:** As proved in Theorem 1 and Theorem 3, neutral random inheritance keeps the *population mean* constant ($k_0$) while driving *single-lineage* copy number to $0$ almost surely—illustrating why bulk population averages cannot distinguish neutral drift from active selection without single-cell variance trajectories.
