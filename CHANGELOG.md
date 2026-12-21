# Changelog

Notable changes to this project, newest first. Add each entry under
Unreleased when it lands and group it under a version heading at
release. Follow Keep a Changelog. Releases that predate this file are
documented on the [Releases](https://github.com/fluxvale/terraform-provider-fluxvale/releases)
page; `release.yml` composes the published release notes itself and
does not read this file.

## [Unreleased]

### Changed

- The multi-instance example is renamed to
  [`examples/multi-instance-stack`](examples/multi-instance-stack)
  and its README rewritten as a generic example — what it
  demonstrates and how to use it, addressed to the reader; the old
  directory name referenced a private repository and its README
  described a personal production setup (internal references and
  owner pronouns, all removed). The .tf semantics are unchanged —
  comments, descriptions and the access-gateway resource label only —
  and the old path remains visible in git history (no rewrite)
  ([#41](https://github.com/fluxvale/terraform-provider-fluxvale/pull/41))
- The [`examples/personal-stack`](examples/personal-stack) README and
  main.tf comments are rewritten in the same generic voice — addressed
  to the reader, personal-production framing removed; technical
  content and .tf semantics unchanged
  ([#41](https://github.com/fluxvale/terraform-provider-fluxvale/pull/41))
- pr-check is now required and merge-blocking via the organization
  ruleset (shared workflow v0.3.0, pinned at
  `f3a87eac78e80aa01432ca887bdff4e389f891f0`); the repository's own
  advisory pr-check workflow copy is deleted
  ([#39](https://github.com/fluxvale/terraform-provider-fluxvale/pull/39))

### Added

- Adopted the shared workflow v0.2.0 — the issue journal, subsystem
  knowledge notes, decision records, reviewer procedure, self-merge
  policy and the advisory pr-check lane
  ([#37](https://github.com/fluxvale/terraform-provider-fluxvale/pull/37))
