# Framework for Getting LLMs to Write High-Quality Technical Documents

## Core Problem

The most common failure mode with LLM-generated technical documentation is not prose quality. It is argument quality.

LLMs are good at producing plausible structure, smooth transitions, and polished-sounding explanations. They are much weaker at forcing the hard parts of a document:

- What decision is this document meant to drive?
- What should the reader do after reading it?
- Which goals matter most?
- Why does the recommendation follow from the goals?
- What tradeoffs are being accepted?
- Why is this recommendation better than credible alternatives?

When those questions are not answered explicitly, the document may read well but still feel weak. Readers often react with feedback like:

> What is the goal of this?

or:

> I understand the analysis, but I do not see why the recommendation follows from it.

That kind of feedback usually means the document has become a collection of reasonable observations instead of a decision instrument.

The fix is to stop asking the LLM to "write the doc" and instead make it run a document design process with explicit quality gates.

## Principle

Treat the LLM less like a writer and more like a document production pipeline.

The pipeline should force:

1. Decision clarity
2. Prioritization
3. Traceability from goals to recommendations
4. Explicit alternatives
5. Honest tradeoffs
6. Skeptical review
7. Concise executive polish

Templates help, but the real value comes from the process before the prose.

## The Failure Pattern

A weak LLM-generated proposal often has this shape:

```text
Context
Goals
Challenges
Analysis
Recommended Architecture
Benefits
Conclusion
```

That looks reasonable, but it can still fail because the sections are not logically bound together.

Typical symptoms:

- Goals are listed but not ranked.
- Challenges are described but not connected to specific recommendations.
- Recommendations sound plausible but interchangeable.
- Benefits are generic enough that they could justify several architectures.
- Alternatives are missing or weakly represented.
- Risks are written as implementation details instead of strategic tradeoffs.
- The document explains a topic but does not drive a decision.

The result is a document that is informative but not actionable.

## What Good Looks Like

A strong technical proposal makes the reader understand:

- The decision being requested
- Why the decision matters now
- What criteria should be used to judge options
- Which option is recommended
- Why that option best satisfies the criteria
- What gets worse if the recommendation is accepted
- What should happen next

The main body should be a decision narrative. Exhaustive background, raw analysis, edge cases, and supporting details belong in appendices.

## The Document Contract

Before asking an LLM to write the document, make it fill out a document contract.

```text
Document type:
Audience:
Decision owner:
Decision needed:
Recommended decision:
Reader should do what after reading:
Non-goals:
Top 3 evaluation criteria:
Alternatives considered:
Main tradeoff:
Evidence available:
Evidence missing:
```

The most important field is:

```text
Reader should do what after reading:
```

Good examples:

```text
Approve moving service ownership from Platform to game teams.
Agree that we should invest in a shared backend runtime.
Choose Architecture B over Architecture A for the next two quarters.
Fund a discovery phase before committing to implementation.
Adopt this ownership model for new backend services starting next quarter.
```

Weak examples:

```text
Understand the system.
Get context.
Review the architecture.
Align on the strategy.
Learn about the challenges.
```

If the intended action is vague, the document will probably become vague.

## Separate Thinking From Writing

Do not let the LLM jump from rough notes directly to polished prose.

Use a staged workflow:

1. Brief
2. Argument map
3. Prioritization
4. Outline
5. Draft
6. Critique
7. Rewrite
8. Executive polish

The approval point should happen before drafting. That is where you prevent the doc from becoming beautifully written but strategically wrong.

## Stage 1: Brief

The brief captures the raw material and intended use.

Useful inputs:

- Rough notes
- Meeting notes
- Existing docs
- Architecture sketches
- Slack feedback
- Known pain points
- Prior decisions
- Stakeholder concerns
- Constraints
- Current recommendation, if one exists

Prompt:

```text
You are helping me prepare a polished internal technical proposal.

Do not write the document yet.

First, extract a document brief from the context below.

Include:
- Document type
- Intended audience
- Decision owner
- Decision or action needed
- Recommended decision, if one is implied
- Reader action after reading
- Known goals
- Known constraints
- Known non-goals
- Missing information that is decision-critical

Be direct. If the document's purpose is unclear, say so.
```

## Stage 2: Argument Map

The argument map is the most important step. It tests whether the recommendation actually follows from the analysis.

Prompt:

```text
Do not write the document yet.

Given the context below, produce an argument map for a decision document.

Include:
- The decision this document is trying to drive
- The top 3 goals, ranked
- The top 3 constraints, ranked
- The recommendation
- The causal link from each goal to the recommendation
- The strongest alternative recommendation
- Why the recommended option is better than the alternative
- What evidence is weak, missing, or assumed

Be skeptical. If the recommendation does not clearly follow from the goals, say so.
```

