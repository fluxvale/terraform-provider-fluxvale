# 0001 — Adopt the shared workflow v0.2.0

- **Status** Accepted on merge — the advisory pr-check lane this record
  added is superseded by [0002](0002-adopt-shared-workflow-v0.3.0.md):
  pr-check is required and merge-blocking via the organization ruleset.
- **Date** 2026-12-21

## Context

The repo pinned the shared workflow at v0.1.0
(`ac8e12aa43597ed5050a518007720b51883d3eef`), which left the
documentation practices optional — none had locations here. v0.2.0
([decision 0002](https://github.com/fluxvale/.github/blob/5ad4660b13f25fd2126b0311014275a8e6bbecdd/docs/decisions/0002-profile-requirements.md))
publishes the required-practices table: journal, knowledge notes,
reviewer procedure, self-merge policy and pr-check are required in
every profile; release history is required for the Library or provider
profile; decision records are recommended. Durable trade-offs had been
recorded in the platform monorepo's ADR index, which this repo cannot
carry; local records need a local home.

## Decision

Adopt v0.2.0 pinned by full commit SHA. Stand up
[journal](../journal/INDEX.md), [knowledge](../knowledge/README.md),
[decisions](_template.md) and [CHANGELOG.md](../../CHANGELOG.md)
(Unreleased section); copy the reviewer procedure to
`.agents/skills/pr-review/SKILL.md` with the local gates and the
checklist linked at the pinned SHA; state the self-merge policy and
protected paths in AGENTS.md; and add `pr-check` as an advisory,
non-required workflow pinned the same way.

## Consequences

Every issue now leaves a journal entry, and notable changes land in
the changelog's Unreleased section before release — a small per-task
cost that buys the recorded context later tasks reuse instead of
rediscovering. Release notes on published releases stay composed by
`release.yml` itself; the changelog is the in-repo history, not a
release-lane input, so the two cannot drift into conflict. The
profile's Recommended decision records are adopted (no deviation), and
the optional context-slice export is not taken up now — it can be
adopted later without unpicking anything. pr-check failing on the PR
bodies of older, already-merged work is expected (5 of the last 10);
it stays advisory until the maintainer decides otherwise. Revisit this
record when the shared workflow republishes its profile table.
