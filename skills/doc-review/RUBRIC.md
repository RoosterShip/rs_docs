# Quality rubric

Score each category pass/fail with one line of quoted evidence. A document is **ready** when every category passes; any failure makes it **not ready**, with the failures ranked by how badly they undermine the intended decision.

## Decision clarity

- The requested decision is obvious on the first page.
- The document says what the reader should do after reading.

## Prioritization

- Goals are ranked.
- Challenges are grouped by severity or impact.
- Tradeoffs are weighted, not treated as equals.

## Argument quality

- The recommendation follows from the ranked goals, link by link.
- The document explains why this recommendation beats the alternatives.
- Benefits name mechanisms, not generic claims.

## Evidence

- Important claims carry examples, data, incidents, or observed patterns.
- Weak assumptions are marked honestly.

## Alternatives

- At least one serious alternative is considered.
- The rejected alternative is represented fairly.

## Tradeoffs

- The document states what gets worse.
- New responsibilities and costs are named.
- Migration or adoption risk is addressed.

## Structure

- The main body stays on the decision; background lives in the appendix.
- A busy reader gets the recommendation in the 30-second layer and the whole argument from headings and first sentences alone.
- The document matches its type's skeleton and review emphasis (per `/doc-types`).
- The opening is an orient line plus a takeaways block, not a prose-paragraph summary (narrative formats exempt by design, see the type's file).
- Every major heading carries a one-line deck stating its claim, except a section short enough that its topic sentence already does the job.
- Passes `/doc-style`'s density checklist: takeaways labels with one line of explanation beneath them, paragraphs three lines or fewer, table cells a short sentence or fragment, no buried load-bearing lines.

## Language

- Prose is direct: short sentences, active voice, quantified claims.
- No hits against `/doc-style`'s AI-tells or generic-claims lists.
- Headings are short descriptive noun phrases in sentence case, each with a deck line carrying its claim.
- No bold label shares a line with an explanatory sentence; labels sit on their own line with the explanation beneath (pure key/value excepted).
- The document stands alone: zero references to the conversation that produced it.

## Diagrams

- `${CLAUDE_PLUGIN_ROOT}/scripts/validate-mermaid.sh <doc>` exits 0.
- Each diagram's type matches the primary audience's tier and stays under the node budget (per `/doc-mermaid`).
- Every diagram renders: a native `mermaid` code block (the default) or an embedded image (the deliberate fallback for theming or PDF fidelity, per `/doc-notion`) both count; a diagram that renders as neither, or a stray SVG upload with no reason for it, fails this check.
