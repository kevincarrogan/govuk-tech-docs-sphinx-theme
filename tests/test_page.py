import re

import pytest
from sphinx.testing.util import SphinxTestApp
from syrupy.assertion import SnapshotAssertion
from syrupy.extensions.single_file import SingleFileSnapshotExtension, WriteMode


class HtmlSnapshotExtension(SingleFileSnapshotExtension):
    """Save each snapshot as an HTML file that can be opened or diffed."""

    file_extension = "html"
    _write_mode = WriteMode.TEXT


def read_page(app: SphinxTestApp, name: str) -> str:
    """Read a built page, without the checksums Sphinx adds to CSS and JavaScript."""
    html = (app.outdir / name).read_text(encoding="utf-8")
    return re.sub(r"\?v=[0-9a-f]+", "", html)


@pytest.mark.sphinx("html", testroot="page")
def test_page(app: SphinxTestApp, snapshot: SnapshotAssertion) -> None:
    """A page has the GOV.UK header and footer around the Sphinx content."""
    app.build()

    page = read_page(app, "index.html")

    assert page == snapshot(extension_class=HtmlSnapshotExtension)
