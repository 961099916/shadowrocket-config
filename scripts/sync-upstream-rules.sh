#!/usr/bin/env bash
# Sync high-star upstream Shadowrocket/Surge rule lists into rules/upstream/
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/rules/upstream"
mkdir -p "$OUT"
rm -f "$OUT"/*.tmp

fetch() {
  local dest="$1"
  local repo="$2"
  local path="$3"
  local branch="${4:-master}"
  echo "fetch $repo@$branch:$path -> $(basename "$dest")"

  local ok=0
  # 1) jsDelivr (often more stable for large files)
  if curl -fsSL --retry 3 --retry-all-errors --connect-timeout 20 --max-time 300 \
      "https://cdn.jsdelivr.net/gh/${repo}@${branch}/${path}" -o "$dest.tmp"; then
    ok=1
  # 2) raw.githubusercontent.com
  elif curl -fsSL --retry 3 --retry-all-errors --connect-timeout 20 --max-time 300 \
      "https://raw.githubusercontent.com/${repo}/${branch}/${path}" -o "$dest.tmp"; then
    ok=1
  # 3) GitHub API raw (needs gh + token)
  elif command -v gh >/dev/null 2>&1; then
    if gh api -H "Accept: application/vnd.github.raw" \
        "repos/${repo}/contents/${path}" >"$dest.tmp" 2>/dev/null; then
      ok=1
    fi
  fi

  if [[ "$ok" -ne 1 || ! -s "$dest.tmp" ]]; then
    echo "ERROR: failed to download $path" >&2
    rm -f "$dest.tmp"
    return 1
  fi
  mv "$dest.tmp" "$dest"
  wc -c "$dest" | awk '{print "  bytes="$1}'
}

fetch "$OUT/Advertising.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/Advertising/Advertising.list" master
fetch "$OUT/Advertising_Domain.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/Advertising/Advertising_Domain.list" master
fetch "$OUT/ZhihuAds.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/ZhihuAds/ZhihuAds.list" master
fetch "$OUT/ChinaMax.list" "blackmatrix7/ios_rule_script" \
  "rule/Shadowrocket/ChinaMax/ChinaMax.list" master
fetch "$OUT/AdRule.list" "NobyDa/Script" "Surge/AdRule.list" master

{
  echo "# Synced at $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "# Sources: blackmatrix7/ios_rule_script, NobyDa/Script"
  for f in Advertising.list Advertising_Domain.list ZhihuAds.list ChinaMax.list AdRule.list; do
    if [[ -f "$OUT/$f" ]]; then
      bytes=$(wc -c <"$OUT/$f" | tr -d ' ')
      lines=$(wc -l <"$OUT/$f" | tr -d ' ')
      echo "$f bytes=$bytes lines=$lines"
    else
      echo "$f MISSING"
    fi
  done
} >"$OUT/MANIFEST.txt"

echo "sync done"
cat "$OUT/MANIFEST.txt"
