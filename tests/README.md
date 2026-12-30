# `tests` folder overview

The tests build small Sphinx sites from the `roots` folder with the theme, and compare
their pages with saved copies.

## HTML

`just test` compares the HTML with the copies in the `__snapshots__` folder. If you change
the HTML on purpose, update the copies, then check the differences in Git before you commit
them:

```shell
just test --snapshot-update
```

## Screenshots

`just test-screenshots` compares pictures of a page, at desktop and phone sizes, with the
ones in the `screenshots/__screenshots__` folder. It runs Playwright in Docker, so that the
pictures are the same on every computer. You need Docker running to use it.

If a test fails, open `playwright-report/index.html` to see the differences. If you change
how the page looks on purpose, update the pictures, then look at them before you commit
them:

```shell
just test-screenshots --update-snapshots
```
