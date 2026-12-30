# `govuk-tech-docs-sphinx-theme` structure

This page provides information on the repository's structure. The repository's folder
structure is explained here:

```{toctree}
:maxdepth: 2
./docs.md
./govuk_tech_docs_sphinx_theme.md
./tests.md
```

## Top-level files

Each subsection here contains a brief description about the files at the top-level of
this Git repository.

### `.envrc`

A file containing environment variables for the Git repository that can be selectively
loaded. [`.envrc` uses the `direnv` shell extension to load these environment
variables][direnv].

This file contains a `sed` command to output a `.env` file with all the environment
variables. This may be useful for sourcing environment variables, for example in
conjunction with PyCharm's EnvFile plugin.

To ensure this `sed` command works correctly, make sure any file paths listed in this
file are absolute file paths (recommended). Relative file paths using other
environment variables only work for Python users. Environment variable names can
only contain letters, numbers or underscores as well. For example:

```shell
export DIR_DATA=$(pwd)/data                    # fine for Python and R users
export DIR_DATA_EXTERNAL=$(pwd)/data/external  # fine for Python and R users
export DIR_DATA_EXTERNAL=./data/external       # fine for Python and R users
export DIR_DATA_EXTERNAL=$DIR_DATA/external    # fine for Python users only
export DIR-DATA-EXTERNAL=$DIR_DATA/external    # will break the `sed` command!
```

### `.gitattributes`

Settings for how Git handles particular files. It keeps the line endings of the test
snapshots the same on every operating system.

### `.gitignore`

A `.gitignore` file to ignore certain files and folders from this Git repository. [See
the contributor guide to modift the `.gitignore` file][docs-updating-gitignore].

### `.pre-commit-config.yaml`

[A pre-commit hook configuration file][docs-pre-commit-hooks].

### `.python-version`

The Python version that `uv` uses for the local virtual environment.

### `.secrets.baseline`

[Baseline file for the `detect-secrets` to detect secrets][detect-secrets]. In
conjunction with `pre-commit`, `detect-secrets` prevents secrets from being committed
to the repository. The baseline file flags secret-like data that the user deliberately
wishes to commit the to repository.

### `CODE_OF_CONDUCT.md`

[The Code of Conduct for contributors to this project][code-of-conduct], including
maintainers and `ukgovdatascience` organisation owners.

### `conftest.py`

File to contain shared fixture functions for the `pytest` tests in the `tests` folder.

### `CONTRIBUTING.md`

The contributing guidelines for this project.

### `justfile`

The `justfile` contains a set of commands, called recipes, for the [`just` command
runner][just]. To list them, run the following command at the top-level of the Git
repository.

```shell
just
```

### `LICENSE`

The licence for this project. Unless stated otherwise, the codebase is released under
the MIT License. This covers both the codebase and any sample code in the
documentation. Additional third-party component licences are stated in this `LICENSE`
file. The documentation is © Crown copyright and available under the terms of the Open
Government 3.0 licence.

### `package.json` and `package-lock.json`

The Node packages that build the theme's CSS and JavaScript and take the screenshots, and
a lock file with their exact versions. [See the theme development guide][docs-theme-dev].

### `playwright.config.js`

The configuration for [Playwright, which compares screenshots of a page][playwright]. To
run it, start Docker, then enter the following command:

```shell
just test-screenshots
```

### `pyproject.toml`

A file containing Python project settings. This includes configuration settings for:

- [`uv`; see their documentation for further guidance][uv]
- [Sphinx Theme Builder, which builds and packages the theme][stb]
- [`ruff`](#ruff)
- [`pytest`](#pytest)
- [Code coverage](#code-coverage)

#### `ruff`

[`ruff` lints and formats the Python code, and sorts its imports][ruff]. To format the
code, enter the following command:

```shell
just format
```

#### `pytest`

To run the tests within the `tests` folder using the `pytest` Python package, enter
the following command:

```shell
just test
```

#### Code coverage

To run code coverage using the `coverage` Python package with `pytest`, enter the
following command:

```shell
just coverage
```

A code coverage report in HTML will be produced on the code in the `src` folder. This
HTML report can be accessed at `htmlcov/index.html`.

### `README.md`

An overview of the Git repository, including all necessary instructions to run the code.

### `uv.lock`

A lock file containing the packages and exact versions to replicate the `uv` environment
that this code was developed in.

### `vite.config.js`

The configuration for [Vite, which builds the theme's CSS and JavaScript][vite].

[code-of-conduct]:../contributor_guide/CODE_OF_CONDUCT.md
[detect-secrets]: https://github.com/Yelp/detect-secrets
[direnv]: https://direnv.net/
[docs-pre-commit-hooks]: ../contributor_guide/pre_commit_hooks.md
[docs-theme-dev]: ../contributor_guide/theme_development.md
[docs-updating-gitignore]: ../contributor_guide/updating_gitignore.md
[just]: https://just.systems/
[playwright]: https://playwright.dev/
[ruff]: https://docs.astral.sh/ruff/
[stb]: https://sphinx-theme-builder.readthedocs.io/
[uv]: https://docs.astral.sh/uv/
[vite]: https://vite.dev/
