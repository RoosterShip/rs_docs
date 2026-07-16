---
name: doc-style
description: Prose doctrine for professional documents that busy readers skim and act on. Use when drafting or editing any document section, when a summary or opening needs writing, or when another skill needs the style rules or the AI-tell scrub.
---

# Writing for readers who skim, then commit

The reader is busy, often non-technical, and will decide something based on this document. Every rule below serves one outcome: the reader gets the point at whatever depth they read.

## Design for the skimmer

Readers scan; they don't read. Eye-tracking research puts typical page consumption at roughly 25% of the text per visit (NN/g, *Text Scanning Patterns*). The readers who get the most out of a scan follow a **layer-cake pattern**: headings and first sentences read in sequence, dipping into a paragraph's body only when its heading and opening line have earned the attention (NN/g, *Layer-Cake Pattern*). Descriptive, specific headings are what make that dip decision possible; a vague heading gets skipped along with everything under it. Where the page doesn't support layer-caking, readers fall into an **F-shaped pattern** instead: heavy attention on the first couple of lines and the left edge, a collapsing right side, and buried content that's never seen at all (NN/g, *F-Shaped Pattern*).

Every rule below exists to make sure the 25% that actually gets read carries the whole argument, and that nothing decision-critical is hiding on the right edge or three lines into a paragraph.

## Design for the eye, not just the reader

Whitespace is not empty; it's a signal. Readers measurably comprehend more from a page with more of it (roughly a 20% comprehension gain in controlled reading tests), and about 80% of readers say they prefer it (Wichita State/Chaparro, via IxDF, "The Power of White Space"). Two kinds do different jobs: macro whitespace (the gap between blocks) is what makes a page scannable at a glance; micro whitespace (the gap between lines and paragraphs within a block) is what makes each block legible once the eye lands there (IxDF; Caktus Group, "White Space Explained"). A document needs both, deliberately placed, not left to whatever the prose happens to produce.

The governing rule is proximity: the space between two groups must read as visibly larger than the space within a group, or the reader can't tell where one idea ends and the next begins (Gapsy, "Proximity Design Principle"; NN/g on proximity). Spacing is part of the argument's structure, not decoration on top of it.

#### Never weld a label to its explanation

A bold label and its explanation never share a line. The label goes on its own line; the explanation is the next block beneath it, not text tacked onto the same line after it. The label grabs the eye, the reader moves on, and whatever comes after it on that line goes unread. Not this:

> **Stable and trustworthy.** The platform is dependable, and it detects and explains its own failures before a game team does.

This, for a short point:

> **Stable and trustworthy**
>
> The platform is dependable, and it detects and explains its own failures before a game team does.

Inside a list, the same separation is a nested sub-bullet instead of a blank-line block:

> - **Stable and trustworthy**
>     - The platform is dependable, and it detects and explains its own failures before a game team does.

A set of such labeled points becomes a labeled bullet list built from exactly that pattern, not a stack of run-in paragraphs.

**Narrow exception: pure key/value.** A short label immediately followed by a short value, with no explanatory sentence, stays inline: `**Status:** in-review`, `**Cost:** 3 replicas`. The moment what follows becomes a sentence that explains rather than a value that states, it moves to its own line. `**Cost:** 3 replicas` is a value; `**Cost.** The backend must run three replicas minimum, because...` is an explanation and must split.

That's different again from a bold label sitting alone on its own line with a full paragraph below it, standing in for a heading it isn't:

> **The problem**
>
> Partial refunds retry through an async queue that can double-charge on replay. The queue delivers at least once, so a request that times out and gets retried can debit the same refund twice, and the current reconciliation job only catches it hours later.

One sentence beneath a label is a separated explanation. Several sentences beneath a label is a fake heading: that content is several sentences deep, and the bold line isn't a real heading, it's not in the outline, nothing links to it, no tool parsing heading structure sees it. If the content is substantial enough to be its own scannable chunk, it has earned a real heading instead: promote it to `###` (see "Reserve headings for the outline" below) and give it a deck line.

#### One idea per paragraph, two to three lines

Break anything running past about four lines. Several short paragraphs read faster than one dense block, even at the same total word count.

