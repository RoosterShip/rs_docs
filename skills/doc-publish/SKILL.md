---
name: doc-publish
description: Ship a finished writeup page to its final home under the parent Notion page.
disable-model-invocation: true
argument-hint: "[writeup page URL, or leave blank to infer]"
---

# Shipping

Move a finished writeup page out of construction and into its final place under the document's parent page. This skill never authors or edits content; that's `/doc-writeup` and `/doc-feedback`'s job. It only relocates and renames.

## 1. Resolve the writeup page

Use the URL if given, otherwise infer it from the current conversation. Confirm with the user that it's ready to ship; a `/doc-review` or a final `/doc-feedback` round is worth suggesting first if neither has happened recently, but this skill doesn't enforce either as a hard gate.

Done when: one specific writeup page is confirmed as the target.

## 2. Determine first publish or republish

Run `/doc-notion`'s connectivity check, then fetch the writeup page and walk up to its construction page's current parent. If that parent is the root parent named in the idea page's `Parent page` field, this is a first publish. If that parent is itself a page with `Status: published`, a document already shipped from this idea; this is a republish, and its target is that already-published parent page, not the writeup page you started from (this happens after a `/doc-writeup` "Redo" following a post-publish revision, per `/doc-notion`).

Done when: the publish type is known, and for a republish, the already-published target page is identified.

## 3a. First publish

Follow `/doc-notion`'s "Promote" procedure exactly: move the writeup page to the root parent named in its `Parent page` field (ask if that field is missing), rename it to drop the ` - writeup` suffix, flip `Status` to `published`, then move the construction page (still holding the idea page) to become a child of the now-promoted page.

Done when: the promoted page lives directly under the root parent, and the construction page lives under the promoted page.

## 3b. Republish

Follow `/doc-notion`'s "Republish" procedure: replace the already-published page's content (identified in step 2) with the content of the writeup page you started from. The published page's identity, URL, and position under the root parent don't change. The writeup page you started from is left as-is, part of the construction history.

Done when: the published page's content matches the current writeup.

## 4. Report

Give the user the final page's URL and confirm what changed: a first publish reports the new location and the relocated construction page; a republish confirms the content update.

Done when: the user has the URL and knows which path was taken.
