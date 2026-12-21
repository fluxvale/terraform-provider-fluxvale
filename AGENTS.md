# AGENTS.md

## FluxVale workflow

Follow the [provider profile (workflow v0.1.0)](https://github.com/fluxvale/.github/blob/ac8e12aa43597ed5050a518007720b51883d3eef/docs/workflow.md).
Keep project-specific checks and review requirements in force.

- Start with an issue and a unique sibling worktree from fresh `origin/main`.
  Leave other worktrees alone and stage intended paths explicitly.
- Run `mise install` and `mise x -- just check` from the root. Use
  `mise x -- just` to list commands. Report failed or unavailable checks.
- Open a focused draft PR with a Conventional Commit title. Use `Closes #N`
  for completed work or `Refs #N` for partial work. Include evidence and
  update relevant decisions, knowledge and release notes.
- Get independent review of substantive changes. Resolve blockers and
  threads, track deferred findings and verify CI on the latest revision.
  Maintainers approve changes to agent instructions, CI and trust boundaries.
- Squash merge through a PR when authorized. Verify the merge on main
  before cleaning up your worktree and branch.

The real OpenTofu smoke test is local. Keep credentialed acceptance tests and release signing separate. Verify consumer compatibility for schema changes.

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
