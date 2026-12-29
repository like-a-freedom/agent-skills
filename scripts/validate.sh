#!/usr/bin/env bash
# Validate skill structure: frontmatter, local links, repo hygiene.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
err() { echo "FAIL: $*" >&2; fail=1; }

# 1. Every skill directory under skills/ has SKILL.md with name + description frontmatter.
shopt -s nullglob
skill_mds=(skills/*/SKILL.md)
shopt -u nullglob
if [ "${#skill_mds[@]}" -eq 0 ]; then
  err "no skills found under skills/*/SKILL.md"
fi

for skill_md in "${skill_mds[@]}"; do
  dir=$(dirname "$skill_md")
  skill_name=$(basename "$dir")
  head -1 "$skill_md" | grep -q '^---$' || err "$skill_md: missing opening frontmatter delimiter"
  grep -q '^name:' "$skill_md" || err "$skill_md: missing 'name'"
  grep -q '^description:' "$skill_md" || err "$skill_md: missing 'description'"
  # name in frontmatter must match directory name
  fm_name=$(grep '^name:' "$skill_md" | head -1 | awk '{print $2}')
  [ "$fm_name" = "$skill_name" ] || err "$skill_md: name '$fm_name' != directory '$skill_name'"
done

# 2. Check local links, direct access to references and eval JSON.
python3 - <<'PY'
import json, re, sys
from pathlib import Path

root = Path(".").resolve()
fail = False
entry_links = set()
for p in root.rglob("*.md"):
    rel = p.relative_to(root)
    skill_root = (
        (root / "skills" / rel.parts[1])
        if len(rel.parts) >= 3 and rel.parts[0] == "skills"
        else None
    )
    body = p.read_text()
    if skill_root and p == skill_root / "SKILL.md":
        # A link in a code example does not guide reference selection.
        prose = re.sub(r"^---\n.*?\n---\n", "", body, count=1, flags=re.S)
        prose = re.sub(r"^ {0,3}(`{3,}|~{3,}).*?^ {0,3}\1\s*$", "", prose, flags=re.M | re.S)
        prose = re.sub(r"<!--.*?-->|(`+)[^\n]*?\1", "", prose, flags=re.S)
        for link in re.findall(r"\]\(((?:\./)?references/[^)]+)\)", prose):
            entry_links.add((p.parent / link.split("#")[0]).resolve())
    for s in re.findall(r"\]\(([^)]+)\)", body):
        if "://" in s or s.startswith("#") or s.startswith("mailto:"):
            continue
        target_part = s.split("#")[0]
        if not target_part:
            continue
        target = (p.parent / target_part).resolve()
        if not target.exists():
            print(f"FAIL: {rel}: broken link {s}", file=sys.stderr)
            fail = True
        elif skill_root is not None and not target.is_relative_to(skill_root):
            print(f"FAIL: {rel}: link escapes skill directory: {s}", file=sys.stderr)
            fail = True

for ref in root.glob("skills/*/references/**/*.md"):
    if ref.resolve() not in entry_links:
        print(f"FAIL: link {ref.relative_to(root)} directly from its SKILL.md", file=sys.stderr)
        fail = True

for p in root.glob("skills/*/evals/evals.json"):
    try:
        json.loads(p.read_text())
    except Exception as exc:
        print(f"FAIL: {p.relative_to(root)}: invalid JSON: {exc}", file=sys.stderr)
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
