"""Audit every declaration imported from this project's own Lean modules.

Module ownership comes from the Lean environment, not a source-name regular
expression. This covers definitions as well as theorems, and follows every
transitive axiom dependency. Run after `lake build` of the ordinary entry.
"""
from pathlib import Path
import json
import re
import subprocess

root = Path(__file__).resolve().parents[1]
probe = root / ".lake" / "ProjectAxiomAudit.lean"
probe.parent.mkdir(exist_ok=True)
probe.write_text("""import Lean
import GenericRigidity
open Lean Elab Command in
run_elab do
  let env ← getEnv
  let names := env.constants.fold (init := #[]) fun ns n _ =>
    match env.getModuleIdxFor? n with
    | some idx =>
      if (`GenericRigidity).isPrefixOf env.header.moduleNames[idx]! then ns.push n else ns
    | none => ns
  for n in names.qsort Name.lt do
    let axs ← collectAxioms n
    let some idx := env.getModuleIdxFor? n | throwError m!"No module for {n}"
    for ax in axs do
      unless ax == `propext || ax == `Classical.choice || ax == `Quot.sound do
        throwError m!"Disallowed transitive axiom {ax} in {n}"
    let axString := String.intercalate "," (axs.toList.map Name.toString)
    logInfo m!"PROJECT_AXIOMS|{n}|{env.header.moduleNames[idx]!}|{axString}"
""")
run = subprocess.run(["lake", "env", "lean", "-j", "1", str(probe)], cwd=root,
                     text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
audit_dir = root / ".lake" / "audit"
audit_dir.mkdir(exist_ok=True)
audit_dir.joinpath("project-axioms.log").write_text(run.stdout)
if run.returncode:
    print(run.stdout, end="")
    run.check_returncode()
rows = re.findall(r"^PROJECT_AXIOMS\|([^|\n]+)\|([^|\n]+)\|([^\n]*)$",
                  run.stdout, re.MULTILINE)
if not rows:
    raise SystemExit("Lean emitted no project axiom audit records")
if len(rows) != run.stdout.count("PROJECT_AXIOMS|"):
    raise SystemExit("Could not parse every compiler-emitted audit record")
records = [{"name": n, "module": m,
            "axioms": [a.strip() for a in axs.split(",") if a.strip()]}
           for n, m, axs in rows]
audit_dir.joinpath("project-axioms.json").write_text(json.dumps(records, indent=2) + "\n")
modules = sorted({r["module"] for r in records})
print(f"PASS: {len(records)} declarations in {len(modules)} project modules use only "
      "propext, Classical.choice and Quot.sound (or no axioms)")
