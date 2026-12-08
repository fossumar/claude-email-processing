#!/usr/bin/env bash
# Copy one released version of the framework into an environment's repository.
# Usage: tools/sync.sh <source> <version> <environment-root>
#   <source>   git URL or local path of the framework repository
#   <version>  a tag such as v0.1.0
#   <environment-root>  root of the environment's repository
# Replaces <environment-root>/framework/ whole. Never run it against the
# framework repository itself.
set -euo pipefail
src="$1"; ver="$2"; env_root="$3"
[ -d "$env_root/.git" ] || { echo "not a repository: $env_root" >&2; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
git clone -q --depth 1 --branch "$ver" -- "$src" "$tmp/fw"
want="${ver#v}"; got="$(tr -d '[:space:]' < "$tmp/fw/VERSION")"
[ "$want" = "$got" ] || { echo "tag $ver holds VERSION $got" >&2; exit 1; }
old="none"; [ -f "$env_root/framework/VERSION" ] && old="$(tr -d '[:space:]' < "$env_root/framework/VERSION")"
rm -rf "$env_root/framework"; mkdir -p "$env_root/framework"
( cd "$tmp/fw" && git archive HEAD ) | tar -x -C "$env_root/framework"
rm -rf "$env_root/framework/tools"
echo "framework: $old -> $got. Read CHANGELOG.md between the two, then commit."
