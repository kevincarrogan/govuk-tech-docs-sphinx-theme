from importlib.metadata import PackageNotFoundError, version
from pathlib import Path

from jinja2 import PackageLoader, PrefixLoader
from sphinx.application import Sphinx
from sphinx.jinja2glue import BuiltinTemplateLoader

from govuk_tech_docs_sphinx_theme.components.notification_banner import (
    NotificationBanner,
)
from govuk_tech_docs_sphinx_theme.components.warning_text import WarningText

__all__ = ["setup", "NotificationBanner", "WarningText"]

try:
    __version__ = version(__package__)
except PackageNotFoundError:
    __version__ = "unknown"

THEME_NAME = "govuk_tech_docs_sphinx_theme"


def _add_govuk_templates(app: Sphinx) -> None:
    """Let Sphinx find the GOV.UK Frontend Jinja templates.

    Sphinx only looks for templates in folders, and has no setting for adding any other
    kind of Jinja loader.

    Args:
        app: A ``sphinx.application.Sphinx`` object.

    Returns:
        None

    """
    templates = getattr(app.builder, "templates", None)
    if isinstance(templates, BuiltinTemplateLoader):
        templates.loaders.append(
            PrefixLoader(
                {"govuk_frontend_jinja": PackageLoader("govuk_frontend_jinja")}
            )
        )


def setup(app: Sphinx) -> None:
    """Set up function for the Sphinx theme.

    Args:
        app: A ``sphinx.application.Sphinx`` object.

    Returns:
        None

    """

    # Register the HTML theme
    app.add_html_theme(
        THEME_NAME, Path(__file__).parent.resolve() / "theme" / THEME_NAME
    )

    # Make the GOV.UK Frontend templates available to the theme
    app.connect("builder-inited", _add_govuk_templates)

    # Add GOV.UK Design System components
    app.add_directive("warning", WarningText)
    app.add_directive("note", NotificationBanner)
