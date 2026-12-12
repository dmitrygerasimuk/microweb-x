"""Write Git defines to stdout on the host. An exported tree has no Git stamp."""
import json
import shutil
import subprocess
from pathlib import Path

root = Path(__file__).resolve().parents[2]


def git(*args):
    return subprocess.check_output(['git', *args], cwd=root).decode().strip()


if (root / '.git').exists() and shutil.which('git'):
    branch = git('rev-parse', '--abbrev-ref', 'HEAD')
    commit = git('rev-parse', '--short=10', 'HEAD')
    date = git('show', '-s', '--format=%ci', 'HEAD')
    dirty = bool(git('status', '--porcelain', '-uno'))
    print('#define GIT_BRANCH', json.dumps(branch))
    print('#define GIT_COMMIT', json.dumps(commit))
    print('#define GIT_COMMIT_DATE', json.dumps(date))
    print('#define GIT_DIRTY', int(dirty))
