# rs-docs

**A Claude Code plugin for writing technical documents that drive decisions — not just documents that read well.**

Most LLM-generated docs have a familiar failure mode: the data is correct, the prose is smooth, and the document still doesn't work. Goals aren't ranked. The recommendation could be swapped for a different one without changing the benefits section. Tradeoffs are hidden. And the people who need to act on the document — often not engineers — can't skim it.

rs-docs replaces "write me a doc" with a staged pipeline that forces the hard parts before any prose exists: what decision is this document driving, who decides, what should the reader do after reading, and does the recommendation actually follow from the goals. Then it drafts, attacks its own draft through four review roles, scrubs the writing until it doesn't read like a machine wrote it, validates every diagram, and publishes to PDF or Notion.

---

## Installation

Requires [Claude Code](https://claude.com/claude-code).

```
/plugin marketplace add RoosterShip/rs_docs
/plugin install rs-docs@roostership
```

Then run the one-time toolchain setup:

```
/doc-setup
```

This installs and verifies the publishing dependencies:

| Dependency | Needed for | Install |
|---|---|---|
| Node.js + mermaid-cli | Diagram validation (required) | `npm i -g @mermaid-js/mermaid-cli` |
| chrome-headless-shell | mermaid-cli's renderer (required, one-time ~150MB) | `npx puppeteer browsers install chrome-headless-shell` |
| pandoc + tectonic | Print-grade PDFs (optional) | `brew install pandoc tectonic` |
| Eisvogel template | PDF cover page, TOC, headers (optional) | fetched by `/doc-setup` |

Without the optional LaTeX layer, PDF output falls back to a simpler md-to-pdf pipeline. Everything else works the same.

## Quick start

```
/doc-concept I want to propose moving backend service ownership to the game teams
```

Answer the interview questions (one at a time, each with a recommended answer). Review and approve the generated concept file. Then:

```
/doc-writeup docs/service-ownership
/doc-publish docs/service-ownership/service-ownership.md pdf
```

Lost at any point: `/doc-help` shows the map.

## How it works

```mermaid
flowchart LR
  A["Idea or<br/>rough notes"] --> B["/doc-concept<br/>interview"]
  B --> C{"You approve<br/>the concept?"}
  C -->|"revise"| B
  C -->|"yes"| D["/doc-writeup<br/>draft + review passes"]
  D --> E["/doc-review<br/>independent gate"]
  E --> F["/doc-publish<br/>PDF or Notion"]
```

### 1. Concept — fix the argument while it's cheap

`/doc-concept` interviews you into three artifacts, written to `docs/<slug>/concept.md`:

- **A document contract** — audience (primary, secondary, and who it gets forwarded to), decision owner, the decision needed, and the single most important field: *what should the reader do after reading*. "Approve moving service ownership to game teams" works; "understand the system" produces a vague document.
- **An argument map** — top-3 ranked goals, ranked constraints, the recommendation, the causal link from each goal to it, and the strongest credible alternative. If the recommendation doesn't follow from the goals, you hear about it here — not after five pages are drafted.
- **A ranked outline** — recommendation on page one, background pushed to the appendix, diagram placements marked.

Your approval of the concept is the pipeline's control point. A beautifully written draft of a strategically wrong outline is wasted work, so the outline gets approved first.

### 2. Writeup — draft, then survive review

`/doc-writeup` researches the concept's open evidence gaps, drafts section by section from the approved outline, and then turns on itself:

- **Skeptic and architect passes** find unsupported claims, generic benefits, missing risks, and recommendations that don't follow — each finding comes with a specific fix.
- **An editor pass and style scrub** remove the tells that make readers dismiss text as AI-written (the banned vocabulary and constructions live in the plugin, with replacement moves for each).
- **A standalone-reading check** guarantees the document never references the conversation that produced it.
- **Diagram validation** runs every Mermaid block through a real parser — no more broken diagrams from an unquoted parenthesis or a node named `end`.

The result lands at `docs/<slug>/<slug>.md` and must pass the first-page test: a busy reader can answer *why am I reading this, what decision is requested, what's the recommendation, why is it better than the alternatives, and what are the tradeoffs* — from page one alone.

### 3. Review — an independent gate

`/doc-review` grades any document (pipeline-produced or not) through four sequential roles — strategist, architect, skeptic, editor — against a scored rubric, and returns a **ready / not ready** verdict with findings ranked by severity. Point it at documents you wrote by hand; it doesn't care who the author was.

### 4. Publish

`/doc-publish <doc> pdf` renders every diagram to SVG and builds a professional PDF — cover page, table of contents, numbered sections — via pandoc and the Eisvogel template.

`/doc-publish <doc> notion` publishes through whatever Notion MCP tools are connected in your session. Diagrams are pre-rendered to PNG (Notion doesn't render mermaid code blocks), long content is chunked to the API's limits, and the result is verified after upload.

## Skills reference

### You invoke these

| Skill | What it does |
|---|---|
| `/doc-help` | The map: where you are in the pipeline and what to run next |
| `/doc-concept` | Interview → contract, argument map, ranked outline awaiting your approval |
| `/doc-writeup` | Approved concept → researched, reviewed, scrubbed, validated document |
| `/doc-review` | Four-role review of any document; ready/not-ready verdict |
| `/doc-publish` | Finished doc → professional PDF or Notion page |
| `/doc-setup` | One-time toolchain install and audit |

### The model reaches these on its own

| Skill | What it holds |
|---|---|
| `doc-types` | Eleven document templates: skeletons, intake questions, review emphases |
| `doc-style` | Prose doctrine: BLUF, layered reading, assertion headings, the AI-tells scrub |
| `doc-mermaid` | Diagram selection by audience tier, syntax pitfalls, validation |
| `doc-interviewing` | The interview primitive: one question at a time, recommended answer first |

## Document types

Each type ships with a skeleton, type-specific intake questions, a great-vs-mediocre example pair, length target, and fitting diagram types.

| Type | The reader's job | Length |
|---|---|---|
| Decision memo | Approve one option among several | 2–4 pages |
| Technical design doc | Agree the design solves the problem before code is written | 4–8 pages |
| Architecture doc (C4) | Understand the system at their altitude, exec → engineer | 4–10 pages |
| ADR | Understand, years later, why a decision was made | 1 page |
| RFC | Comment on and approve a proposal through a lifecycle | 2–6 pages |
| PRD / product spec | Agree what to build and how success is measured | 3–6 pages |
| PR/FAQ | Judge a future product by its launch announcement | 3–5 pages |
| Six-pager | Absorb a full narrative argument in one silent read | 6 pages |
| Postmortem | Learn from an incident and fund the fixes | 2–4 pages |
| Runbook | Execute a procedure correctly under stress | as needed |
| One-pager | Decide in five minutes whether to engage further | 1 page |

## Where documents live

The pipeline works inside whatever project you run it in:

```
docs/<slug>/
├── concept.md      # the approved contract, argument map, and outline
├── <slug>.md       # the final document
├── assets/         # rendered diagrams
└── <slug>.pdf      # published output
```

## Repository layout

```
.claude-plugin/     # marketplace + plugin manifests
skills/             # one directory per skill (SKILL.md + reference files)
scripts/            # check-deps, validate-mermaid, render-mermaid, build-pdf
NOTES.md            # the source doctrine the skills derive from
CLAUDE.md           # repo conventions and invariants
```

## Design lineage

The skill architecture follows the conventions of [Matt Pocock's skills plugin](https://github.com/mattpocock/skills) — short skills with checkable completion criteria, reference material behind progressive disclosure, and a router. The document doctrine draws on the Minto Pyramid Principle, BLUF, the Diátaxis framework, Google's design-doc and SRE postmortem practices, Amazon's narrative formats, and Nygard/MADR decision records.

## License

MIT
