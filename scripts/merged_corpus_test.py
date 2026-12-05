"""merged_corpus_test.py — a corpus reader leaves nothing in TMPDIR.

`corpus_dir()` materializes the pinned bodies into a `mkdtemp` directory. The
one that creates it must remove it: this test runs the reader in a CHILD process
under a fresh TMPDIR and asserts the directory is empty after the child exits.
It fails on a `corpus_dir()` that registers no removal, because the child's
extraction tree survives it.
"""
import os
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent


def main() -> int:
    tmp = tempfile.mkdtemp(prefix="merged-corpus-test-")
    try:
        code = (
            "import sys; sys.path.insert(0, %r); "
            "import merged_corpus as m; "
            "d = m.corpus_dir(); "
            "print(len(list(d.iterdir())))" % str(HERE)
        )
        env = {**os.environ, "TMPDIR": tmp}
        child = subprocess.run(
            [sys.executable, "-I", "-c", code], env=env,
            capture_output=True, text=True,
        )
        if child.returncode != 0:
            print(child.stdout, end="")
            print(child.stderr, end="", file=sys.stderr)
            return 1
        left = list(Path(tmp).iterdir())
        if left:
            print(f"FAIL: TMPDIR still holds {[p.name for p in left]}")
            return 1
        print("merged_corpus: the extraction directory is removed at process exit")
        return 0
    finally:
        import shutil
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
