# Joining the primary, local-rank and candidate public bundles

Primary `806d42023de9cb5c217f64bd001cd0e51cc83744` and candidate `59a71ccb05370e3fd202f3d32b9f89f297117122`. The roots on the primary side are GenericRigidity and the separately published GenericRigidity.LocalRigidity, inherited from 459fdc10. The candidate root is GenericRigidity, which publicly imports BridgeLocalRigidity. No unchecked directory-wide union was used.

With just the two default roots, 106 primary modules and 160 candidate modules are reachable, with 81 common module names. Only the default root and JetAlgebra have unequal blobs there. Including the existing primary-side LocalRigidity bundle gives 130 and 160 modules, 82 common names, 208 distinct module names and exactly three differing common paths. Local.HessianPencil is a real blocker for retaining this additional public bundle. It would be incorrect to report it as a conflict between the two default roots alone. Both setups expose the same three differently located public-name collisions.

| Common module path | Primary blob | Candidate blob | Owner action |
|---|---|---|---|
| GenericRigidity | 4661d77ec35fefffc94269d35355af4a99f8f153 | 260d47e03c7c3e2c1b24e0b8ea4f4ea2d3cecbba | Coordinator retains the delta BridgeLocalRigidity and includes LocalRigidity to supply both public branches. Preserve other already-approved local root imports. |
| GenericRigidity.JetAlgebra | b960a5fd3f3876a4ed21785fad3ac1146e8df52a | 855006675dd8cc1d1af445d5a9acfc73441fdb18 | Primary 58c705c4 version already has all candidate imports and 25 additional ones. Select the primary version without axiom or API changes. |
| GenericRigidity.Local.HessianPencil | 5fe4ff8ac90b47c1d3af9f25130f6fe3ead15bc6 | 2793d800d3f89be5e2cf72e640b07219a551eba6 | Preserve the registered 459fdc10/local_coefficients file and LocalRigidity import. Candidate 4f0f24f0 moves its independent determinant implementation to a distinct module, e.g. Local.HessianPencilDeterminant, and updates its two import statements in BridgeLocalRigidity and Local.MetricPencil. No namespace migration of those determinant declarations is needed. |

The primary-side pencil contains three theorems in GenericRigidity.LocalRigidity, including the weighted principal-open characterization. The candidate pencil uses namespace GenericRigidity for the determinant, coefficient matrix, minor, and witness machinery. Selecting either blob alone removes public declarations consumed or promised by the other public branch.

**Different paths introducing equal public constants.** Preserve primary 58c705c4's JetElimination and KernelTransfer API. Have candidate 4f0f24f0 migrate the following three definitions/theorems and their uses on its own branch:

| GenericRigidity.Local name | Primary file | Candidate file | Concrete migration |
|---|---|---|---|
| DerivativeRow | Local/JetElimination | Local/GraphResidualWitness | Rename the candidate label type to OrderedDerivativeRow in its defining file and its uses. Primary uses unordered Sym2; candidate uses ordered pairs. |
| affineJetFamily_linearIndependent | Local/KernelTransfer | Local/JetMatching | Give the abstract candidate evaluation-family theorem a distinct name and update its calls in the candidate local sources. |
| constantOneJet | Local/KernelTransfer | Local/JetMotion | Give the candidate explicitly sized definition a distinct name and update calls/updates to simp lists in Local/JetMotion and Local/PolynomialResidualAnnihilation. |

A whole-tree whole-word search at the candidate ref puts references to these three names in exactly four files: GraphResidualWitness, JetMatching, JetMotion, PolynomialResidualAnnihilation. Including the pencil move, MetricPencil and BridgeLocalRigidity this scopes the candidate's source edits. Primary need not change its theorem statements. The joint module path must be unique before any joint compilation; assigning a separate namespace inside two files kept at the same path would still lose one module. Conversely, moving the pencil alone does not solve the three same-constant conflicts. No proof of pivot-equivalence or identification of the two row types is required merely to import both packages.

**Reproduce and validate.** From the repository root run `python gromov-generic-rigidity/research/20261201-1945-36fe445b/candidate-global-review/joint_imports.py`. The accompanying JOINT_IMPORTS_SCAN.txt lists path blobs, direct import differences, reachable clients, and qualified declaration-name hits. Path results follow the complete fixed project-import graph. The name scan matches explicit source declarations; macro-generated names, environment extensions and elaboration interactions still require joint kernel validation. After the candidate owner migrates, the integration owner should build the combined public root and audit the formerly colliding public names plus the general target. This report made no source or branch changes and did not run the candidate build.
