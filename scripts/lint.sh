#!/bin/bash --norc

set -eu

cd "$(dirname "$0")/.."

git diff --name-only $(git merge-base main HEAD) | grep -E "(WORKSPACE|\/BUILD|\.bzl|\.bazel)$" | xargs buildifier -lint=fix
git diff --name-only $(git merge-base main HEAD) | grep -E "\.[tj]sx?$" | xargs ./eslint.sh --fix
