import Aesop
import Batteries

/-!
# Syllogisms / 2026.12.09

These examples model a classical human-to-mortal deduction and a four-step
categorical chain. The final theorem passes its premises explicitly instead
of relying on named background axioms.
-/

namespace Syllogisms

inductive Person where
  | socrates
  | plato
  deriving DecidableEq

-- These predicates and facts are background premises for the first example.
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

-- Aesop combines Socrates' premise with the registered universal rule.
theorem socratesIsMortal : Mortal .socrates := by
  aesop

-- Aesop repeatedly instantiates each universal implication in the chain.
theorem categoricalChain (A B C D : Person → Prop) (person : Person)
    (hAB : ∀ x, A x → B x) (hBC : ∀ x, B x → C x)
    (hCD : ∀ x, C x → D x) (hA : A person) : D person := by
  aesop

-- Unlike the first proof, this theorem receives every premise as an argument.
theorem parameterizedSyllogism (person : Person)
    (human : Human person) (mortality : ∀ x, Human x → Mortal x) :
    Mortal person := by
  aesop

-- Audit the background axioms used by each formulation.
#print axioms socratesIsMortal
#print axioms categoricalChain

end Syllogisms
