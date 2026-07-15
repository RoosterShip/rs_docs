---
name: doc-concept
description: Interview your way from a rough idea to an approved document concept — contract, argument map, and ranked outline.
disable-model-invocation: true
argument-hint: "[topic, or paths to rough notes]"
---

# From idea to approved concept

Produce `docs/<slug>/concept.md`: a document contract, an argument map, and a ranked outline the user approves before any prose is written. The concept is where a weak document gets fixed cheaply — a beautifully written draft of a strategically wrong outline is wasted work.

Do not draft the document. That is `/doc-writeup`'s job, and it requires the approved concept this skill produces.

## 1. Ingest

Read every note, file, and link the user points at. Look up facts in the environment — codebase, existing docs, prior ADRs — yourself. Summarize the raw material back in at most ten bullets.

Done when: the user confirms the summary misses nothing decision-critical.

## 2. Pick the document type

Load the `/doc-types` index. Recommend one type with a one-sentence reason tied to the reader's job; offer the runner-up if the choice is close.

Done when: the user confirms the type and that type's file is loaded.

## 3. Fill the contract

Run a `/doc-interviewing` session over the contract below, plus the type-specific intake questions from the loaded type file. The most important field is **reader action after reading** — it must be a verb a reader can perform ("approve moving service ownership to game teams"), never a state ("understand the system"). If the intended action is vague, the document will be vague.

<document-contract>
- Document type:
- Primary audience (the decider):
- Secondary audience (advisors, implementers):
- Hidden audience (who gets it forwarded):
- Reader technical level:
- Decision owner:
- Decision needed:
- Recommended decision:
- Reader action after reading:
- Non-goals:
- Top 3 evaluation criteria (ranked):
- Alternatives considered:
- Main tradeoff:
- Evidence available:
- Evidence missing:
- Distribution channel:
- Document lifespan (ephemeral decision vs durable reference):
- Door type (one-way / two-way):
</document-contract>

Done when: every field holds a specific, user-confirmed value.

## 4. Build the argument map

The step that tests whether the recommendation actually follows from the analysis. Produce:

- The decision this document drives
- Top 3 goals, ranked
- Top 3 constraints, ranked
- The recommendation
- The causal link from each goal to the recommendation
- The strongest credible alternative
- Why the recommendation beats that alternative
- Evidence that is weak, missing, or assumed

Be skeptical. If the recommendation does not clearly follow from the goals — or a rival option satisfies them equally well — tell the user now, before anything is drafted.

Done when: every goal has a causal link to the recommendation, and the user has corrected the priorities and the recommendation.

## 5. Prioritize and trace

Group every goals/challenges/requirements list into **must solve / should improve / nice to have**. Then build the traceability matrix:

| Goal or challenge | Design choice | Why this follows |
|---|---|---|

Each "why" names a mechanism. A row that reads as hand-waving means the recommendation is under-argued — resolve it with the user before continuing.

Done when: no row is hand-wavy.

## 6. Write the ranked outline

Build the outline from the type's skeleton: decision and recommendation on page one, sections ordered by the ranked goals, background pushed to the appendix. Mark where each Mermaid diagram goes, choosing types per `/doc-mermaid`'s audience tiers.

Write the whole concept to `docs/<slug>/concept.md` in the layout defined by [CONCEPT-FORMAT.md](CONCEPT-FORMAT.md), with `status: in-review`.

Done when: the file exists and the outline traces every section to a contract or argument-map entry.

## 7. The gate

Present the concept file to the user for approval — this is the control point that prevents a polished draft of the wrong document. Revise until they approve; on explicit approval, set `status: approved` and point them at `/doc-writeup`.

Done when: the frontmatter says `approved` because the user said so.
