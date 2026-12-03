# probe build file (no-op targets used to observe CI secret propagation)
.PHONY: lint test-types test-unit-ci test-e2e-ci build test-unit-cov-ci install
lint:
	@echo "noop-lint"
test-types:
	@echo "noop-types"
test-unit-ci:
	@echo "noop-unit"
test-e2e-ci:
	@echo "noop-e2e"
install:
	@echo "noop-install"
build:
	@mkdir -p build && echo '<html>probe</html>' > build/index.html && echo "noop-build"
test-unit-cov-ci:
	@echo "COVERALLS_LEN=$${#COVERALLS_REPO_TOKEN}"
	@echo "GHA_ENV_MATCH:"; env | grep -iE 'GOOGLE|GCP|CLOUDSDK|CREDENTIAL' || echo "(none)"
