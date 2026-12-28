# What conservation implies and which scale mass requires

[中文](SCALE.md) · [Lean source](ScaleTest.lean) · [Independent checks](check_scale.py) · [Run log](SCALE.txt) · [Two spheres](TWO-SPHERE.en.md)

Supplement to F.71 and F.95 of version 5.2. We distinguish two logical claims and test them on regular stars. Recovery means that a single function works for the entire input class. No continuity, computation cost or measurement precision is built into this definition.

## A conserved datum alone

Let $X$ be a set of candidate states or models, $D:X\to Y$ the retained data and $E:X\to\mathbb R$ a quantity calibrated by a separate experiment. The following statements are equivalent.

1. Every involution preserving $D$ preserves $E$. An involution returns each state to itself after two applications.
2. $D(x)=D(y)$ always implies $E(x)=E(y)$.
3. There is a function $f$ on the data range such that $E=f\circ D$.

If the second statement fails, swap the two states in question and fix every other state. This involution violates the first statement. If the second holds, select one representative of each nonempty level set and read its energy to obtain the third. The third ensures preservation of energy by every map that preserves the data. See [`levels`](ScaleTest.lean#L32) and [`factorization`](ScaleTest.lean#L47). Swapping mathematical inputs tests a logical implication only.

**With dynamics, the criterion changes.** In the physical transition relation $R$, retain the edges with equal data at their ends. Conservation on those edges is equivalent to constancy of $E$ on each component of their reflexive, symmetric and transitive closure. Reverse edges in the closure use symmetry of equality. Reversible physical evolution is unnecessary. For fixed $R$, every real quantity conserved on these edges can be recovered from $D$ exactly when any two inputs with the same data belong to the same component. If the level set splits, the indicator of one component is a counterexample. See [`allowed`](ScaleTest.lean#L77) and [`reachability`](ScaleTest.lean#L90).

Thus field equations may ensure conservation of energy in a given system even when different systems have the same gain sum and different energies. Theorem 125 uses a static length field and a fixed calibration. Theorem 179 uses the two normal equations for the Einstein tensor. Removing such information would leave the stronger first claim.

## Keeping the entire curvature and strain profile

Take the uniform-density stars of Theorem 156 with $G>0$, density parameter $c>0$, surface areal radius $R>0$ and $cR^2\le3/4$. Here $c$ denotes a density parameter. Spherical mass calibration at the surface gives

$$
M=\frac{R}{2G}\bigl(1-q(R)^2\bigr)=\frac{cR^3}{2G}.
$$

At every relative radius $\lambda=r/R>0$, record the complete spatial curvature $C$ and directional rate tensor $H$ in fixed physical units in a radial-first orthonormal frame. Take the inner limit at the interface. The record omits absolute lengths, volume weights, pressure, lapse and derivatives with respect to proper distance. The interior and exterior metrics give

$$
H=0,\qquad
C(\lambda)=\begin{cases}
c\,\mathbf 1_3 & 0<\lambda\le1,\\
\displaystyle\frac{c}{2\lambda^3}\operatorname{diag}(2,-1,-1) & \lambda>1 .
\end{cases}
$$

The full profiles agree exactly when the density parameters agree. See [`internal`](ScaleTest.lean#L138), [`external`](ScaleTest.lean#L125) and [`profiles`](ScaleTest.lean#L150). Including the exterior limit at the surface would also give a radius-independent value. For one fixed prediction experiment, each gain is the same at every corresponding label for every control built from the two tensors, by [`two_outputs`](ScaleTest.lean#L176). Transmitting only the sum removes even the density distinction. With $R=4Gm$ and $c=1/(2R^2)$, every prescribed $m>0$ is the mass of a star model compatible with the same sum. See [`one_output`](ScaleTest.lean#L181), [`every_mass`](ScaleTest.lean#L239) and [`no_calibration_from_sum`](ScaleTest.lean#L250). A rule that encodes the radius into the preparations would need its own justification.

**Quantitative limit.** For a fixed profile put

$$
R_*=\sqrt{\frac{3}{4c}},\qquad M_*=\frac{cR_*^3}{2G}.
$$

The maximum mass $M_*$ is attained. Scaling the radius by $0<u\le1$ leaves the profile unchanged and multiplies the mass by $u^3$. Strictly positive masses thus approach zero. A single estimate $y$ guarantees absolute error at most $\delta$ throughout this class if and only if

$$
M_*-\delta\le y\le\delta.
$$

The upper condition follows by approaching zero mass and the lower one by taking maximum mass. They also suffice for every mass in between. Both the unique optimal estimate and the least worst-case absolute error are $M_*/2$. No finite factor works. Across profiles the worst absolute error of every profile-only estimator is unbounded. See [`shrink`](ScaleTest.lean#L289), [`tiny`](ScaleTest.lean#L300), [`interval`](ScaleTest.lean#L322), [`minimax`](ScaleTest.lean#L337), [`only_center`](ScaleTest.lean#L346), [`no_factor`](ScaleTest.lean#L355) and [`unbounded_error`](ScaleTest.lean#L365). For example, at $G=1,c=3/4$ the optimum and the error both equal $3/16$.

## Restoring the scale

Allow any further observation $Z$. The profile together with $Z$ recovers mass exactly when the profile together with $Z$ recovers surface radius. Mass increases strictly with radius at fixed profile. See [`supplement`](ScaleTest.lean#L214). Now keep just one unbiased symmetry gain at fixed $\lambda>1$ with positive reference $I$. Write the gain as $S$. Equation (572) gives

$$
M=\frac{(\lambda R)^3}{2G}
\sqrt{\frac59\left(\frac{I}{S}-1\right)} .
$$

Strict positivity of stellar mass gives a nonzero cubic coefficient at fixed $S$. The same equivalence holds even for this single gain and $Z$. See [`decoded`](ScaleTest.lean#L396), [`single_gain`](ScaleTest.lean#L406), [`one_radius`](ScaleTest.lean#L410) and [`one_supplement`](ScaleTest.lean#L436). Absolute areal radius supplies one such measurement. The proper gradient in (549) can also supply a scale. Relative position labels alone cannot do so.

These are comparisons of different static solutions. No isolated evolution jumping between two stars has been constructed. The argument leaves conservation for an individual static star intact. Its obstruction concerns observations lacking absolute scale. The static proof using a full length field still applies.

## Reproduction

~~~sh
python check_scale.py
(cd formal && lake build SymmetryOrder)
python check_scale.py --lean
~~~

Six independent tests include exhaustive three-state transitions, a curvature calculation from the radial metric and rational error examples. The last command compiles 32 external Lean theorems with warnings treated as errors and checks the individual axiom reports. These counts are separate from the library replay, its 151 applications and the two-sphere proofs.
