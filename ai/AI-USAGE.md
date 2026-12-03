# AI use record: Proposition 1 Lean companion

Date: 2 December 2026 (America/New_York). Status: agent-produced draft;
human verification has not been recorded.

## Starting material

An author supplied *Additive shifts of supersingular j-invariants*, a nine-page
PDF, and requested Lean work on Proposition 1 only. The separate paper title
*Distributed Computations of Secure Supersingular Elliptic Curves* was supplied
as the intended companion context. The PDF's proof and references were
starting material, not discoveries made by the agent. The PDF was read through
the connected Gmail attachment extractor; its text was checked around §3,
including equation (5) and Steps 1–6. The original PDF was not placed in this
repository.

## System and work performed

OpenAI Codex desktop, GPT-6 family (the exact served model identifier and
reasoning setting were not exposed in this chat), used the `using-leanpowers`
and `formalize-with-black-boxes` workflows. The agent chose definitions for
the finite set of supersingular `j`-invariants and its shift count, wrote Lean
code, and built it with Lean 4.35.0, Mathlib and Tau Ceti at the revisions
named in the README. It proved elementary finite-set and polynomial root
facts, and stated three admitted inputs listed in `BLACKBOXES.md`. The
deduction of Proposition 1 from those inputs is checked by Lean; the
unconditional proposition is not.

The agent searched Mathlib, Tau Ceti, and AxiomMath code for prior Lean
formalizations. It checked Besrour–Saber–Sebbar's Corollary 4.6 in the
arXiv PDF. The paper's Stepanov argument appears to require carrying the
intermediate function-field construction from `𝔽_p(x)` to `𝔽_{p²}(x)` for the
quantifier over all shifts; that extension is tracked as unfinished work,
not an established error or a certified correction.

The `using-latexpowers` route and `write-materials-and-methods` guidance were
consulted to prepare a separate Markdown scrap for possible author use. No
manuscript source was edited. The scrap is a proposal, not an author-approved
disclosure.

## Review and limits

The agent ran compiler and axiom checks on the Lean files. No independent
human mathematical review, author assent to wording, or manuscript-level
AI-policy audit has been recorded. The authors retain responsibility for the
paper's mathematics, citations, software disclosure, and any eventual use of
this formalization. A successful Lean build with `sorry` does not certify
Proposition 1.

## References checked for this work

- Besrour, Saber and Sebbar, *Reducible modular differential equations,
  Jacobi pole divisors, and supersingular lifts*,
  [arXiv:2508.10788v3, Corollary 4.6](https://arxiv.org/pdf/2508.10788).
- [Tau Ceti source](https://github.com/TauCetiProject/TauCeti), pinned in the
  project manifest; geometric supersingularity definition.
- [Mathlib](https://github.com/leanprover-community/mathlib4), pinned through
  the project manifest.
- [OpenAI Codex](https://openai.com/codex/), the interface used for this work.

The Eichler and Kaneko–Zagier references are identified in the supplied note
but were not independently checked against their full texts for this record.
