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
    git diff --binary --full-index --no-renames "$before" "$after" -- . ':!.github' ':!.gitlab-ci.yml' > "$RUNNER_TEMP/upstream.patch"
    git merge --no-ff --no-commit -s ours "$after"
    if [[ -s "$RUNNER_TEMP/upstream.patch" ]]; then
        git apply --index --3way "$RUNNER_TEMP/upstream.patch"
    fi
    printf '%s\n' "$after" > .ftd-upstream
    git add .ftd-upstream
fi
# Validate the build-time overlay against the updated tree.
workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT
git clone -q --depth=1 --branch develop https://github.com/Abosulte/ygopro-ftd.git "$workspace/ftd"
git apply --check "$workspace/ftd/patches/nanahira-yrp2.patch"
git -C "$workspace/ftd" rev-parse HEAD > .ftd-server
git add -- .ftd-server
