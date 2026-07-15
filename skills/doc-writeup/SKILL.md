---
name: doc-writeup
description: Turn an approved concept into the finished document — gap research, draft, review passes, style scrub, validated diagrams.
disable-model-invocation: true
argument-hint: "[docs/<slug> or path to concept.md]"
---

# From approved concept to finished document

Produce `docs/<slug>/<slug>.md`: the final document, drafted from the approved outline and hardened by review passes. The thinking already happened in the concept; this skill's job is faithful, well-crafted execution of it.

## 1. Load the approved concept

Find `docs/<slug>/concept.md` with `status: approved`. Missing or still `in-review` — send the user to `/doc-concept` and stop; drafting without the approved outline recreates exactly the weak documents this pipeline exists to prevent. If discussion since approval has changed the recommendation or priorities, update the concept and re-present the outline for fresh approval first.

Done when: an approved, current concept is loaded.

## 2. Close the evidence gaps

Work the concept's "Open items for writeup" list. Facts come from legwork — the codebase, existing docs, the web. Decisions still open go to the user through a `/doc-interviewing` session.

Done when: every listed gap is resolved, converted to an explicitly marked assumption, or moved to the document's Open Questions.

## 3. Draft

Write section by section from the outline, in the type's skeleton from `/doc-types`, applying `/doc-style` as you write — layered structure and clean prose are drafted in, not patched on. [SECTION-GUIDANCE.md](SECTION-GUIDANCE.md) shows the weak-vs-strong pattern for each section of a decision-driving document. Write diagrams at the outline's marked points following `/doc-mermaid`.

Write for a reader with no access to this conversation: the document introduces its own context and never references the discussion that produced it.

Done when: every outline section is drafted and every recommendation traces to a ranked goal.

## 4. Critique

Invoke `/doc-review` in findings-only mode for the skeptic and architect passes, judged against the concept's contract.

Done when: a findings list exists, each finding with a specific fix.

## 5. Rewrite the substance

Fix every finding, or record with the user why it stands. Substance first — polish waits until the argument survives.

Done when: each finding is resolved or explicitly waived by the user.

## 6. Polish

Run the `/doc-review` editor pass, then the full `/doc-style` scrub: every line checked against AI-TELLS, every benefit claim against GENERIC-CLAIMS, and a final standalone-reading check for conversational residue.

Done when: a complete read yields zero style hits and nothing that requires the conversation to understand.

## 7. Validate the diagrams

```
${CLAUDE_PLUGIN_ROOT}/scripts/validate-mermaid.sh docs/<slug>/<slug>.md
```

Fix failures per `/doc-mermaid` and re-run.

Done when: the script exits 0.

## 8. The first-page test

Confirm a busy reader can answer, from the first page alone: why am I reading this; what decision is requested; what is the recommendation; why is it better than the alternatives; what are the main tradeoffs. Report the five answers to the user, with the document's path, and suggest an independent `/doc-review` before it ships.

Done when: all five answers come from page one and the user has the report.
