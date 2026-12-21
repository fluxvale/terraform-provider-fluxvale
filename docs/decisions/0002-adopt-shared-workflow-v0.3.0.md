# 0002 — Adopt the shared workflow v0.3.0

- **Status** Accepted on merge
- **Date** 2026-12-21

## Context

Decision [0001](0001-adopt-shared-workflow-v0.2.0.md) adopted the
shared workflow v0.2.0 with a local, advisory pr-check workflow, and
left making it merge-blocking as a separate maintainer decision. The
maintainer has now made that decision centrally: v0.3.0 of
fluxvale/.github (`f3a87eac78e80aa01432ca887bdff4e389f891f0`,
[decision 0003 there](https://github.com/fluxvale/.github/blob/f3a87eac78e80aa01432ca887bdff4e389f891f0/docs/decisions/0003-central-pr-check-ruleset.md))
stores the merge-blocking pr-check once, and an active organization
ruleset requires it — pinned to that full SHA — on this repository's
default branch, with the stable check context `pr-check`. Repositories
keep no copy of the workflow. The local copy is now a second
implementation of a check the organization already enforces, and
`AGENTS.md` still waives the gate ("advisory by design").

## Decision

Adopt v0.3.0 pinned by full commit SHA. Delete the local
`.github/workflows/pr-check.yml` — the organization ruleset supplies
the check. State in `AGENTS.md` that pr-check is required and
merge-blocking via the organization ruleset, that this repository
keeps no copy, and that `Part of #N` is an accepted issue reference
for a slice of an umbrella issue. Replace local restatement of the
shared standard with links to the shared documents at the pinned SHA,
keeping every repository-specific rule.

## Consequences

One implementation of the PR metadata gate serves every repository:
standards change in one place, and a release is a single SHA bump in
the ruleset. A red `pr-check` blocks the merge — the failure wording
is the signal to fix, never to waive. Title or body edits do not
re-run the ruleset-dispatched check, only the next push does, so
metadata fixes need a push to verify. If the organization re-pins or
disables the ruleset, this repository's gate changes with it and no
local rollback exists. Revisit this record if GitHub documents
different ruleset dispatch semantics.
