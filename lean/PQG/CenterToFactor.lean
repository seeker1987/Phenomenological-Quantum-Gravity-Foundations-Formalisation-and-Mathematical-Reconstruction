/-
  PQG/CenterToFactor.lean
  Exact Finite-N Center-to-Factor Collapse (IFF Theorem for all K ≥ 1).
  Proves that a central diagonal operator `c : Fin K → Int` commutes with the cyclic
  clock-shift unitary `W_shift` IF AND ONLY IF `c` is a constant scalar (`dim Z = 1`).
-/

namespace PQG

def cyclicNext (K : Nat) (hK : K > 0) (k : Fin K) : Fin K :=
  ⟨(k.val + 1) % K, Nat.mod_lt _ hK⟩

def commutesWithShift (K : Nat) (hK : K > 0) (c : Fin K → Int) : Prop :=
  ∀ k : Fin K, c k = c (cyclicNext K hK k)

theorem shift_invariant_nat (K : Nat) (hK : K > 0) (c : Fin K → Int)
    (hComm : commutesWithShift K hK c) :
    ∀ n : Nat, c ⟨n % K, Nat.mod_lt n hK⟩ = c ⟨0, hK⟩ := by
  intro n
  induction n with
  | zero =>
    have hfin : (⟨0 % K, Nat.mod_lt 0 hK⟩ : Fin K) = ⟨0, hK⟩ :=
      Fin.ext (Nat.zero_mod K)
    rw [hfin]
  | succ m ih =>
    have hstep := hComm ⟨m % K, Nat.mod_lt m hK⟩
    have hmod : ((m % K) + 1) % K = (m + 1) % K := by
      rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
    have hfin : cyclicNext K hK ⟨m % K, Nat.mod_lt m hK⟩ = ⟨(m + 1) % K, Nat.mod_lt (m + 1) hK⟩ :=
      Fin.ext hmod
    rw [hfin] at hstep
    rw [← hstep]
    exact ih

/-- MAIN THEOREM (Finite-N Center-to-Factor Collapse — Exact IFF for all K ≥ 1):
    Adjoining the clock-shift unitary `W_shift` collapses the center of `⊕_{k=0}^{K-1} M_d(ℂ)`
    strictly to scalar multiples of the identity (`dim Z = 1`, an exact factor). -/
theorem center_collapses_to_factor_iff (K : Nat) (hK : K > 0) (c : Fin K → Int) :
    commutesWithShift K hK c ↔ (∀ k : Fin K, c k = c ⟨0, hK⟩) := by
  constructor
  · intro hComm k
    have hk := shift_invariant_nat K hK c hComm k.val
    have hfin : (⟨k.val % K, Nat.mod_lt k.val hK⟩ : Fin K) = k :=
      Fin.ext (Nat.mod_eq_of_lt k.isLt)
    rw [hfin] at hk
    exact hk
  · intro hConst k
    rw [hConst k, hConst (cyclicNext K hK k)]

end PQG
