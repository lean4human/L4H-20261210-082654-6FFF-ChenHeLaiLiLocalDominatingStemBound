import Mathlib

open Finset
open scoped BigOperators

def ChenHeLaiLiStem.IsDominating {V : Type*} (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ x, x ∈ S ∨ ∃ y ∈ S, G.Adj x y

noncomputable def ChenHeLaiLiStem.domSets {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact univ.powerset.filter (fun S => ChenHeLaiLiStem.IsDominating G (S : Set V))

noncomputable def ChenHeLaiLiStem.domSetsAt {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (v : V) : Finset (Finset V) := by
  classical
  exact (ChenHeLaiLiStem.domSets G).filter (fun S => v ∈ S)

noncomputable def ChenHeLaiLiStem.familyAverage {V : Type*}
    (F : Finset (Finset V)) : ℚ :=
  (∑ S ∈ F, (S.card : ℚ)) / F.card

noncomputable def ChenHeLaiLiStem.avdAt {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (v : V) : ℚ :=
  ChenHeLaiLiStem.familyAverage (ChenHeLaiLiStem.domSetsAt G v)

noncomputable def ChenHeLaiLiStem.Leaf {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (v : V) : Prop := by
  classical
  exact G.degree v = 1

noncomputable def ChenHeLaiLiStem.leafNeighbors {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (v : V) : Finset V := by
  classical
  exact univ.filter (fun x => G.Adj v x ∧ ChenHeLaiLiStem.Leaf G x)

noncomputable def ChenHeLaiLiStem.leafCount {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (v : V) : ℕ :=
  (ChenHeLaiLiStem.leafNeighbors G v).card

def ChenHeLaiLiStem.StarLike {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : Prop :=
  ∀ x, ChenHeLaiLiStem.Leaf G x ∨
    ChenHeLaiLiStem.leafCount G x = 1 ∨ ChenHeLaiLiStem.leafCount G x = 2

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (v : V) (l : ℕ), 2 ≤ Fintype.card V → (∀ x, 0 < G.degree x) →
      ChenHeLaiLiStem.leafCount G v = l → 1 ≤ l →
      ChenHeLaiLiStem.avdAt G v ≤ (4 * (Fintype.card V : ℚ) + 1) / 6 ∧
        (ChenHeLaiLiStem.avdAt G v = (4 * (Fintype.card V : ℚ) + 1) / 6 ↔
          l = 1 ∧ ChenHeLaiLiStem.StarLike G)
