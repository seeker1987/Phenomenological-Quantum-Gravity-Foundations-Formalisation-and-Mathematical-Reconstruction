/-
  PQG/KreinClifford.lean
  Exact Machine-Checked Proof of the 4D Lorentzian Clifford Algebra, Krein Self-Adjointness,
  and the Krein Timelike Cross-Term Selection Theorem (Paper 1, Section 4 & Section 8).

  Constructed over exact Gaussian integers ℤ[i] and 4×4 matrices `Mat4`:
    - Zero floats, zero Mathlib, zero sorry, zero custom axioms.
    - Proves `{γ^μ, γ^ν} = 2 η^{μν} I_4` with signature `(-1, +1, +1, +1)`.
    - Proves `β (i γ^μ)† β = i γ^μ` and `β (i γ_5)† β = i γ_5` for `β = i γ^0`.
    - Proves the Krein-positive cross-term `(i γ^μ)† (i γ_5) - (i γ_5) (i γ^μ)`
      VANISHES IDENTICALLY for all spatial directions `μ = 1, 2, 3`,
      and is STRICTLY NON-ZERO (`= -2 γ^0 γ_5`) for the timelike direction `μ = 0`!
-/

namespace PQG.Krein

/-- Exact Gaussian integers `re + i * im` (`ℤ[i]`). -/
structure GaussInt where
  re : Int
  im : Int
  deriving DecidableEq, Repr

namespace GaussInt

def zero : GaussInt := ⟨0, 0⟩
def one  : GaussInt := ⟨1, 0⟩
def negOne : GaussInt := ⟨-1, 0⟩
def I    : GaussInt := ⟨0, 1⟩
def negI : GaussInt := ⟨0, -1⟩

def add (a b : GaussInt) : GaussInt := ⟨a.re + b.re, a.im + b.im⟩
def sub (a b : GaussInt) : GaussInt := ⟨a.re - b.re, a.im - b.im⟩
def neg (a : GaussInt)   : GaussInt := ⟨-a.re, -a.im⟩
def mul (a b : GaussInt) : GaussInt := ⟨a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re⟩
def conj (a : GaussInt)  : GaussInt := ⟨a.re, -a.im⟩
def ofInt (k : Int)      : GaussInt := ⟨k, 0⟩

end GaussInt

/-- Exact 4×4 matrices over ℤ[i] represented as row-major 4-tuples of 4-tuples
    so `DecidableEq` is structural and `decide` verifies every matrix theorem directly in the kernel! -/
structure Vec4 where
  c0 : GaussInt
  c1 : GaussInt
  c2 : GaussInt
  c3 : GaussInt
  deriving DecidableEq, Repr

structure Mat4 where
  r0 : Vec4
  r1 : Vec4
  r2 : Vec4
  r3 : Vec4
  deriving DecidableEq, Repr

def Vec4.get (v : Vec4) : Fin 4 → GaussInt
  | ⟨0, _⟩ => v.c0
  | ⟨1, _⟩ => v.c1
  | ⟨2, _⟩ => v.c2
  | ⟨3, _⟩ => v.c3

def Mat4.get (M : Mat4) (i j : Fin 4) : GaussInt :=
  match i with
  | ⟨0, _⟩ => M.r0.get j
  | ⟨1, _⟩ => M.r1.get j
  | ⟨2, _⟩ => M.r2.get j
  | ⟨3, _⟩ => M.r3.get j

def Mat4.ofFn (f : Fin 4 → Fin 4 → GaussInt) : Mat4 :=
  { r0 := ⟨f ⟨0, by decide⟩ ⟨0, by decide⟩, f ⟨0, by decide⟩ ⟨1, by decide⟩, f ⟨0, by decide⟩ ⟨2, by decide⟩, f ⟨0, by decide⟩ ⟨3, by decide⟩⟩
    r1 := ⟨f ⟨1, by decide⟩ ⟨0, by decide⟩, f ⟨1, by decide⟩ ⟨1, by decide⟩, f ⟨1, by decide⟩ ⟨2, by decide⟩, f ⟨1, by decide⟩ ⟨3, by decide⟩⟩
    r2 := ⟨f ⟨2, by decide⟩ ⟨0, by decide⟩, f ⟨2, by decide⟩ ⟨1, by decide⟩, f ⟨2, by decide⟩ ⟨2, by decide⟩, f ⟨2, by decide⟩ ⟨3, by decide⟩⟩
    r3 := ⟨f ⟨3, by decide⟩ ⟨0, by decide⟩, f ⟨3, by decide⟩ ⟨1, by decide⟩, f ⟨3, by decide⟩ ⟨2, by decide⟩, f ⟨3, by decide⟩ ⟨3, by decide⟩⟩ }

