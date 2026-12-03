module
public import SupersingularShifts.Hypergeometric

@[expose] public section

/-!
# Black box: the supersingular polynomial differential equation

Source: Besrour, Saber and Sebbar, *Reducible modular differential equations,
Jacobi pole divisors, and supersingular lifts*, arXiv:2508.10788v3,
Corollary 4.6 (equation (4.15)); the supplied note, Section 3, equation (5).

The two displays use opposite signs. This is the source note's convention.
The equality is over `𝔽_{p²}` via scalar extension from `𝔽_p`.
-/

namespace SupersingularShifts

theorem nonEllipticPolynomial_ode (p : ℕ) [Fact p.Prime] (hp : 5 ≤ p) :
    HypergeometricEquation p (nonEllipticPolynomial p) := by
  sorry

end SupersingularShifts
