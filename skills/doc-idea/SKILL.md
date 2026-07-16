---
name: doc-idea
description: Interview your way from a rough idea to a Notion idea page (contract, argument map, and ranked outline), ready for you to review and comment on in Notion.
disable-model-invocation: true
argument-hint: "[topic, or paths to rough notes] [parent Notion page]"
---

# From idea to a reviewable idea page

Produce a Notion idea page: a document contract, an argument map, and a ranked outline. Create it directly in Notion so it gets read and commented on properly there, not approved inside a terminal conversation. The idea page is where a weak document gets fixed cheaply. A beautifully written draft of a strategically wrong outline is wasted work.

Do not draft the document. That is `/doc-writeup`'s job, and it requires an idea page that has reached `Status: approved`, which happens in Notion via `/doc-feedback`, not in this skill.

## 1. Confirm Notion and resolve the parent

Run `/doc-notion`'s connectivity check first. Then resolve the parent Notion page this document will ultimately live under: use the URL if the user gave one, otherwise ask for it before continuing. Nothing gets created until the parent is known.

Done when: Notion is connected and the parent page is confirmed.

## 2. Ingest

Read every note, file, and link the user points at. Look up facts in the environment (codebase, existing docs, prior ADRs) yourself. Summarize the raw material back in at most ten bullets.

Done when: the user confirms the summary misses nothing decision-critical.

## 3. Pick the document type

Load the `/doc-types` index. Recommend one type with a one-sentence reason tied to the reader's job; offer the runner-up if the choice is close.

Done when: the user confirms the type and that type's file is loaded.

## 4. Fill the contract

Run a `/doc-interviewing` session over the contract below, plus the type-specific intake questions from the loaded type file. The most important field is **reader action after reading**: it must be a verb a reader can perform ("approve moving service ownership to game teams"), never a state ("understand the system"). If the intended action is vague, the document will be vague.

Set a working title in the same pass, following `/doc-style`'s title rule (a label, not a thesis). This is a working title only; `/doc-writeup` runs a full title-selection ceremony once the content is final.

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

Done when: every field holds a specific, user-confirmed value, including the working title.

## 5. Build the argument map

The step that tests whether the recommendation actually follows from the analysis. Produce:

- The decision this document drives
- Top 3 goals, ranked
- Top 3 constraints, ranked
- The recommendation
- The causal link from each goal to the recommendation
- The strongest credible alternative
- Why the recommendation beats that alternative
- Evidence that is weak, missing, or assumed

**Goal framing.** A goal is a desired end-state, not the negation of a problem. Write each as end-state → the gap it closes → a signal you're closing it. Cap primary goals at ~3 and rank them. A goal fails this test if it starts with "reduce/avoid/fix/stop" or only makes sense as the inverse of a current pain: rewrite it as the state you're moving toward before it enters the map.

Be skeptical. If the recommendation does not clearly follow from the goals, or a rival option satisfies them equally well, tell the user now, before anything is drafted.

Done when: every goal has a causal link to the recommendation, and the user has corrected the priorities and the recommendation.

## 6. Prioritize and trace

Group every goals/challenges/requirements list into **must solve / should improve / nice to have**. Then build the traceability matrix:

| Goal or challenge | Design choice | Why this follows |
|---|---|---|

Each "why" names a mechanism and must pass a discriminating test: would a plausible rival design fail this row? If every rival would satisfy the row equally well, the row is goal-washing: it justifies nothing. Resolve it with the user before continuing.

Done when: no row is hand-wavy and every row passes the discriminating test.

## 7. Write the ranked outline and create the idea page

Build the outline from the type's skeleton: decision and recommendation on page one, sections ordered by the ranked goals, background pushed to the appendix. Mark where each diagram goes as a plain-text placeholder, choosing types per `/doc-mermaid`'s audience tiers. Nothing gets rendered yet; that's `/doc-writeup`'s job.

Compose the full idea content in the layout defined by [IDEA-FORMAT.md](IDEA-FORMAT.md). Then, immediately, use `/doc-notion`'s "Start a document" procedure: create `<Title> - construction` under the resolved parent, then `<Title> - idea` under it, with `Status: in-review`. Don't hold the content back for a terminal approval step; the whole reason this pipeline works in Notion is that review happens there, not here.

Report the idea page's URL and tell the user plainly what happens next: read it in Notion, leave inline comments wherever they want something changed, then run `/doc-feedback`. That's also how the idea page gets approved, whether that takes a revision round or nothing more than confirming they're happy with zero comments.

Done when: the idea page exists in Notion with `Status: in-review`, the outline traces every section to a contract or argument-map entry, and the user has the URL.

Done when: the idea page exists in Notion with `Status: approved`, because the user said so.
