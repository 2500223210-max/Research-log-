# Independent default-entry consumer of the full theorem

Primary evidence: unmodified owner commit `dc246270d876ee35706cf3fa43d4a02ad2c0ceb0`, isolated Lake project `/tmp/isolated-59-lake`, Lean 4.36.0. I checked that these four local source blobs equal the fixed upstream tree:

| Source | Git blob |
|---|---|
| GenericRigidity.lean | 260d47e03c7c3e2c1b24e0b8ea4f4ea2d3cecbba |
| GenericRigidity/GenericMetricRigidity.lean | e6ec66075cc48281e632e1fc48a30c806d21a402 |
| GenericRigidity/Statement.lean | 0156580830ed833621c9f3d50cea21e72ab02276 |
| GenericRigidity/Global/PolynomialMotion.lean | 44408db954faf598c19c9cc47e3e84af96582801 |

FullConsumer.lean imports only `GenericRigidity`. The original expanded strong Whitney specification and all three applications remain unchanged. The main theorem is used directly for all admissible n,q and source manifolds, for the noncompact Euclidean plane with n=q=2, and for every admissible empty source. It yields an open dense set and, for each member and each smooth comparison map having the same pullback, one orthogonal transformation and translation valid on the entire source.

With d the absolute directory containing this report, independently executed from the isolated Lake project:

```sh
lake env lean --root="$d" -j1 -o /tmp/full-consumer-default-dc.olean "$d/FullConsumer.lean"
```

Exit 0, with a 77,168-byte consumer olean. FullConsumer.log records the general theorem type and the axioms of the main theorem and each application. Each lists exactly propext, Classical.choice and Quot.sound. Consumer SHA-256 `ef2f1ad60ed9cf9e84a392a20240fcf5b501b4b121321d894f95a76cefc614fb`. Log SHA-256 `fc1fda2cb855e5b5350a495933c486e5ba7cf0d856c008c9910a1ae5d86e81b7`. The owner's separate isolated build and audit logs report success for 6512 jobs and 2461 declarations across 153 project modules.

The earlier candidate 59a71cc plus one local patch is recorded in FULL_CONSUMER_59_PATCH.md and FullConsumer_59_patch.log. Restoring the old first line reproduces the older consumer SHA-256 98f1abb44ccaf0490d1e7ec7f9f73c5f24605ca23fe9cc8ea858925ddcfc2bb9.
