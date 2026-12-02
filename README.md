# Integral Domains with Prescribed Maximal Comaximal Division-Chain Length (MathOverflow 390312)

Unconditional Lean 4 affirmative resolution of
[MathOverflow question 390312](https://mathoverflow.net/questions/390312) (*"Rings with terminating
division chains of a given length"*, posed by Pace P. Nielsen in April 2021, motivated by
Khurana–Mary–Nielsen, *J. Pure Appl. Algebra* **227** (2023), Paper No. 107427), accompanied by a
standalone AMS LaTeX paper.

## Main Results

For elements $a, b$ of a commutative integral domain $R$, a *division chain* with quotient sequence
$s_1, s_2, \dots \in R$ is given by $r_{-1} = a$, $r_0 = b$, and $r_k = r_{k-1} s_k + r_{k-2}$
($k \ge 1$), formalized via `rem a b s k` $= r_{k-1}$ and `TermBy a b m` ($r_m = 0$). For every
$n = d + 3 \ge 3$, iterating countable directed colimits of the universal length-$n$ chain
extensions

$$E_d(R; a, b) = R[X_0, \dots, X_d]\!\left[\frac{1 - r_d}{r_{d+1}}\right] \subseteq \mathrm{Frac}\bigl(R[X_0, \dots, X_d]\bigr)$$

starting from $\mathbb{Q}[X]$ with the continuant pair $(q_{n+1}, q_n)$ yields a countable
characteristic-zero $\mathbb{Q}$-algebra integral domain $R$ with unit group
$R^\times = \mathbb{Q}^\times$. Non-shortening of shorter chains for comaximal pairs is proved by a
length-lowering specialization induction $k \mapsto k - 2$ combined with a $2 \times 2$ step-matrix
block collapse on maximal $r_{d+1}$-pole-order plateaus. Uniformly across every universe `Type u`,
we prove:

1. **`Mathoverflow390312.mathoverflow_390312`**: For every integer $n > 5$, there exists a
   commutative integral domain $R$ in which every comaximal pair $(a, b)$ satisfies `TermBy a b m`
   for some $m \le n$, while some comaximal pair $(a_*, b_*)$ satisfies `¬ TermBy a_* b_* m` for all
   $m < n$.
2. **`Mathoverflow390312.mathoverflow_390312_all_pos`**: For every integer $n \ge 1$, there exists a
   commutative integral domain $R$ satisfying the same sharp bound and, in addition, admitting for
   every comaximal pair $(a, b)$ with $b \ne 0$ a strict terminating division chain of exact length
   $n$ ($r_n = 0$ and $r_i \ne 0$ for all $0 \le i < n$).

Both theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) over 14
fine-grained, non-deprecated Mathlib imports.

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (44 lines).
- `Solution.lean` — re-exports `Mathoverflow390312` for mechanical verification by `lake comparator`.
- `Mathoverflow390312.lean` — complete self-contained Lean 4 proof (3,201 lines).
- `paper/mathoverflow_390312.tex`, `paper/mathoverflow_390312.pdf` — standalone 12-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification.
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
