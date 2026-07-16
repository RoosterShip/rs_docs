---
name: doc-writeup
description: Turn an approved idea page into the finished writeup page in Notion (gap research, title selection, draft, review passes, style scrub, embedded diagrams).
disable-model-invocation: true
argument-hint: "[idea page URL]"
---

# From approved idea to finished writeup page

Produce the finished writeup page in Notion, drafted from the approved idea and hardened by review passes. The thinking already happened in the idea page; this skill's job is faithful, well-crafted execution of it.

## 1. Load the approved idea page

Run `/doc-notion`'s connectivity check, then fetch the idea page. Require `Status: approved`. Missing or still `in-review`: send the user to `/doc-idea` or `/doc-feedback` and stop; drafting without the approved outline recreates exactly the weak documents this pipeline exists to prevent. If discussion since approval has changed the recommendation or priorities, send the user to `/doc-feedback` on the idea page first and re-check its status before continuing.

Done when: an approved, current idea page is loaded.

## 2. Close the evidence gaps

Work the idea page's "Open items for writeup" list. Facts come from legwork: the codebase, existing docs, the web. Decisions still open go to the user through a `/doc-interviewing` session.

Done when: every listed gap is resolved, converted to an explicitly marked assumption, or moved to the document's Open Questions.

## 3. Choose the title

The idea page carries a working title only. Now that the content is settled, generate 5 candidate titles against `/doc-style`'s title rule (a label, not a thesis: one clause, at most one colon, 4-8 words, front-loaded), each drawing on the idea's recommendation and decision from a different angle. Present them to the user as options, plus an explicit offer to supply their own instead.

Done when: one title is chosen, either from the candidates or from the user.

## 4. Draft

Write section by section from the idea's outline, in the type's skeleton from `/doc-types`, applying `/doc-style` as you write: layered structure and clean prose are drafted in, not patched on. [SECTION-GUIDANCE.md](SECTION-GUIDANCE.md) shows the weak-vs-strong pattern for each section of a decision-driving document. Place diagrams at the outline's marked points as mermaid fences, choosing types per `/doc-mermaid`'s audience tiers; they get validated and embedded as images in the next step, not before.

Write for a reader with no access to this conversation: the document introduces its own context and never references the discussion that produced it. Hold the full draft in conversation; nothing is written to Notion yet.

Done when: every outline section is drafted, every recommendation traces to a ranked goal, and every planned diagram exists as a mermaid fence.

## 5. Create the writeup page

Validate every diagram fence in the draft per `/doc-mermaid`. By default, a validated fence stays exactly as it is: Notion renders `mermaid` code blocks natively, so nothing needs converting. Reach for `/doc-notion`'s "Embedding a diagram" fallback (render to SVG, upload, splice in the image) only when a specific diagram needs custom theming, brand colors, or is heading toward a high-fidelity PDF export; that's a deliberate choice per diagram, not the default move.

Use `/doc-notion`'s "Add the writeup" procedure to create `<Title> - writeup` (the chosen title) under the idea page's construction page, with `Status: in-review`, `Related pages: Source idea → <idea page URL>`, and the drafted content. Patch the idea page's `Related pages` line to add `Writeup → <writeup page URL>`.

Done when: the writeup page exists in Notion with every diagram either a native mermaid block or, where deliberately chosen, an embedded image, and the idea page links to it.

## 6. Critique

Invoke `/doc-review` in findings-only mode for the skeptic and architect passes, against the live writeup page, judged against the idea page's contract.

Done when: a findings list exists, each finding with a specific fix.

## 7. Rewrite the substance

Fix every finding, or record with the user why it stands, applying `/doc-notion`'s targeted-vs-pervasive rule to update the page. Substance first: polish waits until the argument survives.

Done when: each finding is resolved or explicitly waived by the user.

## 8. Polish

Run the `/doc-review` editor pass, then the full `/doc-style` scrub: every line checked against AI-TELLS, every benefit claim against GENERIC-CLAIMS, and a final standalone-reading check for conversational residue. Then run `/doc-style`'s density checklist as its own pass, section by section: it's pass/fail, not a vibe check, and it's what usually separates a document that reads well in the terminal from one that actually reads well in Notion. Apply fixes the same way as step 7.

Done when: a complete read yields zero style hits, the density checklist passes on every section, and nothing requires the conversation to understand.

## 9. The first-page, skim, and squint tests

Fetch the writeup page fresh and confirm a busy reader can answer, from the first page alone: why am I reading this; what decision is requested; what is the recommendation; why is it better than the alternatives; what are the main tradeoffs. Then run the skim test from `/doc-style`: read only the headings, their deck lines, and first sentences, top to bottom, skipping everything else. That pass alone must still convey the whole argument. If it doesn't, the gap is a heading, deck, or topic sentence carrying no signal, not a missing paragraph.

Then run the squint test. Look at the page without reading a single word: does it look like distinct chunks with clear breaks, or a gray wall? A document that passes the first-page and skim tests can still fail this one if labels are welded to their explanations, paragraphs run long, or nothing marks where one idea ends and the next begins. Fix per `/doc-style`'s whitespace rules before moving on.

Report the five answers and the skim-test and squint-test results to the user, with the writeup page's URL, and suggest an independent `/doc-review` or a `/doc-feedback` round before it ships with `/doc-publish`.

Done when: all five answers come from page one, the headings-decks-and-first-sentences pass conveys the whole argument, the page reads as distinct chunks at a glance, and the user has the report.
