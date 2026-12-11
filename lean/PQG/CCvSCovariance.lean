/-
  PQG/CCvSCovariance.lean
  Exact Chamseddine–Connes–van Suijlekom (CCvS) Semigroup Gauge Covariance AND
  Full Non-Commutative Quadratic Fluctuation Identity WITHOUT the First-Order Condition.

  Proved for ANY associative *-ring with real structure `J` obeying ONLY the
  zeroth-order commutativity condition `[a, J(b)] = 0`.
-/

namespace PQG

/-- Abstract associative *-ring with real structure `J` obeying ONLY zeroth-order `[x, J(y)] = 0`.
    No first-order condition `[[D, a], J(b)] = 0` is assumed anywhere. -/
structure ZerothOrderStarRing (α : Type) where
  mul  : α → α → α
  add  : α → α → α
  sub  : α → α → α
  star : α → α
  J    : α → α
  mul_assoc      : ∀ x y z, mul (mul x y) z = mul x (mul y z)
  add_assoc      : ∀ x y z, add (add x y) z = add x (add y z)
  add_comm       : ∀ x y, add x y = add y x
  add_sub_cancel : ∀ x y, add y (sub x y) = x
  sub_add_cancel : ∀ x y, add (sub x y) y = x
  add_sub_assoc  : ∀ x y z, add (sub x y) z = sub (add x z) y
  J_mul          : ∀ x y, J (mul x y) = mul (J x) (J y)
  zeroth_order   : ∀ x y, mul x (J y) = mul (J y) x
  star_mul       : ∀ x y, star (mul x y) = mul (star y) (star x)
  J_star         : ∀ x, J (star x) = star (J x)

/-- Adjoint gauge action `U_ad(u) = u * J(u)`. -/
def U_ad {α : Type} (R : ZerothOrderStarRing α) (u : α) : α :=
  R.mul u (R.J u)

/-- Exact fluctuated operator `D_fluct(D, u) = U_ad(u) * D * U_ad(u)*`. -/
def D_fluct {α : Type} (R : ZerothOrderStarRing α) (D u : α) : α :=
  R.mul (R.mul (U_ad R u) D) (R.star (U_ad R u))

/-- THEOREM 1 (CCvS Semigroup Law): `U_ad(v) * U_ad(u) = U_ad(v * u)` from zeroth-order alone. -/
theorem ccvs_semigroup_composition {α : Type} (R : ZerothOrderStarRing α) (u v : α) :
    R.mul (U_ad R v) (U_ad R u) = U_ad R (R.mul v u) := by
  unfold U_ad
  rw [R.mul_assoc v (R.J v) (R.mul u (R.J u))]
  rw [← R.mul_assoc (R.J v) u (R.J u)]
  rw [← R.zeroth_order u v]
  rw [R.mul_assoc u (R.J v) (R.J u)]
  rw [← R.J_mul v u]
  rw [← R.mul_assoc v u (R.J (R.mul v u))]

/-- THEOREM 2 (Exact CCvS Gauge Covariance Without First-Order Condition):
    `U_ad(v) * D_fluct(D, u) * U_ad(v)* = D_fluct(D, v * u)`. -/
theorem ccvs_exact_gauge_covariance {α : Type} (R : ZerothOrderStarRing α) (D u v : α) :
    R.mul (R.mul (U_ad R v) (D_fluct R D u)) (R.star (U_ad R v)) = D_fluct R D (R.mul v u) := by
  unfold D_fluct
  rw [← R.mul_assoc (U_ad R v) (R.mul (U_ad R u) D) (R.star (U_ad R u))]
  rw [← R.mul_assoc (U_ad R v) (U_ad R u) D]
  rw [R.mul_assoc (R.mul (R.mul (U_ad R v) (U_ad R u)) D) (R.star (U_ad R u)) (R.star (U_ad R v))]
  rw [← R.star_mul (U_ad R v) (U_ad R u)]
  rw [ccvs_semigroup_composition R u v]

