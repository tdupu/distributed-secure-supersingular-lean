module
public import SupersingularShifts.BlackBox.Degree
public import SupersingularShifts.BlackBox.DifferentialEquation
public import SupersingularShifts.BlackBox.StepanovBound

@[expose] public section

/-!
# Proposition 1 of the supplied note

The statement uses the actual supersingular `j`-invariants of elliptic curves
over `𝔽_{p²}`. The proof is **conditional** on the three admitted inputs in
`SupersingularShifts.BlackBox`. See `BLACKBOXES.md` before citing it.
-/

namespace SupersingularShifts

/-- For every prime `p ≥ 5`, the largest overlap of the supersingular
`j`-invariants with a nonzero additive translate is at most `p^(2/3)`.
This is Proposition 1 in the supplied note, proved here only modulo the
three black boxes named in `BLACKBOXES.md`. -/
theorem proposition_one (p : ℕ) [Fact p.Prime] (hp : 5 ≤ p) :
    (maxShiftCount p : ℝ) ≤ (p : ℝ) ^ (2 / 3 : ℝ) := by
  exact stepanov_shift_bound p hp (supersingularJ p)
    (nonEllipticPolynomial_degree p hp)
    (nonEllipticPolynomial_ode p hp)

end SupersingularShifts
