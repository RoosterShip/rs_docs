# concept.md format

The concept file at `docs/<slug>/concept.md` follows this layout exactly. `/doc-writeup` parses the frontmatter and drafts from the outline, so the structure is a contract, not a suggestion.

```markdown
---
status: in-review        # in-review | approved (only the user's approval flips this)
doc_type: decision-memo  # matches a /doc-types entry
slug: service-ownership
title: Move backend service ownership to game teams
audience: VP Engineering (decider); platform + game team leads (advisors)
decision_owner: Jane Smith, VP Engineering
approved_date:           # set when status flips to approved
---

# Concept: <title>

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

- **Decision this document drives**: …
- **Goals (ranked)**: 1. … 2. … 3. …
- **Constraints (ranked)**: 1. … 2. … 3. …
- **Recommendation**: …
- **Causal links**: goal 1 → … ; goal 2 → … ; goal 3 → …
- **Strongest alternative**: …
- **Why the recommendation wins**: …
- **Weak or missing evidence**: …

## Prioritization

**Must solve**: …
**Should improve**: …
**Nice to have**: …

## Traceability

| Goal or challenge | Design choice | Why this follows |
|---|---|---|
| … | … | … |

## Outline

One entry per section of the final document, in order. Each entry: the
section heading written as an assertion, one line on what it must establish,
and any planned diagram in [mermaid: <type> — <what it shows>] notation.

1. …
2. …

## Open items for writeup

Evidence gaps to research, questions still open — the work list
/doc-writeup starts from.
```
