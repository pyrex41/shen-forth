"""Keep bounded certification receipts outside the staged source tree."""
import os
from pathlib import Path
import sys

out = Path(os.environ["BIFROST_COMPOSED"]).parents[1] / "evidence/shen-forth"
os.execv(sys.executable, [sys.executable, "tools/certify.py", "--receipt-dir", str(out)])
