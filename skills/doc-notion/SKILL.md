---
name: doc-notion
description: Create, update, move, and read Notion pages within the API's real limits; embed validated diagrams; read and correlate inline comments. Use whenever a skill needs to write, revise, move, or read a Notion page in the rs-docs pipeline.
---

# Working with Notion pages

The mechanic shared by every skill that touches Notion: `doc-idea`, `doc-feedback`, `doc-writeup`, `doc-publish`, `doc-export`, and `doc-setup`'s connectivity check. None of them reimplement this; they invoke `/doc-notion`.

## Confirm the connection

Call `notion-fetch` with id `"self"`. Success returns the connected workspace and user; report the workspace name so the user knows which workspace is live. Failure: tell the user to connect a Notion MCP server (for example, the claude.ai Notion connector) and stop. Run this first, before any other Notion call in a session.

## The Document Info block

Every idea and writeup page opens with a fixed block of bold-label lines, directly under the page's own title, no heading of its own:

```
**Status:** in-review
**Doc type:** decision-memo
**Slug:** service-ownership
**Parent page:** [Platform Docs](<url>)
**Related pages:** Writeup → [Self-service platform architecture](<url>)
```

Field reference:

- **Status**: `in-review` | `approved` on the idea page; `in-review` | `published` on the writeup page.
- **Doc type**: matches a `/doc-types` entry.
- **Slug**: a durable, kebab-case machine key. Set once at creation; never changes even if the title does later, since it's what a skill searches for to re-identify the document.
- **Parent page**: link to the root parent page the finished document ultimately belongs under.
- **Related pages**: on the idea page, `Writeup → <link>` once a writeup exists; on the writeup page, `Source idea → <link>`. Absent until the other page exists.

Parsing it back: after `notion-fetch`, find this block by its fixed label set. Match on the labels, not on line position; other content may sit above or below it.

## The page tree

Naming, by suffix on the document's working or final title:

- `<Title>`: the root parent, user-given, never created by this pipeline.
- `<Title> - construction`: a child of the root parent while work is in progress; a child of the *published* page once shipped (see Promote below). Holds the working pages.
- `<Title> - idea`: a child of the construction page.
- `<Title> - writeup`: a child of the construction page while in progress; promoted and renamed on publish.

The Notion MCP tools available to this plugin have no delete, archive, or trash operation for pages. Nothing here ever deletes a page; "clean up" always means relocate and rename.

### Start a document (used by `/doc-idea`)

Given a resolved parent page and a working title: create `<Title> - construction` under the parent, then create `<Title> - idea` under the construction page, with the Document Info block and the idea content the caller provides. An idea page is always created with `Status: in-review`; there is no create-time approval. `/doc-feedback` is the only path to `approved`. Return both page IDs and URLs.

### Add the writeup (used by `/doc-writeup`)

Given the idea page's construction-page parent and a chosen final title: create `<Title> - writeup` under that same construction page, with its own Document Info block (`Status: in-review`, `Related pages: Source idea → <idea page URL>`). Then patch the idea page's `Related pages` line to add `Writeup → <writeup page URL>` via a targeted `update_content` edit.

### Promote (used by `/doc-publish`, first publish)

Move the writeup page to the root parent page (from the idea page's `Parent page` field, or ask if it's missing). Rename it, dropping the ` - writeup` suffix. Flip `Status` to `published`. Then move the construction page (still holding the idea page) to become a child of the now-promoted page.

### Republish (used by `/doc-publish`, every publish after the first)

The writeup page already lives at its promoted location from a prior Promote. Replace its content in place (`replace_content`) rather than moving anything again; its page identity and URL don't change.

### Redo (used when `/doc-writeup` runs again after a post-publish revision)

Create a new `<Title> - writeup` page under the existing construction page, exactly as in Add the writeup above (the construction page is now nested under the previously-published page, not the root parent, per Promote). The next `/doc-publish` is a Republish against the original published page, not a fresh Promote.

## Writing and revising content

Numeric API limits and the markdown-to-Notion block-mapping table live in [LIMITS.md](LIMITS.md); read it before authoring or revising a page of any real length.

Two ways to change an existing page's content:

- **`update_content`** (default): a targeted search-and-replace, `{old_str, new_str}` pairs. Use this for anything scoped to one or a few sections, which is most `/doc-feedback` revisions and most incremental edits.
- **`replace_content`**: replaces the whole page body. Escalate to this when roughly half or more of the page's sections are touched, when the change is structural (reordering sections, a doc-type change, swapping the recommendation), or when an `old_str` target would match more than one place in the page and so can't be targeted safely.

Notion collapses a single newline within a block: two lines written with one line break between them render as one run-on block, not two. The only way to get two distinct, scannable blocks is a genuine blank line between them. This is the mechanical reason behind most of `/doc-style`'s density checklist; when a page reads as packed or wall-of-text, the fix is almost always a missing blank line, not missing content.

## Embedding a diagram

**Default: write the validated fence.** Notion renders a ` ```mermaid ` code block natively (shipped December 2021); nothing needs converting. Given a mermaid block already validated per `/doc-mermaid`, write it into the page content exactly as a normal ` ```mermaid ` fenced code block. That's the entire procedure for the default case.

**Fallback: render to SVG and upload.** Reach for this only when a diagram genuinely needs something the native renderer can't do: custom theming or brand colors (Notion strips the `%%{init}%%` directive and adapts to neither light nor dark mode), or a high-fidelity PDF export (PDF rasterizes the native block; an uploaded SVG stays crisp). This is a deliberate per-diagram choice, never the default. When it applies: render the block to SVG with `${CLAUDE_PLUGIN_ROOT}/scripts/render-mermaid.sh <temp-file> <out-dir> --format svg` against a temp file holding just that one block, upload the resulting SVG via `notion-create-attachment` (its `content` field, since SVG is on the small-UTF8-text-content supported list and these renders are well under the 200KiB limit), then splice the returned `markdown_source` into the page content in place of the fence. Do this per diagram, immediately: an unattached upload expires about an hour after creation.

## Reading comments

`notion-fetch(id, include_discussions: true)` surfaces `discussion://pageId/blockId/discussionId` markers inline in the returned markdown. `notion-get-comments(page_id, include_all_blocks: true, include_resolved: false)` retrieves the full thread text for each: `include_all_blocks` catches block-anchored comments, not just page-level ones; `include_resolved: false` keeps already-addressed threads from reopening the interview. Correlate each discussion to its nearest preceding heading to group comments by section before handing them to the user.

There is no comment-resolve API in this tool set. The only way to acknowledge a thread is a reply: `notion-create-comment(page_id, discussion_id, markdown: "Addressed in this revision: <one-line summary>")`. Say so plainly to the user; they resolve the thread themselves in the Notion UI once satisfied.

## Verify after writing

After any page create or content change, fetch it back and check: the section count matches what was intended, every diagram renders (a native `mermaid` block with no visible error, or an embedded image with nothing broken, per whichever was deliberately chosen), no paragraph was silently truncated at a rich-text boundary, and tables survived. Also check the page against `/doc-style`'s density checklist: the page reads as distinct chunks at a glance (the squint test), takeaways and summary bullets are one line each, and tables are terse. Report the page URL together with anything that degraded.
