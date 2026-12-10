import Mathlib

open scoped BigOperators

private noncomputable def bottleneckBinaryEntropy (p : ℝ) : ℝ :=
  -p * Real.logb 2 p - (1 - p) * Real.logb 2 (1 - p)

private noncomputable def bottleneckEntropyInverse (y : ℝ) :
    Set.Icc (0 : ℝ) (1 / 2 : ℝ) :=
  letI : Nonempty (Set.Icc (0 : ℝ) (1 / 2 : ℝ)) := ⟨⟨0, by norm_num⟩⟩
  Function.invFun (fun a : Set.Icc (0 : ℝ) (1 / 2 : ℝ) =>
    bottleneckBinaryEntropy a.val) y

private noncomputable def bottleneckSource (p : ℝ) (xy : Bool × Bool) : ℝ :=
  (if xy.1 = xy.2 then 1 - p else p) / 2

private noncomputable def bottleneckSymmetricChannel (a : Set.Icc (0 : ℝ) (1 / 2 : ℝ)) :
    Bool → PMF (Fin 2) :=
  let q : NNReal := ⟨a.val, a.property.1⟩
  have hq : q ≤ 1 := by
    change a.val ≤ 1
    linarith [a.property.2]
  fun x => (PMF.ofFintype (fun z : Bool => (↑(cond z q (1 - q)) : ENNReal))
    (by simp [hq])).map (fun z => if Bool.xor x z then (1 : Fin 2) else 0)

private noncomputable def bottleneckMutualInformation {A B : Type} [Fintype A] [Fintype B]
    (q : A × B → ℝ) : ℝ :=
  (∑ ab : A × B, q ab * Real.log
    (q ab / ((∑ b : B, q (ab.1, b)) * (∑ a : A, q (a, ab.2))))) / Real.log 2

private noncomputable def bottleneckRate {n : ℕ} (K : Bool → PMF (Fin n)) : ℝ :=
  bottleneckMutualInformation (fun xu : Bool × Fin n => (K xu.1 xu.2).toReal / 2)

private noncomputable def bottleneckOutputLaw {n m : ℕ} (p : ℝ)
    (K : Bool → PMF (Fin n)) (L : Bool → PMF (Fin m)) (uv : Fin n × Fin m) : ℝ :=
  ∑ x : Bool, ∑ y : Bool,
    bottleneckSource p (x, y) * (K x uv.1).toReal * (L y uv.2).toReal

private noncomputable def bottleneckObjective {n m : ℕ} (p : ℝ)
    (K : Bool → PMF (Fin n)) (L : Bool → PMF (Fin m)) : ℝ :=
  bottleneckMutualInformation (bottleneckOutputLaw p K L)

private noncomputable def bottleneckOptimum (Cu Cv p : ℝ) : EReal :=
  sSup {r | ∃ (n m : ℕ) (K : Bool → PMF (Fin n)) (L : Bool → PMF (Fin m)),
    bottleneckRate K ≤ Cu ∧ bottleneckRate L ≤ Cv ∧
    r = (bottleneckObjective p K L : EReal)}

def wishpool_target_prop : Prop :=
  ∀ Cu : ℝ, 0 ≤ Cu → Cu ≤ 1 →
    ∀ Cv : ℝ, 0 ≤ Cv → Cv ≤ 1 →
      let α := bottleneckEntropyInverse (1 - Cu)
      let β := bottleneckEntropyInverse (1 - Cv)
      bottleneckBinaryEntropy α.val = 1 - Cu ∧
      bottleneckBinaryEntropy β.val = 1 - Cv ∧
      ∃ θ : ℝ, 0 ≤ θ ∧ θ < 1 / 2 ∧
        ∀ p : ℝ, 0 ≤ p → p ≤ 1 / 2 → θ < p →
          bottleneckRate (bottleneckSymmetricChannel α) ≤ Cu ∧
          bottleneckRate (bottleneckSymmetricChannel β) ≤ Cv ∧
          bottleneckOptimum Cu Cv p =
            (bottleneckObjective p (bottleneckSymmetricChannel α)
              (bottleneckSymmetricChannel β) : EReal)
