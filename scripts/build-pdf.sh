#!/usr/bin/env bash
# Build a professional PDF from a markdown doc containing mermaid fences.
# Usage: build-pdf.sh <file.md> [out.pdf]
# Pipeline: render mermaid → pandoc + Eisvogel (tectonic/xelatex) if the
# LaTeX layer exists, else md-to-pdf fallback (decent, less polished).
set -uo pipefail

file="${1:-}"
if [ -z "$file" ] || [ ! -f "$file" ]; then
  echo "usage: build-pdf.sh <file.md> [out.pdf]" >&2
  exit 2
fi
filedir=$(cd "$(dirname "$file")" && pwd)
base=$(basename "$file" .md)
out="${2:-$filedir/$base.pdf}"
scriptdir=$(cd "$(dirname "$0")" && pwd)

assets="$filedir/assets"
workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT

# 1. Render mermaid fences to SVGs beside the doc; get the .rendered.md copy.
"$scriptdir/render-mermaid.sh" "$file" "$assets" --format svg
rendered="$assets/$base.rendered.md"

# pandoc resolves image paths relative to its working directory; the
# rendered file references diagrams as siblings, so build from assets/.
src="$workdir/$base.md"
cp "$rendered" "$src"
cp "$assets"/diagram-*.svg "$workdir"/ 2>/dev/null || true

engine=""
if command -v tectonic >/dev/null 2>&1; then engine="tectonic"; fi
if [ -z "$engine" ] && command -v xelatex >/dev/null 2>&1; then engine="xelatex"; fi
eisvogel="$HOME/.pandoc/templates/eisvogel.latex"

if command -v pandoc >/dev/null 2>&1 && [ -n "$engine" ] && [ -f "$eisvogel" ]; then
  # Eisvogel wants title metadata; derive a title from the first H1 if the
  # doc has no YAML frontmatter, and always enable the title page + listings.
  meta=()
  if ! head -1 "$src" | grep -q '^---$'; then
    title=$(grep -m1 '^# ' "$src" | sed 's/^# //') || title="$base"
    meta=(--metadata "title=$title" --metadata "date=$(date +%Y-%m-%d)")
  fi
  if (cd "$workdir" && pandoc "$base.md" -o "$out" \
      --from markdown --template eisvogel --pdf-engine="$engine" \
      --toc --number-sections --listings \
      --metadata titlepage=true "${meta[@]}" 2>"$workdir/pandoc.err"); then
    echo "PDF written to $out (pandoc + Eisvogel + $engine)"
    exit 0
  else
    echo "pandoc failed:" >&2
    cat "$workdir/pandoc.err" >&2
    exit 1
  fi
fi

echo "LaTeX layer missing (pandoc/tectonic/Eisvogel) — using md-to-pdf fallback." >&2
echo "Run /doc-setup for print-grade output." >&2
if (cd "$workdir" && npx -y md-to-pdf "$base.md" 2>&1); then
  mv "$workdir/$base.pdf" "$out"
  echo "PDF written to $out (md-to-pdf fallback)"
else
  echo "md-to-pdf fallback failed as well." >&2
  exit 1
fi
