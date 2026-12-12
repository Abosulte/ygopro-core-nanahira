#!/usr/bin/env bash
set -euo pipefail
before=$(cat .ftd-upstream)
git fetch --no-tags https://github.com/purerosefallen/ygopro-core.git refs/heads/master
after=$(git rev-parse FETCH_HEAD)
if [[ $before != "$after" ]]; then
    if ! git merge-base --is-ancestor "$before" "$after"; then
        echo "GitHub mirror $after does not descend from the pinned $before. Keeping the current FTD sources." >&2
        exit 1
    fi
    # Apply only upstream source changes. Keep the fork's FTD workflow.
    git diff --binary --full-index --no-renames "$before" "$after" -- . ':!.github/workflows' ':!.gitlab-ci.yml' > "$RUNNER_TEMP/upstream.patch"
    if [[ -s "$RUNNER_TEMP/upstream.patch" ]]; then
        git apply --index --3way "$RUNNER_TEMP/upstream.patch"
    fi
    printf '%s\n' "$after" > .ftd-upstream
    git add .ftd-upstream
fi
grep -Eq '^#define DUEL_FIRST_TURN_DRAW[[:space:]]+0x200$' common.h
grep -Fq 'core.duel_options & DUEL_FIRST_TURN_DRAW' field.cpp
grep -Fq 'const int32_t count = get_draw_count(turn_player);' processor.cpp
grep -Eq '^#define DUEL_DISABLE_EXTRA_MONSTER_ZONES[[:space:]]+0x400$' common.h
grep -Fq 'preload_script(pduel, "./expansions/script/special.lua")' ocgapi.cpp
workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT
git clone -q --depth=1 https://github.com/Abosulte/ygopro-ftd.git "$workspace/ftd"
mkdir -p expansions/script
cp "$workspace/ftd/expansions/script/special.lua" expansions/script/
git add -- expansions/script/special.lua
build=true
if ! git diff --cached --quiet; then
    git config user.name 'github-actions[bot]'
    git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
    git commit -m "Sync FTD sources with upstream $after"
    git push origin HEAD:ftd
elif [[ $GITHUB_EVENT_NAME == schedule ]]; then
    build=false
fi
echo "revision=$(git rev-parse HEAD)" >> "$GITHUB_OUTPUT"
echo "build=$build" >> "$GITHUB_OUTPUT"
