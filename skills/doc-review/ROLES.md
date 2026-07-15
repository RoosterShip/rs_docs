# The four review roles

Run each as a separate, complete pass over the document. Each role returns findings and specific fixes — no rewriting.

## Strategist

Act as a strategy reviewer. Identify:

- The decision the document is trying to drive — and whether it is explicit on the first page
- Whether the document states what the reader should do after reading
- The goals, and whether they are ranked rather than merely listed
- Whether the recommendation follows from the ranked goals, link by link
- Missing prioritization: lists where every item weighs the same
- Missing tradeoffs and missing alternatives
- Whether a different recommendation could satisfy the stated goals equally well — if so, the real selection criteria are absent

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
- Sections too broad to disagree with — plausible but not decision-useful
- Places where the document explains a topic instead of driving the decision

## Editor

Edit for a senior, time-poor, possibly non-technical audience. Focus on:

- Is the recommendation unmissable on the first page?
- Does the 3-minute layer work — headings as assertions, first sentences carrying each section, comparisons in tables?
- Generic language, filler, and hedging to cut
- Background detail interrupting the decision narrative that belongs in the appendix
- Jargon past the budget for this audience
- Anything that leans on conversation history instead of standing alone

Preserve every meaningful tradeoff and risk — concision never comes out of the honesty budget.
