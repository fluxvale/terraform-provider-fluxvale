# 0038 — Adopt shared workflow v0.3.0

## Links

- Issue: [#38](https://github.com/fluxvale/terraform-provider-fluxvale/issues/38)
- Pull request: [#39](https://github.com/fluxvale/terraform-provider-fluxvale/pull/39)

## Problem

The repo pinned the shared workflow at v0.2.0
(`5ad4660b13f25fd2126b0311014275a8e6bbecdd`) and ran its own advisory
pr-check workflow. v0.3.0 (fluxvale/.github at
`f3a87eac78e80aa01432ca887bdff4e389f891f0`) centralizes pr-check: an
active organization ruleset requires the shared workflow, pinned at
that full SHA, merge-blocking with the stable check context `pr-check`,
on this repo's default branch — while `AGENTS.md` still said pr-check
was advisory by design, waiving a gate the organization now enforces,
and accepted only `Closes #N`/`Refs #N` references.

## Findings

- The shared diff v0.2.0 → v0.3.0 (5ad4660… → f3a87ea…) touches the
  pr-check tooling, workflow and workflow.md only — the shared review
  checklist did not change, so the reviewer skill needed only its pin
  bumped, not a re-derivation.
- v0.3.0 adds `Part of #N` as an accepted issue reference. Dry run of
  the pinned checker (at f3a87ea…) over the planned PR title/body:
  `Closes #38` passes and `Part of #38` passes — exit 0 both.
- The local lane's check context was the job name "PR metadata
  (advisory)", distinct from the ruleset dispatch's `pr-check`, so the
  dispatched run is identifiable on the pull request. The deleted copy
  also pinned the old v0.2.0 script SHA.
- No other repo doc repeats the pin or the advisory statement: README,
  the knowledge notes and the guides carry none; `CLAUDE.md` is a
  symlink to `AGENTS.md`, so one edit covers both.

## Decisions

- Delete the local pr-check workflow; the organization ruleset supplies
  the check ([0002](../decisions/0002-adopt-shared-workflow-v0.3.0.md)).
- `AGENTS.md` pins v0.3.0 at the full SHA, states pr-check is required
  and merge-blocking via the organization ruleset, drops the advisory
  wording and its waiver, and lists `Part of #N` among the accepted
  references.
- Shared-standard restatement in `AGENTS.md` (the worktree bullet) is
  replaced by the pinned link; every repository-specific rule stays.

## Follow-ups

- Post-merge, verify the pr-check check on the merge commit and update
  the issue with the outcome, per the profile.
- The other active repositories adopt v0.3.0 through their own pinned
  adoption PRs — tracked centrally, not here.
