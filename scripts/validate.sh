#!/usr/bin/env bash
# Validate skill structure: frontmatter, local links, repo hygiene.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
err() { echo "FAIL: $*" >&2; fail=1; }

# 1. Every skill directory has SKILL.md with name + description frontmatter.
for skill_md in */SKILL.md; do
  [ -e "$skill_md" ] || continue
  dir=$(dirname "$skill_md")
  head -1 "$skill_md" | grep -q '^---$' || err "$skill_md: missing opening frontmatter delimiter"
  grep -q '^name:' "$skill_md" || err "$skill_md: missing 'name'"
  grep -q '^description:' "$skill_md" || err "$skill_md: missing 'description'"
  # name in frontmatter must match directory name
  fm_name=$(grep '^name:' "$skill_md" | head -1 | awk '{print $2}')
  [ "$fm_name" = "$dir" ] || err "$skill_md: name '$fm_name' != directory '$dir'"
done

# 2. Local links resolve and stay inside their skill directory.
python3 - <<'PY'
import re, sys
from pathlib import Path
fail = False
for p in Path(".").rglob("*.md"):
    skill = p.parts[0] if len(p.parts) > 1 else "."
    for s in re.findall(r"\]\(([^)]+)\)", p.read_text()):
        if "://" in s or s.startswith("#") or s.startswith("mailto:"):
            continue
        target_part = s.split("#")[0]
        if not target_part:
            continue
        target = (p.parent / target_part).resolve()
        if not target.exists():
            print(f"FAIL: {p}: broken link {s}", file=sys.stderr)
            fail = True
        elif skill != "." and skill not in target.parts:
            print(f"FAIL: {p}: link escapes skill directory: {s}", file=sys.stderr)
            fail = True
sys.exit(1 if fail else 0)
PY

# 3. Repo hygiene.
if find . -name ".DS_Store" -not -path "./.git/*" | grep -q .; then
  err ".DS_Store found in tree"
fi
if grep -rlnE "^(<<<<<<<|=======|>>>>>>>) " --include="*.md" --include="*.yaml" . >/dev/null 2>&1; then
  err "merge-conflict markers found"
fi
git diff --check

if [ "$fail" -ne 0 ]; then exit 1; fi
echo "All skills valid."
