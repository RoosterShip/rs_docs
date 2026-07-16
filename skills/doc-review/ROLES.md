# The four review roles

Run each as a separate, complete pass over the document. Each role returns findings and specific fixes: no rewriting.

## Strategist

Act as a strategy reviewer. Identify:

- The decision the document is trying to drive, and whether it is explicit on the first page
- Whether the document states what the reader should do after reading
- The goals, and whether they are ranked rather than merely listed
- Whether the recommendation follows from the ranked goals, link by link
- Missing prioritization: lists where every item weighs the same
- Missing tradeoffs and missing alternatives
- Whether a different recommendation could satisfy the stated goals equally well; if so, the real selection criteria are absent

## Architect

Review as a principal engineer. Focus on:

- Technical correctness of claims and designs
- Architecture, operational, and migration risks the document skips
- Missing dependencies and hidden coupling
- Whether the recommendation is implementable by the teams it names, with the resources it implies
- Assumptions that an implementer would immediately challenge

## Skeptic

Review as a skeptical senior engineer reading with limited patience. Focus only on:

- Claims with no supporting example, number, incident, or observed pattern
- Benefits generic enough to justify the opposite proposal
- Recommendations that do not follow from the stated goals
- Alternatives that are strawmen, or absent
- Sections too broad to disagree with (plausible but not decision-useful)
- Places where the document explains a topic instead of driving the decision

## Editor

Edit for a senior, time-poor, possibly non-technical audience. Focus on:

- Is the recommendation unmissable on the first page?
- Does the 3-minute layer work: short descriptive headings with deck lines carrying the claim, first sentences carrying each section, comparisons in tables?
- Generic language, filler, and hedging to cut
- Background detail interrupting the decision narrative that belongs in the appendix
- Jargon past the budget for this audience
- Anything that leans on conversation history instead of standing alone

### Scannability lens

A document can pass every other editor check and still fail a skimming reader. Flag:

- A prose-paragraph summary where a takeaways block belongs (decision-driving types only, narrative formats like six-pager and PR/FAQ are exempt by design)
- A cold open: a recommendation or answer given before the reader has been told what the document is and what decision it drives
- A major section with no deck line where the section is dense enough to need one, or the opposite: a deck-style bold lead on every paragraph, which stops signaling anything
- Callout or bold-lead overuse: if most lines are bolded, none of them are

A document can also pass every content check and still look like a wall of text. Run `/doc-style`'s density checklist directly, item by item, pass/fail; the checks below are the same standard, restated as findings:

- A bold label sharing a line with its explanation, at any length (a pure key/value pair like "**Status:** in-review" is the only exception): the label goes on its own line, the explanation beneath it as a nested sub-bullet or the next block; if the content is substantial enough to be its own scannable chunk, it should be a real heading with a deck line instead
- Any paragraph longer than about three lines, or any unbroken text slab with no paragraph or section break
- A takeaways or summary label with its explanation running past one line beneath it, or a load-bearing line buried mid-paragraph instead of standing alone
- Equal spacing within and between groups: if the gap around a paragraph looks the same as the gap around a whole section, there's no visible proximity hierarchy and the structure isn't landing
- An em-dash used where a comma, colon, semicolon, or parentheses would read more naturally. This is the existing AI-TELLS rule; generation keeps violating it, so check it explicitly rather than trusting the earlier style pass caught every instance

A document can also misuse lists in either direction, burying points that should scan or over-listing points that should argue. Flag:

- Three or more stacked parallel statements written as prose that should be a list
- An orphaned single bullet: a one-item list that should just be a sentence
- Non-parallel items, or mixed end-punctuation within one list (some items sentences with periods, others fragments without)
- A numbered list where the order, sequence, or count doesn't matter, or a bulleted list where it does
- Nesting past two levels, or a list past seven items with no grouping or split
- Over-listing: a section that is nearly all bullets with no connective prose tying them into an argument

A document can also get its headings and tables wrong even when the prose underneath is solid. Flag:

- A heading written as a long assertion or claim, or the opposite: a vague one-word label ("Overview", "Background") that isn't descriptive enough to scan
- A bold line dressed up to look like a heading, or a real heading used for emphasis that doesn't belong in the outline
- A skipped heading level, two headings stacked with no content between them, or heading depth beyond H4
- A table cell running past about one short sentence or a fragment, or a table used where a list or a paragraph of prose would carry the same content more directly

A document can also misuse diagrams, in either direction. Flag:

- A long, dense, or abstract stretch of the document with no visual anchor where one would carry real structure (per `/doc-mermaid`'s type-selection table)
- A decorative diagram that only restates what the adjacent text already says, adding shapes but no new structure
- A chart (`quadrantChart`, `pie`, `xychart`) built on numbers or scores the document doesn't actually have; that belongs in a table or prose until the data is real

Preserve every meaningful tradeoff and risk; concision never comes out of the honesty budget.
