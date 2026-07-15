---
name: doc-setup
description: Check and install the rs-docs publishing toolchain (mermaid-cli, Chrome shell, pandoc, tectonic, Eisvogel).
disable-model-invocation: true
---

# Toolchain setup

Get the machine ready to validate diagrams and build professional PDFs. Run once per machine; safe to re-run any time.

## 1. Audit

Run `${CLAUDE_PLUGIN_ROOT}/scripts/check-deps.sh` and show the user the table.

Done when: the user sees what is present and missing.

## 2. Install what's missing

Recommend the platform-appropriate install for each missing item, get confirmation, then run it:

- **node** — `brew install node` (macOS) or nodejs.org.
- **mermaid-cli** — `npm install -g @mermaid-js/mermaid-cli`, then the one-time browser download it needs: `npx puppeteer browsers install chrome-headless-shell` (~150MB into `~/.cache/puppeteer`). Without this, every validation fails with a "Could not find chrome-headless-shell" error.
- **pandoc** — `brew install pandoc`.
- **LaTeX engine** — `brew install tectonic` (~50MB; a full texlive install is unnecessary).
- **Eisvogel template** — download the latest release and place it at `~/.pandoc/templates/eisvogel.latex`:

```
mkdir -p ~/.pandoc/templates
curl -fsSL https://github.com/Wandmalfarbe/pandoc-latex-template/releases/latest/download/Eisvogel.tar.gz \
  | tar -xz -C /tmp && cp /tmp/Eisvogel*/eisvogel.latex ~/.pandoc/templates/eisvogel.latex
```

The LaTeX layer (pandoc, tectonic, Eisvogel) is optional — without it, PDF output falls back to md-to-pdf. mermaid-cli and its Chrome shell are required for diagram validation.

Done when: each install the user approved has run without error.

## 3. Confirm

Re-run `${CLAUDE_PLUGIN_ROOT}/scripts/check-deps.sh`.

Done when: it exits 0, or the user has explicitly skipped the remaining optional items.
