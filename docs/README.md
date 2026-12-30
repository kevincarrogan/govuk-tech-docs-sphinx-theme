# `docs` folder overview

All documentation for the project should be included in this folder in either
reStructuredText or Markdown files, with acceptable formatting for Sphinx.

To build the documentation, run the `docs` recipe [from the `justfile` at the
top-level of this Git repository][docs-justfile].

```shell
just docs
```

[Guidance on how to write Sphinx documentation is supplied in the contributor
guide][writing-sphinx-documentation].

[docs-justfile]: ../docs/structure/README.md#justfile
[writing-sphinx-documentation]: ../docs/contributor_guide/writing_sphinx_documentation.md