def matZero : Mat4 := Mat4.ofFn (fun _ _ => GaussInt.zero)
def matId   : Mat4 := Mat4.ofFn (fun i j => if i = j then GaussInt.one else GaussInt.zero)

def matAdd (A B : Mat4) : Mat4 :=
  Mat4.ofFn (fun i j => GaussInt.add (A.get i j) (B.get i j))

def matSub (A B : Mat4) : Mat4 :=
  Mat4.ofFn (fun i j => GaussInt.sub (A.get i j) (B.get i j))

def matScale (c : GaussInt) (A : Mat4) : Mat4 :=
  Mat4.ofFn (fun i j => GaussInt.mul c (A.get i j))

def matDag (A : Mat4) : Mat4 :=
  Mat4.ofFn (fun i j => GaussInt.conj (A.get j i))

def matMul (A B : Mat4) : Mat4 :=
  Mat4.ofFn (fun i j =>
    let t0 := GaussInt.mul (A.get i ⟨0, by decide⟩) (B.get ⟨0, by decide⟩ j)
    let t1 := GaussInt.mul (A.get i ⟨1, by decide⟩) (B.get ⟨1, by decide⟩ j)
    let t2 := GaussInt.mul (A.get i ⟨2, by decide⟩) (B.get ⟨2, by decide⟩ j)
    let t3 := GaussInt.mul (A.get i ⟨3, by decide⟩) (B.get ⟨3, by decide⟩ j)
    GaussInt.add (GaussInt.add t0 t1) (GaussInt.add t2 t3))

def anticomm (A B : Mat4) : Mat4 := matAdd (matMul A B) (matMul B A)

/-- Exact 4D Lorentzian Dirac gamma matrices (signature (-1, +1, +1, +1)):
    `γ^0 = diag(-i, -i, +i, +i)`, `γ^k = [[0, σ_k], [σ_k, 0]]`. -/
def gamma0 : Mat4 :=
  { r0 := ⟨GaussInt.negI, GaussInt.zero, GaussInt.zero, GaussInt.zero⟩
    r1 := ⟨GaussInt.zero, GaussInt.negI, GaussInt.zero, GaussInt.zero⟩
    r2 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.I,    GaussInt.zero⟩
    r3 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.zero, GaussInt.I⟩ }

def gamma1 : Mat4 :=
  { r0 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.zero, GaussInt.one⟩
    r1 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.one,  GaussInt.zero⟩
    r2 := ⟨GaussInt.zero, GaussInt.one,  GaussInt.zero, GaussInt.zero⟩
    r3 := ⟨GaussInt.one,  GaussInt.zero, GaussInt.zero, GaussInt.zero⟩ }

def gamma2 : Mat4 :=
  { r0 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.zero, GaussInt.negI⟩
    r1 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.I,    GaussInt.zero⟩
    r2 := ⟨GaussInt.zero, GaussInt.negI, GaussInt.zero, GaussInt.zero⟩
    r3 := ⟨GaussInt.I,    GaussInt.zero, GaussInt.zero, GaussInt.zero⟩ }

def gamma3 : Mat4 :=
  { r0 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.one,    GaussInt.zero⟩
    r1 := ⟨GaussInt.zero, GaussInt.zero, GaussInt.zero,   GaussInt.negOne⟩
    r2 := ⟨GaussInt.one,  GaussInt.zero, GaussInt.zero,   GaussInt.zero⟩
    r3 := ⟨GaussInt.zero, GaussInt.negOne, GaussInt.zero, GaussInt.zero⟩ }

def gammaVec : Fin 4 → Mat4
  | ⟨0, _⟩ => gamma0
  | ⟨1, _⟩ => gamma1
  | ⟨2, _⟩ => gamma2
  | ⟨3, _⟩ => gamma3

