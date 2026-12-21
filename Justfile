default:
    @just --list

check: lint test smoke

lint:
    test -z "$(gofmt -l .)"
    go vet ./...
    shellcheck scripts/*.sh
    tofu fmt -check -recursive examples

test:
    go test ./...
    go build ./...
    ./scripts/test-check-tag-version.sh

smoke:
    TFPROVIDER_E2E=1 go test ./internal/provider -run TestRealTofuSmoke -count=1 -v
