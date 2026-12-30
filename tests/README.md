# `tests` folder overview

The tests build small Sphinx sites from the `roots` folder with the theme, and compare the
HTML of the pages with the copies in the `__snapshots__` folder.

If you change the HTML on purpose, update the copies, then check the differences in Git
before you commit them:

```shell
just test --snapshot-update
```
