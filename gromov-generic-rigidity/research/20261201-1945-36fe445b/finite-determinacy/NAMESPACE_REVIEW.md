# Post-migration namespace review

Reviewer: ordinary_jets. Owner of migration: root. This is a source-equivalence and namespace review, separate from the historical pre-migration mathematical audits. The two source comparisons are pinned to 1941 at `87df046f42e62460684752d3eba177b4ca66ab14` and 1946 at `7794e3850f926349770c6c008b3801dd0138f04f`.

## Exact source preservation

I read the changed sources and independently normalized only the following changes in memory: reverse `namespace`/`end` lines from GenericRigidity.Jets.Ordinary to GenericRigidity.Jets or from GenericRigidity.Algebra.ScalarModel to GenericRigidity.ScalarModel, reverse qualified references GenericRigidity.Algebra.ScalarModel.foo to ScalarModel.foo, and reverse the opened namespace in MetricJet from GenericRigidity.Jets.MetricPolynomial to MetricPolynomial. I left all module imports, theorem text, tactics, comments and whitespace as encountered. Taking SHA256 of those independently reconstructed bytes produced **all six** previously documented hashes. This verifies source identity modulo the namespace and qualification changes, without relying on the migration script.

| Source | New SHA256 | Recovered pre-migration SHA256 |
|---|---|---|
| Jets/Ordinary | 71bb0d7d8a114e13c123da1ac6b02095f4048d5bf44d5854c4599ada148b306a | 3da70b958f9edbeac16d38dc81af3ce312585c93dc3609f6659648706a793fb7 |
| Jets/FiniteDeterminacy | 3b843603a32defbb4c782eea03183eddeb5d1365eb974c13532ac7b00139cacd | 96c876f6dfaf5536dba3f46594166f8d1e5a5f709b205eec16c29d266fffd3e8 |
| Jets/MetricJet | c17d17baac4b4e39b74addc60df24905ca72c5d1159a52ecf1f45f78a1ffcd7e | ded16905ad4ab8cd52eae44ea47e1d5922bd4dbdb762f863c9469aa27b2a90f3 |
| Algebra/FiniteJetKernel | 132afd7529bba0e61438c9ed6dfc43c0f686642636e89bb850eb7c1cc02e3a76 | 13d3ad8b51f1dd463061e7b846e862c7bde45f4b803016ec6a91f4f5231dc0fc |
| Algebra/ScalarModel | 40a4986d2de6cc6b8696d514f25380a879b147e719c5f0298a9c74c1991fae48 | 57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5 |
| Algebra/ScalarDimension | a4050fd0cb0c76c77284d592ade65f5148801ed914625820a6217961ca784fa2 | aae91997b4d4ea0b2db7e7256fff4b80af85863326d161607a136390acde0888 |

The mathematical types of the reviewed jet declarations are consequently unchanged under their new names. This includes smooth arbitrary-point realization and dimension of the same jet array, arbitrary-center polynomial reconstruction and finite graph residual tests, and exact evaluation of the finite *formal* metric polynomial. The fully qualified explicit scalar uses target the same definitions under their new namespace, and the qualified `open` resolves to the same source module. MetricPolynomial has unchanged SHA256 `3f8d71afd102ce4dc46037ffaccd468fd02c02d0e3cd648a22f5b69ba0a1f6c7`. The local aggregate Complementary has SHA256 `9581662cb11fef26b87ad5043c1eb1d76fe520c729c6fe494c5b1b77d0ff5075` and explicitly imports all nine team modules.

## Names checked

I freshly scanned the seven local mathematical modules and the fixed external jet/scalar sources listed in CONCURRENT_INTERFACES.md, qualifying each explicit nonprivate theorem/definition/abbreviation/structure/named instance by its enclosing namespace. The local inventory had 134 names, 1941 had 108, 1946 had 46. Both local/external intersections were **empty**. In particular:

- The former seven 1941 jet collisions now have prefix GenericRigidity.Jets.Ordinary in our files; the five former scalar collisions have prefix GenericRigidity.Algebra.ScalarModel. The 1941 definitions keep their own spellings.
- The former 1946 metricJetPolynomial and eval_metricJetPolynomial collisions now have prefix GenericRigidity.Jets.Ordinary here.
- No alias matching the previous public paths appears in the migrated sources. Historical audit log snippets with those paths remain historical.
- The two external branches *still* both supply module GenericRigidity.Jets.Metric (different Git blobs) and constant GenericRigidity.Jets.metricJet (different signatures). This branch's correction does not resolve their mutual collision. Equivalences between the independent representations and proof that their metric polynomials agree are still required for mathematical reuse; disjoint names alone do not transport any theorem.

This source inspection does not constitute a compiled aggregate of the three teams. No remote branch was checked out or edited.

