# Runbook

**Purpose**: get a procedure executed correctly by a stressed operator at 3 a.m. Pure instruction: no theory, no strategy, no persuasion. If background matters, link it; never inline it.

**Audience**: the on-call responder, possibly unfamiliar with the system, definitely short on patience.

**Length**: as long as the procedure, not one paragraph longer.

## Skeleton

```
# Title (the situation: "Payment queue backing up")

## When to use this
The alert or symptom that brings someone here, and how to confirm this
runbook matches their situation. Include what it looks like when it's
NOT this problem.

## Prerequisites
Access, tools, and permissions needed, checked before starting, not
discovered at step 7.

## Steps
Numbered. One action per step. Every command copy-pasteable with real
values or clearly marked placeholders. After each risky step: what you
should see if it worked.

## Verify
How to confirm the system is actually healthy again, not just quiet.

## Rollback
How to undo the procedure if it makes things worse.

## Escalate
Who to page when this runbook doesn't resolve it, and what to tell them.
```

"When to use this" is the orient line for this format; there's no separate takeaways block, because a runbook isn't driving a decision, it's driving an action. Numbered steps put the critical path on the left edge, which is what an operator scanning under stress actually reads.

**Layers**: single layer: a runbook has no on-demand layer in-document. Background that isn't needed to execute the procedure lives in a separate linked doc, never inlined.

## Intake questions

- What alert or symptom leads here, and what confirms the diagnosis?
- What does the operator need access to before step one?
- Which steps are dangerous, and what does success look like after each?
- How does the operator know it's fixed vs. merely quiet?
- Who is the escalation path when the runbook fails?

## Great vs. mediocre

Mediocre: explains the architecture for two pages, then "restart the service as appropriate": no verification, no rollback, no escalation.

Great: confirms the diagnosis first, every command pastes and runs, every risky step says what success looks like, and the operator always knows the next move, including when the next move is paging someone.

**Fitting diagrams**: one flowchart if the procedure branches on a diagnosis; otherwise none.

**Review emphasis**: is every command executable as written, does every step have a verification, does escalation exist?
