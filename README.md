# Phenomenological Quantum Gravity

Chandan Rai, December 2026.

This repository holds one paper and the apparatus behind it: a Lean 4 formalisation of the algebraic
core of the derivation, a Python suite that runs the physics and the cosmology, and the negative
ledger of what does not work. The paper starts from what a finite, situated observer can disclose and
derives quantum field theory and gravitation as two regimes of one structure, on nine hypotheses it
states rather than derives.

## How the results are tagged

Every result carries one of three tags. (A) is true by construction: definitions, identities, and
consequences of the postulates. (B) is generic to any theory with this field content, so it shares
the standard general-relativity, quantum-field-theory, non-commutative-geometry and Planck-wall
benchmarks. (C) is new and specific to this framework, and carries a falsification criterion. Only
(C) results belong in an abstract.

Nothing here is scored, and no completeness figure is claimed. What fails is written down in
`NEGATIVE_LEDGER.md`.

## What runs

The Lean library is 34 audited theorems against Lean 4.14.0 with no Mathlib, no `sorry` and no custom
axioms. The build is clean with no errors and no warnings. The axiom audit prints, for each theorem,
either no axioms at all (12 of them), `propext` alone (6), or `propext` and `Quot.sound` (16), which
are Lean's own kernel axioms. `lean/PQG/TwoLayerNet.lean` carries the Rev. 2 result: naive causal isotony
together with microcausality forces abelian collapse, which is why the formalisation separates the
non-commutative region-inclusion algebra from the broadcastable classical records.

The Python suite is 19 tests in six modules, all passing. It covers the internal Weyl clock and the
dual-opening memory/entropy cut, Bell CHSH at 2 sqrt 2, the 4x4 Krein Clifford algebra and its
timelike cross-term, the Chamseddine-Connes-van Suijlekom covariance without a first-order
condition, Standard Model anomaly cancellation with the 192/384 capacity uniqueness and three
generations, continuum scaling to `K_max = 10`, the khronometric growth equation in SymPy and SciPy,
the exact four-dimensional Sen table, and the reproductions behind the negative ledger.

## The cosmological prediction

The Krein clock beta = i gamma^0 induces a one-loop stiffness `c_2 = +0.00604` for the KMS aperture,
which gives `G_cosmo/G_N = 0.99102`, or 0.39 sigma against DESI DR2 plus CMB. The reciprocal coupling
entering the Poisson equation is `mu = G_N/G_cosmo = 1.00906`, and it enhances growth: at `z = 0.5`
the change in `f sigma_8` is +4.10 per cent at fixed primordial amplitude and +0.40 per cent at fixed
`sigma_8(0)`. The fixed-`sigma_8` figure is the one that cannot be absorbed into the amplitude, and
the paper quotes it as the framework's signature. At 0.40 per cent it is far below the noise of
current or near-term redshift-space data, which the paper states plainly.

The falsifier is Euclid with DESI DR3 finding `G_cosmo >= G_N`, or suppressed growth, at more than
3 sigma.

## Licensing

The code is released under the MIT licence: the Lean 4 files under `lean/`, the Python tests under
`tests/`, and the notebook. The paper text and figures under `paper/` are the author's copyright, all
rights reserved. `LICENSE` states both; GitHub reports the combination as "Other" because the
carve-out is not a licence it recognises.

## Running it

```bash
pip install -r requirements.txt
python3 tests/run_all_tests.py
```

```bash
cd lean
lake build
lake env lean PQG/ComparatorSpec.lean
lake env lean PQG/AuditAll.lean
lake env lean PQG/TwoLayerNet.lean
```

The paper is in `paper/`, with its LaTeX source, and two companion papers in `paper/related/`. The
first of those is the Rev. 2 derivation in seven steps; the second is the research programme it sits
inside.

## What is in the repository

`tests/` holds the six test modules and the master runner, unmodified. `lean/` holds the formalisation
and its own README and verification log. `paper/` holds the paper and its source. `results/` carries
the cosmology tables as printed, with the baseline they use. `OPEN-PREMISES.md` collects the nine
hypotheses in one page, and `NEGATIVE_LEDGER.md` and `VERIFICATION_AUDIT.md` record what fails and
what was actually run.

`CITATION.cff` and `LICENSE` are at the root. The code is MIT; the paper text is the author's
copyright.

## Where the numbers came from

The cosmology tables in the paper are produced by
`tests/test_05_cosmology_khronometric_growth.py`, which integrates the growth equation with
`Omega_m = 0.315`, `sigma_8(0) = 0.8111` and `mu` applied from recombination. Two errata in the
paper record corrections to earlier drafts: a sign error in the growth factor, which turned a
reported suppression into an enhancement, and a baseline mismatch between the fixed-amplitude
figures and this code. Both are stated in full in the acknowledgements of the paper, with the old and
new values.
