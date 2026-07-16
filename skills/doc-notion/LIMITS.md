# Notion API limits and block mapping

## Hard API limits

| Limit | Consequence |
|---|---|
| 100 blocks per request | Create the page with the first 100 or fewer blocks; append the rest in batches via follow-up append calls |
| 2000 characters per rich-text object | Split long paragraphs at sentence boundaries before writing |
| 2 nesting levels per request | Deeply nested lists or toggles: create shallow, then append children to the created block IDs |
| ~3 requests per second | Batch appends sequentially; back off on rate-limit errors |
| 500KB per payload | Very long pages ship in multiple appends regardless of block count |
| ~1 hour attachment expiry | Upload a diagram and splice its `markdown_source` into the page in the same step; don't batch uploads for later |

## Block mapping

| Markdown | Notion |
|---|---|
| `#` to `###` headings | heading_1 to heading_3 |
| `####` and deeper | heading_3 (Notion stops at three levels); flatten rather than drop |
| Paragraphs, lists, quotes, dividers | native equivalents |
| Tables | Notion tables; complex tables (merged cells, very wide) degrade, verify after writing |
| Code fences | code blocks with the language tag |
| Mermaid fences | never as code blocks or fences: Notion stores but does not render them. Validate the block per `/doc-mermaid`, render to SVG, upload via `notion-create-attachment`, and splice in the resulting `markdown_source` as an image reference at the fence's position |
| Images | image blocks, via an uploaded attachment or an external URL |

## Verify after writing

Fetch the page back and check: section count matches what was intended, every diagram appears as an image with nothing broken, no paragraph was truncated at a rich-text boundary, and tables survived. Report the page URL together with anything that degraded.
