# PQG_Lean4 — Pure Lean 4 Formalization of Observer-First PQG Core Theorems

**Author:** Chandan Rai (December 2026)  
**Toolchain:** `leanprover/lean4:v4.14.0` (Zero Mathlib dependency, zero `sorry`, zero custom `axiom`s)

## Scope & Epistemic Discipline

This repository formalizes the **exact algebraic and structural theorems** underlying *Physics from Within: Observer-First Postulates, a Finite-Capacity Spectral Realisation, and Testable Consequences* (Paper 1). Every theorem is tagged honestly according to the `(A) / (B) / (C)` discipline:

| Module | Theorems Proved | Tag / Role |
| :--- | :--- | :--- |
| `PQG/Postulates.lean` | P1 Capacity multiplicativity (`totalCapacity (tensor A B) = totalCapacity A * totalCapacity B`), P2 Zero-Time Limit (`Π' = Π → Δτ = 0`), P3 Selective trace-lock idempotence, P4 Corollary Discharge geodesic cancellation & QRF overlap equivalence, P5 `(C, Φ)` four-regime partition | **(A)** Structural consequences of P0–P5 |
| `PQG/KreinClifford.lean` | Explicit 4×4 Gaussian-integer Lorentzian Clifford algebra `{γ^μ, γ^ν} = 2 η^{μν} I_4`, `γ_5` chirality, Krein self-adjointness `β (iγ^μ)† β = iγ^μ`, and **Krein Cross-Term Selection Theorem**: spatial cross-terms vanish identically (`μ = 1, 2, 3`) while the timelike cross-term (`μ = 0`) is strictly non-zero (`-2 γ^0 γ_5`) | **(A)/(C)** P2 preferred clock foliation inside `D_PQG† D_PQG` |
| `PQG/CenterToFactor.lean` | Finite-`N` Center-to-Factor collapse (`iff` theorem for all `K ≥ 1`): central diagonal operator commutes with cyclic clock shift `W_shift` iff it is scalar (`dim Z = 1`) | **(A)** Algebraic mechanism of P1 + P2 |
| `PQG/CCvSCovariance.lean` | Exact semigroup gauge covariance AND full non-commutative quadratic fluctuation decomposition `D + A_1 + J(A_1) + A_2 = U_ad D U_ad*` using ONLY zeroth-order `[a, J(b)] = 0` (no first-order condition) | **(B)/(C)** Exact Chamseddine–Connes–van Suijlekom identity |
| `PQG/StandardModelSelection.lean` | Exact integer-cleared cancellation of all 4 SM anomalies (`Grav²-Y`, `Y³`, `SU(2)²-Y`, `SU(3)²-Y`), chiral `H_P = 16` (`192`) vs `J`-doubled `H_F = 32` (`384`) capacity reconciliation, **unique global minimum** proof for `SU(3)×SU(2)×U(1)`, and `N_g = 3` from Kobayashi–Maskawa + QCD asymptotic freedom | **(B)/(C)** Finite-capacity SM & generation selection |
| `PQG/UnitarityAndPositivity.lean` | Exact denominator-cleared K-matrix unitarity `|q + i p|² = |q - i p|²` and optical theorem over `ℤ[i]`, **general `n`-point finite-list Cauchy–Schwarz EFT-hedron inequality** `(∑ w_i x_i)² ≤ (∑ w_i)(∑ w_i x_i²)` proved by induction for arbitrary finite spectral lists, and exact rational 4D Ashoke Sen coefficients | **(A)/(B)** Unitarity, spectral positivity & Sen rational checks |
| `PQG/ComparatorSpec.lean` & `PQG/AuditAll.lean` | Statement-verification manifest (`#check`) and exhaustive 34-theorem `#print axioms` audit | Verification & anti-cheat audit |

## Verification Status (10 December 2026)

`lake build` was executed from a clean tree (`.lake` and `lake-manifest.json` deleted) against `leanprover/lean4:v4.14.0` after two tactic-level fixes (zero theorem statements changed):

```bash
lake build
lake env lean PQG/AuditAll.lean
```

- **Build result:** `✔ [9/10] Built PQG` — `Build completed successfully.` (`0` errors, `0` warnings).
- **Tactic fixes applied:**
  1. `PQG/CCvSCovariance.lean` (`ccvs_quadratic_decomposition`): replaced `unfold A1 JA1 A2_exact D_fluct U_ad` with order-insensitive `simp only [A1, JA1, A2_exact, D_fluct, U_ad]`.
  2. `PQG/StandardModelSelection.lean` (`sm_unique_minimum_capacity_survivor`): added `have heq' : (Nc * Nc - 1 + (2 * 2 - 1) + 1) * (2 * 2 * (Nc + 1)) = 192 := by simpa only using heq` on the `Nc ≥ 4` branch so `omega` receives zeta-reduced terms.
- **Exhaustive 34-theorem axiom audit (`PQG/AuditAll.lean`, logged verbatim in `VERIFICATION.md`):**
  - `12/34` theorems depend on **no axioms at all** (including all three `ccvs_*` theorems, `sm_anomalies_cancel`, `sm_capacity_reconciliation`, and `sen_4d_exact_rational_table`).
  - `6/34` depend only on `[propext]`.
  - `16/34` depend only on `[propext, Quot.sound]`.
  - `0` `sorryAx`, `0` custom axioms, `0` `Classical.choice`, `0` `Lean.ofReduceBool`, `0` `Lean.trustCompiler`.

### What the Kernel Does and Does Not Confirm

The kernel confirms the algebra. It does not confirm that the algebra is the physical theory.

Four lemmas are true by definition rather than by physics and should not be cited as results: `zero_time_limit` (follows from the field `distSelfZero`), `corollary_discharge_iff` (integer subtraction), `observersAgree_refl/symm/trans` (pointwise equality), and `high_constraint_undisclosed_is_relativistic` (case split on `classifyRegime`).

The theorems carrying mathematical content are `capacity_multiplicative`, `center_collapses_to_factor_iff`, the four `Krein` results, the three `ccvs_*` results, `sm_unique_minimum_capacity_survivor`, and `eft_hedron_cauchy_schwarz_general` (an induction over arbitrary finite lists). Identification of phenomenological disclosure with structures such as `DisclosureAperture` and `ZerothOrderStarRing` lies outside Lean.
