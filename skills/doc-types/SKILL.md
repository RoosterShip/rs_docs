---
name: doc-types
description: The document-type bank (skeletons, intake questions, and review emphases) for eleven professional doc types. Use when choosing what kind of document to write, when structuring a draft, or when another skill needs a type's template, intake questions, or review emphasis.
---

# Choosing and using a document type

Pick the type by the reader's job, not the document's title: what decision does the reader make after reading, and who owns that decision? Load the matching file below; each holds the same five parts: purpose and audience, length target, skeleton, intake questions, and a great-vs-mediocre pair with fitting diagrams and a review emphasis.

| Type | The reader's job | Length | File |
|---|---|---|---|
| Decision memo | Approve one option among several | 2–4 pages | [DECISION-MEMO.md](DECISION-MEMO.md) |
| Technical design doc | Agree this design solves the problem before code is written | 4–8 pages | [TDD.md](TDD.md) |
| Architecture doc | Understand a system at their altitude (exec → engineer) | 4–10 pages | [ARCHITECTURE.md](ARCHITECTURE.md) |
| ADR | Understand, years later, why a decision was made | ≤1 page | [ADR.md](ADR.md) |
| RFC | Comment on and approve a proposal through a lifecycle | 2–6 pages | [RFC.md](RFC.md) |
| PRD / product spec | Agree what to build and how success is measured | 3–6 pages | [PRD.md](PRD.md) |
| PR/FAQ | Judge a future product by its launch announcement | 3–5 pages | [PR-FAQ.md](PR-FAQ.md) |
| Six-pager | Absorb a full narrative argument in one silent read | 6 pages | [SIX-PAGER.md](SIX-PAGER.md) |
| Postmortem | Learn from an incident and fund the fixes | 2–4 pages | [POSTMORTEM.md](POSTMORTEM.md) |
| Runbook | Execute a procedure correctly under stress | as needed | [RUNBOOK.md](RUNBOOK.md) |
| One-pager | Decide in five minutes whether to engage further | 1 page | [ONE-PAGER.md](ONE-PAGER.md) |

## Framing the Goals section

Every skeleton below has a Goals (or Goals and non-goals) section. Before it's filled in, each goal must pass `/doc-idea`'s goal-framing rule: a desired end-state, not the negation of a problem, capped at ~3 and ranked. A goal that only makes sense as the inverse of a current pain gets rewritten before it lands here.

## One document, one mode

A document teaches, instructs, informs, or persuades, and each page should do exactly one of these. A decision memo that drifts into reference material, or a runbook that argues strategy, fails both jobs. Split when:

- Two audiences need two different actions from the same material.
- Durable reference detail is bloating an ephemeral decision: move it to an appendix or its own doc.
- The draft is teaching background *and* requesting a decision: the background becomes an appendix or a linked explainer.

When several documents result, the decision-driving one links to the others; readers pull detail instead of wading through it.
