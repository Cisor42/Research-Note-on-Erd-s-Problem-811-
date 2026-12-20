# Extension to compact metrizable abelian difference graphons

The theorem in ABELIAN.md holds with Haar probability on a compact
metrizable abelian group and with all support conclusions modulo null
sets. Here are details addressing the passage from sums to densities.

The Fourier argument is unchanged. The inversion at zero for the sixfold
convolution holds because two L² factors give a continuous convolution
with absolutely summable Fourier series by Cauchy–Schwarz. The dual is
countable. Write h=1/2 for Haar measure of H.

Suppose there is positive wrong-side mass of colour i. Choose the five
majority positivity sets and the one wrong-side positivity set. Use
even representatives. Choose symmetric open neighbourhoods shrinking
to zero, with normalized indicators as an approximate identity.
Convolutions of the six set indicators with these converge in L¹ by
translation continuity. Pass to one subsequence giving pointwise
convergence almost everywhere for all six (choose summable L¹ errors).
Retain only points in the respective sets where the averages tend to
one. These retained sets are still symmetric and have full relative
measure. For any two such points a,b from distinct sets, the convolution
of the corresponding weight functions restricted to their sides is
strictly positive at a+b: for a positive measure of small shifts z both
a+z and b−z belong to the original positivity sets by the common density
subsequence. Pair the six points into three pairs. Each paired convolution
is continuous and positive on a neighbourhood of its sum. Thus if the
six points summed to zero, the full convolution would be positive at zero
by integrating over two small neighbourhoods. This is excluded.

Fix a retained wrong-side point. Replace each of the five retained majority
sets by a symmetric compact subset losing arbitrarily little weight
(inner regularity, then union with its negative). Write δ'_j for one minus
its captured mass divided by h/3. Choose the losses small enough so each
of the two remaining side groups has sum of δ'_j strictly below 1/2.
Their five-set sum misses the negative fixed point. After translation into
H the five measures sum to more than 4h/3. At some addition step the
partial sum measure must grow by strictly less than the next summand's
measure, since the final measure is at most h. By compact Kneser that
partial sum has an open stabilizer, which persists in the final sum.
The final stabilizer K is thus open, with finite index in H.
Now the finite quotient argument of ABELIAN.md applies verbatim with
the five δ'_j. Capacities follow from pointwise total weight one almost
everywhere. This proves the extension.

Reference: J. T. Griesmer, Semicontinuity of structure for small sumsets
in compact abelian groups, Theorem 3.2 (Kneser), p. 8,
https://arxiv.org/pdf/1807.01694 .
