from pathlib import Path

import pytest


@pytest.fixture(scope="session")
def rootdir() -> Path:
    """The folder of small Sphinx sites that the tests build."""
    return Path(__file__).parent / "roots"
