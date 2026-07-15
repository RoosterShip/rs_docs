#!/usr/bin/env bash
# Audit the rs-docs publishing toolchain.
# Exit code = number of missing HARD dependencies (node, mermaid-cli).
# The LaTeX layer (pandoc + tectonic/xelatex + Eisvogel) is optional:
# PDF output degrades to md-to-pdf without it.
set -uo pipefail

hard_missing=0

check() {
  local label="$1" kind="$2" cmd="$3" hint="$4"
  local version=""
  if version=$(eval "$cmd" 2>/dev/null | head -1); then
    printf '  %-28s %-8s %s\n' "$label" "OK" "$version"
  else
    if [ "$kind" = "hard" ]; then
      printf '  %-28s %-8s %s\n' "$label" "MISSING" "$hint"
      hard_missing=$((hard_missing + 1))
    else
      printf '  %-28s %-8s %s\n' "$label" "optional" "$hint"
    fi
  fi
}

echo "rs-docs toolchain:"
check "node"        hard "node --version" "install via https://nodejs.org or 'brew install node'"
check "npx"         hard "npx --version"  "ships with node/npm"
check "mermaid-cli (mmdc)" hard \
  "command -v mmdc >/dev/null && mmdc --version" \
  "npm i -g @mermaid-js/mermaid-cli (or rely on npx fallback; first run downloads ~200MB Chrome)"
check "pandoc"      soft "pandoc --version" "brew install pandoc"
check "LaTeX engine (tectonic/xelatex)" soft \
  "{ command -v tectonic >/dev/null && tectonic --version; } || { command -v xelatex >/dev/null && echo xelatex; }" \
  "brew install tectonic (~50MB; full texlive not needed)"
check "Eisvogel template" soft \
  "test -f \"\$HOME/.pandoc/templates/eisvogel.latex\" && echo \"\$HOME/.pandoc/templates/eisvogel.latex\"" \
  "run /doc-setup to download it"

# mmdc missing is tolerable if npx can resolve the package on demand,
# so only count it hard when node itself is absent.
if ! command -v mmdc >/dev/null 2>&1 && command -v npx >/dev/null 2>&1; then
  echo
  echo "note: mmdc not installed globally; scripts will fall back to 'npx @mermaid-js/mermaid-cli'."
  hard_missing=$((hard_missing > 0 ? hard_missing - 1 : 0))
fi

echo
if [ "$hard_missing" -eq 0 ]; then
  echo "hard dependencies satisfied."
else
  echo "$hard_missing hard dependency(ies) missing — run /doc-setup."
fi
exit "$hard_missing"
