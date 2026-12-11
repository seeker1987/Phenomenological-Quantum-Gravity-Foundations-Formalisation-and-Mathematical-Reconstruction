/-
  PQG/Postulates.lean
  Formal structural consequences of Observer-First Postulates P0–P5 (Paper 1).
  Pure Lean 4.14.0 core Init (zero Mathlib, zero sorry, zero custom axioms).
-/

namespace PQG

/-- Recursive sum of a function `f : Fin n → Nat`, independent of `List.finRange` versions. -/
def sumFin : {n : Nat} → (Fin n → Nat) → Nat
  | 0, _     => 0
  | n + 1, f => sumFin (fun i : Fin n => f i.castSucc) + f ⟨n, Nat.lt_succ_self n⟩

theorem sumFin_pos : {n : Nat} → (f : Fin n → Nat) → n > 0 → (∀ i, f i > 0) → sumFin f > 0
  | 0, _, h0, _ => False.elim (Nat.lt_irrefl 0 h0)
  | n + 1, f, _, hpos => by
    unfold sumFin
    have hlast : f ⟨n, Nat.lt_succ_self n⟩ > 0 := hpos ⟨n, Nat.lt_succ_self n⟩
    omega

theorem sumFin_mul_const : {n : Nat} → (f : Fin n → Nat) → (c : Nat) →
    sumFin (fun i => f i * c) = sumFin f * c
  | 0, _, _ => by simp [sumFin]
  | n + 1, f, c => by
    unfold sumFin
    rw [sumFin_mul_const (fun i : Fin n => f i.castSucc) c]
    rw [Nat.add_mul]

theorem sumFin_const_mul : {n : Nat} → (c : Nat) → (f : Fin n → Nat) →
    sumFin (fun i => c * f i) = c * sumFin f
  | 0, _, _ => by simp [sumFin]
  | n + 1, c, f => by
    unfold sumFin
    rw [sumFin_const_mul c (fun i : Fin n => f i.castSucc)]
    rw [Nat.mul_add]

/-- P1 (Finite Capacity): A finite-dimensional direct-sum disclosure algebra
    `A_O ≅ ⊕_{k=0}^{K-1} M_{n_k}(ℂ)` with `N_O = ∑_k n_k < ∞` and periodic clock `N_C ≥ 2`.
    Smuggles in zero background metric, zero `G`, and zero external time `t`. -/
structure DisclosureAperture where
  numSectors : Nat
  sectorsPos : numSectors > 0
  blockDim : Fin numSectors → Nat
  blockPos : ∀ k, blockDim k > 0
  clockCapacity : Nat
  clockPos : clockCapacity ≥ 2

/-- Total finite Hilbert-space capacity `N_O = ∑_k n_k`. -/
def totalCapacity (A : DisclosureAperture) : Nat :=
  sumFin A.blockDim

/-- Theorem (P1 Positivity): Every valid disclosure aperture has strictly positive finite capacity. -/
theorem totalCapacity_pos (A : DisclosureAperture) : totalCapacity A > 0 :=
  sumFin_pos A.blockDim A.sectorsPos A.blockPos

/-- Product capacity of two independent disclosure apertures `A` and `B`:
    `∑_i (∑_j n_i * m_j) = (∑_i n_i) * (∑_j m_j)`.
    Taking `ln` immediately yields additivity of pre-geometric relational area `Ã = ln N_O` (P1). -/
def tensorCapacity (A B : DisclosureAperture) : Nat :=
  sumFin (fun i : Fin A.numSectors => sumFin (fun j : Fin B.numSectors => A.blockDim i * B.blockDim j))

theorem capacity_multiplicative (A B : DisclosureAperture) :
    tensorCapacity A B = totalCapacity A * totalCapacity B := by
  unfold tensorCapacity totalCapacity
  have hinner : (fun i : Fin A.numSectors =>
      sumFin (fun j : Fin B.numSectors => A.blockDim i * B.blockDim j))
      = (fun i : Fin A.numSectors => A.blockDim i * sumFin B.blockDim) := by
    funext i
    exact sumFin_const_mul (A.blockDim i) B.blockDim
  rw [hinner]
  exact sumFin_mul_const A.blockDim (sumFin B.blockDim)

/-- P2 (Internal Time & Zero-Time Limit): Abstract aggregate update `Π ↦ Π'`
    measured by an intrinsic step distance `stepDist` without external time `t`. -/
structure AggregateUpdate (State : Type) where
  before : State
  after  : State
  stepDist : State → State → Nat
  distSelfZero : ∀ s, stepDist s s = 0

