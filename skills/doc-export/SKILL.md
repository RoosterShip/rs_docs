---
name: doc-export
description: Convert a Notion page into a PDF and/or a durable markdown file.
disable-model-invocation: true
argument-hint: "[Notion page URL] [pdf|markdown|both]"
---

# Exporting

Turn a Notion page into a file on disk. This is the pipeline's only output that leaves Notion; everything upstream of this stays in Notion so it stays commentable.

## 1. Preflight

Run `${CLAUDE_PLUGIN_ROOT}/scripts/check-deps.sh`. Missing hard dependencies: send the user to `/doc-setup` and stop. Run `/doc-notion`'s connectivity check.

Confirm the target Notion page and the export format (`pdf`, `markdown`, or both); ask if either is missing from the invocation.

Done when: dependencies pass, Notion is connected, and the page and format are confirmed.

## 2. Fetch and localize

Fetch the target page's content via `notion-fetch`, write it to a temp markdown file, then immediately run:

```
${CLAUDE_PLUGIN_ROOT}/scripts/localize-notion-assets.sh <temp-file.md> docs/<slug>/assets
```

Do this before anything else in this skill: Notion's image URLs are signed and short-lived, so downloading them is not optional cleanup, it's the only way the export doesn't silently break within the hour. The localized file, with every image now a local relative reference, is what both export paths below use.

Done when: the localized file exists and every image in it resolves to a local path.

## 3a. PDF

```
${CLAUDE_PLUGIN_ROOT}/scripts/build-pdf.sh <localized-file.md> [docs/<slug>/<slug>.pdf]
```

Diagrams in the fetched page are a mix by default: most survive as native `mermaid` fences (Notion's default rendering, round-tripped back to fenced code blocks by `notion-fetch`), and some may be embedded images where `/doc-writeup` or `/doc-feedback` deliberately chose the SVG fallback for theming or fidelity. `build-pdf.sh` handles both without any change here: its internal `render-mermaid.sh` call renders whatever live fences remain, and passes through unchanged if there are none. If the page carries a title in its Document Info block, offer to carry `title`/`author`/`date` onto the PDF's cover page before building.

Done when: the PDF exists, opens, and the user has its path.

## 3b. Markdown

Write the localized file to `docs/<slug>/<slug>.md`. This is a plain file export, not a live sync: editing it afterward has no effect on the Notion page, and re-exporting overwrites it.

Done when: the file exists at that path and the user has it.

## 4. Report

Give the user the path(s) produced and remind them the Notion page remains the working copy; re-run `/doc-export` any time a newer snapshot is needed.

Done when: the user has every path they asked for.
