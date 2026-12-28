# Measuring a dust ball’s gravitational mass with a qubit reference

[中文](LABORATORY.md) · Paper F.91–93 · [Lean source](Laboratory.lean) · [Independent checks](check_laboratory.py) · [Run log](LABORATORY.txt)

**What is being tested?** Theorem 180 has hypotheses about the device, preparations and geometry. Here we supply all three. The receiver stores one positive reference, then receives a symmetry gain and an areal radius at each epoch. A separate survey integrates over the entire noncompact slice. [`joint`](Laboratory.lean#L237) compares the two receptions with the two surveys across epochs. We use the fixed units of F.2.

## 1　Obtaining a reference

Use the algebra of complex two-by-two matrices. The two preparations $p,q$ read the first and second diagonal entries respectively. For a self-adjoint predictor the unrestricted gain is

$$
A=\begin{pmatrix}a&z\\\bar z&b\end{pmatrix},\qquad
\frac{2L(A)-Q(A)}2
=\frac12-\frac{(a-1)^2+(b+1)^2+2|z|^2}4 .
$$

Thus $A=\operatorname{diag}(1,-1)$ uniquely attains the maximum $I=1/2$. This step uses no mass, geometry or received signal from the dust solution. See [`distinguishable`](Laboratory.lean#L102) for the separating observable and [`contrast`](Laboratory.lean#L122) for the exact slice value.

A program is a time-indexed family of matrices. A current operation evaluates one entry. Distinct programs may agree now and disagree at another instant, as [`different_programs`](Laboratory.lean#L41) shows. The preparations are still distinguishable. Every current matrix has a constant program as a preimage. This example deliberately supplies complete access. Isolation alone does not establish such access.

Set the external port to zero. Each matrix channel maps the phase $y$ to $yA$. See [`sealed`](Laboratory.lean#L100) and [`value`](Laboratory.lean#L79). Take

$$
y(t)=1+t^2,\qquad F(t,y)=\frac{2t}{1+t^2}y,\qquad \dot y=F(t,y).
$$

The inequalities $(t\pm1)^2\ge0$ give a global Lipschitz constant of one in the second argument. See [`speed`](Laboratory.lean#L54), [`response`](Laboratory.lean#L59) and [`curve`](Laboratory.lean#L67). The channels generate every matrix at time zero. Any closed star subalgebra containing all channel values at a phase contains their values at the corresponding response, by multiplication by a common real number. Given this device, [`slice`](Laboratory.lean#L108) invokes the history criterion. Both [`score`](Laboratory.lean#L113) and [`stored`](Laboratory.lean#L118) give the same sum for every time, rate tensor and six offsets. Injectivity on programs and distinguishability of preparations concern different objects.

## 2　Two measurements for comparison

**Whole slice.** Use the identity labelling and a register that adds according to the measure. [`coverage`](Laboratory.lean#L132) checks the coverage condition. [`integral`](Laboratory.lean#L137) applies the survey theorem of F.91 to this actual apparatus. For every $G>0$ and $t>0$ the report is finite and positive. Integrating (583) gives

$$
\int_0^\infty \frac{2F(\xi)^2F'(\xi)}{3G}\,d\xi
=\frac{1024}{30375G}.
$$

Here $F(\xi)$ is the radial profile of (576), distinct from the device response. For relabelled volume scans the general theorem requires the same pushforward measure.

**Exterior.** Every $\xi>1$ is in vacuum. The receiver uses

$$
M_{\rm rec}=\frac{R^3}{2G}\sqrt{\frac59\left(\frac{1/2}{S}-1\right)} .
$$

For any two positive times, [`exterior`](Laboratory.lean#L149) and [`agreement`](Laboratory.lean#L157) show that a current reading agrees with the source integral at the other time and with the current integral. Meanwhile [`changing`](Laboratory.lean#L166) proves strict exchange of the two gains. Equality of masses across time uses the Einstein equations and vacuum exterior. Conservation of the sum lets the receiver reuse its stored numerator. The square root returns a magnitude. Identifying the positive mass uses the source sign conditions.

## 3　Reading the mass from raw fractions

Take $G=1$ and fix $\xi=2$. Write $w^3=t+4$. Along this label $R=8w^2/15$, $u=2/(3w^3)$ and $O/S=9u^4/5$.

| $t$ | $w$ | $R$ | $S$ | $O$ | $O/S$ |
|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 32/15 | 5760/11521 | 1/23042 | 1/11520 |
| 60 | 4 | 128/15 | 23592960/47185921 | 1/94371842 | 1/47185920 |

[`first_pair`](Laboratory.lean#L188), [`last_pair`](Laboratory.lean#L196) and [`length_values`](Laboratory.lean#L204) derive the radii and both gains from the model. The radius quadruples while the gain ratio is multiplied by $4^{-6}=1/4096$, as [`six_powers`](Laboratory.lean#L216) shows. The square roots are $1/144$ and $1/9216$. The direct evaluation in [`raw_meter`](Laboratory.lean#L225) returns $1024/30375$ twice without using the source integral.

**Static control.** [`stellar`](Laboratory.lean#L173) holds at any exterior radius in the family of constant-density stars. Set the density parameter to $1/8$ and the surface radius to one. At radius two the reading is $1/16$, by [`static_example`](Laboratory.lean#L181). The time is arbitrary and the device itself still changes.

## 4　Reproduction and scope

~~~sh
python check_laboratory.py
(cd formal && lake build SymmetryOrder Mathlib.Analysis.CStarAlgebra.Matrix)
python check_laboratory.py --lean
~~~

Five rational tests cover 625 self-adjoint predictors, the time-dependent response, the two specified epochs, a hundred exterior samples and a static star. The survey integrates polynomial coefficients term by term. The last command strictly compiles 24 external theorems and checks the individual axiom reports. These counts are separate from the main library, its 151 applications and the other two supplements.

This example realizes a positive reference, static readings and dynamic readings with the same apparatus. The qubit acts as a test probe. We omit its backreaction on spacetime. The example supplies neither an absolute energy for every closed universe nor a proof that every isolated device identifies the entire history state.
