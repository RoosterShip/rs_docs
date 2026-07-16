# Section guidance

The weak-vs-strong pattern for each section of a decision-driving document. The examples are the standard to draft against, not text to copy.

## Orient line

One line naming what the document is and the decision it drives, before the bottom line, never after it.

Weak:
> We should standardize new backend services on a platform-owned runtime with game-team-owned service logic.

Strong:
> This memo proposes how new backend services are owned and operated. Recommendation: a platform-owned runtime with game-team-owned service logic.

## Takeaways block

Replaces the prose-paragraph executive summary: 3–5 labeled points, not a paragraph. A reader scanning at the 30-second layer gets the whole shape of the ask from this block alone. Each label sits on its own line with its explanation as a nested sub-bullet beneath it, never welded to the same line: see `/doc-style`'s "Never weld a label to its explanation."

Weak (prose-paragraph summary, a defect in a decision document):
> This document explores options for improving backend platform architecture and discusses potential paths forward. It considers several models for service ownership and recommends a hybrid approach that balances platform control with team autonomy, while acknowledging tradeoffs around migration cost and short-term velocity.

Also weak (labels welded to their explanations on the same line):
> - **Problem**: unclear service ownership causes production firefighting and bottlenecks on a small number of backend specialists.
> - **Ask**: approve a platform-owned runtime with game-team-owned service logic for new backend services, starting Q3.

Strong:
> - **Problem**
>     - Unclear service ownership causes production firefighting and bottlenecks on a small number of backend specialists.
> - **Ask**
>     - Approve a platform-owned runtime with game-team-owned service logic for new backend services, starting Q3.
> - **Recommendation**
>     - Platform owns the runtime, deployment, and observability; game teams own service-specific logic and configuration.
> - **Tradeoff**
>     - Platform takes on product-ownership responsibility and must staff it.
> - **Not asking**
>     - No migration of existing services beyond one validation case.

## Decision needed

Explicit: the approval, the approver, the date.

> We need approval to adopt the proposed ownership model for new backend services starting in Q3, and to use the next two milestones to migrate one existing service as a validation case.

## Goals

Ranked and limited, and say why they're ranked.

Weak:
> The goals are scalability, reliability, developer productivity, maintainability, observability, and ownership clarity.

Strong:
> The goals are ranked because they are not equally important:
> 1. Reduce production firefighting caused by unclear ownership.
> 2. Reduce dependency on backend specialists for routine game-team changes.
> 3. Improve delivery speed for common backend capabilities.

## Challenges

Grouped by impact, never a flat list:

> The current model creates three high-impact problems: ownership ambiguity during incidents, specialist bottlenecks for routine changes, and inconsistent operational readiness across services.

## Options considered

At least one serious alternative, argued by its best advocate. A strawman option discredits the document: a reader who has to note "you're not being fair to option B" stops trusting the recommendation too.

## Recommendation

Concrete enough to act on.

Weak:
> We should improve the architecture by creating better platform abstractions.

Strong:
> We should create a shared backend runtime owned by Platform, with standardized deployment, observability, service templates, and operational guardrails. Game teams own service-specific business logic, configuration, and feature behavior within that paved path.

## Why this recommendation

The argument section. One paragraph per ranked goal, in the pattern:

> Because [goal/challenge], we recommend [specific design choice]. This works because [mechanism]. The tradeoff is [cost/risk].

Example:
> Because the highest-priority problem is production firefighting caused by unclear ownership, the architecture defines explicit ownership boundaries between platform runtime responsibilities and game-team service behavior. This reduces incident ambiguity because the escalation path is part of the service contract rather than rediscovered during outages. The tradeoff is that Platform must maintain stronger compatibility guarantees for the shared runtime.

## Tradeoffs and risks

Answer directly: what gets harder, what gets slower, who takes on new responsibility, what migration costs, what could fail, and what would make us reverse the decision.

> The main tradeoff is that Platform takes on a product-ownership role for the backend runtime. This should reduce ad hoc support load over time, but it requires upfront investment in documentation, templates, and compatibility guarantees. If Platform cannot staff that ownership model, this recommendation creates a new bottleneck instead of removing one.

## Deck line

Section headings are short noun phrases now ("Ownership boundaries", not a claim), so the claim moves to a one-line deck directly under the heading, on its own line, before the supporting prose. Skip it only on a section that's already one short paragraph; its topic sentence does the same job.

Weak (heading carries no claim, no deck under it either; the point only surfaces after reading the whole paragraph):
> ## Ownership boundaries
>
> Because the highest-priority problem is production firefighting caused by unclear ownership, the architecture defines explicit ownership boundaries between platform runtime responsibilities and game-team service behavior. This reduces incident ambiguity because the escalation path is part of the service contract rather than rediscovered during outages.

Strong:
> ## Ownership boundaries
>
> **Ownership boundaries turn incident response from a rediscovery exercise into a lookup.**
>
> Because the highest-priority problem is production firefighting caused by unclear ownership, the architecture defines explicit ownership boundaries between platform runtime responsibilities and game-team service behavior. This reduces incident ambiguity because the escalation path is part of the service contract rather than rediscovered during outages.

## Appendix

Everything the decision doesn't need but a verifier might: detailed analysis, raw data, deep diagrams, history. When the main body wants to explain, the explanation usually belongs here, linked, not inlined.
