"""Resolve blueprint declaration links to the exact GitHub source revision.

The project does not yet publish doc-gen pages. leanblueprint's usual finder
URLs are served by a small source index in the downloadable HTML artifact.
Only uniquely located declarations are linked; Lean existence and axioms are
checked separately by check_blueprint.py.
"""
from pathlib import Path
import json
import os
import re
import subprocess

root = Path(__file__).resolve().parents[1]
repo_root = root.parents[1]
revision = os.environ.get("GITHUB_SHA") or subprocess.check_output(
    ["git", "rev-parse", "HEAD"], cwd=root, text=True
).strip()
if not re.fullmatch(r"[0-9a-f]{40}", revision):
    raise SystemExit("Expected a full source commit SHA")
names = list(dict.fromkeys(
    name.strip() for name in (root / "blueprint/lean_decls").read_text().splitlines()
    if name.strip()
))
declaration = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)?"
    r"(?:(?:private|protected|noncomputable)\s+)*"
    r"(?:def|theorem|lemma|abbrev|structure|class)\s+([^\s(:{\[]+)"
)
locations = {}
for source in sorted((root / "GenericRigidity").rglob("*.lean")):
    for line_number, line in enumerate(source.read_text().splitlines(), 1):
        match = declaration.match(line)
        if match:
            locations.setdefault(match[1], []).append((source, line_number))
links = {}
for name in names:
    found = locations.get(name.rsplit(".", 1)[-1], [])
    if len(found) != 1:
        raise SystemExit(f"Expected one source declaration for {name}, found {len(found)}")
    source, line_number = found[0]
    path = source.relative_to(repo_root).as_posix()
    links[name] = (
        f"https://github.com/2500223210-max/Research-log-/blob/{revision}/{path}#L{line_number}"
    )
finder = root / "blueprint/web/find"
finder.mkdir(parents=True, exist_ok=True)
finder.joinpath("index.html").write_text(
    "<!doctype html><html lang='en'><meta charset='utf-8'>"
    "<meta name='viewport' content='width=device-width, initial-scale=1'>"
    "<title>Lean declaration sources</title>"
    "<style>body{font:16px/1.6 system-ui;max-width:70rem;margin:3rem auto;padding:0 1rem}"
    "a{overflow-wrap:anywhere}</style><h1>Lean declaration sources</h1>"
    "<p>These links open the source at the exact commit used for this blueprint. "
    "A declaration link does not indicate completion of the main theorem.</p><ul id='links'></ul>"
    "<script>const links=" + json.dumps(links).replace("<", "\\u003c") + ";"
    r"const name=decodeURIComponent(location.hash.replace(/^#doc\//,''));"
    "if(links[name])location.replace(links[name]);"
    "for(const [name,url] of Object.entries(links)){"
    "const li=document.createElement('li'),a=document.createElement('a');"
    "a.href=url;a.textContent=name;li.append(a);document.getElementById('links').append(li)}"
    "</script></html>"
)
print(f"Linked {len(links)} declarations to source commit {revision}")
