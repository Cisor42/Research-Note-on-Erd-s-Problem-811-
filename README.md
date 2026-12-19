# Erdős–Tuza #811 · Rainbow six-cycles

**Partial results, 20 December 2026.** The two original research files are preserved. Read [the audit](AUDIT.md) before using their claims. The [maintained catalogue](https://github.com/teorth/erdosproblems/blob/791faabe620c9ef294e31eca0102e7dc3cbbac15/data/problems.yaml) records #811 as open. The general question asks for a classification of target graphs. The [Clemen–Wagner counterexamples](https://doi.org/10.37236/11965) concern four-cliques. This project studies the six-cycle case.

## Current research status

Read the [revised English manuscript](REVISED.md) alongside the audit. Sections 1–5 cover the corrected finite proof, local identities, a proposed isolated-color argument, the four-color proof and the double enumeration. Section 7 states the current target. The isolated-color proof passed independent mathematical review under global absence. It remains a paper proof. [Exact certificates](CERTIFICATES.md) establish the four-color lower bound and the six-step trace dimensions. Graphon formalization, numerical optimization and broad impossibility claims remain deferred. The Python enumeration checks the exact model set twice and remains separate from Lean.

## Reproduce

With Lean 4.36.0 and Python 3, run from this directory.

```sh
lake build
python enumerate811.py
python four.py
python trace_rank.py
```

The Lean project uses only the bundled libraries. Each main result prints its axiom dependencies. The Python computation is separate from Lean.

| File | Machine-checked scope |
|---|---|
| [Bowtie.lean](Bowtie.lean) | Balanced colorings, simple rainbow cycles, statement of the open problem, unique bowtie center and fourth-power bound per ordered color assignment |
| [Mantel.lean](Mantel.lean) | Regular graph neighborhood averaging, exact cut counts, odd-cut lower bound |
| [Bridge.lean](Bridge.lean) | Three distinct color classes form a regular union, yielding the neighborhood theorem directly from balance |
| [Walk.lean](Walk.lean) | Three-step inclusion-exclusion, exact marginal specialization, numerical surplus under explicit estimates |
| [Reduction.lean](Reduction.lean) | Finite conditional reduction with the threshold and error budget proved |
| [Common.lean](Common.lean), [Cut.lean](Cut.lean) | Ordered pair counts, optimizing the cut and extracting a misplaced edge |
| [Spokes.lean](Spokes.lean), [Select.lean](Select.lean) | Distinct spoke colors, typical endpoints and a dense color class |
| [Mono.lean](Mono.lean), [Path.lean](Path.lean) | Many monochromatic walks between distinct endpoints and a rainbow path |
| [Completion.lean](Completion.lean) | Theorem 2.2, an explicit triangle floor, and the remaining implication |
| [Local.lean](Local.lean) | Discrete reachability capacity and link counting under explicit hypotheses |
| [Threshold.lean](Threshold.lean) | A single fixed precision suffices for the six-cycle case |

## What is proved

For $n\ge 10^{30}$, take any cut and any three colors S in a balanced six-coloring. If the **ordered** count of S-edges internal to either side, summed over both sides, is at most $n^2/10^{30}$, then there is a simple rainbow six-cycle. This implies the manuscript's Theorem 2.2 with $\delta=1/(2\cdot10^{30})$, since its error count includes all internal S-edges counted once. The constants are conservative.

The following are checked by Lean.

```lean
Near811.completion  : Erdos811.Completion
Near811.from_sparse : Erdos811.SparseTriple → Erdos811.C6Question
```

Near811.triangle_floor further shows that for $n\ge 10^{31}$, every three-color union in a counterexample has more than $n^3/10^{30}$ ordered triangles. Thus even a single sufficiently strong sparsity bound would suffice. The existence of such a sparse triple remains open. Graphon uniqueness and the compactness passage have not been formalized.

## Stage B checkpoint

[Mixed-kernel rigidity](RIGIDITY.md) gives a paper proof of the uniform cut classification for weights bounded by one third and rules out a small neighborhood of minimum concentration for counterexample limits. [Section 8 of the revision](REVISED.md) corrects the global Class 3 link and distance data. Remaining work includes high-concentration kernels. No general proof of OneThreshold has been obtained.

[Support classification](SUPPORT.md) covers arbitrary real mixtures on up to eight equal blocks or seven arbitrarily weighted blocks. It has a separate SAT proof checker and reproduction instructions.

[Finite abelian subcase](CAYLEY.md) proves the cut conclusion when the period quotient has order not divisible by six. This concerns translation-invariant kernels, allowing fractional weights.
