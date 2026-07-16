# Decision memo

**Purpose**: get one named person to approve one option among credible alternatives. The archetype of the decision-doc family; other types borrow this structure.

**Audience**: the decision owner first; advisors and implementers second. Usually mixed technical levels: write the main body for the least technical person whose approval matters.

**Length**: 2–4 pages plus appendix.

## Skeleton

```
# Title (names the decision, not the topic)

## Takeaways
One-line orient statement (what this memo is and the decision it drives),
then 3–5 bullets: the problem, the ask, the recommendation, the main
tradeoff, and what's explicitly not being asked. Not a paragraph; see
`/doc-style`.

## Decision needed
The specific approval requested, from whom, by when. State whether this is
a one-way door (hard to reverse, deserves scrutiny) or a two-way door
(cheap to reverse, decide fast).

## Context
Only the background needed to understand the decision. History goes to the appendix.

## Goals
Ranked, 3–5 maximum. Ranked because they are not equally important.

## Non-goals
What this memo intentionally does not solve.

## Current challenges
Grouped by severity or impact, never a flat list.

## Options considered
Current state, the recommendation, and at least one serious alternative.
A scoring table: criteria (weighted) × options. The rejected alternative is
represented fairly; a strawman here discredits the whole memo.

## Recommendation
The concrete proposal, specific enough to act on.

## Why this recommendation
Trace each ranked goal to a design choice:
"Because [goal], we recommend [choice]. This works because [mechanism].
The tradeoff is [cost]."

## Tradeoffs and risks
What gets worse, who takes on new responsibility, what the migration costs,
what would make us reverse the decision.

## Rollout plan
Phases, owners, validation points.

## Open questions
Only genuinely unresolved ones.

## Appendix
Detailed analysis, raw data, extra diagrams.
```

**Layers**: layer 1 (skim): Takeaways, Decision needed, Recommendation, Why this recommendation. Layer 2 (on demand): Context, Options considered detail, Rollout plan, Appendix.

## Intake questions

- Who is the single approver (the DACI "A")? Who drives, who contributes, who is only informed?
- Is this a one-way or two-way door? What would reversing cost?
- What are the top three evaluation criteria, ranked, and which one wins when they conflict?
- What is the strongest credible alternative, argued by its best advocate?
- What deadline forces this decision now? What happens if nothing is decided?
- What evidence exists (incidents, data, benchmarks) and what is missing?

## Great vs. mediocre

Mediocre: "This document explores options for improving backend platform architecture and discusses potential paths forward." Goals unranked, benefits generic, one pre-cooked option beside strawmen.

Great: "We should standardize new backend services on a platform-owned runtime with game-team-owned service logic, because it directly addresses our two highest-priority problems: production firefighting caused by unclear ownership, and dependence on a small number of backend specialists." Every benefit names a mechanism; the memo says what gets worse.

**Fitting diagrams**: flowchart (option paths, ownership boundaries), timeline (rollout). Exec-tier only.

**Review emphasis**: is the ask explicit on page one, does the opening lead with a takeaways block rather than a prose paragraph, are goals ranked, is the rejected alternative credible, does the memo state what gets worse?