/-- Theorem (P2 Zero-Time Limit): Whenever contact leaves the aggregate invariant (`Π' = Π`),
    endogenous proper duration vanishes identically (`Δτ = 0`). -/
theorem zero_time_limit {State : Type} (u : AggregateUpdate State)
    (h_inv : u.after = u.before) : u.stepDist u.before u.after = 0 := by
  rw [h_inv]
  exact u.distSelfZero u.before

/-- P3 (Graded Disclosure): Abstract selective projective trace-lock operator `P` (`P² = P`)
    and graded channel endpoint behavior (`Φ = 0` preserves coherence, `Φ = 1` dephases). -/
structure SelectiveLock (Alg : Type) where
  mul : Alg → Alg → Alg
  proj : Alg
  idempotent : mul proj proj = proj
  mul_assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z)

/-- Theorem (P3 Memory Trace-Lock Stability): Applying a selective contact projection `P` twice
    leaves any locked observable `P X P` strictly invariant (determinate past memory `M`). -/
theorem selective_lock_stable {Alg : Type} (L : SelectiveLock Alg) (X : Alg) :
    L.mul L.proj (L.mul (L.mul L.proj (L.mul X L.proj)) L.proj)
      = L.mul L.proj (L.mul X L.proj) := by
  rw [L.mul_assoc L.proj (L.mul X L.proj) L.proj]
  rw [← L.mul_assoc L.proj L.proj (L.mul (L.mul X L.proj) L.proj)]
  rw [L.idempotent]
  rw [L.mul_assoc X L.proj L.proj]
  rw [L.idempotent]

/-- P4 (Standpoint Transformation — Corollary Discharge): External residual shift
    `Δ_ext = Δ_obs - D(Δ_motor)` vanishes iff the shift is purely self-generated (geodesic free fall). -/
theorem corollary_discharge_iff (deltaObs deltaMotor : Int) :
    deltaObs - deltaMotor = 0 ↔ deltaObs = deltaMotor := by
  constructor
  · intro h; omega
  · intro h; omega

/-- P4 (Intersubjective Consistency): Agreement of two observers `O, O'` on a shared observable
    subalgebra `S` forms an equivalence relation across standpoints. -/
def observersAgree {Obs Val : Type} (S : Obs → Prop) (expA expB : Obs → Val) : Prop :=
  ∀ x, S x → expA x = expB x

theorem observersAgree_refl {Obs Val : Type} (S : Obs → Prop) (e : Obs → Val) :
    observersAgree S e e := fun _ _ => rfl

theorem observersAgree_symm {Obs Val : Type} (S : Obs → Prop) {e1 e2 : Obs → Val}
    (h : observersAgree S e1 e2) : observersAgree S e2 e1 :=
  fun x hx => (h x hx).symm

theorem observersAgree_trans {Obs Val : Type} (S : Obs → Prop) {e1 e2 e3 : Obs → Val}
    (h12 : observersAgree S e1 e2) (h23 : observersAgree S e2 e3) :
    observersAgree S e1 e3 :=
  fun x hx => Eq.trans (h12 x hx) (h23 x hx)

/-- P5 (Constraint of the Undisclosed — Four-Corner `(C, Φ)` Regime Map, Figure 1). -/
inductive DisclosureRegime
  | MicroQuantum
  | LabMeasurement
  | MesoClassical
  | MacroRelativistic
  deriving DecidableEq, Repr

def classifyRegime (C C_crit : Nat) (disclosed : Bool) : DisclosureRegime :=
  match disclosed, decide (C ≥ C_crit) with
  | false, false => .MicroQuantum
  | true,  false => .LabMeasurement
  | true,  true  => .MesoClassical
  | false, true  => .MacroRelativistic

/-- Theorem (P5 Unobserved Relativistic Corner): High constraint density `C ≥ C_crit`
    with zero observation (`disclosed = false`) maps uniquely to `MacroRelativistic`,
    distinct from both `MicroQuantum` and `MesoClassical`. -/
theorem high_constraint_undisclosed_is_relativistic (C C_crit : Nat) (hC : C ≥ C_crit) :
    classifyRegime C C_crit false = .MacroRelativistic ∧
    classifyRegime C C_crit false ≠ .MicroQuantum ∧
    classifyRegime C C_crit false ≠ .MesoClassical := by
  have hd : decide (C ≥ C_crit) = true := decide_eq_true hC
  unfold classifyRegime
  rw [hd]
  refine ⟨rfl, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h

end PQG
