#!/usr/bin/env bash
# Run from the existing ImAubrey/AdGuard-Rule main checkout. No cross-repository secrets.
set -euo pipefail
umask 077
export GIT_TERMINAL_PROMPT=0
export PATH=/usr/bin:/bin
export LC_ALL=C
export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=core.hooksPath GIT_CONFIG_VALUE_0=/dev/null
case "${1:-}" in --check|--publish|--verify-download) ;; *) echo "Use --check, --verify-download or --publish" >&2; exit 2;; esac
source_repo=https://github.com/ImAubrey/v2ray-rules-dat.git
dest_repo=https://github.com/ImAubrey/AdGuard-Rule.git
[[ "$(git remote get-url origin)" == "$dest_repo" && "$(git remote get-url --push origin)" == "$dest_repo" ]]
[[ "$(git branch --show-current)" == main && -z "$(git status --porcelain)" ]] || { echo 'Checkout busy or not on main' >&2; exit 1; }
if [[ "$1" == --publish ]]; then
  git fetch --quiet origin
  git merge --ff-only origin/main
fi
parent="$(git rev-parse HEAD)"
[[ "$parent" == "$(git rev-parse origin/main)" ]] || { echo 'Unpublished local commits' >&2; exit 1; }
revision="$(git ls-remote --exit-code "$source_repo" refs/heads/block-list | cut -f1)"
[[ "$revision" =~ ^[a-f0-9]{40}$ ]]
base="https://raw.githubusercontent.com/ImAubrey/v2ray-rules-dat/$revision/adguard"
files=(rule/{all,adgh,domain,regex,hosts,modify,mylist}.txt single-custom-list.txt)
dir="$(mktemp -d)"
trap 'rm -rf -- "$dir"' EXIT
get() {
  curl -fsS --retry 3 --proto '=https' --max-filesize 99000000 --max-time 150 "$base/$1" -o "$dir/$1"
  test -s "$dir/$1"
}
get SHA256SUMS
sort "$dir/SHA256SUMS" > "$dir/expected"
if [[ "$1" != --verify-download ]] && cmp -s SHA256SUMS "$dir/SHA256SUMS" && sha256sum "${files[@]}" | sort | cmp -s - "$dir/expected"; then
  echo "All eight paths match $revision"
  exit 0
fi
mkdir -p "$dir/rule"
for file in "${files[@]}"; do get "$file"; done
(cd "$dir" && sha256sum "${files[@]}" | sort | diff -u expected -)
echo "Verified all eight files at $revision"
if [[ "$1" == --verify-download ]]; then exit 0; fi
if [[ "$1" == --check ]]; then echo "New filters available"; exit 3; fi
# Prepare a new tree only from the expected parent and eight validated data files.
# Never commit a caller's index or overwrite uncommitted edits on a rejected push.
repo="$(git rev-parse --absolute-git-dir)"
export GIT_INDEX_FILE="$dir/index"
git read-tree "$parent"
git -C "$dir" --git-dir="$repo" --work-tree="$dir" add -- "${files[@]}" SHA256SUMS
tree="$(git write-tree)"
unset GIT_INDEX_FILE
[[ "$(git rev-parse HEAD)" == "$parent" && -z "$(git status --porcelain)" ]] || exit 1
commit="$(git -c user.name=Codex -c user.email=codex@local commit-tree "$tree" -p "$parent" -m "Sync verified filter snapshot $revision")"
git push origin "$commit:refs/heads/main"
git fetch --quiet origin
git merge --ff-only origin/main
