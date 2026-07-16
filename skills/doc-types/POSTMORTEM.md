# Postmortem

**Purpose**: learn from an incident and fund the fixes. Blameless by construction: everyone acted in good faith on the information they had; the defects live in process, tooling, and documentation. Blame kills the honesty that makes the document useful.

**Audience**: the responding teams, adjacent teams who could hit the same failure, and the leaders who fund the action items.

**Length**: 2–4 pages. The action items are the payload.

## Skeleton

```
# Title (names the failure, not the team)
Date, authors, status (draft / reviewed / action items complete).

## Takeaways
One-line orient statement (what incident this covers and who's reading
it), then 3–5 bullets: what happened, duration, who was affected, root
cause in one line, and action-item status. Not a paragraph; see `/doc-style`.

## Impact
Quantified: users affected, requests failed, revenue, SLO burn, duration.

## Timeline
Timestamped (UTC) from first trigger through detection to full recovery.
Facts only; analysis comes later.

## Root causes and contributing factors
The 2–5 systemic causes, framed blamelessly. Distinguish the trigger
(what lit the fuse) from the root cause (why the fuse existed).

## Resolution and recovery
What stopped the bleeding, and what restored service.

## What went well / what went poorly / where we got lucky
"Where we got lucky" is the section that prevents the next incident:
luck is an unfunded risk.

## Action items
Each with an owner and a due date, split into mitigative (shrink the next
occurrence) and preventative (stop it). An unowned action item is a wish.

## Lessons learned
```

**Layers**: layer 1 (skim): Takeaways, Impact, Action items. Layer 2 (on demand): Timeline, Root causes and contributing factors, What went well/poorly/lucky.

## Intake questions

- What is the quantified impact, and how was it measured?
- When was the first internal signal vs. when did detection actually happen (the gap is a finding)?
- What was the trigger, and what root cause let the trigger matter?
- Where did the response get lucky?
- Who owns each action item, and which are funded vs. aspirational?

## Great vs. mediocre

Mediocre: a timeline plus "human error; we'll be more careful": one root cause, unowned action items, no luck section.

Great: systemic causes a different team could learn from, a detection-gap finding, and action items with names and dates that leadership actually funded.

**Fitting diagrams**: timeline (incident chronology), sequence (the failing interaction). Exec-readable.

**Review emphasis**: is it blameless, is impact quantified, does every action item have an owner and a date?
