"""The merged-body corpus the body lint is calibrated against.

Every merged PR body this repository recorded until history moved into the squash commits
(DESIGN D-CODE-4) is read from the repository's own history at CORPUS_PIN, the last commit
whose tree still carries those bodies. Nothing outside git keeps a copy: the corpus is the
record at a fixed point, so the calibration cannot drift as the tree changes.

A checkout without that commit (a shallow clone) cannot calibrate and says so; CI checks out
the full history for that reason.
"""
import atexit
import shutil
import subprocess
import tarfile
import tempfile
from functools import lru_cache
from io import BytesIO
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
# The last commit whose tree carries every merged body (CHANGELOG/<CalVer>.md).
CORPUS_PIN = "df66b21d0fbc69f500710bf01d164f2ff1abdc41"


@lru_cache(maxsize=1)
def corpus_dir() -> Path:
    """Materialize the pinned bodies into a temporary directory, once per process."""
    try:
        data = subprocess.run(
            ["git", "-C", str(REPO), "archive", "--format=tar", CORPUS_PIN, "CHANGELOG"],
            capture_output=True, check=True,
        ).stdout
    except subprocess.CalledProcessError as e:
        raise RuntimeError(
            f"merged_corpus: commit {CORPUS_PIN} is not in this checkout "
            f"(a shallow clone? fetch the full history): {e.stderr.decode(errors='replace').strip()}"
        ) from e
    out = Path(tempfile.mkdtemp(prefix="merged-corpus-"))
    # The one creator is the one owner: remove the extraction tree when this process
    # exits, so a corpus reader leaves nothing in TMPDIR (opencharly/marketplace#701).
    atexit.register(shutil.rmtree, out, ignore_errors=True)
    with tarfile.open(fileobj=BytesIO(data)) as tar:
        tar.extractall(out, filter="data")
    return out / "CHANGELOG"


def bodies() -> list[Path]:
    """Every merged body in the corpus, in name (CalVer) order."""
    return sorted(corpus_dir().glob("2026.*.md"))


def body(name: str) -> str:
    """One merged body by its file name, e.g. "2026.275.0418.md"."""
    return (corpus_dir() / name).read_text()