The output should make weak reasoning visible before the document is drafted.

## Stage 3: Prioritization

LLMs tend to produce balanced lists. Good decision documents usually require ranked judgment.

Use this rule:

```text
Every Goals, Challenges, Requirements, or Principles section must be ranked or grouped into:
- Must solve
- Should improve
- Nice to have
```

Example:

```text
Must solve:
- Reduce production firefighting caused by unclear ownership.
- Reduce dependency on a small number of backend specialists.
- Make common backend changes safe for game teams to perform independently.

Should improve:
- Standardize service templates and deployment patterns.
- Improve observability and operational readiness.

Nice to have:
- Reduce long-term infrastructure cost.
- Improve cross-team documentation consistency.
```

This forces the document to declare what matters most.

## Stage 4: Option Scoring

For architecture proposals, use a scoring table before writing prose.

Example:

```text
Criteria                         Weight   Current State   Option A   Option B
Reduce firefighting              High     Poor            Medium     High
Reduce specialist dependency     High     Poor            High       Medium
Improve game-team autonomy       Medium   Medium          High       Medium
Migration risk                   High     Low             Medium     High
Operational complexity           Medium   Medium          Medium     High
```

The exact scoring matters less than making the tradeoffs visible.

This prevents the problem where a reader can say:

```text
I could ask another LLM to rewrite this with a completely different architecture,
and it would fill in the benefits section just as convincingly.
```

If multiple recommendations can satisfy the goals equally well, the document has not yet explained the real selection criteria.

## Stage 5: Traceability Matrix

Use a traceability matrix to connect analysis to recommendations.

Example:

```text
Goal / Challenge                  Architecture Shift                   Why This Follows
Reduce firefighting               Clear service ownership boundaries    Incidents currently require specialists because ownership is unclear.
Reduce specialist dependency      Paved-path deployment model           Common backend tasks become self-service.
Improve delivery speed            Opinionated service templates         Teams avoid rebuilding infrastructure decisions per service.
Improve operational readiness     Standard observability baseline       Services ship with logs, metrics, alerts, and runbooks by default.
```

If a row feels hand-wavy, the recommendation is probably under-argued.

This section is often the missing layer between "analysis" and "recommendation."

## Standard Proposal Structure

Use this structure for polished internal proposals and technical design documents:

```text
# Title

## Summary
One paragraph. What we recommend and why.

## Decision Needed
The specific decision, approval, or alignment requested.

## Context
Only the background needed to understand the decision.

## Goals
Ranked. No more than 3-5.

## Non-Goals
What this document is intentionally not solving.

## Current Challenges
Grouped by severity or impact, not merely listed.

## Options Considered
Current state, recommended option, and at least one serious alternative.

## Recommendation
The concrete proposal.

## Why This Recommendation
Map the recommendation back to the ranked goals.

## Tradeoffs and Risks
Be direct. Include what gets worse.

## Rollout Plan
Phases, owners, validation points.

## Open Questions
Only real unresolved questions.

## Appendix
Detailed analysis, diagrams, raw notes, extra context.
```

## Section Guidance

### Summary

The summary should state the recommendation and reason in plain language.

Weak:

```text
This document explores options for improving backend platform architecture and discusses potential paths forward.
```

Better:

```text
We should standardize new backend services on a Platform-owned runtime with game-team-owned service logic because it directly addresses our two highest-priority problems: production firefighting caused by unclear ownership and game-team dependence on a small number of backend specialists.
```

### Decision Needed

This section should be explicit.

Example:

```text
We need approval to adopt the proposed service ownership model for new backend services starting in Q3, and to use the next two milestones to migrate one existing service as a validation case.
```

### Goals

Goals should be ranked and limited.

Weak:

```text
The goals are scalability, reliability, developer productivity, maintainability, observability, and ownership clarity.
```

Better:

```text
The goals are ranked because they are not equally important:

1. Reduce production firefighting caused by unclear ownership.
2. Reduce dependency on backend specialists for routine game-team changes.
3. Improve delivery speed for common backend capabilities.
4. Standardize operational readiness across services.
```

### Current Challenges

Challenges should be grouped by impact.

Example:

```text
The current model creates three high-impact problems:

1. Ownership ambiguity during incidents
2. Specialist bottlenecks for routine changes
3. Inconsistent operational readiness across services
```