## Compiled post-migration checks

After the coordinator's successful pinned 5904-job foundation-and-nine-module build, I used a fresh pinned `lake env lean --stdin` process importing only `GenericRigidity.Complementary`. Four explicit theorem-type examples compiled: the jet finrank formula for all n,q,s; genuine smooth realization at an arbitrary c for all coordinate orderings; reconstruction of an arbitrary bounded-degree polynomial after translation; and the finite-jet/full-assignment agreement identity for the formal metric entries. The latter opens both `GenericRigidity.Jets.Ordinary` and the unchanged `GenericRigidity.Jets.MetricPolynomial` and proves the agreement by function extensionality followed by `eval_metricJetPolynomial`. In the same process I printed axioms of the migrated exists_contDiff_realizing_jet_at, finite_graph_jet_iff and rename_metricJetPolynomial. All three returned only propext, Classical.choice and Quot.sound. This reviewer-run check exited 0 and used the rebuilt aggregate. I did not edit any Lean source or change a cache.

## Final fetch: records-only refresh

The 1946 implementation branch advanced from `7794e3850f926349770c6c008b3801dd0138f04f` to `87c5449f4af08d5688183ec377c5afdd568fab14`; its check branch is `8320ab9c75a18c8058acf40bcc79a7f04f89e544`. I compared changed session ownership, handoff and dispute/revocation records at these exact refs. The 1946 worker's own SESSION, TASK, HANDOFF and global event directory are unchanged between the old and new implementation refs. The imported foundation coordinator's updated SESSION/HANDOFF records its previously known foundation checkpoint `a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497`, main merge `53084a5a35f6f381ce21b4fe450ac3a037f0521d`, completed foundation stage, and continued independent complementary ownership. There were no changed classified dispute/revocation records. The check ref differs from the new implementation ref only in the entry import and a check script; no Danus records differ there.

No ownership change or new declaration-name dispute was recorded. The named-module collision between the external branches persists at the Git-tree level: 1946 still has Jets/Metric.lean, now blob `062f5a6afbc92f9c8e5e60c295b7466a87cbc2ed`, and 1941 retains its distinct blob for that path. The exhaustive no-intersection result above remains pinned to the earlier declaration inventories. This refresh was restricted to records and tree metadata; a new source-level inventory for the changed 1946 implementation was not run, so that stronger claim is not extended to its new SHA. No external code was reused, changed or compiled; our frozen namespaces and previous checked sources are unaffected.

## New-head source scan after the records refresh

I then performed the separately requested read-only declaration scan directly on the source returned by `git show` at both new 1946 heads: implementation `87c5449f4af08d5688183ec377c5afdd568fab14` and check `8320ab9c75a18c8058acf40bcc79a7f04f89e544`. With the same explicit, nonprivate declaration-name comparison as before, the relevant jet/scalar sources provide 46 distinct qualified names at each head; no such names have been added or removed relative to the earlier 1946 inventory. Each intersection with the 134 local names in the frozen seven jet/scalar modules is **empty**. I additionally scanned all .lean files below the external GenericRigidity/ directory except the common baseline ScalarWeights.lean, giving 90 distinct explicitly named declarations in that text scan at each head, also with empty intersection against the 134 local names. This enumerates qualified source declarations, not compiler-generated auxiliary constants.

The exact cross-external collision is still `GenericRigidity.Jets.metricJet` against the fixed 1941 branch, in the identically named Jets/Metric.lean module. The check head has the same mathematical files as the implementation head; the complete repo diff also shows the CI workflow in addition to the project entry import and check script discussed in the preceding project-scoped refresh. No mathematical code was imported or reused, no source was edited, and no combined-branch build was run. This extends the local-versus-1946 public-name result to the latest checked SHAs while retaining the original fixed snapshots.

## Final pre-publication refresh by root

The last fetch advanced the jet-bridges implementation to `dd31e2924b7a5c2cc4f8d8a454965b9aaf05bc61` and its validation branch to `b2d8f72fa4969dd8af21984c82b605708c89bb38`. Root read the complete changed SESSION/TASK/HANDOFF, SOURCE_EVIDENCE and three classified events, plus the exact Lean diff. The owner has now renamed `Jets/Metric.lean` to `Jets/MetricLeibniz.lean` and moved that module's declarations to `GenericRigidity.Jets.Leibniz`; this resolves its previously reported path/name collision with the 1941 branch. Our namespace migration is still needed for the independent 1941 jet/scalar declarations. No new dispute/revocation affects our fixed sources. External CI evidence is reported by that session only; no foreign code is incorporated or used as a new proof dependency here. A multi-branch combined import remains untested. Earlier fixed-ref reports are historical and remain unchanged.
