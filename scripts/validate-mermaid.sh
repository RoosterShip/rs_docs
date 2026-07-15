#!/usr/bin/env bash
# Validate every ```mermaid fence in a markdown file via mermaid-cli.
# Usage: validate-mermaid.sh <file.md>
# Exit 0 iff every block parses. Prints one line per block with its
# source line number, and the first error lines on failure.
# First run needs chrome-headless-shell (installed by /doc-setup):
#   npx puppeteer browsers install chrome-headless-shell
set -uo pipefail

MERMAID_CLI_VERSION="${MERMAID_CLI_VERSION:-11}"

file="${1:-}"
if [ -z "$file" ] || [ ! -f "$file" ]; then
  echo "usage: validate-mermaid.sh <file.md>" >&2
  exit 2
fi

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT

# Extract each mermaid fence to $workdir/block-N.mmd; record start lines.
awk -v dir="$workdir" '
  /^[[:space:]]*```[[:space:]]*mermaid[[:space:]]*$/ && !inblock {
    inblock = 1; n += 1
    out = dir "/block-" n ".mmd"
    print NR + 1 > (dir "/lines.txt")
    next
  }
  /^[[:space:]]*```[[:space:]]*$/ && inblock { inblock = 0; close(out); next }
  inblock { print > out }
  END { print n > (dir "/count.txt") }
' "$file"

count=$(cat "$workdir/count.txt" 2>/dev/null || echo 0)
if [ "$count" -eq 0 ]; then
  echo "no mermaid blocks found in $file"
  exit 0
fi

mapfile -t start_lines < "$workdir/lines.txt" 2>/dev/null || {
  # bash 3.x (macOS default) lacks mapfile
  start_lines=()
  while IFS= read -r l; do start_lines+=("$l"); done < "$workdir/lines.txt"
}

validate_block() {
  local block="$1"
  if command -v mmdc >/dev/null 2>&1; then
    mmdc --quiet -i "$block" -o "$workdir/out.svg" 2>&1
  else
    npx -y "@mermaid-js/mermaid-cli@$MERMAID_CLI_VERSION" --quiet \
      -i "$block" -o "$workdir/out.svg" 2>&1
  fi
}

fail=0
for i in $(seq 1 "$count"); do
  block="$workdir/block-$i.mmd"
  line="${start_lines[$((i - 1))]:-?}"
  if err=$(validate_block "$block"); then
    echo "BLOCK $i (line $line): OK"
  else
    fail=$((fail + 1))
    echo "BLOCK $i (line $line): FAIL"
    echo "$err" | grep -v '^\s*$' | head -4 | sed 's/^/    /'
  fi
done

echo
if [ "$fail" -eq 0 ]; then
  echo "all $count mermaid block(s) valid."
  exit 0
else
  echo "$fail of $count mermaid block(s) INVALID."
  exit 1
fi
