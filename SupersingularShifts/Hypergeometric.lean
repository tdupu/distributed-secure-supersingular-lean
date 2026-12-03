module
public import SupersingularShifts.Basic
public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Algebra.Polynomial.Roots

@[expose] public section

/-!
# The non-elliptic supersingular polynomial and its differential equation

The polynomial is defined as the product over the actual supersingular
`j`-invariants other than `0` and `1728`. The equation is (5) in the supplied
note and is traced there to Besrour--Saber--Sebbar, Corollary 4.6.
-/

namespace SupersingularShifts

open Polynomial

def dZero (p : ℕ) : ℕ := if p % 3 = 2 then 1 else 0

def dOne (p : ℕ) : ℕ := if p % 4 = 3 then 1 else 0

noncomputable def alpha (p : ℕ) [Fact p.Prime] : Fp2 p :=
  ((1 + 4 * dZero p + 6 * dOne p : ℕ) : Fp2 p) / 12

noncomputable def beta (p : ℕ) [Fact p.Prime] : Fp2 p :=
  ((2 + 2 * dZero p : ℕ) : Fp2 p) / 3

/-- The polynomial `G` from Section 3 of the supplied note, formed without
postulating a polynomial or a root set. -/
noncomputable def nonEllipticPolynomialOf (p : ℕ) [Fact p.Prime]
    (S : Finset (Fp2 p)) : Polynomial (Fp2 p) := by
  classical
  exact (S.filter (fun j => j ≠ 0 ∧ j ≠ (1728 : Fp2 p))).prod (fun j => X - C j)

noncomputable def nonEllipticPolynomial (p : ℕ) [Fact p.Prime] :
    Polynomial (Fp2 p) := nonEllipticPolynomialOf p (supersingularJ p)

theorem nonEllipticPolynomialOf_monic (p : ℕ) [Fact p.Prime]
    (S : Finset (Fp2 p)) : (nonEllipticPolynomialOf p S).Monic := by
  classical
  unfold nonEllipticPolynomialOf
  exact monic_prod_X_sub_C id _

theorem nonEllipticPolynomialOf_eval_eq_zero_iff (p : ℕ) [Fact p.Prime]
    (S : Finset (Fp2 p)) (j : Fp2 p) :
    (nonEllipticPolynomialOf p S).eval j = 0 ↔
      j ∈ S ∧ j ≠ 0 ∧ j ≠ (1728 : Fp2 p) := by
  classical
  simp [nonEllipticPolynomialOf, eval_prod, Finset.prod_eq_zero_iff, sub_eq_zero]

/-- The polynomial form of equation (5), over `𝔽_{p²}`. -/
noncomputable def HypergeometricEquation (p : ℕ) [Fact p.Prime]
    (G : Polynomial (Fp2 p)) : Prop :=
  (X * (X - C (1728 : Fp2 p))) * derivative (derivative G) +
    (C (2 * alpha p + 1) * X - C (1728 * beta p)) * derivative G +
    C ((alpha p) ^ 2) * G = 0

end SupersingularShifts
