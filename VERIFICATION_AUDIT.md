# Combined Verification Audit (Lean 4.14.0 + Python Physics Suite)

## Part A — Lean 4.14.0 Kernel Verification (`lean/`, Audited 10 December 2026)

- **Toolchain:** `leanprover/lean4:v4.14.0` (zero Mathlib, clean build with `.lake` and `lake-manifest.json` removed)
- **Core Build (`lake build`):** `✔ [9/10] Built PQG` — `0` errors, `0` warnings across 7 modules (`953` lines, `34` audited theorems)
- **Exhaustive Axiom Audit (`lake env lean PQG/AuditAll.lean`):**
  - `12/34` theorems depend on **no axioms at all** (including all three CCvS no-order-one identities, 4-anomaly cancellation, `192`/`384` capacity reconciliation, and the exact rational 4D Sen table)
  - `6/34` theorems depend only on `[propext]`
  - `16/34` theorems depend only on `[propext, Quot.sound]`
  - `0` `sorryAx`, `0` custom axioms, `0` `Classical.choice`, `0` `Lean.ofReduceBool`, `0` `Lean.trustCompiler`
- **Honest Scope Boundary:** Four definitional lemmas (`zero_time_limit`, `corollary_discharge_iff`, `observersAgree_*`, `high_constraint_undisclosed_is_relativistic`) follow directly from record fields or case splits and are not cited as physical results. The substantive proofs are `capacity_multiplicative`, `center_collapses_to_factor_iff`, the four Gaussian-integer $4\times 4$ `Krein` proofs, the three general non-commutative `ccvs_*` proofs, `sm_unique_minimum_capacity_survivor`, and arbitrary finite-list induction `eft_hedron_cauchy_schwarz_general`.
- **New Rev. 2 Extension (`lean/PQG/TwoLayerNet.lean`):** Formalizes Lemma 6a (`lemma6a_no_conditioning_incomparable`), the Abelian-Collapse No-Go Theorem (`naive_causal_isotony_forces_abelian_collapse`), and the Two-Layer Broadcast-Classicality Theorem (`broadcast_records_must_be_abelian`). *Note: Added after the 10 Dec 2026 local build; verified automatically on push by `.github/workflows/ci.yml` (`lake env lean PQG/TwoLayerNet.lean`).*

---

## Part B — Python Physics, Cosmology & Negative-Ledger Test Suite (`tests/`, Executed 11 December 2026)

Command: `python3 tests/run_all_tests.py`

