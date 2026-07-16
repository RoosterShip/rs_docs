# PRD / product spec

**Purpose**: agreement on what to build and how success will be measured; problem first, metrics before features.

**Audience**: the product trio (PM, design, engineering lead) plus the stakeholders who fund it.

**Length**: 3–6 pages.

## Skeleton

```
# Title
Author, status, stakeholders, target release.

## Takeaways
One-line orient statement (what this PRD proposes building and the
agreement it needs), then 3–5 bullets: the user problem, what we'll build,
the success metric, and what's out of scope. Not a paragraph; see `/doc-style`.

## Problem
The user problem, backed by data or research, not the feature restated
as a problem.

## Objectives and success metrics
Written BEFORE requirements. The measurable definition of success and the
number that says "this worked". If success can't be measured, the problem
isn't understood yet.

## Users and use cases
Who has the problem, and the concrete scenarios where it bites.
[mermaid: journey (the current painful path, if it clarifies)]

## In scope
The requirements, ranked must / should / nice. User-story form where it
helps: as a <user>, I want <capability>, so that <benefit>.

## Out of scope
Intentional exclusions, so scope isn't relitigated feature by feature.

## Dependencies and constraints

## Assumptions and open questions

## Milestones
```

**Layers**: layer 1 (skim): Takeaways, Problem, Objectives and success metrics. Layer 2 (on demand): Users and use cases detail, In scope/Out of scope line items, Dependencies and constraints.

## Intake questions

- What evidence says this problem is real and worth solving now?
- What single metric decides whether this shipped successfully, and what is its current value?
- Who is the primary user, and what do they do today instead?
- What is explicitly out of scope for this cycle?
- What is the launch gate: what must be true to ship?
- Which requirements are must vs. nice, and who breaks ties?

## Great vs. mediocre

Mediocre: a feature list with no measurable goal; the "problem" is the feature description reworded, success is "launch it".

Great: problem-first with data, metrics defined before features, a real out-of-scope list, and requirements ranked so engineering can cut from the bottom under pressure.

**Fitting diagrams**: journey (current vs. future user path), flowchart (core flow). Exec tier.

**Review emphasis**: are metrics defined before requirements, is out-of-scope explicit, does every requirement trace to the problem?