Avoid long undifferentiated lists.

### Options Considered

Always include at least one serious alternative.

Example:

```text
We considered three options:

1. Keep the current model and improve documentation.
2. Move full backend ownership to game teams.
3. Adopt a shared runtime model where Platform owns the paved path and game teams own service behavior.
```

The alternative should be credible. Do not create a strawman option just to make the recommendation look good.

### Recommendation

The recommendation should be concrete enough to act on.

Weak:

```text
We should improve the architecture by creating better platform abstractions.
```

Better:

```text
We should create a shared backend runtime owned by Platform, with standardized deployment, observability, service templates, and operational guardrails. Game teams should own service-specific business logic, configuration, and feature behavior within that paved path.
```

### Why This Recommendation

This is the argument section. It should connect goals to the recommendation.

Use the pattern:

```text
Because [goal/challenge], we recommend [specific design choice].
This works because [mechanism].
The tradeoff is [cost/risk].
```

Example:

```text
Because the highest-priority problem is production firefighting caused by unclear ownership, the architecture defines explicit ownership boundaries between Platform runtime responsibilities and game-team service behavior. This reduces incident ambiguity by making the default escalation path part of the service contract rather than something rediscovered during outages. The tradeoff is that Platform must maintain stronger compatibility guarantees for the shared runtime.
```

### Tradeoffs and Risks

Do not hide the downside.

Good tradeoff sections answer:

- What gets harder?
- What becomes slower?
- Who takes on new responsibility?
- What migration cost exists?
- What could fail?
- What would make us reverse the decision?

Example:

```text
The main tradeoff is that Platform takes on a stronger product ownership role for the backend runtime. This should reduce ad hoc support load over time, but it requires upfront investment in documentation, templates, compatibility guarantees, and operational support. If Platform cannot staff that ownership model, the recommendation will create a new bottleneck instead of removing the existing one.
```

## Use Different LLM Roles

Do not use one LLM prompt for everything. Use separate passes.

### Strategist

Purpose:

- Clarify the decision
- Rank priorities
- Identify tradeoffs
- Test whether the recommendation follows from the goals

Prompt:

```text
Act as a strategy reviewer for an internal technical proposal.

Do not rewrite the prose.

Identify:
- The decision the document is trying to drive
- Whether that decision is explicit
- The ranked goals
- The recommendation
- Whether the recommendation follows from the goals
- Missing prioritization
- Missing tradeoffs
- Missing alternatives
```

### Architect

Purpose:

- Check technical correctness
- Identify implementation risks
- Stress-test assumptions
- Validate options

Prompt:

```text
Review this as a principal engineer.

Focus on:
- Technical correctness
- Architecture risks
- Operational risks
- Migration risks
- Missing dependencies
- Hidden coupling
- Whether the recommendation is implementable

Do not polish the writing. Return findings and suggested fixes.
```

### Skeptical Reviewer

Purpose:

- Find weak reasoning
- Challenge unsupported claims
- Identify generic benefits
- Catch places where the doc sounds plausible but not decision-useful

Prompt:

```text
Review this document as a skeptical senior engineer.

Focus only on:
- Claims that are unsupported
- Recommendations that do not follow from the goals
- Missing alternatives
- Sections that are too broad
- Places where prioritization is absent
- Anything that sounds plausible but not decision-useful

Do not rewrite yet. Return only findings and specific fixes.
```

### Editor

Purpose:

- Make the document concise
- Improve flow
- Remove filler
- Make the executive path clear

Prompt:

```text
Edit this document for a senior technical audience.

Goals:
- Make the recommendation clear in the first page.
- Remove generic language.
- Keep the argument direct.
- Preserve technical accuracy.
- Move background detail to the appendix when it interrupts the decision narrative.
- Use concise, concrete wording.

Do not remove meaningful tradeoffs or risks.
```

## Quality Rubric

Use this rubric before treating a document as ready.

```text
Decision clarity:
- Is the requested decision obvious in the first page?
- Does the document say what the reader should do after reading?

Prioritization:
- Are goals ranked?
- Are challenges grouped by severity or impact?
- Are tradeoffs weighted instead of treated equally?

Argument quality:
- Does the recommendation directly follow from the goals?
- Does the document explain why this recommendation is better than alternatives?
- Are benefits tied to mechanisms rather than generic claims?

Evidence:
- Are important claims supported by examples, data, incidents, or observed patterns?
- Are weak assumptions marked honestly?

Alternatives:
- Is at least one serious alternative considered?
- Is the rejected alternative represented fairly?

Tradeoffs:
- Does the document state what gets worse?
- Does it identify new responsibilities or costs?
- Does it explain migration risk?

Structure:
- Is the main body focused on the decision?
- Is background detail moved to the appendix?
- Can a busy reader understand the recommendation quickly?

Language:
- Is the prose direct?
- Are generic phrases removed or backed by mechanisms?
- Are sections concise enough to be read by the intended audience?
```

