#!/usr/bin/env python3
"""
Master Test Runner for PQG (Phenomenological Quantum Gravity) Verification Suite.
Executes all 6 physics, algebraic, cosmological, and Negative Ledger test modules.
"""
import sys
import unittest
from pathlib import Path


def main() -> int:
    tests_dir = Path(__file__).resolve().parent
    loader = unittest.TestLoader()
    suite = loader.discover(start_dir=str(tests_dir), pattern="test_*.py")
    runner = unittest.TextTestRunner(verbosity=2)
    result = runner.run(suite)
    print("\n" + "=" * 72)
    print(f"PQG PYTHON VERIFICATION SUMMARY: "
          f"run={result.testsRun}, failures={len(result.failures)}, errors={len(result.errors)}")
    print("=" * 72)
    return 0 if result.wasSuccessful() else 1


if __name__ == "__main__":
    sys.exit(main())
