import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.List.Range

/-- A one-line permutation of the integers from `1` through `n`. -/
def PSWBruhatTarget.IsPerm (n : ℕ) (w : List ℕ) : Prop :=
  w.Perm (List.range' 1 n)

/-- The Young subgroup in (7.3), with the first `⌊n/2⌋` values forming its first block. -/
def PSWBruhatTarget.A (n : ℕ) (w : List ℕ) : Prop :=
  IsPerm n w ∧ (w.take (n / 2)).Perm (List.range' 1 (n / 2))

/-- The number of values at least `q` among the first `p` entries. -/
def PSWBruhatTarget.rank (w : List ℕ) (p q : ℕ) : ℕ :=
  ((w.take p).filter (fun v => decide (q ≤ v))).length

/-- Strong Bruhat order, expressed by the prefix rank criterion. -/
def PSWBruhatTarget.BruhatLE (n : ℕ) (x y : List ℕ) : Prop :=
  IsPerm n x ∧ IsPerm n y ∧ ∀ p q : ℕ, rank x p q ≤ rank y p q

/-- Reverse the positions and replace each value `v` by `n + 1 - v`. -/
def PSWBruhatTarget.RU (n : ℕ) (w : List ℕ) : List ℕ :=
  w.reverse.map (fun v => n + 1 - v)

def PSWBruhatTarget.swapPairs : List ℕ → List ℕ
  | a :: b :: t => b :: a :: swapPairs t
  | t => t

/-- Insert the new maximum at position `q`, then swap successive pairs in the old suffix. -/
def PSWBruhatTarget.inss (q : ℕ) (w : List ℕ) : List ℕ :=
  w.take (q - 1) ++ (w.length + 1) :: swapPairs (w.drop (q - 1))

/-- The four base values from (7.7). -/
def PSWBruhatTarget.f4 (w : List ℕ) : List ℕ :=
  if w = [1, 2, 3, 4] then [1, 2, 3, 4]
  else if w = [1, 2, 4, 3] then [1, 4, 3, 2]
  else if w = [2, 1, 3, 4] then [3, 2, 1, 4]
  else if w = [2, 1, 4, 3] then [3, 4, 1, 2]
  else w

/-- Algorithm 7.5, with the recursive step at size `m + 1` deleting the maximum first. -/
def PSWBruhatTarget.f : ℕ → List ℕ → List ℕ
  | 0 => id
  | m + 1 => fun w =>
      if m + 1 ≤ 4 then f4 w
      else
        let p := w.idxOf (m + 1) + 1
        let a := w.eraseIdx (p - 1)
        if m % 2 = 0 then inss (2 * (p - m / 2) - 1) (f m a)
        else inss (2 * (p - m / 2 - 1)) (RU m (f m (RU m a)))

/-- Pan–Skandera–Wang, Conjecture 7.8, over the domain of Algorithm 7.5. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ w : List ℕ, PSWBruhatTarget.A n w →
    PSWBruhatTarget.BruhatLE n w (PSWBruhatTarget.f n w)
