"""Fetch the pinned cache for the Mathlib modules directly imported by this project.

No dependency revision is updated. Deriving the list from the source keeps new
cooperating modules covered by CI without maintaining a second import list.
"""
from pathlib import Path
import re
import subprocess

root = Path(__file__).resolve().parents[1]
sources = [root / "GenericRigidity.lean", *(root / "GenericRigidity").rglob("*.lean")]
imports = sorted({
    name
    for source in sources
    for name in re.findall(
        r"^(?:public\s+)?import\s+(Mathlib(?:\.[A-Za-z0-9_]+)*)\b",
        source.read_text(), re.MULTILINE,
    )
})
if not imports:
    raise SystemExit("No Mathlib imports found")
print(f"Fetching the pinned cache for {len(imports)} direct Mathlib imports", flush=True)
subprocess.run(["lake", "exe", "cache", "get", *imports], cwd=root, check=True)