#### Leave a blank line between every distinct idea

Two consecutive paragraphs with no gap read as one paragraph, no matter how different their content.

The gap between sections should read as visibly bigger than the gap between paragraphs within a section. That difference is what tells the reader where one cluster of thought ends and the next begins.

#### Use a horizontal rule between major top-level sections

A `---` between chapters gives the page macro whitespace and stops a multi-section document from reading as one continuous slab, especially once it's long enough to have distinct movements: background, then analysis, then recommendation.

#### Give the load-bearing line room

The single sentence that carries the argument (the reason the recommendation beats the alternative, the number that makes the problem real) gets its own line, with blank space above and below, instead of sitting mid-paragraph where the eye can walk past it.

#### When in doubt, add space, not remove it

A longer, airier document beats a shorter, denser one. Density is what stops people reading, not page count.

## Layer the document (30-3-30)

Write so the document works at three depths, applying the layer-cake pattern to document structure:

- **30 seconds**: title, orient line, and takeaways block. A reader who stops here can still react correctly.
- **3 minutes**: headings and their deck lines, the first sentence of each section, and the tables. This layer carries the whole argument.
- **30 minutes**: full body and appendices, for the reader who needs to verify.

Detail flows downward in descending importance; exhaustive background lives in an appendix. Keep disclosure to these two working layers: main body and appendix. A third layer (an appendix that links to another doc that links to a spreadsheet) hides content instead of organizing it (NN/g, *Progressive Disclosure*).

## Orient, then lead (ORIENT-THEN-BLUF)

