#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

echo "=== [1/4] Lean 4 + Mathlib Formal Verification (25 headline theorems) ==="
(
  cd formal_verification
  PATH="/Users/vii/.elan/toolchains/leanprover--lean4---v4.34.0-rc1/bin:$PATH" lake build Research 2>&1 | tee audits/lake_build_audit.log
)

echo "=== [2/4] Independent Numerical Verification & Global Claims Audit ==="
uv run --with numpy --with sympy --with mpmath python scripts/verify_all_mathematics.py > execution_logs/reproduce_verify.log
uv run --with mpmath python scripts/audit_all_numerical_claims.py | tee execution_logs/numerical_audit.log

echo "=== [3/4] Automated Hypothesis & Regression Test Suite ==="
PYTHONPATH=. uv run --with pytest --with hypothesis --with numpy --with sympy --with mpmath pytest -v tests/test_property_based.py | tee execution_logs/pytest_hypothesis.log

echo "=== [4/4] Regenerate Figures & Compile LaTeX Manuscript ==="
uv run --with numpy --with matplotlib python scripts/generate_figures.py
(cd manuscript && tectonic manuscript.tex)

echo "=== ALL CHECKS AND DELIVERABLES REPRODUCED SUCCESSFULLY ==="
