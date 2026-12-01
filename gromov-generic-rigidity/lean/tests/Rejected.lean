-- Intentionally invalid; excluded from the default Lake build target.
-- CI must reject this proof with a type mismatch.
 theorem rejected : False := by
  exact True.intro
