# Mermaid pitfalls

The known ways generated Mermaid breaks, with the safe form for each. Apply these while writing, not after.

## Quoting — the #1 breakage

Wrap a node label in double quotes whenever it contains any of:
`( ) [ ] { } / \ : ; # @ ! ? < > ' "` or a space-adjacent `&` or `|`.

```
A[Fetch user (cached)]        %% breaks
A["Fetch user (cached)"]      %% safe
```

Mermaid v11 renders labels as Markdown: underscores italicize, asterisks bold. Quote any label containing `_` or `*`:

```
A[load_config.rs]             %% renders "load*config*.rs" in italics
A["load_config.rs"]           %% safe
```

Nested quotes: single inside double (`A["the 'paved path' model"]`) or the entity `#quot;`. Straight quotes only — curly quotes pasted from documents break parsing.

## Reserved words and IDs

- Never use lowercase `end` as a node ID or bare label — it silently terminates flowcharts and subgraphs. Also avoid as IDs: `default`, `style`, `class`, `classDef`, `linkStyle`, `click`, `call`, `href`.
- Node IDs must not start with lowercase `o` or `x` — `A---oB` parses as a circle-tipped edge, not a node named `oB`. Use descriptive multi-character IDs.

## Escapes and entities

- Line breaks inside labels: `<br/>` (not `\n`).
- Literal semicolon in a sequence-diagram message: `#59;` — a bare `;` starts a new statement.
- Literal `#`: `#35;`.
- Comments are `%%` only. A single `%`, `//`, or `#` comment breaks the diagram.

## Structure

- Every `subgraph` needs its matching `end`. Quote subgraph titles containing special characters or `<br/>`.
- Never draw an edge to a parent subgraph and to a node nested inside it in the same diagram.
- A subgraph's `direction` is ignored once any of its nodes links outside the subgraph.
- If the block opens with YAML frontmatter, its `---` must be the very first line — no blank line or indent above it.
- The first non-blank line must be a valid diagram declaration; prefer `flowchart` over the legacy `graph`.

## Arrows differ per diagram type — never mix

| Diagram | Arrows |
|---|---|
| flowchart | `-->` `---` `-.->` `==>` `--x` `--o` |
| sequenceDiagram | `->>` (solid) `-->>` (dashed) `-x` (lost) `->` (line) |
| classDiagram | `<|--` (inherits) `*--` (composes) `o--` (aggregates) `..>` (depends) |
| erDiagram | crow's-foot: `||--o{` `||--||` `}o--o{` — only these cardinality tokens exist |

Flowchart arrows inside a sequence diagram (and vice versa) are the most common cross-type failure.

## Type-specific traps

- Mindmaps: `<` renders as `&lt;` — write "below 10", not "< 10".
- Class diagrams: relationships and notes go outside `namespace` blocks; namespaces don't nest.
- Emoji: allowed inside quoted labels, but never as structural markers; they distort node sizing.
