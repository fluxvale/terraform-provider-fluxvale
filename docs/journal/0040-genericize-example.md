# 0040 — Genericize the multi-instance example

## Links

- Issue: [#40](https://github.com/fluxvale/terraform-provider-fluxvale/issues/40)
- Pull request: [#41](https://github.com/fluxvale/terraform-provider-fluxvale/pull/41)

## Problem

The public example directory (the previous directory name derived
from a private repository) and its README described the maintainer's
personal production setup: the README opened as "the owner's personal
production stack, codified", cited the internal issue that tracked
it, carried the internal dogfood initiative's planned production
domain pairings, and referred to the owner with gendered pronouns.
Public repositories must not name private repositories or carry
operational detail, and the examples are copy-paste surface for
users, not a personal runbook.

## Findings

- Repo-wide case-insensitive grep for the previous directory name
  (path form and prose form) beyond the example directory itself
  found exactly three sites:
  README.md (the examples bullet), docs/index.md (the guides line)
  and docs/resources/access_gateway.md (the secret-handling note).
  No references in the guides, the Justfile, scripts/, the workflows,
  or any goreleaser/docs-generation config — none exists (release.yml
  builds directly; docs/ is hand-written, per
  [0036](0036-adopt-workflow-v0.2.0.md)).
- The example's .tf semantics are independent of the framing: the
  only old-name artifacts are comments/descriptions and the
  `fluxvale_access_gateway` resource label `owner`, referenced solely
  inside the example (outputs.tf and the README's import command) —
  safe to rename for a skeleton whose state is gitignored.
- Issue references: #700/#764 in .tf comments are public
  fluxvale/fluxvale references and stay; the personal-setup refs
  (#482, the dogfood plan) go. The README's fluxvale#693 link
  resolves to nothing in the monorepo — the same gateway
  spurious-replacement wart is tracked in this repo as
  [#2](https://github.com/fluxvale/terraform-provider-fluxvale/issues/2),
  so the rewritten README cites #2 instead of a dead internal link.
- `examples/personal-stack/` carried the same owner framing (README
  and main.tf header) — this PR's review flagged it as a blocker;
  handled here rather than deferred.

## Decisions

- New name `examples/multi-instance-stack`: names what the example
  demonstrates (several instances in one root module) and follows the
  existing naming style (personal-stack, cloudflare-stack); the name
  was free.
- README rewritten to address the reader ("you"): what the example
  demonstrates, the pairing checklist, secrets/encryption,
  run-and-verify and the three caveats kept technically intact;
  personal-setup framing, internal issue numbers, the dogfood
  pairings and the production domain names removed.
- .tf changes are comments/descriptions and the resource label only
  (`fluxvale_access_gateway.owner` → `.gateway`, with outputs.tf and
  the import command updated to match) — resources, variables,
  defaults and validations untouched; `tofu fmt -check` and
  `tofu init`/`tofu validate` verify.
- `examples/personal-stack/` gets the same generic-voice rewrite:
  README and main.tf comments address the reader — no
  personal-production, real-organization or tailnet-of-owner
  framing; technical content and .tf semantics unchanged, and the
  public #482 reference stays.
- No history rewrite: the previous directory name remains reachable
  in git history; this entry and the CHANGELOG record the move
  without spelling it out.

## Follow-ups

- The gateway wart cited by the README is [#2](https://github.com/fluxvale/terraform-provider-fluxvale/issues/2);
  the fix belongs to the provider, not this example.
