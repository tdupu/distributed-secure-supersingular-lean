# Lean companion for supersingular shift bounds

This project is intended as a companion to *Distributed Computations of Secure
Supersingular Elliptic Curves*. Its sole mathematical target is Proposition 1
of the supplied note *Additive shifts of supersingular j-invariants*:

> For every prime `p ≥ 5`, the largest number of supersingular `j`-invariants
> that remain supersingular after a fixed nonzero additive shift in `𝔽_{p²}`
> is at most `p^(2/3)`.

The Lean declaration is `SupersingularShifts.proposition_one`. It uses
`WeierstrassCurve.IsSupersingular` from Tau Ceti and the actual `j`-invariant
over `GaloisField p 2`. **The current proof is conditional on three admitted
theorems. It is not an unconditional formalization of Proposition 1.** The
admissions and their sources are listed in [BLACKBOXES.md](BLACKBOXES.md).

## Build

The project pins Lean 4.35.0, Tau Ceti at
`85ed0984159b8de1ed8c11541105bb1d89c787e4`, and Mathlib through
`lake-manifest.json`. Run:

```sh
lake update
lake build
```

A successful build establishes that the definitions, statements, and the
deduction of Proposition 1 from the three admissions elaborate. It does not
prove the admitted theorems. Inspect `#print axioms
SupersingularShifts.proposition_one` before using the result.

## Scope and source correspondence

`supersingularJ p` is the finite set of values `W.j` for elliptic Weierstrass
curves `W` over `𝔽_{p²}` satisfying Tau Ceti's geometric `p`-torsion
definition of supersingularity. `shiftCount p t` is the cardinality of
`{j ∈ S_p | j + t ∈ S_p}`, and `maxShiftCount p` is the maximum over nonzero
`t`. The final bound is stated in `ℝ`, exactly as the fractional exponent in
the paper requires.

`nonEllipticPolynomial` is constructed from the finite set; it is not an
unconstrained stand-in. The elementary finite-set overlap bound and the
polynomial's root correspondence are proved in Lean. The three remaining
obligations are the degree formula, the hypergeometric differential equation,
and the generic Stepanov estimate. The supplied proof writes its intermediate
argument for shifts in `𝔽_p`; the generic admission explicitly covers shifts
in `𝔽_{p²}`. Filling that extension is part of the remaining work.

The supplied PDF is not redistributed here. The authors should verify any
wording and references against the version of their manuscript they release.
