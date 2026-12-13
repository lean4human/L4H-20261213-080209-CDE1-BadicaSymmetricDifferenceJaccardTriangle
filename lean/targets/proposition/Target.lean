import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (L : Type) [Lattice L] [OrderBot L] [DecidableEq L] (f : L → ℝ),
    let ComplementChoice := (a u : L) → a ≤ u → L
    let admissible (choose : ComplementChoice) : Prop :=
      ∀ (a u : L) (h : a ≤ u),
        choose a u h ≤ u ∧ a ⊓ choose a u h = ⊥ ∧ a ⊔ choose a u h = u
    let differenceAt (choose : ComplementChoice) (a b u : L) (h : a ⊔ b ≤ u) : L :=
      a ⊓ choose b u (le_sup_right.trans h)
    let upperBoundIndependent (choose : ComplementChoice) : Prop :=
      ∀ (a b u v : L) (hu : a ⊔ b ≤ u) (hv : a ⊔ b ≤ v),
        differenceAt choose a b u hu = differenceAt choose a b v hv
    let symmDiffAt (choose : ComplementChoice) (a b u : L) (h : a ⊔ b ≤ u) : L :=
      differenceAt choose a b u h ⊔ differenceAt choose b a u (sup_comm a b ▸ h)
    let distanceAt (choose : ComplementChoice) (a b u : L) (h : a ⊔ b ≤ u) : ℝ :=
      if a = ⊥ ∧ b = ⊥ then 0 else f (symmDiffAt choose a b u h) / f (a ⊔ b)
    (∀ x : L, 0 ≤ f x) →
    (∀ x : L, x ≠ ⊥ → 0 < f x) →
    Monotone f →
    (∀ x y : L, f (x ⊔ y) + f (x ⊓ y) ≤ f x + f y) →
    f ⊥ = 0 →
    (∃ choose : ComplementChoice, admissible choose ∧ upperBoundIndependent choose) →
    ∃ choose : ComplementChoice, admissible choose ∧ upperBoundIndependent choose ∧
      ∀ (a b c u v w : L) (hab : a ⊔ b ≤ u) (hbc : b ⊔ c ≤ v) (hac : a ⊔ c ≤ w),
        distanceAt choose a c w hac ≤
          distanceAt choose a b u hab + distanceAt choose b c v hbc
