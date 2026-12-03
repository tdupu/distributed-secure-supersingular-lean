module
public import SupersingularShifts.Hypergeometric

@[expose] public section

/-!
# Black box: a Stepanov bound for hypergeometric root sets

Source: supplied note, proof of Proposition 1, Steps 2--6. This is a generic
algebraic statement about a polynomial whose roots form the non-exceptional
part of a finite set. It contains no assertion that the set is supersingular.

The note writes the function field as `𝔽_p(x)` and fixes `t ∈ 𝔽_p` in Steps
2--5, although Proposition 1 quantifies over `𝔽_{p²}`. This formulation
uses `𝔽_{p²}` throughout; the extension of those steps is part of the
unformalized obligation. The black box must not be described as a Lean proof
of that obligation.
-/

namespace SupersingularShifts

theorem stepanov_shift_bound (p : ℕ) [Fact p.Prime] (hp : 5 ≤ p)
    (S : Finset (Fp2 p))
    (hdegree : (nonEllipticPolynomialOf p S).natDegree = p / 12)
    (hode : HypergeometricEquation p (nonEllipticPolynomialOf p S)) :
    (shiftMaxOf p S : ℝ) ≤ (p : ℝ) ^ (2 / 3 : ℝ) := by
  sorry

end SupersingularShifts
