# Architecture decision record

**Purpose**: record one architecturally significant decision so a reader years later understands why it was made. ADRs are append-only history: a changed decision gets a new ADR that supersedes the old one, never an edit.

**Audience**: future engineers (including future you) with none of today's context.

**Length**: one page. One decision per record.

## Skeleton

```
# ADR-NNN: Title (short noun phrase: "Use PostgreSQL for the ledger")

## Status
Proposed | Accepted | Deprecated | Superseded by ADR-MMM. Date.

## Context
The forces at play (technical, organizational, political), written
value-neutrally. What makes this decision necessary and hard.

## Decision
"We will …": active voice, one decision.

## Consequences
The resulting context: what becomes easier, what becomes harder, what new
obligations appear. The bad consequences are the section's credibility.
```

Optionally compress into a Y-statement: "In the context of [use case], facing [concern], we decided for [option] to achieve [quality], accepting [downside]."

**Layers**: single layer, one page; the Decision line is already the takeaway. No separate orient line or takeaways block; at this length they'd be redundant with the title and Decision section.

## Intake questions

- What makes this decision hard to reverse? (Easily reversed decisions rarely need an ADR.)
- What forces are in tension, and which political or organizational ones are unstated?
- What options were live at the moment of decision?
- What gets worse under this decision, concretely?
- Which existing ADRs does this relate to or supersede?

## Great vs. mediocre

Mediocre: a decision-free "we built X" writeup: no forces, no alternatives implied, consequences all positive.

Great: the context section makes the reader feel the tension; the consequences section admits what got harder. Short enough that it was actually written the day the decision happened.

**Fitting diagrams**: usually none; at most one small flowchart if the decision is about a flow.

**Review emphasis**: is exactly one decision recorded, are the forces honest, do consequences include the bad ones?
