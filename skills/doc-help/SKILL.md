---
name: doc-help
description: The map of the rs-docs skills — which to run when, and how they connect.
disable-model-invocation: true
---

# The rs-docs map

Show the user where they are in the documentation pipeline and which skill to run next. If they arrived with a document already in progress, check `docs/<slug>/concept.md`'s status and point at the right stage.

## The main flow: idea → shipped document

1. **`/doc-concept`** — start here with a topic or rough notes. Interviews you into a document contract, argument map, and ranked outline; ends with `docs/<slug>/concept.md` awaiting your approval. Approving the outline is the pipeline's control point: fix the argument here, cheaply.
2. **`/doc-writeup`** — takes the approved concept, researches remaining gaps, drafts, runs skeptic/architect/editor review passes, scrubs the style, validates every diagram. Ends with `docs/<slug>/<slug>.md`.
3. **`/doc-review`** — an independent quality gate before shipping: four roles, scored rubric, ready/not-ready verdict.
4. **`/doc-publish`** — renders the finished doc to a professional PDF, or publishes it to Notion with pre-rendered diagrams.

## Standalone uses

- **`/doc-review <any doc>`** — grade any document, including ones written by hand or elsewhere.
- **`/doc-publish <any md>`** — publish any markdown document, pipeline or not.

## One-time setup

- **`/doc-setup`** — installs the toolchain: mermaid-cli plus its headless Chrome (required for diagram validation), and pandoc + tectonic + Eisvogel (optional, for print-grade PDFs).

## Underneath

Four reference skills the model reaches on its own; users never need to invoke them: `doc-types` (the eleven document templates with intake questions), `doc-style` (prose doctrine and the AI-tells scrub), `doc-mermaid` (diagram tiers, pitfalls, validation), `doc-interviewing` (the one-question-at-a-time interview).
