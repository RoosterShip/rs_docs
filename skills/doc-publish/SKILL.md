---
name: doc-publish
description: Publish a finished document as a professional PDF or a Notion page with rendered diagrams.
disable-model-invocation: true
argument-hint: "[doc path] [pdf|notion]"
---

# Publishing

Convert a finished markdown document into its shipped form. The document is the source of truth; publishing renders it without editing it.

## 1. Preflight

Run `${CLAUDE_PLUGIN_ROOT}/scripts/check-deps.sh`. On missing hard dependencies, send the user to `/doc-setup` and stop.

Confirm the target document exists; default to `docs/<slug>/<slug>.md` when the user gives a slug.

Done when: dependencies pass and the document path is confirmed.

## 2. Validate diagrams

```
${CLAUDE_PLUGIN_ROOT}/scripts/validate-mermaid.sh <doc.md>
```

A broken diagram fails louder in a PDF or a Notion page than in markdown. Fix per `/doc-mermaid` and re-run until exit 0.

Done when: the script exits 0.

## 3a. PDF

```
${CLAUDE_PLUGIN_ROOT}/scripts/build-pdf.sh <doc.md> [out.pdf]
```

The script renders every mermaid fence to SVG, then builds with pandoc + Eisvogel (cover page, table of contents, numbered sections) when the LaTeX layer is installed, falling back to md-to-pdf otherwise. If the document carries YAML frontmatter, `title`, `author`, `date`, and `subtitle` flow onto the cover page — offer to add them to the document before building.

Done when: the PDF exists, opens, and the user has its path.

## 3b. Notion

Check which Notion tools are connected in this session (MCP tools named `notion` or similar). None available — tell the user to connect a Notion MCP server (for example the claude.ai Notion connector) and stop.

Notion does not render mermaid code blocks, so render diagrams first:

```
${CLAUDE_PLUGIN_ROOT}/scripts/render-mermaid.sh <doc.md> docs/<slug>/assets --format png
```

Then create the page from the `.rendered.md` copy, following the limits and block mappings in [NOTION.md](NOTION.md). Ask the user where the page belongs (parent page or database) before creating it.

Done when: the page exists with all sections and rendered diagrams, and the user has its URL.
