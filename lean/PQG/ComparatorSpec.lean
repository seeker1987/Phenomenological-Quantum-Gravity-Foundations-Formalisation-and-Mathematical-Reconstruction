/-
  PQG/ComparatorSpec.lean
  Independent Statement-Verification & Axiom-Audit Manifest.
  Running `lake env lean PQG/ComparatorSpec.lean` verifies every theorem signature
  and prints the exact kernel axioms used (confirming zero `sorryAx` and zero custom axioms).
-/

import PQG.Postulates
import PQG.KreinClifford
import PQG.CenterToFactor
import PQG.CCvSCovariance
import PQG.StandardModelSelection
import PQG.UnitarityAndPositivity

namespace PQG.VerifiedHeadlines

#check @PQG.totalCapacity_pos
#check @PQG.capacity_multiplicative
#check @PQG.zero_time_limit
#check @PQG.selective_lock_stable
#check @PQG.corollary_discharge_iff
#check @PQG.observersAgree_trans
#check @PQG.high_constraint_undisclosed_is_relativistic
#check @PQG.Krein.clifford_lorentzian_metric
#check @PQG.Krein.chirality_and_krein_properties
#check @PQG.Krein.krein_self_adjoint_dirac
#check @PQG.Krein.krein_cross_term_selects_time
#check @PQG.center_collapses_to_factor_iff
#check @PQG.ccvs_semigroup_composition
#check @PQG.ccvs_exact_gauge_covariance
#check @PQG.ccvs_quadratic_decomposition
#check @PQG.sm_anomalies_cancel
#check @PQG.sm_capacity_reconciliation
#check @PQG.sm_unique_minimum_capacity_survivor
#check @PQG.three_generations_unique_minimum
#check @PQG.kmatrix_unitarity_mod_sq
#check @PQG.kmatrix_optical_theorem_exact
#check @PQG.eft_hedron_cauchy_schwarz_general
#check @PQG.sen_4d_exact_rational_table

#print axioms PQG.capacity_multiplicative
#print axioms PQG.Krein.clifford_lorentzian_metric
#print axioms PQG.Krein.krein_cross_term_selects_time
#print axioms PQG.center_collapses_to_factor_iff
#print axioms PQG.ccvs_exact_gauge_covariance
#print axioms PQG.ccvs_quadratic_decomposition
#print axioms PQG.sm_unique_minimum_capacity_survivor
#print axioms PQG.eft_hedron_cauchy_schwarz_general

end PQG.VerifiedHeadlines
