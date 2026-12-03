# Scrap for the manuscript's software and AI methods disclosure

This is editable source material for the authors, not text inserted into the
manuscript or a claim of human verification. Replace bracketed fields after
checking the submission version, repository commit, references, and journal
requirements.

## Possible short disclosure

> A companion Lean 4 development was prepared with OpenAI Codex desktop
> (GPT-6 family; [insert exact model identifier if available]) to encode
> Proposition 1 concerning additive shifts of supersingular
> `j`-invariants. The development uses Mathlib and Tau Ceti. At [commit],
> the statement and its deduction from three explicit admitted inputs
> compile, while the unconditional proposition remains unformalized.
> The authors [describe their own review and acceptance]. Responsibility
> for the mathematical claims and citations remains with the human authors.

If the manuscript has an abstract and its AI policy calls for disclosure
there, a concise factual sentence can say: “A conditional Lean encoding of
Proposition 1 was prepared with OpenAI Codex desktop; its admitted inputs
and status are documented in the companion repository.”

## Material for a methods appendix

**Starting material.** The agents received an author-supplied nine-page note,
*Additive shifts of supersingular j-invariants*. Only its Proposition 1 and
proof in §3 were selected. The source defines `S_p` as the supersingular
`j`-invariants over `𝔽_{p²}`, `m_{Δ,p}(t)` as a shift overlap, and
`M_{Δ,p}` as the maximum over nonzero shifts.

**Formalization.** Lean 4.35.0 was used with Mathlib at
`074063781836922cb02701cd12943c9f51731afa` and Tau Ceti at
`85ed0984159b8de1ed8c11541105bb1d89c787e4`. Tau Ceti supplies the
geometric definition of supersingularity for Weierstrass curves. The code
defines the finite set of their `j`-invariants over `GaloisField p 2`, counts
shift overlaps, constructs the non-elliptic polynomial as a product over the
set, and proves the elementary finite-set and root facts. The three admitted
theorems concern the degree of that polynomial, its hypergeometric
differential equation, and a general Stepanov shift estimate. Lean checks
only the deduction from those inputs. [Insert exact public repository URL,
commit, build command, and axiom census once published.]

**Sources and search.** The differential equation was compared with
Besrour–Saber–Sebbar, arXiv:2508.10788v3, Corollary 4.6; the source note
uses the opposite sign. The degree claim is attributed in the source note
to Eichler's Satz 2. Local Mathlib and Tau Ceti source and AxiomMath code
search were checked for reusable formalizations. Related geometric
supersingularity and Legendre Hasse-polynomial code was found, but none of
the three admitted results was imported as a proof. [Authors to verify the
Eichler and Kaneko–Zagier sources and add their bibliography entries.]

**Agent contribution and review.** Codex desktop drafted the Lean encoding,
conditional proof, provenance record, and this methods scrap. The agent
used `using-leanpowers` and `formalize-with-black-boxes`; it consulted
`using-latexpowers` and `write-materials-and-methods` for the disclosure
layout. [State which authors inspected the elaborated type, the three
admissions, the `𝔽_{p²}(x)` extension, the reference locators, and the
final manuscript wording. Do not infer human review from the agent's build.]

**Accounting.** The Codex session exposed no token or cost telemetry and no
exact served model identifier. These values should be supplied from a
reliable run log if available; they should not be entered as zero or guessed.

## Items for authors to decide

1. Confirm the manuscript's final title, version, proposition numbering,
   and whether the privately supplied note may be cited or released.
2. Fill the three black boxes or describe the development as conditional.
3. Verify the `𝔽_{p²}` extension of the source's intermediate argument.
4. Check every bibliography item and add software citations for Lean,
   Mathlib, Tau Ceti, Codex, and any workflow package actually named in the
   submitted paper.
5. Review and approve the AI disclosure under the manuscript's own policy.
