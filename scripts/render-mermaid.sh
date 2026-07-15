#!/usr/bin/env bash
# Render every ```mermaid fence in a markdown file to images, and emit a
# copy of the file with each fence replaced by an image reference.
# Usage: render-mermaid.sh <file.md> <out-dir> [--format svg|png]
# Outputs: <out-dir>/diagram-N.<fmt> and <out-dir>/<basename>.rendered.md
# Fails fast on the first invalid block (non-zero exit).
set -uo pipefail

MERMAID_CLI_VERSION="${MERMAID_CLI_VERSION:-11}"

file="${1:-}"
outdir="${2:-}"
fmt="svg"
if [ "${3:-}" = "--format" ]; then fmt="${4:-svg}"; fi
if [ -z "$file" ] || [ ! -f "$file" ] || [ -z "$outdir" ]; then
  echo "usage: render-mermaid.sh <file.md> <out-dir> [--format svg|png]" >&2
  exit 2
fi
mkdir -p "$outdir"
outdir_abs=$(cd "$outdir" && pwd)

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT

base=$(basename "$file" .md)
rendered="$outdir_abs/$base.rendered.md"

render() {
  local in="$1" out="$2"
  if command -v mmdc >/dev/null 2>&1; then
    mmdc --quiet -i "$in" -o "$out" -b transparent 2>&1
  else
    npx -y "@mermaid-js/mermaid-cli@$MERMAID_CLI_VERSION" --quiet \
      -i "$in" -o "$out" -b transparent 2>&1
  fi
}

# Pass 1: extract blocks.
awk -v dir="$workdir" '
  /^[[:space:]]*```[[:space:]]*mermaid[[:space:]]*$/ && !inblock {
    inblock = 1; n += 1; out = dir "/block-" n ".mmd"; next
  }
  /^[[:space:]]*```[[:space:]]*$/ && inblock { inblock = 0; close(out); next }
  inblock { print > out }
  END { print n + 0 > (dir "/count.txt") }
' "$file"

count=$(cat "$workdir/count.txt")
if [ "$count" -eq 0 ]; then
  cp "$file" "$rendered"
  echo "no mermaid blocks; copied file unchanged to $rendered"
  exit 0
fi

# Render each block; fail fast so downstream converters never see a broken one.
for i in $(seq 1 "$count"); do
  img="$outdir_abs/diagram-$i.$fmt"
  if ! err=$(render "$workdir/block-$i.mmd" "$img"); then
    echo "block $i failed to render:" >&2
    echo "$err" | head -4 >&2
    exit 1
  fi
  echo "rendered diagram-$i.$fmt"
done

# Pass 2: emit the rendered copy with fences swapped for image links.
# Image paths are relative to the rendered file's directory.
awk -v n=0 '
  /^[[:space:]]*```[[:space:]]*mermaid[[:space:]]*$/ && !inblock {
    inblock = 1; n += 1
    print "![Diagram " n "](diagram-" n ".'"$fmt"')"
    next
  }
  /^[[:space:]]*```[[:space:]]*$/ && inblock { inblock = 0; next }
  inblock { next }
  { print }
' "$file" > "$rendered"

echo "wrote $rendered ($count diagram(s))"
