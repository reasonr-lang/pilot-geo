# The module is checked with Go: the native package's tests, and the test
# project, which runs on reasonrd with the package linked.
GO ?= go

.PHONY: check api-diff

check:
	test -z "$$(gofmt -l native)"
	$(GO) vet ./...
	$(GO) test ./...

# The Go API changes since the last release (compiler plan 0056, F3): an
# incompatible one fails unless a commit says why (Breaks-API: <why>).
api-diff:
	ci/api-diff.sh .
