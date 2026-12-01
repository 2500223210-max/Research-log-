# Fixed general-target candidate and CI delta

Fetched refs: main 33b5523dc4709e2c9c72c82eea97a9a23e98461c, coordinator 289a7aaf26e0fe5b9e59b5456ba1221e4743fd4d, owner 57fa1d062a20f2a830e5b8b7840301bcd569b64a, integrated validation branch aa6ab8886b787f918e81f3fd9cf4bbb1be43c164. The owner's verification event advanced the local/Whitney checkpoint, with no worker revocation file found. Its SESSION/TASK still reserve coordinator ownership of the common specification. The handoff explicitly leaves the exact localized prime quotient and global assembly for integrated validation.

| Commit | Push run / job | Directly observed result |
|---|---|---|
| 4b2e22a52b59afe77c7981680db37ac854abbcd5 | 46665638874 / 142706691245 | Failed build. Decoded log reports CriticalJetClosure.lean:93:10 and 65:0 deterministic WHNF timeouts at one million heartbeats. The four earlier PolynomialJetAvoidance diagnostics do not occur in this failure. |
| 2cd6a61e46f85c130e36461e31b4e01d7efbb174 | 46666896168 / 142711214600 | Failed build after extracting LocalizedJetCoordinates.lean; decoded log reports a deterministic WHNF timeout at 72:0, budget 200000. |
| a1f322ceead7db14cbfa218beaee2523a78dbddf | 46666978241 / 142711500009 | Verified successful separate local/Whitney checkpoint. Owner reports 6502 build jobs and 2420 audited declarations in 149 modules. This run used its own entry. |
| aa6ab8886b787f918e81f3fd9cf4bbb1be43c164 | 46667831121 / 142714545841 | Push run and job initially in progress. See latest observation below. |

The aa6ab88 changes from 2cd6a61 are confined to Exceptional/CriticalJetClosure.lean (Git blob 72d06223dd9d6ec8a10f85e585ca77e331b06ac3) and Exceptional/LocalizedJetCoordinates.lean (7fa5e11947be92b9cbde93bc9da61c69ce53fcc1). The latter sets 1500000 local heartbeats and changes backward-defeq transparency. The assembly is blob 436195c51b81701d8c91f3f68066ca2c5fc70ffe. Interpret logs per SHA; the new edit alone does not prove that either the quotient or the assembly compiled.

At both aa6ab88 and owner57fa1d0, GraphResidualWitness, JetMatching and JetMotion retain the exact three candidate blobs recorded in INTEGRATION_CONFLICTS.md. Their three confirmed declarations still collide with primary37. An isolated green run would not resolve that integration conflict. Retain the existing compiled primary pipeline; joint import requires namespace reconciliation and, where the mathematical APIs are linked, explicit ordered-to-symmetric mixed-row transport.

Final observation: GitHub run 46667831121 completed with failure (provider updated_at 2026-12-01T14:32:43Z). Decoded job log 142714545841 reports target 6498/6510, GenericRigidity.Exceptional.LocalizedJetCoordinates, line 74:0, deterministic timeout at whnf, maximum 1500000 heartbeats reached. Thus raising the budget from 200000 to 1500000 and changing transparency did not clear this declaration in pinned CI. The global entry and final axiom audit have no successful witness at this SHA. This is a concrete elaboration blocker; the log does not establish failure of the mathematical quotient statement.
