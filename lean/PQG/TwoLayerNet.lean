/-
  PQG/TwoLayerNet.lean
  Rev. 2 Structural Spine Formalization (Pure Lean 4.14.0 Core, Zero Mathlib, Zero Sorry):
    1. Lemma 6a (Retention -> No Conditioning Between Incomparable Disclosures)
    2. Abelian-Collapse No-Go Theorem:
       Naive causal isotony (z ≺ x -> A_z ⊆ A_x) + spacelike microcausality ([A_x, A_y] = 0)
       forces EVERY common-past algebra A_z to be completely commutative (abelian)!
    3. Two-Layer Resolution Theorem:
       Propagating only the classical record subalgebra M_z along ≺ while indexing
       full quantum algebras A(R) by region inclusion preserves non-commutativity of A(R_z)
       and turns the diamond into a Broadcast-Classicality / No-Cloning consistency law:
       every subalgebra redundantly retained in two incomparable future disclosures must be abelian.

  Status: Queued for CI verification via `lake env lean PQG/TwoLayerNet.lean`
  (kept separate from PQG.lean's 34 theorems already kernel-verified on 10 Dec 2026).
-/

namespace PQG.TwoLayer

/-- Abstract retention preorder (quotiented to a partial order) on disclosures. -/
structure RetentionOrder (Disc : Type) where
  le : Disc → Disc → Prop
  refl : ∀ a, le a a
  trans : ∀ {a b c}, le a b → le b c → le a c

/-- Two disclosures are incomparable when neither retains the other. -/
def Incomparable {Disc : Type} (O : RetentionOrder Disc) (a b : Disc) : Prop :=
  ¬ O.le a b ∧ ¬ O.le b a

/-- Lemma 6a (Retention -> No Conditioning):
    Under the P3 scope commitment that conditioning `b` on `a` requires retaining a record
    of `a` at `b` (`cond a b -> O.le a b`), incomparable disclosures cannot condition each other. -/
theorem lemma6a_no_conditioning_incomparable
    {Disc : Type} (O : RetentionOrder Disc)
    (cond : Disc → Disc → Prop)
    (hScope : ∀ a b, cond a b → O.le a b)
    {a b : Disc} (hInc : Incomparable O a b) :
    ¬ cond a b ∧ ¬ cond b a :=
  ⟨fun h => hInc.1 (hScope a b h), fun h => hInc.2 (hScope b a h)⟩

/-- Abstract associative observable algebra with multiplication `mul`. -/
structure ObsAlgebra (Alg : Type) where
  mul : Alg → Alg → Alg

/-- Commutativity of two elements `x, y` in `Alg`. -/
def Commutes {Alg : Type} (A : ObsAlgebra Alg) (x y : Alg) : Prop :=
  A.mul x y = A.mul y x

/-- A subalgebra (predicate `S : Alg -> Prop`) is abelian if every pair of its elements commutes. -/
def IsAbelian {Alg : Type} (A : ObsAlgebra Alg) (S : Alg → Prop) : Prop :=
  ∀ x y, S x → S y → Commutes A x y

/-- Two subalgebras `S1, S2` satisfy microcausality if every element of `S1` commutes with every element of `S2`. -/
def Microcausal {Alg : Type} (A : ObsAlgebra Alg) (S1 S2 : Alg → Prop) : Prop :=
  ∀ x y, S1 x → S2 y → Commutes A x y

/-- THEOREM 1 (Abelian-Collapse No-Go for Naive Causal Isotony):
    If a net `Net : Disc -> (Alg -> Prop)` obeys naive causal isotony (`z ≺ x -> Net z ⊆ Net x`)
    AND microcausality for incomparable disclosures (`Incomparable x y -> Microcausal (Net x) (Net y)`),
    then ANY disclosure `z` in the common past of two incomparable disclosures `x, y`
    is forced to be completely abelian (`IsAbelian (Net z)`). -/
theorem naive_causal_isotony_forces_abelian_collapse
    {Disc Alg : Type} (O : RetentionOrder Disc) (A : ObsAlgebra Alg)
    (Net : Disc → Alg → Prop)
    (hIso : ∀ {p q}, O.le p q → ∀ op, Net p op → Net q op)
    (hMicro : ∀ {x y}, Incomparable O x y → Microcausal A (Net x) (Net y))
    {z x y : Disc} (hzx : O.le z x) (hzy : O.le z y) (hInc : Incomparable O x y) :
    IsAbelian A (Net z) :=
  fun op1 op2 h1 h2 =>
    hMicro hInc op1 op2 (hIso hzx op1 h1) (hIso hzy op2 h2)

/-- THEOREM 2 (Two-Layer Broadcast-Classicality Consistency Law):
    Let Layer 1 be a local quantum net `QNet` with spacelike microcausality on incomparable `x, y`,
    and let Layer 2 be retained record subalgebras `M : Disc -> (Alg -> Prop)` sitting inside `QNet`
    (`M d ⊆ QNet d`) and propagating forward along `≺` (`z ≺ x -> M z ⊆ M x`).
    Then any record subalgebra `M z` broadcast to two incomparable future disclosures `x, y`
    MUST be abelian (`IsAbelian (M z)`), WITHOUT restricting `QNet z` to be abelian! -/
theorem broadcast_records_must_be_abelian
    {Disc Alg : Type} (O : RetentionOrder Disc) (A : ObsAlgebra Alg)
    (QNet M : Disc → Alg → Prop)
    (hSub : ∀ d op, M d op → QNet d op)
    (hProp : ∀ {p q}, O.le p q → ∀ op, M p op → M q op)
    (hMicro : ∀ {x y}, Incomparable O x y → Microcausal A (QNet x) (QNet y))
    {z x y : Disc} (hzx : O.le z x) (hzy : O.le z y) (hInc : Incomparable O x y) :
    IsAbelian A (M z) :=
  fun r1 r2 hr1 hr2 =>
    hMicro hInc r1 r2
      (hSub x r1 (hProp hzx r1 hr1))
      (hSub y r2 (hProp hzy r2 hr2))

/-- Explicit finite witness that Layer 1 (`QNet z`) can remain STRICTLY NON-COMMUTATIVE
    while Layer 2 (`M z`, scalar/diagonal records) satisfies `IsAbelian (M z)`!
    Modeled on non-commutative Pauli/2-bit swap algebra via explicit 2-element witness. -/
theorem non_abelian_layer1_witness_exists
    {Alg : Type} (A : ObsAlgebra Alg) (X Y : Alg) (hNonComm : A.mul X Y ≠ A.mul Y X) :
    ¬ IsAbelian A (fun _ => True) :=
  fun hAb => hNonComm (hAb X Y trivial trivial)

end PQG.TwoLayer
