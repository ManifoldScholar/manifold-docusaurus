#!/usr/bin/env bash
# Build two versions of the site and compare their output.
#
# Use it to check what a pull request (for example a Dependabot bump) really
# changes, without a preview deploy. It builds the base and the target in
# separate git worktrees, so your own checkout isn't touched, and reports:
#
#   - whether `pnpm typecheck` and `pnpm build` pass on each side
#   - build warnings that appear or disappear
#   - changes to the compiled CSS (one rule per line)
#   - pages added, removed or changed in the built HTML
#
# Usage:
#   scripts/compare-build.sh <pr-number | git-ref> [base-ref] [--serve] [--keep]
#
#   <pr-number | git-ref>  A pull request number (e.g. 224) or any git ref.
#   [base-ref]             What to compare against. Default: origin/main.
#   --serve                Afterwards, serve both builds side by side
#                          (base on :3001, target on :3002). Ctrl-C to stop.
#   --keep                 Keep the worktrees (with their build/ folders).
#
# Logs and full diffs are always kept; the script prints where.
#
# Examples:
#   scripts/compare-build.sh 224
#   scripts/compare-build.sh 226 --serve
#   scripts/compare-build.sh my-branch origin/main --keep

set -uo pipefail

usage() { sed -n '2,/^$/s/^# \{0,1\}//p' "$0"; exit "${1:-0}"; }

TARGET="" BASE="origin/main" SERVE=0 KEEP=0
for arg in "$@"; do
  case "$arg" in
    -h|--help) usage ;;
    --serve) SERVE=1 ;;
    --keep) KEEP=1 ;;
    -*) echo "Unknown option: $arg" >&2; usage 1 ;;
    *) if [[ -z "$TARGET" ]]; then TARGET="$arg"; else BASE="$arg"; fi ;;
  esac
done
[[ -n "$TARGET" ]] || usage 1

REPO=$(git rev-parse --show-toplevel)
cd "$REPO"

echo "==> Fetching"
git fetch -q origin
if [[ "$TARGET" =~ ^[0-9]+$ ]]; then
  git fetch -q origin "pull/$TARGET/head" || { echo "Couldn't fetch PR #$TARGET" >&2; exit 1; }
  TARGET_SHA=$(git rev-parse FETCH_HEAD)
  TARGET_LABEL="PR #$TARGET"
else
  TARGET_SHA=$(git rev-parse --verify "$TARGET^{commit}") || exit 1
  TARGET_LABEL="$TARGET"
fi
BASE_SHA=$(git rev-parse --verify "$BASE^{commit}") || exit 1

WORK=$(mktemp -d "${TMPDIR:-/tmp}/compare-build.XXXXXX")
OUT=$(mktemp -d "${TMPDIR:-/tmp}/compare-build-report.XXXXXX")

cleanup() {
  if [[ $KEEP -eq 1 ]]; then
    echo "Kept worktrees in $WORK (remove with: git worktree remove --force <dir>)"
    return
  fi
  git -C "$REPO" worktree remove --force "$WORK/base" 2>/dev/null
  git -C "$REPO" worktree remove --force "$WORK/target" 2>/dev/null
  rm -rf "$WORK"
}
trap cleanup EXIT
trap 'kill $(jobs -p) 2>/dev/null; exit 130' INT TERM

# build <side> <sha>: install, typecheck and build in a worktree, recording
# the exit codes in $OUT/<side>.typecheck and $OUT/<side>.build.
build() {
  local side=$1 sha=$2 dir="$WORK/$1"
  echo "==> Building $side ($(git log -1 --format='%h %s' "$sha"))"
  git worktree add -q --detach "$dir" "$sha" || exit 1
  (
    cd "$dir" || exit 1
    pnpm install --frozen-lockfile > "$OUT/$side.install.log" 2>&1 \
      || { echo "    pnpm install failed; see $OUT/$side.install.log"; exit 1; }
    pnpm typecheck > "$OUT/$side.typecheck.log" 2>&1
    echo $? > "$OUT/$side.typecheck"
    pnpm build > "$OUT/$side.build.log" 2>&1
    echo $? > "$OUT/$side.build"
  )
}

build base "$BASE_SHA"
build target "$TARGET_SHA"

