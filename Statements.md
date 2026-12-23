# Selected Lean declarations

These excerpts show the statements in their original notation. The complete files contain the surrounding namespaces, variables and proofs.

## ford_8_23

[Ford823.lean, line 21827](Ford823.lean#L21827)

```lean
theorem ford_8_23 (r : ℕ) (hr : 0 < r) :
    ∃ c y₀ : ℝ, 0 < c ∧ 2 ≤ y₀ ∧ ∀ x y : ℝ, y₀ ≤ y → y ≤ Real.sqrt x →
      c * (((Ioc 0 ⌊x⌋₊).filter fun n => ∃ d : ℕ,
        d ∣ n ∧ y < (d:ℝ) ∧ (d:ℝ) ≤ 2*y).card:ℝ) ≤
      (((Ioc 0 ⌊x⌋₊).filter fun n =>
        (n.divisors.filter fun d : ℕ => y < (d:ℝ) ∧ (d:ℝ) ≤ 2*y).card = r).card:ℝ)
```

## ford_8_24

[Ford824.lean, line 20284](Ford824.lean#L20284)

```lean
theorem ford_8_24 :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ᶠ x : ℝ in atTop,
      let N := ⌊√x⌋₊
      let tableCells := Ioc 0 N ×ˢ Ioc 0 N
      let values := tableCells.image (fun z => z.1*z.2)
      ρ*values.card ≤
        ((values.filter (fun m => (tableCells.filter (fun z => z.1*z.2 = m)).card = 2)).card:ℝ)
```

## even_fraction

[Ford824.lean, line 20267](Ford824.lean#L20267)

```lean
theorem even_fraction (hr : 0 < r) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ᶠ N : ℕ in atTop,
      ρ*(products N).card ≤ ((multiplicity N (2*r)).card:ℝ)
```

## odd_limit

[Ford824.lean, line 20362](Ford824.lean#L20362)

```lean
theorem odd_limit :
    Tendsto (fun N => ((oddValues N).card:ℝ)/(products N).card) atTop (nhds 0)
```
