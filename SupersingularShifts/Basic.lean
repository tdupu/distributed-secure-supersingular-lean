module
public import TauCeti.AlgebraicGeometry.EllipticCurve.Supersingular
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

@[expose] public section

/-!
# Shift counts for supersingular `j`-invariants

This module defines the quantities in Proposition 1 of the supplied note.  An element
of `GaloisField p 2` is included exactly when it is the `j`-invariant of a
supersingular elliptic Weierstrass curve over that field.
-/

namespace SupersingularShifts

abbrev Fp2 (p : ℕ) [Fact p.Prime] := GaloisField p 2

/-- A supersingular `j`-invariant in the field with `p²` elements. -/
def IsSupersingularJ (p : ℕ) [Fact p.Prime] (j : Fp2 p) : Prop :=
  ∃ W : WeierstrassCurve (Fp2 p), ∃ h : W.IsElliptic,
    letI : W.IsElliptic := h
    W.IsSupersingular p ∧ W.j = j

/-- The finite set `S_p` of supersingular `j`-invariants. -/
noncomputable def supersingularJ (p : ℕ) [Fact p.Prime] : Finset (Fp2 p) := by
  classical
  letI : Fintype (Fp2 p) := Fintype.ofFinite _
  exact Finset.univ.filter (IsSupersingularJ p)

/-- The number of elements of a finite set that remain in the set after translation by `t`. -/
noncomputable def shiftCountOf (p : ℕ) [Fact p.Prime]
    (S : Finset (Fp2 p)) (t : Fp2 p) : ℕ := by
  classical
  exact (S.filter (fun j => j + t ∈ S)).card

/-- The largest shift overlap of a finite set over nonzero shifts. -/
noncomputable def shiftMaxOf (p : ℕ) [Fact p.Prime]
    (S : Finset (Fp2 p)) : ℕ := by
  classical
  letI : Fintype (Fp2 p) := Fintype.ofFinite _
  exact (Finset.univ.filter (fun t : Fp2 p => t ≠ 0)).sup (shiftCountOf p S)

/-- The multiplicity `m_{Δ,p}(t)`. -/
noncomputable def shiftCount (p : ℕ) [Fact p.Prime] (t : Fp2 p) : ℕ :=
  shiftCountOf p (supersingularJ p) t

/-- The maximum `M_{Δ,p}` over nonzero shifts. -/
noncomputable def maxShiftCount (p : ℕ) [Fact p.Prime] : ℕ :=
  shiftMaxOf p (supersingularJ p)

theorem shiftCountOf_le_card (p : ℕ) [Fact p.Prime]
    (S : Finset (Fp2 p)) (t : Fp2 p) : shiftCountOf p S t ≤ S.card := by
  classical
  unfold shiftCountOf
  exact Finset.card_filter_le _ _

theorem shiftMaxOf_le_card (p : ℕ) [Fact p.Prime]
    (S : Finset (Fp2 p)) : shiftMaxOf p S ≤ S.card := by
  classical
  unfold shiftMaxOf
  apply Finset.sup_le
  intro t ht
  exact shiftCountOf_le_card p S t

theorem shiftCount_le_card (p : ℕ) [Fact p.Prime] (t : Fp2 p) :
    shiftCount p t ≤ (supersingularJ p).card := by
  classical
  unfold shiftCount
  exact shiftCountOf_le_card p (supersingularJ p) t

theorem maxShiftCount_le_card (p : ℕ) [Fact p.Prime] :
    maxShiftCount p ≤ (supersingularJ p).card := by
  classical
  unfold maxShiftCount
  exact shiftMaxOf_le_card p (supersingularJ p)

end SupersingularShifts
