# Development of the `govuk-tech-docs-sphinx-theme`

This theme is a bridge between the [GOV.UK Design System][govuk-design-system] and
[Sphinx][sphinx]. It doesn't have its own copy of the Design System. Instead, it uses:

- [`govuk-frontend-jinja`][govuk-frontend-jinja], a Python package, for the HTML
- [`govuk-frontend`][govuk-frontend], a Node package, for the CSS, JavaScript, fonts and
  images

Each version of `govuk-frontend-jinja` follows a particular version of `govuk-frontend`, so
update them together.

If you discover any bugs, [please raise a GitHub issue][issue] on our repository ([check
out our contributing guidelines][contributing], and [code of conduct][code-of-conduct]
first).

## Building the theme

[Sphinx Theme Builder][stb] builds and packages the theme. It downloads its own copy of
Node into `.nodeenv`, so you don't need to install Node. `just setup` builds the theme for
the first time.

To work on the theme, serve this documentation with it. The pages rebuild and reload when
you change the theme or the documentation:

```shell
just dev
```

The built CSS and JavaScript aren't in Git, but they are in the package, so people who
install the theme don't need Node either.

To add or remove Node packages, use `just npm-add` and `just npm-remove`.

## Changing the page layout

The page layout is `theme/govuk_tech_docs_sphinx_theme/layout.html` in the
`src/govuk_tech_docs_sphinx_theme` folder. It extends [the GOV.UK page
template][govuk-page-template], and fills its blocks with content from Sphinx. To use a
Design System component in the layout, import its macro from `govuk_frontend_jinja`.

[Sphinx's templating documentation][sphinx-templating] lists the variables and functions
that are available in a layout. Sphinx doesn't escape variables in templates, so use the
`e` filter for plain text such as the project name.

## Changing the styles

Sphinx writes plain HTML, without the Design System's classes. The Sass file
`assets/styles/_sphinx.scss` applies the Design System's styles to that HTML. For example,
this gives a page title the same style as the `govuk-heading-xl` class:

```scss
h1 {
  @extend .govuk-heading-xl;
}
```

Extend a Design System class where there is one, rather than copying its styles.

## Testing the theme

The tests compare pages built with the theme with saved copies of their HTML. If you change
the HTML on purpose, update the copies, then check the differences in Git before you commit
them:

```shell
just test --snapshot-update
```

To check how a page looks, compare it with saved screenshots. This needs Docker, so it's
separate from the other tests and from `just check`. GitHub runs it for every change:

```shell
just test-screenshots
```

If a test fails, open `playwright-report/index.html` to see the differences. If you change
how the page looks on purpose, update the pictures, then look at them before you commit
them:

```shell
just test-screenshots --update-snapshots
```

## GOV.UK Design System components

Some GOV.UK Design System components are available as directives. To add another, [read the
Sphinx documentation on extensions][sphinx-extension], and take a look at the existing ones
in the `src/govuk_tech_docs_sphinx_theme/components` folder.

New components must be added as directives in the `setup` function of
`src/govuk_tech_docs_sphinx_theme/__init__.py`.

[code-of-conduct]: ./CODE_OF_CONDUCT.md
[contributing]: ./CONTRIBUTING.md
[govuk-design-system]: https://design-system.service.gov.uk/
[govuk-frontend]: https://frontend.design-system.service.gov.uk/
[govuk-frontend-jinja]: https://github.com/LandRegistry/govuk-frontend-jinja
[govuk-page-template]: https://design-system.service.gov.uk/styles/page-template/
[issue]: https://github.com/ukgovdatascience/govuk-tech-docs-sphinx-theme/issues/new
[sphinx]: https://www.sphinx-doc.org/en/master/
[sphinx-extension]: https://www.sphinx-doc.org/en/master/extdev/index.html
[sphinx-templating]: https://www.sphinx-doc.org/en/master/templating.html
[stb]: https://sphinx-theme-builder.readthedocs.io/
