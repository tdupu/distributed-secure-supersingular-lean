# Black-box census for Proposition 1

Status: **conditional**. These three files each contain one theorem with a
`sorry` proof. The direct request to work “with blackboxes” authorized this
intermediate state; none of the three has been filled. The source note's
argument remains the mathematical warrant, subject to author review.

| Declaration | Source and status | Filling work |
| --- | --- | --- |
| `nonEllipticPolynomial_degree` | Supplied note, §1 equation (1) and §3 Notation, citing Eichler, Satz 2. Admitted theorem. | Formalize the classical supersingular `j`-invariant count, including `0` and `1728`, and identify it with Tau Ceti's supersingularity predicate. |
| `nonEllipticPolynomial_ode` | Besrour–Saber–Sebbar, [arXiv:2508.10788v3, Corollary 4.6](https://arxiv.org/pdf/2508.10788), as translated in the supplied note, §3 equation (5). Admitted theorem. | Formalize the non-elliptic supersingular polynomial and the Jacobi/hypergeometric differential equation, with the paper's sign and parameter conventions. |
| `stepanov_shift_bound` | Supplied note, proof of Proposition 1, Steps 2–6. Admitted general algebraic theorem about a finite set whose non-exceptional root polynomial has the stated degree and differential equation. It is a formal restatement of the supplied draft proof, not an independently published theorem. | Formalize the rational-solution lemma, Wronskian and constant-field argument, the filtration `W_n`, the determinant construction, multiplicity and degree estimates, and the numerical inequality. Work over `𝔽_{p²}(x)` throughout to cover every allowed shift. |

The first two admissions represent cited literature inputs. The third
represents the main proof still to formalize. It does not assert that a set is
supersingular; its hypotheses concern an explicit polynomial constructed
from that set. The target theorem remains conditional until all three
admissions are replaced by proofs and the axiom census is clear.

Search on 2 December 2026: local Mathlib at
`074063781836922cb02701cd12943c9f51731afa`, Tau Ceti at
`85ed0984159b8de1ed8c11541105bb1d89c787e4`, and GitHub code search of
Tau Ceti and AxiomMath's *SupersingularCongruences* and *Stacks* repositories.
Tau Ceti supplies a geometric supersingularity definition and a Legendre
Hasse polynomial. AxiomMath has related supersingular and Stepanov material,
but no directly reusable proof of these three statements was identified.
These searches do not establish that none exists.

The Lean 4.35.0 elaborated type of `proposition_one` quantifies over every
prime `p ≥ 5` and bounds the actual `maxShiftCount p` in `ℝ`. The axiom
census reports precisely these three admitted declarations. `#print axioms
SupersingularShifts.proposition_one` reports `sorryAx` alongside Lean's
standard `propext`, `Classical.choice`, and `Quot.sound`; it cannot distinguish
the three admissions, so the census is necessary. No black box is hidden in a
definition, field, or hypothesis of the target theorem. This audit should be
repeated at the published commit.
