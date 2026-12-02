"""Resolve blueprint declaration links to the exact GitHub source revision.

The project does not yet publish doc-gen pages. leanblueprint's usual finder
URLs are served by a small source index in the downloadable HTML artifact.
Compiler-recorded declaration ranges are used; Lean existence and axioms are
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
for name in names:
    if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_'.]*", name):
        raise SystemExit(f"Unexpected declaration name: {name!r}")

# Read the compiler's declaration ranges and module ownership. Matching only a
# final identifier is ambiguous when independent namespaces use the same name.
probe = root / ".lake" / "BlueprintSourceIndex.lean"
probe.write_text(
    "import Lean\nimport GenericRigidity\n"
    "open Lean Elab Command in\nrun_elab do\n"
    "  let names : Array Name := #[" + ", ".join("`" + n for n in names) + "]\n"
    "  for n in names do\n"
    "    let env ← getEnv\n"
    "    let some idx := env.getModuleIdxFor? n | throwError m!\"No source module: {n}\"\n"
    "    let some ranges ← findDeclarationRanges? n | throwError m!\"No source range: {n}\"\n"
    "    logInfo m!\"BLUEPRINT_SOURCE|{n}|{env.header.moduleNames[idx]!}|{ranges.selectionRange.pos.line}\"\n"
)
run = subprocess.run(["lake", "env", "lean", "-j", "1", str(probe)], cwd=root,
                     text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
if run.returncode:
    print(run.stdout, end="")
    run.check_returncode()
locations = {}
for name, module, line_number in re.findall(
    r"^BLUEPRINT_SOURCE\|([^|\n]+)\|([^|\n]+)\|(\d+)$", run.stdout, re.MULTILINE
):
    source = root / (module.replace(".", "/") + ".lean")
    if not source.is_file():
        raise SystemExit(f"Source module is outside this project: {module}")
    locations[name] = (source, int(line_number))
links = {}
for name in names:
    if name not in locations:
        raise SystemExit(f"Compiler did not locate {name}")
    source, line_number = locations[name]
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
