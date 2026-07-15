# Generic claims that need a mechanism

These phrases could justify any architecture, which is why they justify none. A claim earns its place by naming the mechanism: what specifically changes, for whom, by how much. If no mechanism exists, the claim is decoration — cut it.

The test: could this sentence appear unchanged in a proposal for the opposite recommendation? If yes, rewrite or delete.

| Generic claim | Mechanism-based rewrite (pattern) |
|---|---|
| Improves scalability | "Handles 10k concurrent sessions per node; adding a node adds capacity linearly because sessions are stateless." |
| Improves developer velocity | "Reduces the teams involved in a routine backend change from three to one for changes on the paved path." |
| Improves operational readiness | "Each service ships with a standard dashboard, alert set, rollback path, and runbook before production." |
| Enhances collaboration | "PMs and engineers edit the same spec file; changes surface in the same review queue." |
| Streamlines workflows | "Removes the manual approval step for changes under $500; median turnaround drops from 3 days to 4 hours." |
| Increases efficiency | State the resource and the number: time, money, requests, people. |
| Creates alignment | "Both teams commit to the same quarterly metric, reviewed in one shared meeting." |
| Enables innovation | Name the newly possible thing: "game teams can ship a new event type without a platform ticket." |
| Reduces complexity | Count it: fewer services, fewer hops, fewer config files, fewer people to page. |
| Improves maintainability | "A new engineer can trace a request end to end through one repository." |
| Provides flexibility | Name the future change it makes cheap, and what that change costs today. |
| Improves reliability | The SLO: "raises checkout availability from 99.5% to 99.9% by removing the single-region dependency." |
| Reduces risk | Name the failure it prevents and how often that failure occurred. |
| Future-proofs the system | Name the anticipated change and the seam that absorbs it. |

Write the claim using the pattern from the argument map:

> Because [goal/challenge], we recommend [specific choice]. This works because [mechanism]. The tradeoff is [cost/risk].
