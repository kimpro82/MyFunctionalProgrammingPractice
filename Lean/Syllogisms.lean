import Aesop
import Batteries

/-!
# Classical and multi-step syllogisms

The first example uses named axioms as background premises; the second keeps
all premises explicit as theorem parameters.
-/

namespace Syllogisms

inductive Person where
  | socrates
  | plato
  deriving DecidableEq

axiom Human : Person → Prop
axiom Mortal : Person → Prop

axiom socratesIsHuman : Human .socrates
axiom allHumansAreMortal : ∀ person, Human person → Mortal person

@[aesop safe]
theorem socratesHumanPremise : Human .socrates := socratesIsHuman

@[aesop safe]
theorem universalMortalityRule {person} (human : Human person) :
    Mortal person :=
  allHumansAreMortal person human

theorem socratesIsMortal : Mortal .socrates := by
  aesop

-- A four-link universal chain is solved by repeatedly instantiating implications.
theorem categoricalChain (A B C D : Person → Prop) (person : Person)
    (hAB : ∀ x, A x → B x) (hBC : ∀ x, B x → C x)
    (hCD : ∀ x, C x → D x) (hA : A person) : D person := by
  aesop?

-- Unlike the first proof, this version records every premise in its interface.
theorem parameterizedSyllogism (person : Person)
    (human : Human person) (mortality : ∀ x, Human x → Mortal x) :
    Mortal person := by
  aesop

#print axioms socratesIsMortal
#print axioms categoricalChain

end Syllogisms
