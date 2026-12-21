default:
    @just --list

check: lint test audit smoke

lint:
    files="$(gofmt -l .)" && { test -z "$files" || { echo "$files"; exit 1; }; }
    go vet ./...
    shellcheck scripts/*.sh
    tofu fmt -check -recursive examples

test:
    go test ./...
    go build ./...
    ./scripts/test-check-tag-version.sh

# Match the provider CI scanner without installing a global executable.
audit:
    go run golang.org/x/vuln/cmd/govulncheck@v1.9.0 ./...

smoke:
    TFPROVIDER_E2E=1 go test ./internal/provider -run TestRealTofuSmoke -count=1 -v
