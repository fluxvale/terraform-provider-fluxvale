# terraform-provider-fluxvale

The FluxVale Terraform/OpenTofu provider — a thin skin over the
FluxVale JSON:API (`/api/v1`, PAT auth). Policy, paywall, and scopes
enforce server-side; the provider re-implements nothing. Its 400s
(attribute/guard refusals), 403s (scope/policy), and 404s surface
verbatim, never pre-empted client-side.

Extracted from the [FluxVale platform monorepo](https://github.com/fluxvale/fluxvale)
(`apps/tfprovider` there — [ADR-0019](https://github.com/fluxvale/fluxvale/blob/main/docs/adr/00019-machine-first-api-cli-mcp.md)
Am. 4 and the extraction ADR beside it in the monorepo's index) so
both provider registries can list it: plain `vX.Y.Z` tags and the
registries' release-asset convention — per-platform zips (binary
only) plus the versioned manifest, checksums, and GPG signature.

## Documentation

The registry-rendered docs live in [`docs/`](docs/index.md) — the
provider page, per-resource and per-data-source pages, and the
[install guide](docs/guides/install.md). Working examples:

- [`examples/multi-instance-stack`](examples/multi-instance-stack) — a whole
  multi-instance stack as one root module: R2 bucket, tailnet access
  gateway, instances, backups, custom domains
- [`examples/personal-stack`](examples/personal-stack) — the
  single-instance teaching example
- [`examples/team-org`](examples/team-org) — a team organization and
  its first app, showing the dependency edge
- [`examples/cloudflare-stack`](examples/cloudflare-stack) — a domain
  wired end to end: delegation record, registration, gateway claim

## Releases

Tagged `vX.Y.Z` on this repo's [Releases](https://github.com/fluxvale/terraform-provider-fluxvale/releases):
four platform zips (linux amd64/arm64, darwin arm64, windows amd64)
carrying only the binary, plus the registry's versioned assets —
`terraform-provider-fluxvale_<version>_manifest.json` (protocol 6.0),
`_SHA256SUMS` covering the zips and the manifest, and the binary GPG
signature `_SHA256SUMS.sig`, verifiable against the committed
[`terraform-provider-signing.asc`](terraform-provider-signing.asc).

## Development identity

Set the company commit identity locally before committing — the
global fallback may differ:

```sh
git config user.email terence@fluxvale.com
```

## Dev loop

`mise install` (Go, OpenTofu, just, shellcheck — pinned), then the
gates CI runs, as one command:

```sh
mise x -- just check
```

`just check` chains the Justfile recipes — lint (gofmt, `go vet`,
shellcheck, `tofu fmt` over the examples), test (tests, build, the
release-tag fixtures), audit, and the real-tofu smoke. `mise x --
just` lists the recipes for running one at a time. The audit is the
vulnerability scan CI also runs — govulncheck, pinned to the same
`v1.9.0` — and needs the network on every run: the `go run` module
fetch plus the Go vulnerability database. The smoke's first phase
(`dev_overrides` against the httptest fake API) is offline; its
mirror-install phase contacts registry.terraform.io at `tofu init`.
A cold Go module cache also needs the network once. The acceptance
lane (`.github/workflows/acceptance.yml`, nightly) runs the
credentialed acceptance suite (`TestAcc`) against a real org.

Debugger-attached: `go run . -debug` and follow the printed
`TF_REATTACH_PROVIDERS` export.
