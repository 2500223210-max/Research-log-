# JetAmbientDimension v1

valueFirstJetEmbedding (n s : ℕ) : Option (Fin n) ↪ JetIndex n (s+1) sends none to 0 and some i to single i 1. For q>0, n+1 ≤ Fintype.card (Fin q × JetIndex n (s+1)) is nextJet_card_ge_succ n s hq. The cardinal version nextJet_incidence_lt_card n s hq and the binomial version nextJet_incidence_lt_ambient n s hq give n + (D-(n+1)) < D. The group can apply finrank_ordinaryJet to rewrite the actual jet-parameter finrank as D.