## Generic Language To Avoid

Avoid phrases like these unless they are backed by a mechanism:

```text
Improves scalability
Enhances collaboration
Streamlines workflows
Increases efficiency
Improves developer velocity
Creates alignment
Enables innovation
Reduces complexity
Improves maintainability
Provides flexibility
```

Replace them with mechanism-based claims.

Weak:

```text
This architecture improves developer velocity.
```

Better:

```text
This architecture reduces the number of teams involved in a routine backend change from three to one for changes that fit the paved path.
```

Weak:

```text
This improves operational readiness.
```

Better:

```text
Each service would ship with a standard dashboard, alert set, rollback path, and runbook before it is allowed into production.
```

## The Full Reusable Meta-Prompt

Use this when starting a new proposal or technical design document.

```text
You are helping me produce a polished internal technical proposal.

Do not optimize for volume. Optimize for decision quality.

Before writing the document:
1. Identify the decision this document is meant to drive.
2. Identify the intended audience and decision owner.
3. State what the reader should do after reading.
4. Rank the goals and constraints.
5. Build an argument map connecting the recommendation to the goals.
6. Identify credible alternatives and tradeoffs.
7. Flag weak evidence, missing context, or assumptions.

Do not draft prose until the argument map is coherent.

When drafting:
- Make the recommendation clear in the first page.
- Prioritize, do not merely list.
- Tie every recommendation back to a goal or challenge.
- Include serious alternatives.
- Include tradeoffs and risks.
- State what gets worse or more expensive.
- Move detailed background to an appendix.
- Use direct, concrete language.
- Avoid generic strategy language.

After drafting:
1. Review the document as a skeptical senior engineer.
2. Identify where the reasoning is weak, unsupported, or too broad.
3. Identify where the recommendation does not clearly follow from the goals.
4. Revise the document to fix those issues.
5. Then perform a final editing pass for concision and polish.
```

## Recommended Workflow

Use this as the repeatable process for every major document:

```text
1. Dump rough context into the LLM.
2. Ask for a document contract.
3. Correct the contract manually.
4. Ask for an argument map.
5. Correct the priorities and recommendation.
6. Ask for a traceability matrix.
7. Ask for a ranked outline.
8. Approve or edit the outline.
9. Ask for the first draft.
10. Run the skeptical reviewer pass.
11. Run the architect pass.
12. Fix substance.
13. Run the editor pass.
14. Do a final human read focused on whether the doc drives the intended decision.
```

The most important control point is step 8. If the outline is weak, the final document will be weak no matter how polished the prose becomes.

## A Practical Working Prompt

This is a shorter prompt for day-to-day use.

```text
I need help turning rough notes into a high-quality internal technical proposal.

Do not write the proposal yet.

First produce:
1. A document contract
2. A ranked list of goals
3. A ranked list of constraints
4. The recommended decision
5. A serious alternative
6. A traceability matrix connecting goals to recommendations
7. A list of weak assumptions or missing evidence

If the recommendation does not clearly follow from the goals, tell me before drafting.
```

After reviewing that output:

```text
Now create a concise outline for the proposal.

The outline must:
- Put the decision and recommendation in the first page
- Keep goals ranked
- Include options considered
- Include tradeoffs and risks
- Move deep background to the appendix
- Show where each recommendation maps back to a goal
```

Then:

```text
Draft the proposal from the approved outline.

Write for a senior technical audience.
Be concise, direct, and specific.
Avoid generic claims unless they are tied to a concrete mechanism.
```

Then:

```text
Review the draft as a skeptical senior engineer.

Return only:
- Weak claims
- Missing evidence
- Missing alternatives
- Places where the recommendation does not follow from the goals
- Places where the doc is too broad or unfocused
- Specific fixes
```

Then:

```text
Revise the document using the review findings.
Keep the main body focused on the decision.
Move supporting detail to the appendix.
```

## Final Test

Before sending the document, ask:

```text
Can a busy reader answer these questions within the first page?

1. Why am I reading this?
2. What decision is being requested?
3. What is the recommendation?
4. Why is this recommendation better than the alternatives?
5. What are the most important tradeoffs?
```

If the answer is no, the document is not ready.

