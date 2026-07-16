# Technical design doc

**Purpose**: agreement that this design solves the problem, before implementation starts. Written when the solution is non-obvious, crosses team boundaries, or is expensive to redo.

**Audience**: engineers who will review and build it; leads who approve it. The context and goals sections should still read for a PM.

**Length**: 4–8 pages. A much longer TDD is usually a scoping smell: split it.

## Skeleton

```
# Title
Author(s), reviewers, status (draft / in review / approved), date.

## Takeaways
One-line orient statement (what this design solves and the approval it
needs), then 3–5 bullets: the problem, the proposed design in one sentence,
the main tradeoff, and what's out of scope. Not a paragraph; see `/doc-style`.

## Context and scope
The landscape as it objectively is, and what is being built. New readers
start here with nothing else.

## Goals and non-goals
Bulleted, ranked. Non-goals are plausible goals explicitly excluded;
they prevent scope relitigating in review.

## Design
Start at the highest level (a system-context diagram) and descend only as
far as reviewers need. Cover:
- System context: what talks to what
- Data model and APIs at the level of shapes, not code
- Key flows (the 2–3 that carry the risk)

## Alternatives considered
Each serious alternative, why it loses to the recommendation, including
"do nothing" and "buy instead of build" where credible.

## Cross-cutting concerns
Security, privacy, observability, cost, capacity, operational load.
One honest paragraph each; "N/A because…" beats silence.

## Rollout and migration
How this ships incrementally, what validates each step, rollback path.

## Open questions
```

**Layers**: layer 1 (skim): Takeaways, Goals and non-goals, Design's system-context diagram. Layer 2 (on demand): Design's data model/component detail, Alternatives considered, Cross-cutting concerns.

## Intake questions

- What are the system boundaries: what is inside this design, what does it merely touch?
- What scale must it handle (requests, data volume, teams) now and in two years?
- What are the two or three flows where the risk lives?
- What existing systems, patterns, or ADRs constrain the design?
- What are the failure modes, and what must degrade gracefully vs. never fail?
- Who reviews, and what objection are they most likely to raise?

## Great vs. mediocre

Mediocre: describes only the chosen solution, in implementation-note detail, with no alternatives; the reader can't tell a decision was ever made.

Great: foregrounds trade-offs and non-goals, takes alternatives seriously, and descends into detail only where the risk is. A reviewer can disagree with a specific choice because the reasons for it are on the page.

**Fitting diagrams**: flowchart (system context), sequence (key flows), stateDiagram-v2 (lifecycles), erDiagram (data model). Semi-technical tier: keep the context diagram exec-readable.

**Review emphasis**: are alternatives real, do cross-cutting concerns get honest answers, does detail concentrate where the risk is?
