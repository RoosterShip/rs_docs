---
name: doc-style
description: Prose doctrine for professional documents that busy readers skim and act on. Use when drafting or editing any document section, when a summary or opening needs writing, or when another skill needs the style rules or the AI-tell scrub.
---

# Writing for readers who skim, then commit

The reader is busy, often non-technical, and will decide something based on this document. Every rule below serves one outcome: the reader gets the point at whatever depth they read.

## Layer the document (30-3-30)

Write so the document works at three depths:

- **30 seconds** — title, first paragraph, and the ask. A reader who stops here can still react correctly.
- **3 minutes** — headings, the first sentence of each section, and the tables. This layer carries the whole argument.
- **30 minutes** — full body and appendices, for the reader who needs to verify.

Put the bottom line up front: recommendation and reason in the first paragraph, never built up to. Detail flows downward in descending importance; exhaustive background lives in an appendix.

## Open with SCQA

Build the executive summary as Situation (a fact the reader already accepts), Complication (what changed and why it demands action), Question (implicit), Answer (the recommendation). One paragraph, plain language, states the recommendation and the reason.

## Headings are assertions

Write headings as complete-sentence claims: "Caching cuts p99 latency by 40%", not "Caching". A skimmer reading only the headings should receive the entire argument. If a heading can't become a claim, the section probably has no point yet.

## Present comparisons as tables

Options, criteria, tradeoffs, and scores go in tables — structured comparison reads at a glance. Reasoning and narrative stay in prose. One idea per paragraph, topic sentence first.

## Sentence-level rules

- Average 15–20 words per sentence; vary the lengths deliberately. A run of same-shaped sentences reads as machine output.
- Active voice, actor first: "The service retries the request."
- Quantify instead of qualifying: "cuts p99 from 800ms to 120ms", not "significantly faster".
- Plain verbs: has, uses, is, runs, needs.
- Own recommendations in first person: "I recommend", "we chose X because".
- Sentence-case headings. Straight quotes.
- At most two unexplained technical terms per page when the audience is mixed; define the rest on first use.
- State what gets worse under the recommendation. Honest tradeoffs are what make the recommendation credible.

## The document stands alone

Write for a reader with zero access to the conversation that produced the document. The document names its own context, dates, and decisions. Any phrasing that leans on the chat history ("as discussed", "as answered above", "per your question") is a defect.

## Before delivery

Check every line against [AI-TELLS.md](AI-TELLS.md) — the vocabulary and constructions that make readers dismiss text as machine-written, each with its replacement move.

Back every benefit claim with a mechanism. [GENERIC-CLAIMS.md](GENERIC-CLAIMS.md) lists the claims that always need one, with weak→better rewrite pairs.
