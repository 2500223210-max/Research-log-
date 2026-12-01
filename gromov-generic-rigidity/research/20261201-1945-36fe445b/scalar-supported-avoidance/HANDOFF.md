# Strong approximation on one compact chart block

Frozen source SHA-256 2ffd40dbab09920216574542f03b133a5c39390db22db4d744606742ea922996. dense_block_parameters applies the scalar second-order coefficient-space density result on the open coordinate chart target, transported by the standard finite ℓ² isomorphism. The sole scalar component reconstructs every Fin 1-valued coordinate map. The compact perturbation formula identifies the primary jet at each block point with that of the plain polynomial perturbation. The conclusion uses exactly chartScalarJet from Global/ScalarJetRigidity.

exists_supported_small meets a given positive coefficient norm bound and a neighborhood for the actual strongTopology on bundled maps simultaneously. It intersects the ball with the neighborhood preimage under the known strongly continuous Taylor family and uses density at parameter 0. The perturbed map agrees with the reference off the selected outer chart region. mem_closure_supported constructs the actual cutoff family under the coordinator's T2, second-countability and smooth manifold hypotheses. Only one block is constrained. Applying the global locally-finite approximation theorem also requires openness and germ invariance of every block condition.

Pinned Lean 4.36.0 commands from lean/:

    lake build GenericRigidity.Jets.ScalarSupportedAvoidance
    lake env lean -j1 ../research/20261201-1945-36fe445b/scalar-supported-avoidance/Audit.lean

The normal target build passed with 5975 jobs and no warnings. The neighborhood statement uses the explicit @nhds strongTopology expression: bracketed nhds notation in this setting would denote a within-filter instead. See build.log and Audit.txt.

The final three-name audit exited zero using the pinned lean -j1 directly with LEAN_PATH assembled from the project's .lake/build/lib/lean and the corresponding package build directories. The initial lake env invocation was interrupted under concurrent full-build load. All three declarations depend exactly on propext, Classical.choice and Quot.sound; the completed Audit.txt contains the output.
