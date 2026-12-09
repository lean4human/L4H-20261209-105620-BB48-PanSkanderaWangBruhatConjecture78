-- trureturing-ref: 535a61d9363636db5c5fc9d172ae6101e76f057a
import Target
import D5.S3.Combinatorics.PanSkanderaWangBruhat

open D5.S3.Combinatorics.PanSkanderaWangBruhat

private theorem pswSwapPairs_eq : ∀ w : List ℕ, PSWBruhatTarget.swapPairs w = swapPairs w
  | [] => by simp only [PSWBruhatTarget.swapPairs, swapPairs]
  | [a] => by simp only [PSWBruhatTarget.swapPairs, swapPairs]
  | a :: b :: w => by
      simp only [PSWBruhatTarget.swapPairs, swapPairs, pswSwapPairs_eq w]

private theorem pswMap_eq (n : ℕ) (w : List ℕ) : PSWBruhatTarget.f n w = f n w := by
  induction n generalizing w with
  | zero => simp only [PSWBruhatTarget.f, f]
  | succ m ih =>
      simp only [PSWBruhatTarget.f, f, ih, PSWBruhatTarget.inss, inss, pswSwapPairs_eq]
      rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn w hw
  rw [pswMap_eq]
  exact result n hn w hw
