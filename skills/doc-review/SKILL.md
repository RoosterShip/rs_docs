---
name: doc-review
description: Review a document against the quality rubric through four roles (strategist, architect, skeptic, editor). Use when the user asks to review, critique, or grade a document, or when another skill needs a review pass on a draft.
---

# The four-role review

Grade whether a document will drive its intended decision, then report findings the author can act on. Reviewing is finding, not fixing: return findings with specific fixes, never a rewritten document.

Two modes, chosen by who invoked you:

- **Full report** (the user asked): all four roles, the scored rubric, and a verdict.
- **Findings-only** (another skill asked for specific passes, e.g. `/doc-writeup`): run the requested roles, return the findings list, skip the rubric ceremony.

## 1. Establish what the document must do

Accept either a Notion page (the common case, via `/doc-notion`) or a markdown file. Identify the document type and the intended reader action. If the page's `Related pages` field links a source idea page, that idea's contract is the ground truth; without one, infer both from the document and state your inference so the user can correct it. Load the matching type file from `/doc-types` and note its review emphasis.

Done when: type, intended reader action, and review emphasis are stated.

## 2. Run the role passes in order

Run each role as its own full pass over the document, using its prompt in [ROLES.md](ROLES.md): **Strategist** (does the decision follow from ranked goals?), then **Architect** (is it technically sound and implementable?), then **Skeptic** (which claims don't survive pushback?), then **Editor** (can a busy reader get it from page one?). Sequential passes keep each role's judgment uncontaminated by the others' concerns.

Done when: each role has produced findings (or an explicit "no findings") with evidence quoted from the document.

## 3. Score the rubric

Score every category in [RUBRIC.md](RUBRIC.md) pass/fail, with one line of quoted evidence per score. The rubric covers decision clarity, prioritization, argument quality, evidence, alternatives, tradeoffs, structure, language, plus style compliance (orient line and takeaways block present, layered/skimmable readability, short descriptive headings with deck lines, AI-tells absent, the density checklist from `/doc-style`) and diagram validity. For a markdown file with live mermaid fences, that means `${CLAUDE_PLUGIN_ROOT}/scripts/validate-mermaid.sh` exits 0; for a Notion page, a diagram is valid whether it's a native `mermaid` code block (the default, confirm it renders with no visible error) or a deliberately embedded image (the fallback, confirm it's present and unbroken).

Done when: every category has a score and evidence.

## 4. Verdict

**Ready** or **not ready**, followed by findings ranked most severe first. Each finding: what is wrong, where (quote it), and the specific fix. A document is ready only when a busy reader can answer, from the first page alone: why am I reading this, what decision is requested, what is the recommendation, why is it better than the alternatives, and what are the main tradeoffs.

Done when: the verdict and ranked findings are delivered.
