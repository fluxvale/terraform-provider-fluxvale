# AGENTS.md

## FluxVale workflow

Follow the [provider profile (workflow v0.3.0)](https://github.com/fluxvale/.github/blob/f3a87eac78e80aa01432ca887bdff4e389f891f0/docs/workflow.md)
pinned by full commit SHA: the standard loop — issue first, one sibling
worktree per task, local verification, draft PRs, review, merge
authority and teardown — is defined there once for every repository.
Keep project-specific checks and review requirements in force.

- Run `mise install` and `mise x -- just check` from the root. Use
  `mise x -- just` to list commands. Report failed or unavailable checks.
- Open a focused draft PR with a Conventional Commit title and an issue
  reference in the body: `Closes #N` for completed work, `Refs #N` for
  partial work, `Part of #N` for a slice of an umbrella issue. The
  required `pr-check` gate validates both — see the self-merge policy
  below. Include evidence and update the records the profile requires:
  durable trade-offs in
  [docs/decisions/](docs/decisions/), subsystem invariants in
  [docs/knowledge/](docs/knowledge/), the investigation trail in
  [docs/journal/](docs/journal/) (one entry per issue, indexed), and a
  line under Unreleased in [CHANGELOG.md](CHANGELOG.md) per notable
  change, with the PR link.
- Get independent review of substantive changes following
  [.agents/skills/pr-review/SKILL.md](.agents/skills/pr-review/SKILL.md).
  Resolve blockers and threads, track deferred findings and verify CI on
  the latest revision. Maintainers approve changes to agent
  instructions, CI and trust boundaries.
- Squash merge through a PR when authorized — see the self-merge policy
  below. Verify the merge commit's CI on main, remove only the task's
  clean worktree and merged branch, sync main when safe and update the
  issue with the outcome.

The real OpenTofu smoke test is local. Keep credentialed acceptance tests and release signing separate. Verify consumer compatibility for schema changes.

## Self-merge policy

Agents do not self-merge. Squash merge only with the maintainer's
approval of the current revision, or when the maintainer explicitly
permits self-merge for the task in its issue or PR. Protected paths
need maintainer review of the current revision regardless of any
standing permission:

- `AGENTS.md` and `.agents/` — agent instructions and the reviewer
  procedure
- `.github/` and `.coderabbit.yaml` — CI, the acceptance lane's secret
  references, release engineering, automation config
- `internal/provider/version.go`, `scripts/` and
  `terraform-provider-signing.asc` — release wiring and the signing
  trust boundary
- `docs/guides/compatibility.md` — the binding consumer contract
- `mise.toml` and `mise.lock` — the toolchain pins

`pr-check` is required and merge-blocking: the organization ruleset
requires the shared workflow `.github/workflows/pr-check.yml` from
fluxvale/.github, pinned at
`f3a87eac78e80aa01432ca887bdff4e389f891f0` (v0.3.0), on this
repository's default branch. This repository keeps no copy of that
workflow — never re-add one, and never add an exception that lets
`pr-check` fail or skip. The shared rules change in one place,
fluxvale/.github; repository-specific PR metadata rules beyond the
shared ones stay here as separate checks.

Working agreements for this repo — the Terraform/OpenTofu provider
for FluxVale, extracted from the platform monorepo
([ADR-0019](https://github.com/fluxvale/fluxvale/blob/main/docs/adr/00019-machine-first-api-cli-mcp.md)
Am. 4; the extraction itself has its own ADR in the monorepo's
`docs/adr/` index).

## Toolchain

- `mise install` — exact-pinned Go + OpenTofu (`mise.toml` +
  `mise.lock`); bumps are deliberate, reviewable diffs.
- No Node, no BEAM — this repo is Go only.

## Releases

- Tags are plain `vX.Y.Z` (no prefix — the registries list semver).
  `internal/provider/version.go`'s const must equal the tag;
  `scripts/check-tag-version.sh` fails a release that disagrees.
- The bump carries its doc sweep: `docs/guides/install.md` and the
  platform monorepo's `docs/public/automation/terraform.md` name the
  concrete archives.
- The release asset set is the registry convention: per-platform zips
  (binary only) + versioned `_manifest.json`, `_SHA256SUMS` (covering
  zips and manifest), and the binary GPG signature `_SHA256SUMS.sig`
  over the company key (public key committed at
  `terraform-provider-signing.asc`; the private half lives in
  1Password and in the `GPG_PRIVATE_KEY` Actions secret).

## Compatibility contract

`docs/guides/compatibility.md` is binding: provider config attribute
names, `FLUXVALE_PAT`, and resource/data-source type names are stable
from day one — renaming any of them is a breaking change, never done
silently in 0.x.
