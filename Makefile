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

# The stages of continuous delivery (reasonr-release): commit — the fast
# checks, no service, run before every commit by .githooks/pre-commit
# (git config core.hooksPath .githooks) and first in a release, every
# repository at once; acceptance — the slower checks, against the
# services (REASONR_TEST_*), after it.
.PHONY: commit acceptance
commit: check
acceptance:
