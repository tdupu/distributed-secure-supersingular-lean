module
public import SupersingularShifts.Hypergeometric

@[expose] public section

/-!
# Black box: degree of the non-elliptic supersingular polynomial

Source: the supplied note, Section 1, equation (1), citing Eichler, *Über die
Idealklassenzahl total definiter Quaternionenalgebren*, Satz 2. The passage
from the count of supersingular `j`-invariants to the degree of `G` is in
Section 3, proof of Proposition 1, Notation.

This is an admitted literature input. It remains to formalize the cited
count, including the exceptional `j`-invariants `0` and `1728`.
-/

namespace SupersingularShifts

theorem nonEllipticPolynomial_degree (p : ℕ) [Fact p.Prime] (hp : 5 ≤ p) :
    (nonEllipticPolynomial p).natDegree = p / 12 := by
  sorry

end SupersingularShifts
