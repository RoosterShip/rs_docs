# rs-docs

An installable Claude Code plugin that turns the LLM into a document production pipeline with quality gates. `NOTES.md` is the source doctrine the skills derive from; it is kept for reference and is not shipped behavior.

## Layout

- Skills live flat under `skills/<name>/SKILL.md`, one directory per skill.
- Reference material for a skill is a flat sibling `ALL-CAPS.md` file in the same directory (e.g. `skills/doc-style/AI-TELLS.md`).
- Shared executables live in `scripts/`. Skills invoke them as `${CLAUDE_PLUGIN_ROOT}/scripts/<name>.sh` so they work from any host project.
- `.claude-plugin/marketplace.json` makes this repo its own single-plugin marketplace; `.claude-plugin/plugin.json` lists every skill in its `skills` array.

## Invariants

- Every skill has exactly one entry in `plugin.json`'s `skills` array and one row in `README.md`'s skill table.
- Run `claude plugin validate . --strict` after touching either manifest.
- `plugin.json`'s `version` stays in sync with `package.json`'s `version`. Bump both together on release — Claude uses the plugin version to decide when installed users see an update.
- `doc-help` is the router. Whenever a user-invoked skill is added, renamed, or changes its role, re-sync `skills/doc-help/SKILL.md` in the same change.

## Invocation rules

- User-invoked skills set `disable-model-invocation: true` and carry a human-facing one-line description. They are: `doc-help`, `doc-concept`, `doc-writeup`, `doc-publish`, `doc-setup`.
- Model-invoked skills carry trigger-rich descriptions and are the only skills other skills may reach. They are: `doc-review`, `doc-interviewing`, `doc-types`, `doc-style`, `doc-mermaid`.
- Skills reach each other by `/name` prose invocation ("Run a `/doc-interviewing` session"), never by `../` cross-references. Shared reference docs live inside the skill that owns them.

## Single source of truth

| Material | Lives only in |
|---|---|
| Doc-type skeletons, intake questions, review emphases | `skills/doc-types/` |
| Review roles and quality rubric | `skills/doc-review/` |
| Prose doctrine, AI-tells list, generic-claims list | `skills/doc-style/` |
| Mermaid tiers, pitfalls, validation | `skills/doc-mermaid/` |
| Interview mechanics | `skills/doc-interviewing/` |

## Workspace convention (host projects)

Skills operate on `docs/<slug>/` in whatever project they run in:

```
docs/<slug>/
├── concept.md      # doc-concept output; frontmatter status: in-review | approved
├── <slug>.md       # doc-writeup output — the final document
├── assets/         # rendered Mermaid SVG/PNG (doc-publish)
└── <slug>.pdf      # doc-publish output
```
