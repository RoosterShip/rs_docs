---
name: doc-feedback
description: Read a Notion idea or writeup page's inline comments, discuss the feedback with you, and revise the page.
disable-model-invocation: true
argument-hint: "[idea or writeup page URL, or leave blank to infer from context]"
---

# Turning comments into a revision

Read the feedback left on an idea or writeup page, make sure you and the author agree on what it means before touching anything, then revise. Reviewing is not the same as auto-applying: a comment is a starting point for a conversation, not an instruction to execute silently.

## 1. Resolve the target page

Use the URL if the user gave one. Otherwise infer it from the current conversation (the idea or writeup page just discussed); if neither is clear, ask which page and confirm it's an idea or writeup page before continuing.

Done when: one specific Notion page is confirmed as the target.

## 2. Read the comments

Run `/doc-notion`'s connectivity check, then its "Reading comments" procedure: fetch the page with discussions, get every unresolved comment thread, and correlate each to its nearest preceding heading. If there are zero unresolved threads, say so and stop; there's nothing to discuss.

Done when: every unresolved thread is grouped under the section it targets.

## 3. Discuss the feedback, section by section

Run a `/doc-interviewing` session, one section at a time, in the order the sections appear in the document. For each section with comments: summarize what the comments are asking for, state a recommended resolution, then get the author's actual call. Never read comments back verbatim one by one and never apply a comment's literal text without confirming the author agrees with it; some comments will be rejected, some will be reinterpreted, and that's the point of asking first.

Done when: every commented section has a confirmed resolution, including "leave it as is" where that was the author's call.

## 4. Revise

Apply the confirmed resolutions using `/doc-notion`'s targeted-vs-pervasive rule: `update_content` for anything scoped to one or a few sections (the common case), `replace_content` once roughly half or more of the sections are touched, the change is structural, or a search target would be ambiguous. Diagrams that need to change follow `/doc-mermaid` and `/doc-notion`'s embedding procedure the same as first-draft diagrams.

Done when: the page reflects every confirmed resolution.

## 5. Reply and report

For each addressed discussion, reply via `notion-create-comment` with the `discussion_id`: a one-line summary of what changed. State plainly to the user that there's no way to mark a thread resolved through this tool; they close it themselves in the Notion UI once they've seen the reply.

If the target was the idea page and its `Status` was `approved`, and the revision was substantive (not just a typo fix), flip `Status` back to `in-review` and tell the user it needs re-approval before `/doc-writeup` can proceed. A writeup page has no approval gate of its own; `/doc-review` is what gates it.

Done when: every addressed thread has a reply, and the user has the page URL and current status.
