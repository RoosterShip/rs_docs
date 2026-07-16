# rs-docs

**A Claude Code plugin for writing technical documents that drive decisions, live in Notion, and improve from real feedback.**

Most LLM-generated docs have a familiar failure mode: the data is correct, the prose is smooth, and the document still doesn't work. Goals aren't ranked. The recommendation could be swapped for a different one without changing the benefits section. Tradeoffs are hidden. And the people who need to act on the document (often not engineers) can't skim it, and can't leave feedback anywhere except a chat window.

rs-docs replaces "write me a doc" with a staged pipeline, working live in Notion so the people reviewing it can read it properly and comment inline instead of over your shoulder in a terminal. It forces the hard parts before any prose exists: what decision is this document driving, who decides, what should the reader do after reading, and does the recommendation actually follow from the goals. Then it drafts, attacks its own draft through four review roles, scrubs the writing until it doesn't read like a machine wrote it, embeds every diagram, reads back whatever comments you leave and discusses them with you before revising, and ships the finished page to its place in your Notion workspace. Export to PDF or markdown whenever you need a file.

---

## Installation

Requires [Claude Code](https://claude.com/claude-code) and a connected Notion MCP server (for example, the claude.ai Notion connector). Notion is required, not optional: the pipeline's idea and writeup stages work directly in your Notion workspace.

```
/plugin marketplace add RoosterShip/rs_docs
/plugin install rs-docs@roostership
```

Then run the one-time setup:

```
/doc-setup
```

This confirms the Notion connection and installs the local toolchain:

| Dependency | Needed for | Install |
|---|---|---|
| A connected Notion MCP server | The whole pipeline (required) | Connect one in your Claude Code session |
| Node.js + mermaid-cli | Diagram validation (required) | `npm i -g @mermaid-js/mermaid-cli` |
| chrome-headless-shell | mermaid-cli's renderer (required, one-time ~150MB) | `npx puppeteer browsers install chrome-headless-shell` |
| pandoc + tectonic | Print-grade PDF export (optional) | `brew install pandoc tectonic` |
| Eisvogel template | PDF cover page, TOC, headers (optional) | fetched by `/doc-setup` |

Without the optional LaTeX layer, `/doc-export`'s PDF output falls back to a simpler md-to-pdf pipeline. Everything else works the same.

## Quick start

```
/doc-idea I want to propose moving backend service ownership to the game teams
```

Give it the parent Notion page the finished document should live under (or answer when it asks). Answer the interview questions (one at a time, each with a recommended answer). It creates the idea page directly in Notion, no terminal approval step: read it there, leave comments if you want changes, then run `/doc-feedback` (even with zero comments, to approve it outright). Once it's approved:

```
/doc-writeup
```

Once it's drafted and passed its own review passes, leave comments directly in the Notion page if you want changes:

```
/doc-feedback
```

And when it's ready:

```
/doc-publish
```

Lost at any point: `/doc-help` shows the map.

## How it works

```mermaid
flowchart LR
  A["Idea or<br/>rough notes"] --> B["/doc-idea<br/>interview"]
  B --> C{"Approve the<br/>idea page?"}
  C -->|"/doc-feedback"| B
  C -->|"yes"| D["/doc-writeup<br/>draft + review passes"]
  D --> E["/doc-review<br/>independent gate"]
  E -->|"/doc-feedback"| D
  E -->|"ready"| F["/doc-publish<br/>ship to parent page"]
  F -.->|"/doc-export"| G["PDF or markdown"]
```

### 1. Idea: fix the argument while it's cheap

`/doc-idea` interviews you into an idea page in Notion, under a construction page beneath the parent you give it:

- **A document contract**: audience (primary, secondary, and who it gets forwarded to), decision owner, the decision needed, and the single most important field: *what should the reader do after reading*. "Approve moving service ownership to game teams" works; "understand the system" produces a vague document.
- **An argument map**: top-3 ranked goals, ranked constraints, the recommendation, the causal link from each goal to it, and the strongest credible alternative. If the recommendation doesn't follow from the goals, you hear about it here, not after five pages are drafted.
- **A ranked outline**: recommendation on page one, background pushed to the appendix, diagram placements marked (as planning notes; nothing renders yet).

The idea page is created directly in Notion, with no terminal approval step: `/doc-idea` never asks you to approve it in the conversation. Reading and commenting on it in Notion, via `/doc-feedback`, is the pipeline's control point instead. A beautifully written draft of a strategically wrong outline is wasted work, so the outline gets reviewed there first.

### 2. Feedback: read comments, discuss, revise

`/doc-feedback` works on either the idea page or the writeup page. It reads every unresolved inline comment, correlates each to the section it targets, and discusses the feedback with you section by section before changing anything: a comment is a starting point for a conversation, not an instruction to auto-apply. Once you've agreed on what to do, it revises the page and replies to each addressed comment so you know what happened (there's no API to mark a Notion comment resolved, so you close the thread yourself once you're satisfied). For the idea page specifically, this is also the only path from `in-review` to `approved`: run it even with nothing to discuss, and it asks whether you're ready to approve.

Run it as many times as you want, on either page, in any order. Changed your mind after publishing? Run it on the idea page again, then `/doc-writeup` again: it drafts a fresh writeup from the revised idea without disturbing what's already shipped.

### 3. Writeup: draft, then survive review

`/doc-writeup` researches the idea's open evidence gaps, runs a title-selection ceremony (five candidates against a real title-writing rule, or your own), drafts section by section from the approved outline, and then turns on itself:

- **Skeptic and architect passes** find unsupported claims, generic benefits, missing risks, and recommendations that don't follow; each finding comes with a specific fix.
- **An editor pass and style scrub** remove the tells that make readers dismiss text as AI-written (the banned vocabulary and constructions live in the plugin, with replacement moves for each).
- **A standalone-reading check** guarantees the document never references the conversation that produced it.
- **Diagram validation** runs every Mermaid block through a real parser before it's ever embedded: no more broken diagrams from an unquoted parenthesis or a node named `end`.

The result lands as a writeup page in Notion and must pass the first-page test: a busy reader can answer *why am I reading this, what decision is requested, what's the recommendation, why is it better than the alternatives, and what are the tradeoffs*, from page one alone.

### 4. Review: an independent gate

`/doc-review` grades any document (a Notion page, pipeline-produced or not, or a markdown file) through four sequential roles (strategist, architect, skeptic, editor) against a scored rubric, and returns a **ready / not ready** verdict with findings ranked by severity. Point it at documents you wrote by hand; it doesn't care who the author was.

### 5. Publish: ship it

`/doc-publish` promotes the finished writeup page out of construction and into its final place directly under the parent page you gave `/doc-idea`, dropping the working-page suffix from its title. The construction page (holding the idea page and the working history) moves to sit under the newly published page instead of cluttering the parent. Nothing is deleted; republishing after a later revision just updates the shipped page's content in place.

### 6. Export: get a file

`/doc-export` converts any Notion page to a PDF and/or a markdown file. Images are downloaded and localized immediately (Notion's image URLs are signed and expire), so the export is a durable snapshot, not a page that breaks in an hour. The PDF path renders via pandoc and the Eisvogel template when the LaTeX layer is installed.

## Skills reference

### You invoke these

| Skill | What it does |
|---|---|
| `/doc-help` | The map: where you are in the pipeline and what to run next |
| `/doc-idea` | Interview → contract, argument map, ranked outline, created directly as a Notion idea page |
| `/doc-feedback` | Read inline Notion comments, discuss, revise, and approve the idea page |
| `/doc-writeup` | Approved idea → title ceremony, researched, reviewed, scrubbed writeup page |
| `/doc-review` | Four-role review of any document; ready/not-ready verdict |
| `/doc-publish` | Finished writeup page → shipped to its place under the parent page |
| `/doc-export` | Any Notion page → PDF and/or markdown file |
| `/doc-setup` | Confirms the Notion connection; one-time local toolchain install and audit |

### The model reaches these on its own

| Skill | What it holds |
|---|---|
| `doc-types` | Eleven document templates: skeletons, intake questions, review emphases |
| `doc-style` | Prose doctrine: BLUF, layered reading, whitespace, lists, headings with deck lines, title writing, the AI-tells scrub |
| `doc-mermaid` | Diagram type selection, syntax pitfalls, validation |
| `doc-notion` | Notion page mechanics: the page tree, content limits, diagram embedding, reading comments |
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

Notion is the working medium. Per document, three pages, named by suffix on the document's title:

```
<root parent>                    # the Notion page you give /doc-idea
└── <Title> - construction       # working scaffold; nests under the published page once shipped
    ├── <Title> - idea           # doc-idea writes it, doc-feedback revises it
    └── <Title> - writeup        # doc-writeup creates it; doc-publish promotes it to the root parent
```

`docs/<slug>/` in your project is only ever `/doc-export`'s output location:

```
docs/<slug>/
├── <slug>.md       # markdown export, if requested
├── assets/         # localized diagram and image files
└── <slug>.pdf      # PDF export, if requested
```

## Repository layout

```
.claude-plugin/     # marketplace + plugin manifests
skills/             # one directory per skill (SKILL.md + reference files)
scripts/            # check-deps, validate-mermaid, render-mermaid, build-pdf, localize-notion-assets
NOTES.md            # the source doctrine the skills derive from
CLAUDE.md           # repo conventions and invariants
```

## Design lineage

The skill architecture follows the conventions of [Matt Pocock's skills plugin](https://github.com/mattpocock/skills): short skills with checkable completion criteria, reference material behind progressive disclosure, and a router. The document doctrine draws on the Minto Pyramid Principle, BLUF, the Diátaxis framework, Google's design-doc and SRE postmortem practices, Amazon's narrative formats, and Nygard/MADR decision records.

## License

MIT
