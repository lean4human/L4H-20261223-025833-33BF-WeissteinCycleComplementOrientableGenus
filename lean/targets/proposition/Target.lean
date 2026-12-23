import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Rat.Floor

def cycleCoEdge {n : ℕ} (i j : Fin n) : Prop :=
  i ≠ j ∧ (i.val + 1) % n ≠ j.val ∧ (j.val + 1) % n ≠ i.val

abbrev cycleCoArc (n : ℕ) := {d : Fin n × Fin n // cycleCoEdge d.1 d.2}

def cycleCoRotation (n : ℕ) (s : Fin n → Equiv.Perm (Fin n)) : Prop :=
  (∀ v u, ¬ cycleCoEdge v u → s v u = u) ∧
  ∀ v u w, cycleCoEdge v u → cycleCoEdge v w → (s v).SameCycle u w

noncomputable def cycleCoFaces (n : ℕ) (s : Fin n → Equiv.Perm (Fin n)) : ℕ :=
  Nat.card (Quot (fun d e : cycleCoArc n => e.val = (d.val.2, s d.val.2 d.val.1))) +
    Nat.card {v : Fin n // ∀ u : Fin n, ¬ cycleCoEdge v u}

def cycleCoRealizes (n g : ℕ) : Prop :=
  ∃ s : Fin n → Equiv.Perm (Fin n), cycleCoRotation n s ∧
    2 * (n : ℤ) - (Nat.card (cycleCoArc n) : ℤ) + 2 * (cycleCoFaces n s : ℤ) =
      4 * (Nat.card (Quot (@cycleCoEdge n)) : ℤ) - 4 * (g : ℤ)

def cycleCoMinimum (n g : ℕ) : Prop :=
  cycleCoRealizes n g ∧ ∀ h : ℕ, cycleCoRealizes n h → g ≤ h

def cycleCoEuler (n : ℕ) : ℤ := ⌈(((n : ℚ) ^ 2 - 9 * n + 12) / 12)⌉

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 8 ≤ n → ∃ g : ℕ, cycleCoMinimum n g ∧
    (g : ℤ) = if n = 10 then 3 else cycleCoEuler n