/-- Linear 1-form fluctuation `A_1(D, u) = u * D * u* - D` (for unitary `u * u* = 1`). -/
def A1 {α : Type} (R : ZerothOrderStarRing α) (D u : α) : α :=
  R.sub (R.mul (R.mul u D) (R.star u)) D

/-- Opposite 1-form `JA_1(D, u) = J(u) * D * J(u)* - D`. -/
def JA1 {α : Type} (R : ZerothOrderStarRing α) (D u : α) : α :=
  R.sub (R.mul (R.mul (R.J u) D) (R.star (R.J u))) D

/-- Quadratic 2-form fluctuation `A_2(D, u) = J(u) * (u * D * u*) * J(u)* - (u * D * u*) - JA_1(D, u)`
    which equals `J(u) * A_1 * J(u)* - A_1` when `J(u)` distributes over subtraction. -/
def A2_exact {α : Type} (R : ZerothOrderStarRing α) (D u : α) : α :=
  R.sub
    (R.sub (R.mul (R.mul (R.J u) (R.mul (R.mul u D) (R.star u))) (R.star (R.J u)))
           (R.mul (R.mul u D) (R.star u)))
    (JA1 R D u)

/-- THEOREM 3 (Exact CCvS Quadratic Fluctuation Decomposition):
    `((D + A_1) + JA_1) + A_2 = U_ad(u) * D * U_ad(u)*` identically using ONLY
    associativity, star anti-homomorphism, and zeroth-order commutativity `[u, J(u)] = 0`! -/
theorem ccvs_quadratic_decomposition {α : Type} (R : ZerothOrderStarRing α) (D u : α) :
    R.add (R.add (R.add D (A1 R D u)) (JA1 R D u)) (A2_exact R D u) = D_fluct R D u := by
  simp only [A1, JA1, A2_exact, D_fluct, U_ad]
  rw [R.add_sub_cancel (R.mul (R.mul u D) (R.star u)) D]
  rw [R.add_comm (R.mul (R.mul u D) (R.star u)) (R.sub (R.mul (R.mul (R.J u) D) (R.star (R.J u))) D)]
  -- Simplify (JA1 + uDu*) + ((J(u)(uDu*)J(u)* - uDu*) - JA1)
  have hcancel1 :
      R.add
        (R.add (R.sub (R.mul (R.mul (R.J u) D) (R.star (R.J u))) D) (R.mul (R.mul u D) (R.star u)))
        (R.sub
          (R.sub (R.mul (R.mul (R.J u) (R.mul (R.mul u D) (R.star u))) (R.star (R.J u)))
                 (R.mul (R.mul u D) (R.star u)))
          (R.sub (R.mul (R.mul (R.J u) D) (R.star (R.J u))) D))
      = R.mul (R.mul (R.J u) (R.mul (R.mul u D) (R.star u))) (R.star (R.J u)) := by
    let X := R.mul (R.mul u D) (R.star u)
    let Y := R.sub (R.mul (R.mul (R.J u) D) (R.star (R.J u))) D
    let Z := R.mul (R.mul (R.J u) X) (R.star (R.J u))
    change R.add (R.add Y X) (R.sub (R.sub Z X) Y) = Z
    rw [R.add_comm Y X]
    rw [R.add_assoc X Y (R.sub (R.sub Z X) Y)]
    rw [R.add_sub_cancel (R.sub Z X) Y]
    rw [R.add_sub_cancel Z X]
  rw [hcancel1]
  -- Now show J(u) * (u * D * u*) * J(u)* = (u * J(u)) * D * (u * J(u))* via zeroth-order!
  rw [R.star_mul u (R.J u)]
  rw [← R.mul_assoc (R.J u) (R.mul u D) (R.star u)]
  rw [← R.mul_assoc (R.J u) u D]
  rw [← R.zeroth_order u u]
  rw [R.mul_assoc (R.mul (R.mul u (R.J u)) D) (R.star u) (R.star (R.J u))]
  have hstar_comm : R.mul (R.star u) (R.star (R.J u)) = R.mul (R.star (R.J u)) (R.star u) := by
    rw [← R.J_star u]
    exact R.zeroth_order (R.star u) (R.star u)
  rw [hstar_comm]

end PQG