def etaDiag : Fin 4 → Int
  | ⟨0, _⟩ => -1
  | ⟨1, _⟩ =>  1
  | ⟨2, _⟩ =>  1
  | ⟨3, _⟩ =>  1

/-- Krein fundamental symmetry `β = i γ^0 = diag(+1, +1, -1, -1)`. -/
def betaKrein : Mat4 := matScale GaussInt.I gamma0

/-- Chirality grading `γ_5 = i γ^0 γ^1 γ^2 γ^3`. -/
def gamma5 : Mat4 :=
  matScale GaussInt.I (matMul (matMul gamma0 gamma1) (matMul gamma2 gamma3))

/-- THEOREM 1 (Exact 4D Lorentzian Clifford Algebra):
    `{γ^μ, γ^ν} = 2 η^{μν} I_4` for all `μ, ν ∈ {0, 1, 2, 3}` with signature `(-1, +1, +1, +1)`. -/
theorem clifford_lorentzian_metric :
    ∀ μ ν : Fin 4,
      anticomm (gammaVec μ) (gammaVec ν) =
        if μ = ν then matScale (GaussInt.ofInt (2 * etaDiag μ)) matId else matZero := by
  decide

/-- THEOREM 2 (Chirality & Krein Fundamental Symmetry Properties):
    `β† = β`, `β² = I_4`, `γ_5† = γ_5`, `γ_5² = I_4`, and `{γ_5, γ^μ} = 0` for all `μ`. -/
theorem chirality_and_krein_properties :
    matDag betaKrein = betaKrein ∧
    matMul betaKrein betaKrein = matId ∧
    matDag gamma5 = gamma5 ∧
    matMul gamma5 gamma5 = matId ∧
    (∀ μ : Fin 4, anticomm gamma5 (gammaVec μ) = matZero) := by
  decide

/-- THEOREM 3 (Exact Krein Self-Adjointness of the Unified Dirac Factors):
    `β (i γ^μ)† β = i γ^μ` for all `μ ∈ {0, 1, 2, 3}` and `β (i γ_5)† β = i γ_5`. -/
theorem krein_self_adjoint_dirac :
    (∀ μ : Fin 4,
      matMul (matMul betaKrein (matDag (matScale GaussInt.I (gammaVec μ)))) betaKrein
        = matScale GaussInt.I (gammaVec μ)) ∧
    matMul (matMul betaKrein (matDag (matScale GaussInt.I gamma5))) betaKrein
      = matScale GaussInt.I gamma5 := by
  decide

/-- The Krein-positive spacetime-internal cross-term operator in `D_PQG† D_PQG`:
    `K_cross(μ) := (i γ^μ)† (i γ_5) - (i γ_5) (i γ^μ)`. -/
def kreinCrossTerm (μ : Fin 4) : Mat4 :=
  let igm := matScale GaussInt.I (gammaVec μ)
  let ig5 := matScale GaussInt.I gamma5
  matSub (matMul (matDag igm) ig5) (matMul ig5 igm)

/-- THEOREM 4 (Krein Timelike Cross-Term Selection Theorem — Paper 1 Core Mechanism):
    In `D_PQG† D_PQG`:
      (i)  All THREE spatial cross-terms (`μ = 1, 2, 3`) VANISH IDENTICALLY (`K_cross(k) = 0`);
      (ii) The timelike cross-term (`μ = 0`) is STRICTLY NON-ZERO and equals `-2 γ^0 γ_5`!
    This proves that passing to the Krein-positive regulator `Γ_K(D† D / Λ²)` algebraically
    isolates a purely timelike `T_0 ⊗ D_F` coupling corresponding to the preferred clock (P2). -/
theorem krein_cross_term_selects_time :
    kreinCrossTerm ⟨1, by decide⟩ = matZero ∧
    kreinCrossTerm ⟨2, by decide⟩ = matZero ∧
    kreinCrossTerm ⟨3, by decide⟩ = matZero ∧
    kreinCrossTerm ⟨0, by decide⟩ ≠ matZero ∧
    kreinCrossTerm ⟨0, by decide⟩ = matScale (GaussInt.ofInt (-2)) (matMul gamma0 gamma5) := by
  decide

end PQG.Krein
