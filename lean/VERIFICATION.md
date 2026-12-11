# Verification log, 10 December 2026

Toolchain: `leanprover/lean4:v4.14.0` (no Mathlib, clean tree with `.lake` and `lake-manifest.json` deleted first)

Summary:
- `lake build`: `✔ [9/10] Built PQG` — `Build completed successfully.` (`0` errors, `0` warnings)
- `lake env lean PQG/AuditAll.lean`: `34/34` theorems checked cleanly
  - `12` theorems depend on **no axioms at all**
  - `6` theorems depend only on `[propext]`
  - `16` theorems depend only on `[propext, Quot.sound]`
  - `0` `sorryAx`, `0` custom axioms, `0` `Classical.choice`, `0` `Lean.ofReduceBool`, `0` `Lean.trustCompiler`

```text
'PQG.sumFin_pos' depends on axioms: [propext, Quot.sound]
'PQG.sumFin_mul_const' depends on axioms: [propext]
'PQG.sumFin_const_mul' depends on axioms: [propext]
'PQG.totalCapacity_pos' depends on axioms: [propext, Quot.sound]
'PQG.capacity_multiplicative' depends on axioms: [propext, Quot.sound]
'PQG.zero_time_limit' does not depend on any axioms
'PQG.selective_lock_stable' does not depend on any axioms
'PQG.corollary_discharge_iff' depends on axioms: [propext, Quot.sound]
'PQG.observersAgree_refl' does not depend on any axioms
'PQG.observersAgree_symm' does not depend on any axioms
'PQG.observersAgree_trans' does not depend on any axioms
'PQG.high_constraint_undisclosed_is_relativistic' does not depend on any axioms
'PQG.shift_invariant_nat' depends on axioms: [propext]
'PQG.center_collapses_to_factor_iff' depends on axioms: [propext]
'PQG.ccvs_semigroup_composition' does not depend on any axioms
'PQG.ccvs_exact_gauge_covariance' does not depend on any axioms
'PQG.ccvs_quadratic_decomposition' does not depend on any axioms
'PQG.sm_anomalies_cancel' does not depend on any axioms
'PQG.sm_capacity_reconciliation' does not depend on any axioms
'PQG.sm_unique_minimum_capacity_survivor' depends on axioms: [propext, Quot.sound]
'PQG.three_generations_unique_minimum' depends on axioms: [propext, Quot.sound]
'PQG.kmatrix_unitarity_mod_sq' depends on axioms: [propext]
'PQG.kmatrix_optical_theorem_exact' depends on axioms: [propext]
'PQG.sq_nonneg' depends on axioms: [propext, Quot.sound]
'PQG.sumSqDiff_nonneg' depends on axioms: [propext, Quot.sound]
'PQG.term_sq_diff_expand' depends on axioms: [propext, Quot.sound]
'PQG.sumSqDiff_eq_quad' depends on axioms: [propext, Quot.sound]
'PQG.cs_step_identity' depends on axioms: [propext, Quot.sound]
'PQG.eft_hedron_cauchy_schwarz_general' depends on axioms: [propext, Quot.sound]
'PQG.sen_4d_exact_rational_table' does not depend on any axioms
'PQG.Krein.clifford_lorentzian_metric' depends on axioms: [propext, Quot.sound]
'PQG.Krein.chirality_and_krein_properties' depends on axioms: [propext, Quot.sound]
'PQG.Krein.krein_self_adjoint_dirac' depends on axioms: [propext, Quot.sound]
'PQG.Krein.krein_cross_term_selects_time' depends on axioms: [propext, Quot.sound]
```
