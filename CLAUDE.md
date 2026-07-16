# rs-docs

An installable Claude Code plugin that turns the LLM into a document production pipeline with quality gates, working live in Notion so documents can be read and commented on there. `NOTES.md` is the source doctrine the skills derive from; it is kept for reference and is not shipped behavior.

## Layout

- Skills live flat under `skills/<name>/SKILL.md`, one directory per skill.
- Reference material for a skill is a flat sibling `ALL-CAPS.md` file in the same directory (e.g. `skills/doc-style/AI-TELLS.md`).
- Shared executables live in `scripts/`. Skills invoke them as `${CLAUDE_PLUGIN_ROOT}/scripts/<name>.sh` so they work from any host project.
- `.claude-plugin/marketplace.json` makes this repo its own single-plugin marketplace; `.claude-plugin/plugin.json` lists every skill in its `skills` array.

## Invariants

- Every skill has exactly one entry in `plugin.json`'s `skills` array and one row in `README.md`'s skill table.
- Run `claude plugin validate . --strict` after touching either manifest.
- `plugin.json`'s `version` stays in sync with `package.json`'s `version`. Bump both together on release; Claude uses the plugin version to decide when installed users see an update.
- `doc-help` is the router. Whenever a user-invoked skill is added, renamed, or changes its role, re-sync `skills/doc-help/SKILL.md` in the same change.

## Invocation rules

- User-invoked skills set `disable-model-invocation: true` and carry a human-facing one-line description. They are: `doc-help`, `doc-idea`, `doc-feedback`, `doc-writeup`, `doc-publish`, `doc-export`, `doc-setup`.
- Model-invoked skills carry trigger-rich descriptions and are the only skills other skills may reach. They are: `doc-review`, `doc-interviewing`, `doc-types`, `doc-style`, `doc-mermaid`, `doc-notion`.
- Skills reach each other by `/name` prose invocation ("Run a `/doc-interviewing` session"), never by `../` cross-references. Shared reference docs live inside the skill that owns them.

## Single source of truth

| Material | Lives only in |
|---|---|
| Doc-type skeletons, intake questions, review emphases | `skills/doc-types/` |
| Review roles and quality rubric | `skills/doc-review/` |
| Prose doctrine, AI-tells list, generic-claims list, title-writing rule | `skills/doc-style/` |
| Mermaid type selection, pitfalls, validation | `skills/doc-mermaid/` |
| Notion page mechanics: page tree, content limits, diagram embedding, comment reading | `skills/doc-notion/` |
| Interview mechanics | `skills/doc-interviewing/` |

## Workspace convention

Notion is the working medium, not a host-project file layout. Per document, three pages, named by suffix on the document's title (full lifecycle and procedures in `skills/doc-notion/SKILL.md`):

```
<root parent>                    # user-given, pre-existing
└── <Title> - construction       # working scaffold; nests under the published page once shipped
    ├── <Title> - idea           # doc-idea writes it, doc-feedback revises it
    └── <Title> - writeup        # doc-writeup creates it; doc-publish promotes it to the root parent
```

`docs/<slug>/` in the host project is used only by `doc-export`, as its output location for a PDF and/or markdown snapshot, and by scripts as scratch space for temp files. It is never the pipeline's working copy.