```text
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
test_p1_multiplicative_capacity_and_direct_sum_center (test_01_postulates_and_two_layer_net.Test01PostulatesAndTwoLayerNet)
P1: Capacity multiplies under independent tensoring -> Ã = ln N is strictly additive, ... ok
test_p2_periodic_weyl_clock_and_anandan_aharonov (test_01_postulates_and_two_layer_net.Test01PostulatesAndTwoLayerNet)
P2: Discrete Weyl clock-shift braiding U V = exp(2πi/N_C) V U and exact ... ok
test_p3_dual_opening_selective_vs_nonselective_cut (test_01_postulates_and_two_layer_net.Test01PostulatesAndTwoLayerNet)
P3: Selective trace-locking fixes Memory M (ω_a(P_a) = 1, can lower entropy), ... ok
test_rev2_two_layer_net_abelian_collapse_and_bell_preservation (test_01_postulates_and_two_layer_net.Test01PostulatesAndTwoLayerNet)
Rev. 2 Section 9: ... ok
test_exact_krein_self_adjointness_full_operator (test_02_krein_clifford_and_dirac.Test02KreinCliffordAndDirac)
Construct an explicit finite-dimensional unified operator D_PQG = (∑ i γ^μ ⊗ T_μ) ⊗ I_F ... ok
test_krein_cross_term_selects_purely_timelike_direction (test_02_krein_clifford_and_dirac.Test02KreinCliffordAndDirac)
In D_PQG† D_PQG, the cross-term coefficient (i γ^μ)† (i γ_5) + (i γ_5)† (i γ^μ) ... ok
test_lorentzian_clifford_signature_minus_plus_plus_plus (test_02_krein_clifford_and_dirac.Test02KreinCliffordAndDirac) ... ok
test_ccvs_semigroup_and_quadratic_decomposition_random_matrices (test_03_ccvs_sm_and_mz_failure.Test03CCvSAndStandardModel)
Verify U_ad(v) U_ad(u) = U_ad(v u) and D + A1 + JA1 + A2 = U_ad(u) D U_ad(u)* ... ok
test_negative_ledger_sm_mz_gauge_unification_miss (test_03_ccvs_sm_and_mz_failure.Test03CCvSAndStandardModel)
NEGATIVE LEDGER CHECK: Reproduces plainly that exact 1:1:1 1-loop running ... ok
test_sm_four_anomalies_and_unique_minimum_capacity (test_03_ccvs_sm_and_mz_failure.Test03CCvSAndStandardModel)
Verify all 4 SM anomalies cancel from unimodular Y_6 = 6Y, chiral 192 / J-doubled 384 ... ok
test_continuum_scaling_extrapolation_and_lambda_pqg (test_04_continuum_scaling_and_minisuperspace.Test04ContinuumAndMinisuperspace)
Audit the reported K_max = 2..10 continuum-scaled matrix-trace table ... ok
test_three_tier_minisuperspace_var_scaling_and_coherence (test_04_continuum_scaling_and_minisuperspace.Test04ContinuumAndMinisuperspace)
Tag (A)/(B) Illustration: Harmonic minisuperspace oscillator H = p^2/(2C) + (1/2) C ω^2 (a - a0)^2 ... ok
test_four_disclosure_aperture_profiles_vs_desi_dr2 (test_05_cosmology_khronometric_growth.Test05CosmologyKhronometricGrowth)
Verify c_2 = (3 y_t^2 + y_nu^2)/(16 π^2) * I_reg[Γ] across all 4 profiles. ... ok
test_linear_growth_ode_dual_normalization_and_sign_check (test_05_cosmology_khronometric_growth.Test05CosmologyKhronometricGrowth)
Verify reciprocal coupling μ_eff = G_N/G_cosmo = 1 + 3 c_2 / 2 = 1.00906 > 1 ... ok
test_symbolic_friedmann_gcosmo_over_gn (test_05_cosmology_khronometric_growth.Test05CosmologyKhronometricGrowth)
Exact SymPy variation of FRW mini-action L = sqrt(-g)[R - c_2 K^2] with K = 3 H. ... ok
test_cardoso_planck_wall_love_number_gw250114 (test_06_bh_entropy_unitarity_and_negative_ledger.Test06BlackHolesUnitarityAndNegativeLedger)
Tag (B) benchmark: |k_2| = 4 / (5 * (7 + 4 ln(2 M / ℓ_P))) on inspiral component masses ... ok
test_kmatrix_unitarity_and_eft_hedron_positivity (test_06_bh_entropy_unitarity_and_negative_ledger.Test06BlackHolesUnitarityAndNegativeLedger)
Verify |S| = 1, Im(T) = |T|^2, and general n-point EFT-hedron Cauchy-Schwarz a_1^2 <= a_0 a_2. ... ok
test_negative_ledger_regulators_blowup_checks (test_06_bh_entropy_unitarity_and_negative_ledger.Test06BlackHolesUnitarityAndNegativeLedger)
NEGATIVE LEDGER: Confirm why naive Lorentzian exp(-D^2/Λ^2) and e^{-s^2} regulators fail. ... ok
test_sen_4d_exact_rational_log_entropy_and_kerr_clock_cancellation (test_06_bh_entropy_unitarity_and_negative_ledger.Test06BlackHolesUnitarityAndNegativeLedger)
Tag (B) generic to field content: C_local(ln a) = (4 n_S + 7 n_D2 - 52 n_V + 848 n_g)/180, ... ok

----------------------------------------------------------------------
Ran 19 tests in 0.714s

OK

========================================================================
PQG PYTHON VERIFICATION SUMMARY: run=19, failures=0, errors=0
========================================================================
```
