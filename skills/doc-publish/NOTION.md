# Publishing to Notion

Rules for converting a markdown document into a Notion page without silent data loss.

## Hard API limits

| Limit | Consequence |
|---|---|
| 100 blocks per request | Create the page with the first ≤100 blocks; append the rest in batches via follow-up append calls |
| 2000 characters per rich-text object | Split long paragraphs at sentence boundaries before conversion |
| 2 nesting levels per request | Deeply nested lists/toggles: create shallow, then append children to the created block IDs |
| ~3 requests/second | Batch appends sequentially; back off on rate-limit errors |
| 500KB per payload | Very long docs ship in multiple appends regardless of block count |

## Block mapping

| Markdown | Notion |
|---|---|
| `#`–`###` headings | heading_1–heading_3 |
| `####` and deeper | heading_3 (Notion stops at three levels) — flatten rather than drop |
| Paragraphs, lists, quotes, dividers | native equivalents |
| Tables | Notion tables; complex tables (merged cells, very wide) degrade — verify after upload |
| Code fences | code blocks with the language tag |
| Mermaid fences | **never as code blocks** — Notion stores but does not render them. Upload the pre-rendered PNG from `assets/` as an image block in the fence's position (use the `.rendered.md` copy so positions are already swapped) |
| Images | image blocks (uploaded or externally hosted) |

## Verify after publishing

Fetch the created page and check: section count matches the source, every diagram appears as an image, no paragraph was truncated at a 2000-character boundary, and tables survived. Report the page URL together with anything that degraded.
