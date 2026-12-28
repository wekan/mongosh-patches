#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$root/.tools/tmp"
export TMPDIR="$root/.tools/tmp"
targets='amd64 arm64 armhf armv6 armv7 i386 ppc64le s390x riscv64 loong64 win64 win-arm64 win32 mac-amd64 mac-arm64 freebsd-x64'

build_bundle() {
  work="$(mktemp -d)"; trap 'rm -rf "$work"' RETURN
  mkdir "$work/src"
  (cd "$work/src"
    GITHUB_ENV="$work/source.env" bash "$root/releases/prepare-source.sh" "$root"
    set -a; source "$work/source.env"; set +a
    bash "$root/releases/build-bundle.sh")
  cp "$work/src/out/mongosh.js" "$root/mongosh.js"
  cp "$work/src/out/mongosh-source.json" "$root/mongosh-source.json"
}

build_target() {
  if [ ! -s "$root/mongosh.js" ] || [ ! -s "$root/mongosh-source.json" ]; then
    build_bundle
  fi
  (cd "$root" && PATCHES_ROOT="$root" bash releases/package-target.sh "$1" mongosh.js)
}

build_all() (
  plan_work="$(mktemp -d)"; trap 'rm -rf "$plan_work"' EXIT
  repo="${NODE_PATCHES_REPO:-wekan/node-patches}"
  endpoint=latest
  [ -z "${NODE_PATCHES_VERSION:-}" ] || endpoint="tags/$NODE_PATCHES_VERSION"
  curl -fsSL --retry 5 "https://api.github.com/repos/$repo/releases/$endpoint" > "$plan_work/release.json"
  node "$root/releases/plan-targets.mjs" "$plan_work/release.json" > "$plan_work/plan.json"
  NODE_PATCHES_VERSION="$(node -p "require(process.argv[1]).version" "$plan_work/plan.json")"
  export NODE_PATCHES_VERSION
  ready="$(node -p "require(process.argv[1]).targets.join(' ')" "$plan_work/plan.json")"
  [ -n "$ready" ] || { echo 'No complete Node runtime/checksum pairs are available.' >&2; exit 2; }
  for target in $ready; do build_target "$target"; done
)

git_action() (
  cd "$root" || exit 1
  [ -e .git ] || { echo 'Run from a Git checkout.' >&2; exit 1; }
  branch=$(git symbolic-ref --quiet --short HEAD) || {
    echo 'Check out a branch before syncing with origin.' >&2
    exit 1
  }
  for state in MERGE_HEAD REBASE_HEAD CHERRY_PICK_HEAD REVERT_HEAD rebase-merge rebase-apply; do
    if [ -e "$(git rev-parse --git-path "$state")" ]; then
      echo 'Finish the pending Git operation first.' >&2
      exit 1
    fi
  done

  # Preserve local commit IDs and retry once only if origin advanced.
  for attempt in 1 2; do
    git fetch origin "refs/heads/$branch" || exit 1
    remote=$(git rev-parse FETCH_HEAD) || exit 1
    if [ "$attempt" = 2 ] && git merge-base --is-ancestor "$remote" HEAD; then
      exit 1
    fi
    git merge --ff --no-edit --autostash "$remote" || exit 1
    git diff --quiet --diff-filter=U || exit 1
    [ "$1" = git-push ] || exit 0
    git push origin "HEAD:refs/heads/$branch" && exit 0
  done
  exit 1
)

release_menu() {
  local selection
  printf '1) Release All\n2) Release All Missing\n0) Cancel\nSelection: '
  read -r selection || return 1
  case "$selection" in
    1) bash "$root/releases/release-all.sh" ;;
    2) bash "$root/releases/release-all-missing.sh" ;;
    0) return 0 ;;
    *) echo 'Invalid selection' >&2; return 2 ;;
  esac
}

setup_menu() {
  printf '1) git pull (git-pull)\n2) git push (git-push)\n0) Cancel\nSelection: '
  local selection
  read -r selection || return 1
  case "$selection" in
    1) git_action git-pull ;;
    2) git_action git-push ;;
    0) return 0 ;;
    *) echo 'Invalid selection' >&2; return 2 ;;
  esac
}

case "${1:-menu}" in
  setup) setup_menu ;;
  releases) release_menu ;;
  git-pull|git-push) git_action "$1" ;;
  release-all|release-all-missing) command="$1"; shift; exec bash "$root/releases/$command.sh" "$@" ;;
  all) build_all ;;
  bundle) build_bundle ;;
  amd64|arm64|armhf|armv6|armv7|i386|ppc64le|s390x|riscv64|loong64|win64|win-arm64|win32|mac-amd64|mac-arm64|freebsd-x64) build_target "$1" ;;
  menu)
    printf '1) Setup (git pull / git push)\n2) Package current platform\n3) Package all targets\n4) Build bundle\n6) Releases\n0) Exit\nSelection: '
    read -r choice
    case "$choice" in
      1) setup_menu ;;
      2) case "$(uname -s)-$(uname -m)" in Linux-x86_64) build_target amd64;; Linux-aarch64) build_target arm64;; Darwin-x86_64) build_target mac-amd64;; Darwin-arm64) build_target mac-arm64;; *) echo 'Unsupported current platform' >&2; exit 2;; esac ;;
      3) build_all ;;
      4) build_bundle ;;
      6) release_menu ;;
      0) exit 0 ;;
      *) echo 'Unknown selection' >&2; exit 2 ;;
    esac ;;
  *) echo "Usage: $0 [menu|setup|git-pull|git-push|releases|release-all|release-all-missing|bundle|all|TARGET]" >&2; exit 2 ;;
esac