Open with exactly one line naming what this document is and the decision it drives (the reader's shared context, stated rather than assumed). Only then give the bottom line, on its own line, with a blank line between them: the orient statement is one block, the recommendation is another, and Notion (or any renderer) needs that gap to show them as two things, not one packed line. Never open cold with the recommendation itself: a reader who doesn't yet know what they're looking at can't evaluate an answer to a question nobody told them (Wikipedia, *BLUF*; NN/g, *Inverted Pyramid*).

> This design doc proposes how checkout handles partial refunds.
>
> **Recommendation:** process them synchronously against the ledger, not through the existing async reconciliation queue.

This orient line is a plain sentence or a blockquote, not a bold label. Nothing above the first heading needs bold styling to earn its place; it's framing, not a labeled point.

## The takeaways block

Immediately under the orient line, a takeaways block replaces the prose-paragraph executive summary: 3–5 labeled points covering the situation or problem, the ask, the recommendation, the main tradeoff, and anything explicitly not being asked. A prose-paragraph summary is a defect in a decision document. It forces a linear read exactly where the reader is scanning fastest. Each label sits on its own line; its explanation is one line beneath it, roughly one sentence, per "Never weld a label to its explanation" above. An explanation that runs to a second line is two ideas under one label, and needs splitting.

> - **Problem**
>     - Partial refunds retry through an async queue that can double-charge on replay.
> - **Ask**
>     - Approve moving partial refunds to a synchronous ledger write.
> - **Recommendation**
>     - Synchronous write, guarded by an idempotency key.
> - **Tradeoff**
>     - Checkout latency increases by ~40ms on refund calls.
> - **Not asking**
>     - No change to full-refund handling.

SCQA (situation, complication, question, answer) still shapes the thinking behind the bullets; it just no longer dictates a paragraph as the delivery format.

## The title is a label, not a thesis

A document title states what the document is, in one clause, and stops. It is not the summary; the takeaways block carries the summary.

At most one colon: a type prefix like `RFC-001:` is fine, but never nest a second colon to smuggle a subtitle in behind it. Complicated punctuation in a title is a sign it's trying to do too much. Not this:

> RFC-001: Platform architecture direction: a stable, agent-ready, self-service platform

That's two colons and the title restates itself. This:

> RFC-001: Self-service platform architecture

Keep the descriptive part to 4-8 words. If it needs "and" or a second colon to say everything, it's reaching for what the takeaways block already covers. Front-load the word that distinguishes this document from its siblings, same principle as headings below. Sentence case. No unexplained acronyms or jargon a first-time reader wouldn't already know (Google Developer Documentation Style Guide, *Headings and titles*; Concordia, *Practical Guide to Technical Writing*; BCcampus, *Technical Writing Essentials*).

## Headings are short descriptive noun phrases

Write headings as concrete, keyword-rich noun phrases, as short as possible while still fully descriptive: "Partial refund latency", not "Refunds" (too vague to scan) and not "Partial refund latency increases 40ms under the synchronous design" (that's a claim, not a label; it belongs in the deck line below, not the heading itself). Sentence case. Keep headings at the same level grammatically parallel (all noun phrases, not a mix of noun phrases and questions), and front-load the word that distinguishes this heading from its siblings (Concordia, *Practical Guide to Technical Writing*; BCcampus, *Technical Writing Essentials*).

## Give every heading a deck line

The heading says where the reader is. The claim goes directly underneath it, in a one-line deck: a bold sentence stating that section's point, before the supporting prose starts.

> ## Partial refund latency
>
> **Synchronous writes add about 40ms per refund call.**
>
> [prose continues...]

This is what makes the layer-cake pattern work now that headings are labels, not assertions: a skimmer reading only headings and their decks still gets the whole argument. Skip the deck on a section that's already one short paragraph; its topic sentence does the same job.

## Reserve headings for the outline

A heading marks a place in the document's outline: something a table of contents would list, something a reader might jump to. If a line isn't structural in that sense, bold it; don't give it a heading. A bold label with one sentence beneath it (per "Never weld a label to its explanation") is not a fake heading; a bold line with a full paragraph beneath it is, because at that point it's doing a heading's job (a short bolded phrase alone on its own line, styled like a heading but absent from the outline) while misleading a reader navigating by headings and confusing any tool that parses heading structure (MDN; accessibility heading guidance). A sub-point within a section gets a bold label with its explanation beneath it instead (see "Never weld a label to its explanation"), not a fake heading.

## Heading depth

Cap heading depth at H3; use H4 only for content that is genuinely nested three levels deep, and even then rarely. Never skip a level (an H2 followed directly by an H4), and never stack two headings back to back with nothing between them: a heading with no content under it before the next heading isn't organizing anything. Put a deck line between a heading and the next one down (see "Give every heading a deck line"); that's exactly the content that belongs in the gap. Leave more space above a heading than below it; it belongs with the content that follows, not the content it's separating from (accessibility heading guidance).

## Present comparisons as tables

Use a table when multiple items are compared across multiple attributes, or the content is dense and numeric: options, criteria, tradeoffs, scores. A single list of items with one attribute each, or one item described in depth, isn't a table; see the decision order in "Use lists to catch skimmers" below.

Label every column; an unlabeled column makes the reader infer what they're comparing. Keep each cell to about one short sentence or a fragment. A cell that needs more than that is carrying an idea the table format can't hold: move it out, to a sentence in the surrounding prose, its own list item, or a diagram, and leave a short pointer in the cell instead (Google, *Technical Writing: Lists and Tables*).

Reasoning and narrative stay in prose. One idea per paragraph, topic sentence first.

## Pair prose with a diagram

Pairing text with a fitting visual cuts cognitive load and lifts comprehension by roughly a third over text alone (Concordia University, *Effective Technical and Business Writing*, ch. 4, Visuals; KnowledgeOwl on visual aids). Use a diagram where a section is dense, abstract, or procedural enough to need one, not on a fixed quota; a decorative diagram that only restates the adjacent paragraph in shapes weakens the document instead of strengthening it. Text sets the diagram up, the diagram carries the structure. See `/doc-mermaid` for which diagram type fits which content and the rule against charting data that doesn't exist yet.

## Use lists to catch skimmers

Skimmers actively hunt for lists. Eye-tracking shows readers jumping straight to bulleted content and re-scanning it, more than they do with the equivalent prose (NN/g, "7 Tips for Presenting Bulleted Lists"; *Text Scanning Patterns*). A stack of parallel points buried in a paragraph is invisible to that behavior. The same points as a list get caught.

#### The list test

More than two parallel points, each two sentences or less, become a list. Fewer than that, or a point that needs real explanation, stays prose. See the decision order below for where lists fit against prose and tables.

#### Numbered lists only when order matters

Use a numbered list when order, sequence, or count is part of the meaning: steps in a procedure, a ranking, a top-N. Everything else (an unordered set of related items like features or takeaways) gets bullets. A numbered list where the order doesn't matter tells the reader to care about a sequence that isn't there.

#### No orphaned bullets, five to seven item ceiling

A single bullet is a sentence wearing a costume; write it as a sentence instead. A list needs at least two items to earn its format.

Cap a list at five to seven items. Beyond that, group into sub-lists or split into two lists under their own headings; a ten-item bullet dump is as unreadable as the paragraph it replaced. One idea per bullet: if an item needs "and" to smuggle in a second point, split it.

Cap nesting at two levels. A sub-list under a sub-list is the list format admitting it should have been prose or a table instead.

#### Front-load each item

Put the most distinctive word first, not the connective tissue. "Latency drops 40%" scans faster than "As a result of this change, latency drops 40%", because an F-pattern reader is only reading the first word or two of each line.

#### Keep items parallel and consistently punctuated

Every item in a list shares the same grammatical shape (all noun phrases, all imperative verbs, all complete sentences) and the same end punctuation: all sentences with periods, or all fragments with none, never mixed within one list.

This is about structure, not length. Items can run different lengths and stay parallel. Making every item exactly the same length and shape is a different problem: the AI-tell where flat, uniform bullets read as generated (see [AI-TELLS.md](AI-TELLS.md)). Vary the length; keep the grammar consistent.

#### The decision order: prose, list, or table

- One idea that needs real explanation: prose.
- Three or more parallel points, each short: a list.
- Points compared across a shared set of criteria: a table.

Don't turn an argument into bullets. A causal chain ("because X, therefore Y, and the tradeoff is Z") loses its logic when chopped into fragments; that stays prose even if each clause is short.

#### Bold lead-ins: key/value only, never an explanation

`**Term:** short value` stays inline only for a genuine key/value pair, the same narrow exception as "Never weld a label to its explanation" above: a status, a count, a short atomic fact. The moment what follows the colon is a sentence that explains rather than a value that states, it moves to its own line beneath the label instead of staying welded to it (see the takeaways block above for the separated form). It's also an AI-tell regardless of line placement when the bold term just restates what follows it: "**Fast:** this is very fast" tells the reader nothing twice (see [AI-TELLS.md](AI-TELLS.md)). Every bold lead-in should add information the rest of the line doesn't already carry.

## Sentence-level rules

- Average 15–20 words per sentence; vary the lengths deliberately. A run of same-shaped sentences reads as machine output.
- Active voice, actor first: "The service retries the request."
- Quantify instead of qualifying: "cuts p99 from 800ms to 120ms", not "significantly faster".
- Plain verbs: has, uses, is, runs, needs.
- Own recommendations in first person: "I recommend", "we chose X because".
- Sentence-case headings. Straight quotes.
- No em-dashes, anywhere. Use a comma, colon, semicolon, parentheses, or split into two sentences.
- At most two unexplained technical terms per page when the audience is mixed; define the rest on first use.
- State what gets worse under the recommendation. Honest tradeoffs are what make the recommendation credible.

## Cut for the skimmer

Two tests, applied per section and per paragraph:

- **One key fact per section.** If a section is making more than one load-bearing point, split it; a skimmer taking one fact per heading will miss the second.
- **The skip test.** For each paragraph, ask: could a reader who already holds the document's context skip this and lose nothing at the current layer? If yes, move it down (later in the section) or out (to the appendix): it belongs at the 30-minute layer, not the 3-minute one.

A paragraph running past about four lines is a signal to apply both tests before moving on.

## The density checklist (enforced)

The rules above are correct but easy to drift from mid-draft. This is the mechanical check: every item is pass/fail against a specific section, list, or table, not a judgment call. `/doc-writeup`'s Polish step and `/doc-review`'s scannability lens both run this checklist directly; a document that hasn't passed it isn't done.

Most of what these checks catch comes down to one mechanical fact: Notion collapses a single newline within a block, so an idea only becomes its own scannable chunk when a blank line separates it from the next one (per `/doc-notion`). Density is usually a missing blank line, not a missing rule.

- **No bold label shares a line with an explanatory sentence, anywhere in the document.** Labels sit on their own line with the explanation beneath (per "Never weld a label to its explanation"); a pure key/value pair like `**Status:** in-review` is the only exception.
- **Takeaways or summary labels: own line, one line of explanation beneath.** A label sharing a line with its explanation, or an explanation running to a second line, fails: split it or cut it down.
- **Body paragraphs, two to three short lines.** A run of four or more lines fails: split it, or move part of it down or out per "Cut for the skimmer" above.
- **The load-bearing line gets its own block.** A section's actual point, buried mid-paragraph instead of standing alone with space around it, fails.
- **Table cells, about one short sentence or a fragment.** A denser cell fails: move the idea to prose, a list item, or a diagram instead.
- **The orient-and-recommendation opener is two blocks, not one.** Orient statement, blank line, the recommendation, blank line. A single run-on paragraph carrying both fails.
- **Bullets: parallel grammar, consistent end punctuation, two nesting levels max, five to seven items max.** Any one of these off the mark fails; these aren't independently negotiable per list.

## The document stands alone

Write for a reader with zero access to the conversation that produced the document. The document names its own context, dates, and decisions. Any phrasing that leans on the chat history ("as discussed", "as answered above", "per your question") is a defect.

## Before delivery

Check every line against [AI-TELLS.md](AI-TELLS.md): the vocabulary and constructions that make readers dismiss text as machine-written, each with its replacement move.

Back every benefit claim with a mechanism. [GENERIC-CLAIMS.md](GENERIC-CLAIMS.md) lists the claims that always need one, with weak→better rewrite pairs.

Run the skim test: read only the headings, their deck lines, and first sentences. If the argument breaks, fix the headings, decks, or topic sentences before checking anything else.

Run the density checklist above. It's mechanical, not optional: every item is pass/fail.

## Sources

The scannability rules above draw on: NN/g, *Text Scanning Patterns* (the ~25% figure); NN/g, *Layer-Cake Pattern* and *F-Shaped Pattern* (how skimmers move through a page); NN/g, *Inverted Pyramid* and Wikipedia, *BLUF* (lead with the point, oriented first); NN/g, *Progressive Disclosure* (depth by need, capped near two layers).

The whitespace rules draw on: Wichita State University/Chaparro, summarized by the Interaction Design Foundation (IxDF) in "The Power of White Space" (the comprehension and preference figures); IxDF and Caktus Group, "White Space Explained" (macro vs. micro whitespace); Gapsy, "Proximity Design Principle", and Nielsen Norman Group on proximity (space as a grouping signal).

The list rules draw on: Nielsen Norman Group, "7 Tips for Presenting Bulleted Lists" and "Text Scanning Patterns" (skimmers seek out lists and re-scan them).

The heading and table rules draw on: Concordia University, *Practical Guide to Technical Writing*, and BCcampus, *Technical Writing Essentials* (short descriptive noun-phrase headings); MDN and general accessibility heading guidance (headings belong to the outline, depth and skip-level rules); Google, *Technical Writing: Lists and Tables* (when a table earns its place, cell length).

The diagram-pairing rule draws on: Concordia University, *Effective Technical and Business Writing*, ch. 4, Visuals, and KnowledgeOwl on visual aids (dual-coding, the roughly one-third comprehension gain from pairing text with a fitting visual).

The title rule draws on: the Google Developer Documentation Style Guide's *Headings and titles* page (sentence case, punctuation complexity as a signal); Concordia's *Practical Guide to Technical Writing* and BCcampus's *Technical Writing Essentials* (already cited above for headings, extended here to titles); general RFC and ADR title conventions (a title represents scope without being a summary).

The density checklist makes the rules above mechanically checkable rather than adding new doctrine; it draws on: MDN, *Creating effective technical documentation*; Concordia's *Practical Guide to Technical Writing*, ch. 3, Document Design (already cited above); Technical Writer HQ, documentation formatting guidance.
