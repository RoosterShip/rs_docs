---
name: doc-mermaid
description: Choose, write, and validate Mermaid diagrams for professional documents. Use when a document needs a diagram, when picking which diagram type fits an audience, or when a mermaid block must be validated or is failing to render.
---

# Diagrams that the audience can actually read

## Pick the type by the primary audience's tier

| Tier | Reader | Types |
|---|---|---|
| Exec-safe | Anyone | `flowchart`, `journey`, `timeline`, `gantt`, `pie`, `mindmap`, `quadrantChart` |
| Semi-technical | Comfortable with systems | `sequenceDiagram`, `stateDiagram-v2`, `erDiagram`, `C4Context` |
| Engineer-only | Engineers | `classDiagram`, `gitGraph`, `requirementDiagram` |

Choose from the highest tier the document's primary audience sits in. A five-node flowchart beats a forty-box architecture diagram for explaining a concept to a decider; deeper tiers belong in engineer-facing sections and appendices.

Skip `-beta` suffixed types (`xychart-beta`, `sankey-beta`, `block-beta`, `architecture-beta`) — their syntax shifts between releases.

## Keep it readable

- 15–20 nodes maximum; at 30+ split into multiple diagrams by layer or concern.
- `TD` for sequential steps in narrow documents; `LR` for parallel flows and system boundaries.
- Short node labels; detail goes on edge labels, and only where it differentiates.
- Color carries meaning or stays out: define a small palette with `classDef` (red = failure, green = success) and pair color with a label so the meaning survives grayscale.

## Write defensively

LLM-written Mermaid breaks in known, avoidable ways. Follow [PITFALLS.md](PITFALLS.md) while writing every block — quoting rules, reserved words, and per-type arrow syntax are where diagrams die.

## Validate before delivery

Every mermaid block must pass before a document is presented or published:

```
${CLAUDE_PLUGIN_ROOT}/scripts/validate-mermaid.sh <file.md>
```

The script checks each fence, reporting `BLOCK n (line L): OK|FAIL` with the parser's error. Fix and re-run until it exits 0. A diagram that has not passed this script is not done.
