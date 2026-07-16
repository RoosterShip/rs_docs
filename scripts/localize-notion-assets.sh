#!/usr/bin/env bash
# Download every remote image referenced in a markdown file to a local
# directory, and emit a copy of the file with each reference rewritten to
# the local relative path. Built for Notion's short-lived signed image
# URLs: run this immediately after fetching a page, before they expire.
# Usage: localize-notion-assets.sh <file.md> <out-dir>
# Outputs: <out-dir>/asset-N.<ext> and <out-dir>/<basename>.localized.md
# Fails fast on the first failed download (non-zero exit).
set -uo pipefail

file="${1:-}"
outdir="${2:-}"
if [ -z "$file" ] || [ ! -f "$file" ] || [ -z "$outdir" ]; then
  echo "usage: localize-notion-assets.sh <file.md> <out-dir>" >&2
  exit 2
fi
mkdir -p "$outdir"
outdir_abs=$(cd "$outdir" && pwd)

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT

base=$(basename "$file" .md)
localized="$outdir_abs/$base.localized.md"

# Pass 1: extract every remote image reference, full "![alt](url)" text,
# one per matching line, in file order.
awk '
  match($0, /!\[[^]]*\]\(https?:\/\/[^)]+\)/) {
    print substr($0, RSTART, RLENGTH)
  }
' "$file" > "$workdir/matches.txt"

count=$(wc -l < "$workdir/matches.txt" | tr -d ' ')
if [ "$count" -eq 0 ]; then
  cp "$file" "$localized"
  echo "no remote images; copied file unchanged to $localized"
  exit 0
fi

# Download each image and build a literal old-match -> new-match manifest.
# Extension is guessed from the URL path; falls back to png when the URL
# has no recognizable extension (Notion's storage URLs sometimes don't).
: > "$workdir/manifest.tsv"
i=0
while IFS= read -r match; do
  i=$((i + 1))
  before="${match%%](*}"
  p=${#before}
  rest="${match:p+2}"
  url="${rest%)}"
  ext=$(printf '%s' "$url" | sed -E 's/^[^?]*\.([A-Za-z0-9]+)(\?.*)?$/\1/')
  case "$ext" in
    svg|png|jpg|jpeg|gif|webp) : ;;
    *) ext="png" ;;
  esac
  asset="asset-$i.$ext"
  if ! curl -fsSL "$url" -o "$outdir_abs/$asset"; then
    echo "failed to download image $i: $url" >&2
    exit 1
  fi
  echo "downloaded $asset"
  new="${match:0:p+2}${asset})"
  printf '%s\t%s\n' "$match" "$new" >> "$workdir/manifest.tsv"
done < "$workdir/matches.txt"

# Pass 2: literal (non-regex) substring replacement, one substitution per
# line, driven by the manifest above. Uses index()/substr() rather than a
# regex match, so special characters in a signed URL can't break it.
awk -F'\t' '
  NR == FNR { old[NR] = $1; new[NR] = $2; n = NR; next }
  {
    line = $0
    for (i = 1; i <= n; i++) {
      p = index(line, old[i])
      if (p > 0) { line = substr(line, 1, p - 1) new[i] substr(line, p + length(old[i])); break }
    }
    print line
  }
' "$workdir/manifest.tsv" "$file" > "$localized"

echo "wrote $localized ($count image(s) localized)"
