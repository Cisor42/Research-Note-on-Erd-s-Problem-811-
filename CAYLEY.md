# Stage B. A finite abelian translation-invariant subcase

**Paper proposition.** Let G be a finite abelian group with uniform measure. Suppose $W_i(x,y)=w_i(y-x)$, with the six functions inversion invariant, nonnegative, summing to one at each point, and each of mean $1/6$. Suppose the rainbow six-cycle **homomorphism density** is zero. If $6\nmid |G|$, the coloring is a 3+3 cut. More generally, the period quotient below has order two or a multiple of six. In particular odd-order groups admit no such zero-density example.

This concerns kernels, including their diagonal cells. No conclusion about injective cycles in a single finite Cayley graph follows directly from this formulation.

## 1. Period quotient

Let $S_i$ be the support of $w_i$. The support sum $S_1+\cdots+S_6$ misses zero, since any choice summing to zero gives a positive rainbow walk. Let H be its translation stabilizer, write $Q=G/H$, $m=|Q|$, and denote the projected supports by $A_i$. The full sum still misses zero and has trivial stabilizer. Every nonempty partial sum has trivial stabilizer as well, since its periods persist under further addition.

By [Kneser's theorem, Theorem A in Lev](https://arxiv.org/abs/math/0508179), every addition of disjoint nonempty subfamilies increases the combined cardinality to at least the sum of the two cardinalities minus one. Consequently

$$\sum_i |A_i|-5\le |A_1+\cdots+A_6|\le m-1.$$

Use the coset averages of the functions as a six-by-m matrix. Its columns sum to one, rows sum to $m/6$, and row supports are exactly the $A_i$. Consider the bipartite graph of positive entries with E edges and b components. Each component has a number of rows divisible by $6/\gcd(6,m)$ by mass balance. Thus

$$b\le\gcd(6,m),\qquad m+6-b\le E=\sum_i |A_i|\le m+4.$$

The case $\gcd(6,m)=1$ is impossible. At $m=2$ each support is a singleton by aperiodicity, and balance puts three colors on each residue, as required.

## 2. Odd m divisible by three

Here the cycle rank $E-(m+6)+b$ is at most one. Each nonzero residue and its negative are different columns with identical support. If shared by two or more colors, such a pair supplies a four-cycle. Two such pairs give independent cycles, as do three colors on one pair. Thus at most one pair is shared, and by only two colors. At least four rows receive only integral entries outside zero. Each requires a half-unit at zero because $m/6$ is half-integral. This exceeds the column capacity.

## 3. Even m not divisible by three

Suppose $m=6l+2$ or $6l+4$. Then $b=2$ and $E=m+4$. The incidence graph is a forest with two components, each with three rows and $m/2$ columns. Every partial sum attains its Kneser lower bound: any surplus would persist in the full sum. Any shared column must be fixed by negation, since a distinct negative would give a four-cycle.

In one component write A,B,C for its row supports and U for their union. There are two excess incidences over the number of columns, and each row needs a nonintegral contribution from shared columns.

* For $6l+2$, each row has at least $l+1$ entries and their total is $3l+3$. Either one degree-three column connects all three colors, or two degree-two columns connect a path A–B–C. In the latter case each leaf takes one third and the middle takes four thirds in total, with $l-1$ pure columns.
* For $6l+4$, one shared column of degree three is impossible since the fractional parts alone total two. There are two shared columns connecting a path A–B–C. Each leaf takes two thirds and the middle row takes one third in each shared column.

For $m=4$ the middle row would have support size two in a group with four distinct self-inverse elements (two shared columns per component). This two-element set is periodic, impossible. For $m=6l+4$ with $l=1$, four self-inverse elements are impossible because their subgroup has power-of-two order dividing ten. Henceforth $l\ge1$ in the first case and $l\ge2$ in the second.

Let x be the column shared by A,B and y that shared by B,C, with $x=y$ for the star. Both are self-inverse. By tightness and the single common column,

$$A+B+x=A\cup B,\quad B+C+y=B\cup C,\quad A+B+C=U+x+y.$$

For the last equality, the sum contains each shifted row by taking the other two summands at the shared columns, and cardinalities agree.

**Pair lemma.** The first union lies in a coset of an index-two subgroup. Put $P=A+x$, $R=B+x$. These symmetric sets intersect only at zero and $P+R=P\cup R$. Color edges of the complete graph on Q according to whether the difference belongs to $P\setminus\{0\}$, $R\setminus\{0\}$ or the remainder. A rainbow triangle is impossible by the sum identity. The remainder has degree $4l+1$ or $4l+2$, respectively, and is connected since its degree is at least half the order.

In a three-color complete graph without a rainbow triangle some color is disconnected. For completeness, induct from two vertices. If all colors were connected, delete v and take the red components in the remainder, choosing a disconnected color by induction. Between any two such components all edges have the same color, by propagation along red paths. Vertex v has a red neighbor in each component and both a blue neighbor b and a green neighbor g. For any other component, b sees its red neighbor of v in blue. Thus all intercomponent pairs incident to the component of b are blue. The analogous green conclusion for g is incompatible, even if b and g are in the same component.

One of P,R therefore generates a proper subgroup L. It contains at least $l+1$ points. The other set has at most l nonzero points in the first case, at most $l+1$ in the second. In the second case $l+1$ cannot divide $6l+4=6(l+1)-2$ since $l\ge2$. Thus L is strictly larger than the nonzero part of the other set. Any point of the other set outside L would bring its entire L-coset with it by repeatedly adding the generating set and using $P+R=P\cup R$. Hence both sets lie in L. Their union has size $2l+1$ or $2l+2$, strictly greater than $m/3$. Consequently L has index two.

**Finishing the component.** Apply the pair lemma to both adjacent pairs. In coordinates translated by x put $A'=A+x$, $B'=B+x$, $C'=C+x$. There are index-two subgroups L,M with $A'\cup B'\subseteq L$ and $B'\cup C'\subseteq M$, since both cosets originally contain x. Also $0,x+y\in B'$. If the translated union lies in neither subgroup then take $a\in A'\setminus M$ and $c\in C'\setminus L$. The sum $a+0+c$ lies outside both subgroups, whereas $A'+B'+C'=(U+x)+(x+y)$ lies in their union. This is impossible. The translated union thus equals an index-two subgroup by its size. The triple sum is periodic, contradicting aperiodicity.

This completes the proof. For a general finite abelian group the remaining period quotients have order divisible by six. The checked support result in [SUPPORT.md](SUPPORT.md) also handles order six, since coset averaging preserves support and a quotient cut pulls back. The first unresolved order by these arguments is therefore twelve.

**Reference.** V. F. Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, [Theorem A](https://arxiv.org/abs/math/0508179). Only the Kneser sumset bound is used here. The elementary three-color argument is included to keep the structural reduction self-contained.
