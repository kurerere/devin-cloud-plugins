#!/usr/bin/env bash
# Re-vendor the skills that the global meta plugin ships as sub-plugins.
# Each line: upstream_repo | path_in_repo | plugin_name
set -euo pipefail

ENTRIES=(
  "GoogleChrome/modern-web-guidance|skills/modern-web-guidance|modern-web-guidance"
  "shadcn-ui/ui|skills/shadcn|shadcn"
  "tt-a1i/archify|archify|archify"
  "kurerere/skills|skills/agents-doc-optimizer|agents-doc-optimizer"
  "kurerere/skills|skills/commit|commit"
  "kurerere/skills|skills/refine-requirements|refine-requirements"
  "kurerere/skills|skills/sylixos|sylixos"
  "google-gemini/demolab|skills/deep-research|deep-research"
  "cursor/plugins|cursor-team-kit/skills/deslop|deslop"
  "vercel-labs/skills|skills/find-skills|find-skills"
  "aicodeking/leanrea|leanrea|leanrea"
  "shadcn-ui/ui|skills/migrate-radix-to-base|migrate-radix-to-base"
  "vercel-labs/ui|packages/core/skills/ui-sdk|ui-sdk"
  "vercel-labs/agent-skills|skills/composition-patterns|vercel-composition-patterns"
  "vercel-labs/agent-skills|skills/react-view-transitions|vercel-react-view-transitions"
  "vercel-labs/agent-skills|skills/web-design-guidelines|web-design-guidelines"
  "vercel-labs/agent-skills|skills/writing-guidelines|writing-guidelines"
)

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

for entry in "${ENTRIES[@]}"; do
  IFS='|' read -r repo src name <<<"$entry"
  dest="plugins/$name/skills/$name"
  echo "== $name <- $repo:$src"
  rm -rf "$TMP/$name"
  git clone --depth 1 --filter=blob:none --sparse "https://github.com/$repo" "$TMP/$name" --quiet
  git -C "$TMP/$name" sparse-checkout set "$src"
  rm -rf "$dest"
  mkdir -p "$(dirname "$dest")"
  cp -r "$TMP/$name/$src" "$dest"
done

if git status --porcelain plugins/ | grep -q .; then
  git add plugins/
  git -c user.name="devin-cloud-sync" -c user.email="bot@users.noreply.github.com" \
    commit -m "chore: sync vendored skills from upstream"
  CHANGES=1
else
  CHANGES=0
fi
echo "sync result: CHANGES=$CHANGES"
if [ -n "${GITHUB_ENV:-}" ]; then
  echo "CHANGES=$CHANGES" >> "$GITHUB_ENV"
fi
