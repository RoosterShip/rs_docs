---
name: doc-help
description: The map of the rs-docs skills, which to run when, and how they connect.
disable-model-invocation: true
---

# The rs-docs map

Show the user where they are in the documentation pipeline and which skill to run next. If they arrived with a document already in progress, fetch it via `/doc-notion` and check its Document Info block's `Status` to find the right stage.

## The main flow: idea to shipped document

1. **`/doc-idea`**: start here with a topic or rough notes, and the parent Notion page the finished document will live under. Interviews you into a document contract, argument map, and ranked outline, then creates the idea page directly in Notion. No terminal approval step: reading and commenting on it in Notion is the pipeline's control point instead.
2. **`/doc-feedback`**: read inline Notion comments on the idea (or later, the writeup) page, discuss them with you, and revise, or approve the idea page outright when you have nothing to change. This is the only path from `in-review` to `approved`. Run it as many times as you want, on either page, in any order.
3. **`/doc-writeup`**: takes the approved idea, researches remaining gaps, runs a title-selection ceremony, drafts, runs skeptic/architect/editor review passes, scrubs the style, embeds every diagram. Ends with a writeup page.
4. **`/doc-review`**: an independent quality gate before shipping: four roles, scored rubric, ready/not-ready verdict.
5. **`/doc-publish`**: promotes the finished writeup page out of construction and into its final place under the parent page. Republishing after a later revision updates that same page in place.

Changed your mind after publishing? Run `/doc-feedback` on the idea page again, then `/doc-writeup` again: it drafts a fresh writeup from the revised idea without disturbing what's already shipped, and the next `/doc-publish` updates the shipped page once you're ready.

## Standalone uses

- **`/doc-review <any page or doc>`**: grade any document, Notion page or markdown file, including ones written by hand or elsewhere.
- **`/doc-export <any Notion page>`**: convert any Notion page to PDF and/or markdown, pipeline or not.

## One-time setup

- **`/doc-setup`**: confirms the Notion connection (required), and installs the local toolchain: mermaid-cli plus its headless Chrome (required for diagram validation), and pandoc + tectonic + Eisvogel (optional, for print-grade PDFs via `/doc-export`).

## Underneath

Reference skills the model reaches on its own; users never need to invoke them directly: `doc-notion` (Notion page mechanics: page tree, content limits, diagram embedding, comment reading), `doc-types` (the eleven document templates with intake questions), `doc-style` (prose doctrine and the AI-tells scrub), `doc-mermaid` (diagram type selection, pitfalls, validation), `doc-interviewing` (the one-question-at-a-time interview).
