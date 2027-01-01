#!/usr/bin/env bash
set -euo pipefail

# Retry reads only. Conflicts, validation failures and pushes must stop the run.
read_remote() {
    local delay
    for delay in 0 3 9; do
        sleep "$delay"
        if git -c http.lowSpeedLimit=256 -c http.lowSpeedTime=45 "$@"; then return 0; fi
    done
    return 1
}

before=$(cat .ftd-upstream)
[[ $before =~ ^[0-9a-f]{40}$ ]]
read_remote fetch --no-tags https://github.com/purerosefallen/ygopro-core.git refs/heads/master
after=$(git rev-parse FETCH_HEAD)
if [[ $before != "$after" ]]; then
    if ! git merge-base --is-ancestor "$before" "$after"; then
        echo "GitHub mirror $after does not descend from the pinned $before. Keeping the current FTD sources." >&2
        exit 1
    fi
    # Apply only upstream source changes. Keep the fork's FTD workflow.
    git diff --binary --full-index --no-renames "$before" "$after" -- . ':!.github' ':!.gitlab-ci.yml' > "$RUNNER_TEMP/upstream.patch"
    git merge --no-ff --no-commit -s ours "$after"
    if [[ -s "$RUNNER_TEMP/upstream.patch" ]]; then
        git apply --index --3way "$RUNNER_TEMP/upstream.patch"
    fi
    printf '%s\n' "$after" > .ftd-upstream
    git add .ftd-upstream
fi
grep -Eq '^#define DUEL_FIRST_TURN_DRAW[[:space:]]+0x8000$' common.h
grep -Fq 'core.duel_options & DUEL_FIRST_TURN_DRAW' field.cpp
grep -Fq 'const int32_t count = get_draw_count(turn_player);' processor.cpp
grep -Eq '^#define DUEL_DISABLE_EXTRA_MONSTER_ZONES[[:space:]]+0x4000$' common.h
grep -Fq 'preload_script(pduel, "./expansions/script/special.lua")' ocgapi.cpp
workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT
read_remote clone -q --depth=1 --branch main https://github.com/Abosulte/ygopro-ftd.git "$workspace/ftd"
mkdir -p expansions/script
cp "$workspace/ftd/expansions/script/special.lua" expansions/script/
git add -- expansions/script/special.lua
