#!/usr/bin/env bash
# refresh-guard.sh — decide what a refresh run does about an already-open refresh PR.
#
# WHY THIS EXISTS. A refresh PR is GENERATED output: superseding a stale one costs nothing, so
# the bound is time and mergeability, never a person. An unbounded "a refresh PR is open" stop
# lets one refresh PR that can no longer merge halt every later refresh, and report the halt as
# a green run; this script draws the bound so the workflow can close the stale one and go on.
#
# A refresh PR is LIVE when it can still merge (mergeable is not CONFLICTING; UNKNOWN is
# GitHub's lazy "not computed yet" and counts as live), was updated within the bound, and no
# required check FAILED. A failed check makes it STALE: a refresh PR is generated output, so no
# review round can fix a gate that fails at its head, and leaving it live halts every later
# refresh (measured: opencharly/marketplace#767, red since 2026-12-14T21:52Z, made the 07:34Z run
# skip). Every other open refresh PR is STALE and this script names it for the workflow to close
# as superseded before the run continues.
#
# Usage:
#   refresh-guard.sh list <prs.json> <now-epoch>     # print: stale numbers on stdout, one per line; then "live=<n>"
#   refresh-guard.sh --self-test                     # run the fixture table (no network)
#
# The JSON is `gh pr list --json number,mergeable,updatedAt`; the bound is LIVE_SECONDS
# (default 86400 — one day, longer than any landing the org's validator takes).
set -euo pipefail

LIVE_SECONDS=${LIVE_SECONDS:-86400}

# classify reads the PR list on stdin and prints every STALE PR's number.
classify() {
    local now=$1
    jq -r --argjson now "$now" --argjson max "$LIVE_SECONDS" '
        .[]
        | select(
            (.mergeable == "CONFLICTING")
            or (($now - (.updatedAt | fromdateiso8601)) > $max)
            or ([.statusCheckRollup[]? | select(.conclusion == "FAILURE")] | length > 0)
          )
        | .number
    '
}

# live_count reads the PR list on stdin and prints how many PRs are LIVE.
live_count() {
    local now=$1
    jq -r --argjson now "$now" --argjson max "$LIVE_SECONDS" '
        [ .[]
          | select(
              (.mergeable != "CONFLICTING")
              and (($now - (.updatedAt | fromdateiso8601)) <= $max)
              and ([.statusCheckRollup[]? | select(.conclusion == "FAILURE")] | length == 0)
            )
        ] | length
    '
}

self_test() {
    local now=1000000 fail=0
    # Fixture table: name | json | want-stale | want-live
    check() {
        local name=$1 json=$2 want_stale=$3 want_live=$4 got_stale got_live
        got_stale=$(printf '%s' "$json" | classify "$now" | sort | tr '\n' ' ')
        got_live=$(printf '%s' "$json" | live_count "$now")
        if [ "$got_stale" != "$want_stale" ] || [ "$got_live" != "$want_live" ]; then
            echo "FAIL  $name: stale=[$got_stale] live=$got_live, want stale=[$want_stale] live=$want_live"
            fail=1
        else
            echo "PASS  $name: stale=[$got_stale] live=$got_live"
        fi
    }
    # A fresh, mergeable PR: live, nothing to close.
    check "fresh-clean" '[{"number":1,"mergeable":"MERGEABLE","updatedAt":"1970-01-12T13:46:40Z"}]' "" 1
    # The wedge: a CONFLICTING PR, freshly updated: stale.
    check "conflicting" '[{"number":2,"mergeable":"CONFLICTING","updatedAt":"1970-01-12T13:46:40Z"}]' "2 " 0
    # Mergeable but untouched past the bound: stale.
    check "old-clean" '[{"number":3,"mergeable":"MERGEABLE","updatedAt":"1970-01-01T00:00:00Z"}]' "3 " 0
    # mergeable not computed yet: live (never close on an unknown).
    check "unknown-fresh" '[{"number":4,"mergeable":"UNKNOWN","updatedAt":"1970-01-12T13:46:40Z"}]' "" 1
    # A required check failed: stale, whatever its age or mergeability.
    check "red-check" '[{"number":7,"mergeable":"MERGEABLE","updatedAt":"1970-01-12T13:46:40Z","statusCheckRollup":[{"conclusion":"FAILURE"},{"conclusion":"SUCCESS"}]}]' "7 " 0
    # A check still running: live (a pending gate is not a verdict).
    check "pending-check" '[{"number":8,"mergeable":"MERGEABLE","updatedAt":"1970-01-12T13:46:40Z","statusCheckRollup":[{"conclusion":null,"status":"IN_PROGRESS"}]}]' "" 1
    # Mixed: one live, two stale — the live one suppresses the run, the stale ones are named.
    check "mixed" '[{"number":5,"mergeable":"CONFLICTING","updatedAt":"1970-01-12T13:46:40Z"},{"number":6,"mergeable":"MERGEABLE","updatedAt":"1970-01-12T13:46:40Z"},{"number":7,"mergeable":"MERGEABLE","updatedAt":"1970-01-02T00:00:00Z"}]' "5 7 " 1
    return "$fail"
}

case "${1:-}" in
--self-test)
    self_test
    ;;
list)
    [ $# -eq 3 ] || { echo "usage: $0 list <prs.json> <now-epoch>" >&2; exit 2; }
    classify "$3" <"$2"
    echo "live=$(live_count "$3" <"$2")"
    ;;
*)
    echo "usage: $0 list <prs.json> <now-epoch> | $0 --self-test" >&2
    exit 2
    ;;
esac
