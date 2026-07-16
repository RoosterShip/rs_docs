# Architecture doc

**Purpose**: describe a system so each reader understands it at their altitude: the exec sees the context, the architect sees the containers, the implementing team sees the components. Structured on the C4 model's zoom levels.

**Audience**: deliberately mixed. Level 1 is written for the least technical stakeholder; each level down assumes more.

**Length**: 4–10 pages. Most systems need only levels 1–2; add level 3 for the parts one team is actively building.

## Skeleton

```
# Title
Author(s), status, date, linked ADRs.

## Takeaways
One-line orient statement (what system this describes and who's reading
at which altitude), then 3–5 bullets: what the system does, for whom, the
one or two defining architectural choices, and the main tradeoff. Not a
paragraph; see `/doc-style`.

## Goals and quality attributes
Ranked. The qualities the architecture is shaped by (availability,
latency, cost, team autonomy), with the target for each.

## Level 1: System context
The system as one box: its users and the external systems it talks to.
This section IS the non-technical reader's view; jargon-free.
[mermaid: flowchart, system, actors, external systems]

## Level 2: Containers
The deployable pieces: apps, services, databases, queues, each with its
responsibility and technology, and why it exists as a separate piece.
[mermaid: flowchart, containers and their interactions]

## Level 3: Components (only where needed)
Inside the one or two containers where current work or risk lives.

## Key decisions
The load-bearing choices, each in one paragraph, linking to its ADR.

## Risks and evolution
What strains first as load or scope grows; what the architecture makes
cheap or expensive to change later.

## Appendix
Deeper diagrams, data flows, capacity math.
```

**Layers**: layer 1 (skim): Takeaways, Goals and quality attributes, Level 1: System context. Layer 2 (on demand): Level 2–3, Key decisions, Risks and evolution, Appendix. The C4 zoom levels are the layering mechanism made explicit.

## Intake questions

- Who reads this, and what is the deepest level each reader group needs?
- What quality attributes actually shaped this architecture, ranked?
- Which containers carry the current risk or active work (those get level 3)?
- Which decisions deserve ADRs that don't exist yet?
- What is expected to change in the next year, and where does the architecture absorb it?

## Great vs. mediocre

Mediocre: one enormous everything-diagram plus a component inventory: accurate, unreadable, no altitude control, no *why*.

Great: each level readable by its intended audience on its own; every separation of pieces justified; key decisions traced to ADRs; the risks section admits where the architecture strains.

**Fitting diagrams**: one flowchart per C4 level (keep level 1 under ten nodes), sequence diagrams for the critical flows in level 2–3 sections.

**Review emphasis**: can a non-engineer stop after level 1 and still be correctly informed; does each level down earn its added detail?
