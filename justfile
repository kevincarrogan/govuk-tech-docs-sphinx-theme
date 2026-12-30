default:
    @just --list --unsorted

# First-time bootstrap: dependencies and git hooks
[group('setup')]
setup: install
    uv run pre-commit install

# Install dependencies from the lockfiles, and build the theme
[group('setup')]
install:
    uv sync --locked

# `stb serve` rebuilds forever unless it ignores the whole built `static` folder. With no
# pattern at all, it ignores every change.

# Serve the documentation, rebuilding it when the theme or the docs change
[group('dev')]
dev:
    uv run stb serve --re-ignore 'theme/govuk_tech_docs_sphinx_theme/static' docs

# Build the wheel and sdist into dist/
[group('dev')]
build:
    uv build

# Run the test suite
[group('quality')]
[positional-arguments]
test *args:
    uv run pytest "$@"

# Run the test suite with terminal, HTML and XML coverage reports
[group('quality')]
[positional-arguments]
coverage *args:
    uv run coverage run -m pytest "$@"
    uv run coverage report
    uv run coverage html
    uv run coverage xml

# Compare pictures of a page with the saved ones (needs Docker)
[group('quality')]
[positional-arguments]
test-screenshots *args: _assets
    rm -rf tests/screenshots/_build
    uv run sphinx-build -q -b html tests/roots/test-page tests/screenshots/_build
    docker run --rm --init --ipc=host -e CI -v "$PWD:/work" -w /work \
        "mcr.microsoft.com/playwright:v$(just _playwright-version)-noble" node_modules/.bin/playwright test "$@"

# Run every linter
[group('quality')]
[positional-arguments]
lint *args:
    uv run pre-commit run --all-files "$@"

# Format in place
[group('quality')]
format:
    uv run ruff format
    uv run ruff check --select I --fix

# Verify formatting
[group('quality')]
format-check:
    uv run ruff format --check

# The CI gate
[group('quality')]
check: format-check lint test docs build

# Remove build output, caches and the local env
[group('quality')]
clean:
    rm -rf .venv .nodeenv node_modules .pytest_cache .ruff_cache dist docs/_build htmlcov .coverage coverage.xml
    rm -rf tests/screenshots/_build test-results playwright-report
    rm -rf src/govuk_tech_docs_sphinx_theme/theme/govuk_tech_docs_sphinx_theme/static
    find . -name __pycache__ -type d -prune -exec rm -rf {} +

# Add Python dependencies
[group('deps')]
[positional-arguments]
add +pkgs:
    uv add "$@"

# Remove Python dependencies
[group('deps')]
[positional-arguments]
remove +pkgs:
    uv remove "$@"

# Add Node dependencies
[group('deps')]
[positional-arguments]
npm-add +pkgs:
    uv run stb npm install --save-dev "$@"

# Remove Node dependencies
[group('deps')]
[positional-arguments]
npm-remove +pkgs:
    uv run stb npm uninstall "$@"

# Refresh the lockfiles
[group('deps')]
lock:
    uv lock
    uv run stb npm install --package-lock-only

# Build the documentation from scratch into docs/_build
[group('docs')]
docs: _clean-docs _assets
    uv run sphinx-build -b html docs docs/_build

# Check the external links in the documentation
[group('docs')]
docs-links: _clean-docs
    uv run sphinx-build -b linkcheck docs docs/_build

# The Docker image and the npm package must be the same version
[private]
_playwright-version:
    @.nodeenv/bin/node -p "require('@playwright/test/package.json').version"

[private]
_assets:
    uv run stb compile

[private]
_clean-docs:
    rm -rf docs/_build
