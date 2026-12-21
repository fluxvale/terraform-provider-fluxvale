# 0036 — Adopt shared workflow v0.2.0

## Links

- Issue: [#36](https://github.com/fluxvale/terraform-provider-fluxvale/issues/36)
- Pull request: [#37](https://github.com/fluxvale/terraform-provider-fluxvale/pull/37)

## Problem

The repo pinned the shared workflow at v0.1.0, which left every
documentation practice optional — and none of the locations existed
here. v0.2.0 (fluxvale/.github at
`5ad4660b13f25fd2126b0311014275a8e6bbecdd`) publishes the
profile-requirements decision: journal, knowledge notes, reviewer
procedure, self-merge policy and pr-check are required in every
profile; release history is required for the Library or provider
profile; decision records are recommended.

## Findings

- pr-check dry run: `tools/pr-check/pr_check.py` from the pinned
  `.github` clone was run locally over the event shape of the last 10
  merged PRs (#35, #31, #29, #27, #25, #24, #23, #22, #21, #19),
  built from `gh pr view --json title,body`. All 10 titles pass the
  Conventional Commit pattern; 5 bodies carry no
  Closes/Fixes/Resolves/Refs #N reference — #25, #24, #23, #22 and
  #19 would fail pr-check today. The lane lands advisory; making it
  blocking is a ruleset decision left to the maintainer.
- `release.yml` composes its own release notes (`notes.md` through
  `softprops/action-gh-release`'s `body_path`) and never reads
  `CHANGELOG.md`, so a root changelog cannot conflict with the
  release lane. No goreleaser config exists in the repo.
- `CLAUDE.md` is a symlink to `AGENTS.md`; one edit covers both.

## Decisions

- Every Required practice for the profile is stood up, plus the
  Recommended decision records — no deviations recorded
  ([0001](../decisions/0001-adopt-shared-workflow-v0.2.0.md)).
- `pr-check.yml` is modelled on the shared example with this repo's
  own conventions: the same `actions/checkout` full-SHA pin ci.yml
  and release.yml use, `ubuntu-24.04`, and the repo's `.yml`
  extension.

## Follow-ups

- Making pr-check merge-blocking (a ruleset change) — maintainer
  decision, deliberately out of scope.
- Merged PRs predating the standard carry no issue reference; no
  backfill — the convention applies going forward.
