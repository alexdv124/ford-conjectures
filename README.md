# Ford’s conjectures 8.23 and 8.24 in Lean 4

[Original questions, §8.10, p. 103](https://ford126.web.illinois.edu/lectnotes_2025.pdf#page=107) · [Lean statements](Statements.md) · [Verification](#verify-the-proof)

The two questions in Kevin Ford’s *Anatomy of Integers and Random Permutations* ask how often a given multiplicity occurs. The first counts divisors in an interval. The second counts cells containing the same value.

## 8.23 · Exactly $r$ divisors

Let $H(x,y,2y)$ count positive integers up to $x$ having at least one divisor in $(y,2y]$. Let $H_r$ count those having exactly $r$ such divisors.

For every fixed integer $r\ge1$, there exist constants $c_r>0$ and $y_r\ge2$ such that

$$
H_r(x,y,2y)\ge c_r H(x,y,2y)
\qquad (y_r\le y\le\sqrt{x}).
$$

The bound includes $y=\sqrt x$. The [formal statement](Ford823.lean#L21827) expands both finite counts. The lower bound constructs integers with a controlled list of divisors. The proof of `Window.FordInterval.Frame.exact_hits` excludes additional hits.

## 8.24 · Exactly two cells

Let $A_N$ count distinct values in the $N\times N$ multiplication table and $B_j(N)$ count those occurring in exactly $j$ ordered cells. For example, 70 occurs twice in the $10\times10$ table, at $(7,10)$ and $(10,7)$. It contributes one to both $A_{10}$ and $B_2(10)$.

The [formal statement](Ford824.lean#L20284) uses $N=\lfloor\sqrt x\rfloor$ as in Ford’s question. The proof gives a stronger result. For every fixed integer $r\ge1$ there is a $c_r>0$ such that for all sufficiently large $N$,

$$
B_{2r}(N)\ge c_r A_N.
$$

The [even multiplicity bound](Ford824.lean#L20267) includes the conjecture at $r=1$. The [fraction of values with any odd multiplicity](Ford824.lean#L20362) tends to zero. The positive lower bounds may depend on $r$ and do not assert convergence of the individual fractions.

## Files

[Ford823.lean](Ford823.lean) and [Ford824.lean](Ford824.lean) are self-contained relative to mathlib. They share some definitions and proof material. Check them as separate compilation units. Each file ends with the axiom checks for its own result. The recorded logs also mention earlier modular builds, which are unnecessary for these files.

For mathematical background see [Ford’s paper on integers with a divisor in a given interval](https://arxiv.org/abs/math/0401223). This repository makes no claim of priority.

## Verify the proof

Install Git and [elan](https://github.com/leanprover/elan). Run the following in a shell on Linux, macOS or WSL.

```sh
git clone https://github.com/alexdv124/ford-conjectures.git
cd ford-conjectures
sh verify.sh
```

The script uses the pinned [Lean toolchain](lean-toolchain) and [mathlib revision](lakefile.toml). It fetches the required cache, checks each proof with warnings treated as errors and replays its declarations in a fresh Lean process. The last step uses the same Lean kernel. The main axiom report must list only `propext`, `Classical.choice` and `Quot.sound`.

Recorded checks for the standalone sources include their SHA-256 digests. [ford823-check.txt](ford823-check.txt) · [ford824-check.txt](ford824-check.txt).

The [GitHub Actions workflow](.github/workflows/verify.yml) can also be launched manually from the Actions tab.

## Review

This project grew out of AI-assisted mathematical research using OpenAI Codex. The precise Lean declarations determine the scope of the result. Independent checks of the statements and references to prior work are welcome.
