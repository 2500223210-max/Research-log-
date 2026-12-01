# Original primary residual as a model germ

Frozen source SHA-256 a6269cd078d81685f09e071836436b6dd140defe8be025a60723f0db1ace8816, built on ModelSpecialization 4ce2d9c4a4c1ab5fbd9744d57f8136a6eb4f893d93cfdb80012449a3485557be and PrimaryRowEquiv a1a047a6be9eb7031f9d181226e513f39075ad3c5c0aa31328435eca13540555. The source passed first elaboration with the fixed primary 833c2b9c16526a78200609a5dd4a2cb609429310 overlay.

A globally smooth local representative identifies the primary jet at x and every derivative word there. The single direction and the two-direction word [j,i] reproduce the first and second graph derivatives of the scalar representative, including repeated directions. The finite selector theorem identifies the actual primary eliminated residual on the open set U∩torus. Since ones lies in the torus, this gives equality of the two Rest-valued functions as germs at ones. Applying differential locality yields equivalence of vanishing through every finite order, including the paper's d=k+2 for s=k+4. No smoothness is assumed outside U. No generic rank-transfer claim.

Pinned commands from lean/ with Lean 4.36.0 on PATH, using the specializer owner's isolated fixed-source imports:

    lake env bash -c 'export LEAN_PATH=/tmp/sp-source:$LEAN_PATH; lean -j1 -o /tmp/sp-source/GenericRigidity/Algebra/PrimaryScalarGerm.olean GenericRigidity/Algebra/PrimaryScalarGerm.lean'
    lake env bash -c 'export LEAN_PATH=/tmp/sp-source:$LEAN_PATH; lean -j1 ../research/20261201-1945-36fe445b/primary-scalar-germ/Audit.lean'
    lake env bash -c 'export LEAN_PATH=/tmp/sp-source:$LEAN_PATH; lean -j1 ../research/20261201-1945-36fe445b/primary-scalar-germ/Edge.lean'

The compiled import audit covers all five declarations with only the standard three axioms. Edge.lean instantiates n=2, k=0, D=4, d=2. No source placeholders or warnings. Ordinary pinned lake target build is pending integration of the fixed primary files in the shared checkout.
