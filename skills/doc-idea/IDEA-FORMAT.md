# Idea page format

The idea page's content follows this layout exactly. `/doc-writeup` and `/doc-feedback` parse it back from the page's Notion markdown, so the structure is a contract, not a suggestion.

The Document Info block (`Status`, `Doc type`, `Slug`, `Parent page`, `Related pages`) goes first, per `/doc-notion`; its schema lives there, not here. Everything below follows it, in order:

```markdown
## Contract

| Field | Value |
|---|---|
| Document type | … |
| Primary audience | … |
| Secondary audience | … |
| Hidden audience | … |
| Reader technical level | … |
| Decision owner | … |
| Decision needed | … |
| Recommended decision | … |
| Reader action after reading | … |
| Non-goals | … |
| Top 3 evaluation criteria | 1. … 2. … 3. … |
| Alternatives considered | … |
| Main tradeoff | … |
| Evidence available | … |
| Evidence missing | … |
| Distribution channel | … |
| Lifespan | … |
| Door type | one-way / two-way |

## Argument map

Each label sits on its own line; its value is a nested sub-bullet beneath it, never welded to the label's line (see `/doc-style`'s "Never weld a label to its explanation").

- **Decision this document drives**
    - …
- **Goals (ranked)**
    1. …
    2. …
    3. …
- **Constraints (ranked)**
    1. …
    2. …
    3. …
- **Recommendation**
    - …
- **Causal links**
    - Goal 1 → …
    - Goal 2 → …
    - Goal 3 → …
- **Strongest alternative**
    - …
- **Why the recommendation wins**
    - …
- **Weak or missing evidence**
    - …

## Prioritization

- **Must solve**
    - …
- **Should improve**
    - …
- **Nice to have**
    - …

## Traceability

| Goal or challenge | Design choice | Why this follows |
|---|---|---|
| … | … | … |

## Outline

One entry per section of the final document, in order. Each entry: the
section heading as a short descriptive noun phrase, its deck line (the
claim that section must establish), and any planned diagram as a plain
note, `[Diagram: <type>, <what it shows>]`, a placeholder only.
`/doc-writeup` renders and embeds the real diagram; the idea page never
holds an actual image.

1. …
2. …

## Open items for writeup

Evidence gaps to research, questions still open: the work list
/doc-writeup starts from.
```
