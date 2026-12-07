#!/usr/bin/env bash
# Sync high-star upstream Shadowrocket/Surge rule lists into rules/upstream/
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/rules/upstream"
mkdir -p "$OUT"

fetch() {
  local dest="$1"
  local repo="$2"
  local path="$3"
  echo "fetch $repo:$path -> $dest"
  if command -v gh >/dev/null 2>&1; then
    gh api -H "Accept: application/vnd.github.raw" \
      "repos/${repo}/contents/${path}" >"$dest.tmp"
  else
    curl -fsSL --retry 3 --retry-delay 2 \
      "https://raw.githubusercontent.com/${repo}/master/${path}" >"$dest.tmp" \
      || curl -fsSL --retry 3 --retry-delay 2 \
      "https://raw.githubusercontent.com/${repo}/main/${path}" >"$dest.tmp"
  fi
  # Basic sanity: non-empty and looks like rules
  if [[ ! -s "$dest.tmp" ]]; then
    echo "ERROR: empty download for $path" >&2
    rm -f "$dest.tmp"
    return 1
  fi
  mv "$dest.tmp" "$dest"
  wc -c "$dest" | awk '{print "  bytes="$1}'
}

# blackmatrix7/ios_rule_script (~29k★)
fetch "$OUT/Advertising.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/Advertising/Advertising.list"
fetch "$OUT/Advertising_Domain.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/Advertising/Advertising_Domain.list"
fetch "$OUT/ZhihuAds.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/ZhihuAds/ZhihuAds.list"
fetch "$OUT/ChinaMax.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/ChinaMax/ChinaMax.list"

# NobyDa/Script (~8k★) — default branch is master
fetch "$OUT/AdRule.list" "NobyDa/Script" "Surge/AdRule.list"

# Manifest for humans / debugging
{
  echo "# Synced at $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "# Sources: blackmatrix7/ios_rule_script, NobyDa/Script"
  for f in Advertising.list Advertising_Domain.list ZhihuAds.list ChinaMax.list AdRule.list; do
    if [[ -f "$OUT/$f" ]]; then
      bytes=$(wc -c <"$OUT/$f" | tr -d ' ')
      lines=$(wc -l <"$OUT/$f" | tr -d ' ')
      echo "$f bytes=$bytes lines=$lines"
    fi
  done
} >"$OUT/MANIFEST.txt"

echo "sync done"
