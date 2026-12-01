# Independent public scalar theorem consumer

Reviewed assembly SHA-256 `cd34b2c1200527d3d6dc37697297e3095363bde6e11d0e659e797e62d42282e0`, with tuple-jet openness source `3fc8d94719aec21464037c33e01026611cca0c6d0d300727ae3502417a35a529`. Root reported a clean 6037-job target build. Independently executed from the pinned project directory:

```sh
lake env lean ../research/20261201-1945-36fe445b/scalar-generic-consumer/Consumer.lean
```

Exit 0. Consumer.log records the actual public type and four axiom lists. The main theorem and all three direct consumers depend on exactly propext, Classical.choice, and Quot.sound. The single import supplied the public declaration and all the types used to spell out the statement.

The expanded predicate selects Whitney.strongTopology on the exact smooth mapping space, quantifies an open dense subset there, and checks every smooth comparison map for each selected map. Its conclusion chooses one linear isometry and one translation before quantifying source points. The general test derives the target inequality from n ≥ 2. The other two tests directly specialize the public theorem to the noncompact Euclidean plane and to an empty admissible two-dimensional-model source. None uses the separate empty-source lemma. The proof signature introduces no nonemptiness, compactness, rank, jet, or chosen-cover hypothesis.

Relative to the draft reviewed in REVIEW_SCALAR_ASSEMBLY_DENSE.md, the final proof types the supported-perturbation subset explicitly. It converts blockwise jet avoidance to derivative-tuple membership via the previously proved equivalence and preserves equality outside the outer block. Applying monotonicity of closure then yields precisely the set required by local-to-global density. The anonymous local bindings resolve the designated strong topology and countability instance. These changes preserve the same topology, comparison quantifiers, and chart-cover proof. This verifies the q = 1 specialization. Higher target dimensions are outside this consumer.
