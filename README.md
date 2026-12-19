# Erdős–Tuza #811 · Rainbow six-cycles

**Partial results, 19 December 2026.** The two original research files are preserved. Read [the audit](AUDIT.md) before using their claims. The [maintained catalogue](https://github.com/teorth/erdosproblems/blob/791faabe620c9ef294e31eca0102e7dc3cbbac15/data/problems.yaml) records #811 as open. The general question asks for a classification of target graphs. The [Clemen–Wagner counterexamples](https://doi.org/10.37236/11965) concern four-cliques. This project studies the six-cycle case.

## Reproduce

With Lean 4.36.0 and Python 3, run from this directory.

```sh
lake build
python enumerate811.py
```

The Lean project uses only the bundled libraries. Each main result prints its axiom dependencies. The Python computation is separate from Lean.

| File | Machine-checked scope |
|---|---|
| [Bowtie.lean](Bowtie.lean) | Balanced colorings, simple rainbow cycles, statement of the open problem, unique bowtie center and fourth-power bound per ordered color assignment |
| [Mantel.lean](Mantel.lean) | Regular graph neighborhood averaging, exact cut counts, odd-cut lower bound |
| [Bridge.lean](Bridge.lean) | Three distinct color classes form a regular union, yielding the neighborhood theorem directly from balance |
| [Walk.lean](Walk.lean) | Three-step inclusion-exclusion, exact marginal specialization, numerical surplus under explicit estimates |
| [Reduction.lean](Reduction.lean) | Finite conditional reduction with the threshold and error budget proved |

The final theorem has type

```lean
Erdos811.SparseTriple → Erdos811.Completion → Erdos811.C6Question
```

Both inputs remain proof obligations. There is no Lean proof here of graphon uniqueness, the compactness passage, or the full extension argument. The graphon conjecture is a sufficient route to the first input. Its necessity is unknown. The second input has a proposed elementary proof in the audit. No unconditional solution is claimed.
