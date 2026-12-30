#!/usr/bin/env bash
# Stage the upstream trees in a disposable checkout. Never execute upstream files.
set -euo pipefail
source_commit=$(git rev-parse --verify "$1^{commit}")
advisors=(wwed wwpd wwdd)
for name in "${advisors[@]}"; do
  tree="$source_commit:plugins/$name/skills/$name"
  git show "$tree/SKILL.md" | grep -Fx "name: $name" >/dev/null
  git ls-tree -r "$tree" | awk '$1 != "100644" { exit 1 }'
  git rm -qr --cached --ignore-unmatch "skills/$name"
  git read-tree --prefix="skills/$name/" "$tree"
done

for notice in NOTICE.md LICENSE-PSTACK; do
  file="$source_commit:plugins/wwpd/$notice"
  test "$(git cat-file -t "$file")" = blob
  git update-index --add --cacheinfo "100644,$(git rev-parse "$file"),$notice"
done

staged=$(git write-tree)
for name in "${advisors[@]}"; do
  test "$(git rev-parse "$staged:skills/$name")" = \
       "$(git rev-parse "$source_commit:plugins/$name/skills/$name")"
done
test "$(git rev-parse "$staged:skills/wwd")" = "$(git rev-parse HEAD:skills/wwd)"

guide=skills/wwd/SKILL.md
header=$(sed -n '1,/^---$/p' "$guide")
test "$(tail -1 <<< "$header")" = '---'
body=$(git show "$source_commit:README.md" | python3 .github/family.py)
printf '%s\n\n%s\n' "$header" "$body" > "$guide"
git add "$guide"

if git diff --cached --quiet; then
  echo "Advisors already match $source_commit"
  exit 0
fi
sed -Ei "
  s|bootstrap at [0-9a-f]{7}]|bootstrap at ${source_commit:0:7}]|
  s|bootstrap/tree/[0-9a-f]{40}/plugins|bootstrap/tree/$source_commit/plugins|
  s|bootstrap/blob/[0-9a-f]{40}/README.md#wwd-advisory-family|bootstrap/blob/$source_commit/README.md#wwd-advisory-family|
" README.md
grep -Fq "bootstrap/tree/$source_commit/plugins" README.md
git add README.md
git diff --cached --stat
