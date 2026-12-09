import Mathlib.GroupTheory.Nilpotent

/-- A group structure on a finite carrier. -/
structure DasPropertyD.FiniteGroup where
  carrier : Type
  group : Group carrier
  finite : Finite carrier

instance DasPropertyD.FiniteGroup.groupInstance
    (G : DasPropertyD.FiniteGroup) : Group G.carrier := G.group

instance DasPropertyD.FiniteGroup.finiteInstance
    (G : DasPropertyD.FiniteGroup) : Finite G.carrier := G.finite

/-- Property D says that the order determines a normal subgroup. -/
def DasPropertyD.Holds (G : Type) [Group G] : Prop :=
  ∀ U V : Subgroup G, U.Normal → V.Normal → Nat.card U = Nat.card V → U = V

/-- Das's Problem 7.1, the sufficiency direction. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    (∃ H : DasPropertyD.FiniteGroup, Nat.card H.carrier = n ∧
      ¬ Group.IsNilpotent H.carrier) →
    ∃ G : DasPropertyD.FiniteGroup,
      Nat.card G.carrier = n ∧ ¬ IsCyclic G.carrier ∧ DasPropertyD.Holds G.carrier
