# RFC

**Purpose**: put a proposal through structured comment and approval. An RFC is a design doc plus a review workflow: named approvers, a comment period, and a status that converges.

**Audience**: the named approvers first; every affected team second.

**Length**: 2–6 pages. The workflow metadata matters as much as the prose.

## Skeleton

```
# RFC-NNN: Title
Author(s). Approvers (named people who must sign off).
Status: draft → discussion → accepted | abandoned. Comment deadline.

## Takeaways
One-line orient statement (what this RFC proposes and what approval it
needs), then 3–5 bullets: the problem, the proposal, the main tradeoff,
and what's explicitly out of scope. Not a paragraph; see `/doc-style`.

## Goals and non-goals

## Background
Just enough for an affected engineer who hasn't followed the topic.

## Proposal
The design, top-down.

## Alternatives considered
Including "do nothing".

## Risks, security, privacy

## Dependencies and affected teams
Who must change something, and whether they've seen this yet.

## Rollout

## Open questions
The specific points where the author wants reviewer input; an RFC
that asks nothing gets rubber-stamped, not reviewed.
```

**Layers**: layer 1 (skim): Takeaways, Goals and non-goals, Proposal's top-level design. Layer 2 (on demand): Background, Proposal detail, Alternatives considered, Risks/security/privacy.

## Intake questions

- Who are the approvers by name, and what objection will each most likely raise?
- When does the comment period close, and what happens to unresolved threads?
- Which teams are affected but not approvers, and how do they find out?
- Which parts are genuinely open for input vs. already decided (be honest in the doc)?
- What is the smallest reviewable version of this proposal?

## Great vs. mediocre

Mediocre: buries the ask, names no approvers, and never converges; discussion trails off with the status still "draft".

Great: makes the decision reviewable: explicit ask, named approvers, honest open-questions list, fairly-argued alternatives, and a status that reaches accepted or abandoned.

**Fitting diagrams**: whatever the proposal needs: sequence for protocols, flowchart for processes. Semi-technical tier.

**Review emphasis**: is the ask explicit, are approvers named, do the open questions invite real input?
