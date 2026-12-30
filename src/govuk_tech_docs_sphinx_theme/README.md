# `govuk_tech_docs_sphinx_theme` package overview

- `__init__.py` registers the theme with Sphinx, and makes the GOV.UK Frontend templates
  available to it
- `assets` contains the Sass and JavaScript that Vite builds into the theme's `static`
  folder
- `components` contains the GOV.UK Design System components that are available as
  directives
- `theme/govuk_tech_docs_sphinx_theme` contains the theme's settings, its page layout, and
  the built `static` folder, which isn't in Git

The tests are in the `tests` folder at the top level of the repository.