status() { [[ "$(cat "$OUT/$1" 2>/dev/null)" == 0 ]] && echo pass || echo FAIL; }

# Warnings, minus things that change on every build (timings, store paths).
warnings() {
  grep -iE 'warn|error|broken|resolved' "$OUT/$1.build.log" 2>/dev/null \
    | sed -E 's/[0-9.]+ ?m?s\b//g; s#/node_modules/\.pnpm/[^/]+#/node_modules/…#g' \
    | sort -u
}

# Compiled CSS, one rule per line, so the diff is readable.
css() {
  cat "$WORK/$1"/build/assets/css/*.css 2>/dev/null | sed 's/}/}\n/g'
}

# Built HTML pages with content hashes in asset names normalised away.
html_list() {
  (cd "$WORK/$1/build" 2>/dev/null && find . -name '*.html' | sort)
}
normalise_html() {
  sed -E 's/\.[0-9a-f]{8,}\.(js|css)/.HASH.\1/g; s/"[0-9a-f]{8,}"/"HASH"/g;
          s/(user-content-fn(ref)?-[0-9]+)-[0-9a-f]+/\1-HASH/g' "$1" | sed 's/></>\n</g'
}

echo
echo "================ $TARGET_LABEL vs $BASE ================"
printf '%-10s %-8s %-8s\n' "" base target
printf '%-10s %-8s %-8s\n' typecheck "$(status base.typecheck)" "$(status target.typecheck)"
printf '%-10s %-8s %-8s\n' build "$(status base.build)" "$(status target.build)"

if [[ "$(status target.build)" == FAIL ]]; then
  echo
  echo "Target build failed. Last lines of $OUT/target.build.log:"
  grep -iE 'error' "$OUT/target.build.log" | tail -15
fi
if [[ "$(status target.typecheck)" == FAIL && "$(status base.typecheck)" == pass ]]; then
  echo
  echo "Target typecheck failed:"
  tail -15 "$OUT/target.typecheck.log"
fi

echo
echo "---- Build warnings (- only on base, + only on target)"
warn_diff=$(diff <(warnings base) <(warnings target) | grep -E '^[<>]' | sed 's/^</-/; s/^>/+/')
echo "${warn_diff:-no change}"

if [[ "$(status base.build)" == pass && "$(status target.build)" == pass ]]; then
  echo
  echo "---- Compiled CSS"
  diff -u <(css base) <(css target) > "$OUT/css.diff"
  if [[ -s "$OUT/css.diff" ]]; then
    echo "$(grep -c '^[-+][^-+]' "$OUT/css.diff") lines changed. First 40:"
    head -40 "$OUT/css.diff"
  else
    echo "identical"
  fi

  echo
  echo "---- Pages"
  page_diff=$(diff <(html_list base) <(html_list target) | grep -E '^[<>]' \
    | sed 's/^</removed:/; s/^>/added:  /')
  echo "${page_diff:-same set of pages}"
  changed=()
  while read -r page; do
    [[ -f "$WORK/target/build/$page" ]] || continue
    if ! diff -u --label "base/$page" --label "target/$page" \
        <(normalise_html "$WORK/base/build/$page") <(normalise_html "$WORK/target/build/$page") \
        >> "$OUT/html.diff"; then
      changed+=("$page")
    fi
  done < <(html_list base)
  if [[ ${#changed[@]} -eq 0 ]]; then
    echo "no page's HTML changed (ignoring asset hashes)"
  else
    echo "${#changed[@]} pages' HTML changed (ignoring asset hashes), e.g.:"
    printf '  %s\n' "${changed[@]:0:10}"
    echo "Full diff: $OUT/html.diff"
  fi
fi

echo
echo "Logs and diffs: $OUT"

if [[ $SERVE -eq 1 ]]; then
  base_url=$(grep -oE 'BASE_URL = "[^"]*"' "$WORK/target/docusaurus.config.ts" | cut -d'"' -f2)
  echo
  echo "Serving base   on http://localhost:3001$base_url/"
  echo "Serving target on http://localhost:3002$base_url/"
  echo "Ctrl-C to stop."
  (cd "$WORK/base" && pnpm serve --port 3001 --no-open > /dev/null 2>&1) &
  (cd "$WORK/target" && pnpm serve --port 3002 --no-open > /dev/null 2>&1) &
  wait
fi
