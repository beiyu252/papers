# A Unified Definition and Conservation Law for Symmetry–Order Information

**Binary prediction, relative entropy and rigidity on one orbit**

Preprint 1.3 · 31 December 2026 · Not peer reviewed

[PDF](paper.en.pdf) · [中文版](paper.md) · [Typst](paper.en.typ) · [Formal proofs and verification](verification/) · [Proof index](verification/PROOFS.md) · [Review tables](REVIEW.en.md)

<a id="sec-front"></a>

## Abstract

With a maximally mixed reference and fixed invariant scores, varying the prior of one binary experiment recovers symmetry and order for both definitions. The equal-prior gain $G$ is a point value. The entropy deficit $E$ is a weighted integral.

For optimal gain $G_t$ at prior $t$, including states with zero eigenvalues,

<a id="eq-u1"></a>

$$
\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt.
$$

Universal equivalence for arbitrary histories holds exactly in dimensions $d\le2$. We give sharp tests for fixed families and endpoint constraints. Finite or limiting comparisons can replace closure under mixing and access to the maximally mixed state. The sharp cost of prespecified fractions of one type is $d-1$.

On a complete density matrix orbit of a fixed real-linear equation, constant entropy is equivalent to constant spectrum with multiplicities and implies conservation of $G$. The converse fails in dimension three. We prove a continuation and period criterion for logarithms and give a differential algebra proof. A finite accumulation point of one entropy level suffices, even at a possible rank drop. Lean 4 verifies the main theorems.

**Keywords**　symmetry–order conservation, quantum relative entropy, binary prediction, entropy rigidity, analytic continuation, Lean 4

<a id="sec-contents"></a>

## Contents and notation

- [1  Problem, background and main results](#sec-1)
- [2  The binary prediction experiment](#sec-2)
  - [2.1  Optimal scores and the spectral formula](#sec-2-1)
- [3  Two optimizations for symmetry and order](#sec-3)
  - [3.1  Redistribution at fixed total information](#sec-3-1)
- [4  One definition indexed by a prior measure](#sec-4)
  - [4.1  The integral kernel at the spectral boundary](#sec-4-1)
  - [4.2  Relative entropies after group averaging](#sec-4-2)
- [5  A finite test for the full spectrum](#sec-5)
  - [5.1  Reconstruction in dimension three](#sec-5-1)
- [6  Finite entropy tests by mixing](#sec-6)
  - [6.1  When the two laws imply each other](#sec-6-1)
- [7  Conservation from preparation hypotheses](#sec-7)
  - [7.1  From mixtures to the lowest spectral projection](#sec-7-1)
  - [7.2  Recovering every layer and proving zero drift](#sec-7-2)
- [8  Finite tests for the scale family](#sec-8)
  - [8.1  Recovering entropy from the scale curve](#sec-8-1)
- [9  One input through a unital channel](#sec-9)
  - [9.1  Three inputs for a single channel](#sec-9-1)
- [10  Two exact counterexamples in dimension three](#sec-10)
- [11  What survives without preparation assumptions?](#sec-11)
  - [11.1  Conservation as a finite balance of spectral gaps](#sec-11-1)
  - [11.2  Exact decomposition and comparable spectra](#sec-11-2)
  - [11.3  Weakest conditions for three quantifiers](#sec-11-3)
  - [11.4  Finite comparisons across histories](#sec-11-4)
  - [11.5  When one contraction rule suffices](#sec-11-5)
  - [11.6  Approximation at two times](#sec-11-6)
  - [11.7  Continuity and a strict weakening](#sec-11-7)
  - [11.8  Why neither original hypothesis suffices alone](#sec-11-8)
  - [11.9  Lifting the paths to every higher dimension](#sec-11-9)
  - [11.10  Asymmetry on an autonomous linear orbit](#sec-11-10)
  - [11.11  Checking two failures knot by knot](#sec-11-11)
- [12  How many fractions are necessary?](#sec-12)
  - [12.1  Independence of the derivatives](#sec-12-1)
  - [12.2  Enforcing the trace constraint](#sec-12-2)
  - [12.3  Changing a single reading](#sec-12-3)
  - [12.4  A sharp bound for both directions](#sec-12-4)
  - [12.5  Exceptional fractions for a fixed family](#sec-12-5)
- [13  Entropy equality on a polynomial segment](#sec-13)
  - [13.1  At most two spectra for mixed readings](#sec-13-1)
  - [13.2  One entropy setting and several gain settings](#sec-13-2)
  - [13.3  Joint conservation of the original readings](#sec-13-3)
  - [13.4  Two points on a three-dimensional level curve](#sec-13-4)
  - [13.5  Reading the three thresholds](#sec-13-5)
  - [13.6  Minimum total size across all allocations](#sec-13-6)
  - [13.7  The weakest pair condition for continuous paths](#sec-13-7)
  - [13.8  Why there need not be a largest relation](#sec-13-8)
- [14  Entropy rigidity on one complete orbit](#sec-14)
  - [14.1  Implications for families of orbits](#sec-14-1)
  - [14.2  Differentiating scalar observations](#sec-14-2)
  - [14.3  Frequencies and the phase closure](#sec-14-3)
  - [14.4  Admissible integer directions](#sec-14-4)
  - [14.5  Why each whole circle lies in the closure](#sec-14-5)
  - [14.6  Reduction to a single circle](#sec-14-6)
  - [14.7  Accumulation with fixed multiplicities](#sec-14-7)
  - [14.8  Analytic coordinates at a repeated root](#sec-14-8)
  - [14.9  From local positive roots to the entire spectrum](#sec-14-9)
- [15  Continuing algebraic roots and logarithms](#sec-15)
  - [15.1  Regular points and local logarithms](#sec-15-1)
  - [15.2  Uniform charts and lifts of continuous paths](#sec-15-2)
  - [15.3  Continuation chains and labelled returns](#sec-15-3)
  - [15.4  From real entropy to a holomorphic identity](#sec-15-4)
  - [15.5  Constraints from return periods](#sec-15-5)
  - [15.6  Single-valued continuation on convex domains](#sec-15-6)
  - [15.7  Enumerating reachable root tuples](#sec-15-7)
  - [15.8  A monic polynomial independent of labelling](#sec-15-8)
- [16  Punctured disks and finite returns](#sec-16)
  - [16.1  Removing branching by a power map](#sec-16-1)
  - [16.2  A root bound excludes essential singularities](#sec-16-2)
  - [16.3  How one turn determines the order](#sec-16-3)
  - [16.4  Returning to the original coordinate](#sec-16-4)
  - [16.5  Extension to the sphere and constant products](#sec-16-5)
  - [16.6  Integer coordinates in the orthogonal complement](#sec-16-6)
  - [16.7  Strict monotonicity fixes each positive root](#sec-16-7)
  - [16.8  From an arc back to physical time](#sec-16-8)
- [17  A second proof using the product as parameter](#sec-17)
  - [17.1  Choosing a regular circle](#sec-17-1)
  - [17.2  Finitely many weighted log values at one point](#sec-17-2)
  - [17.3  Repeated turns and a sum of squares](#sec-17-3)
- [18  Differential algebra in the original time](#sec-18)
  - [18.1  Analytic fractions and the constant field](#sec-18-1)
  - [18.2  Restricting differentiation to the extension](#sec-18-2)
  - [18.3  Eliminating logarithmic relations](#sec-18-3)
  - [18.4  Independent modes and Euler derivations](#sec-18-4)
  - [18.5  Absorbing a constant and exchanging parameters](#sec-18-5)
  - [18.6  Descent to rational functions by conjugation](#sec-18-6)
  - [18.7  The degree obstruction at infinity](#sec-18-7)
  - [18.8  From a sum of squares to the global spectrum](#sec-18-8)
- [19  Local analytic labels from power sums](#sec-19)
  - [19.1  Normalization by two-sided nonnegativity](#sec-19-1)
  - [19.2  The projection commutes with multiplication](#sec-19-2)
  - [19.3  Selecting limits and identifying collisions](#sec-19-3)
  - [19.4  Separating limit blocks with one expression](#sec-19-4)
  - [19.5  Removing poles of symmetric statistics](#sec-19-5)
  - [19.6  All power sums on one neighborhood](#sec-19-6)
  - [19.7  One finite accumulation point suffices](#sec-19-7)
  - [19.8  Analytic terms cannot cancel the logarithm](#sec-19-8)
  - [19.9  Global continuation and local finiteness](#sec-19-9)
  - [19.10  Infinite recurrence can coexist with spectral change](#sec-19-10)
- [20  Exactly which monomials are constant](#sec-20)
  - [20.1  Positive tuples in one path component](#sec-20-1)
- [21  Formalization and verification](#sec-21)
- [22  Discussion and conclusions](#sec-22)
- [References](#sec-refs)

#### Conventions

Time $s$, preparation prior $t$ and retained fraction $r$ are independent. Fix $d\ge1$, $a=1/d$ and $u=aI$. Spectra include multiplicity and zeros. Sections 14–20 reuse letters locally, including $a$ for a limit point and $t$ for time.

We write $\ln$ for the natural logarithm. Von Neumann entropy and relative entropy $D_2$ use bits. The subscript is the base. The group has probability measure $\mu$ and the weight on priors is $\nu$.

#### Reading guide

For implications see §§11–13. For single orbits read §11.10 and §§14–20. Footer links lead to Lean. D1–D7 and T1–T38 check definitions and theorems.

<a id="sec-1"></a>

## 1  Problem, background and main results

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#### Two starting points

Sections 23–25 of [\[1\]](#ref-1) define symmetry and order by restricted prediction and a residual experiment. The single-state version uses $u$ as a reference. Section 1 of [\[2\]](#ref-2) uses $D_2(\sigma\Vert u)$ and $D_2(\rho\Vert\sigma)$ for a compact-group average $\sigma$. We match the two components by restricting the scores in [\[1\]](#ref-1) to the invariant space of that same action. Section 8 treats the separate nonlinear scale construction in Section 3 of [\[1\]](#ref-1).

Quantum estimation under quadratic loss goes back to Personick [\[3\]](#ref-3). Risk and divergence in binary experiments have a general theory [\[4\]](#ref-4). Integral relations between relative entropy and chi-squared divergence appear in [\[5\]](#ref-5). The entropy increase under twirling is the relative entropy of asymmetry [\[6\]](#ref-6). These results provide the background for our integral representation.

#### From definitions to conservation

Sections 2–4 derive both definitions from one experiment. Sections 5–10 study measurements and preparations forcing isospectrality. Sections 11–13 separate the quantifiers in the implications and give exact tests, optimal counts and dimension thresholds for continuous paths.

Section 11.10 asks which implication holds on a complete linear orbit. Sections 14–20 derive the entropy rigidity result in §17 of [\[2\]](#ref-2), justify its continuation steps and weaken constant entropy to accumulation of one level at a finite time. We consider whole density matrices of fixed dimension.

**[Lean 4](verification/PROOFS.md#sec-1)**　[`first_paper`](verification/formal/Unified/Bridge.lean#L58) · [`prediction_case`](verification/formal/Unified/Information.lean#L42) · [`compact_relative`](verification/formal/Unified/RelativeEntropy.lean#L122) · [`conservation_from_overlap`](verification/formal/Unified/MinimumOverlap.lean#L84) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T35`](verification/formal/Unified/PaperSamples.lean#L21)

<a id="sec-2"></a>

## 2  The binary prediction experiment

Let $\rho,\eta$ be density matrices on the same $d$-dimensional complex Hilbert space, positive semidefinite with trace one. Prepare $\rho$ with probability $t\in(0,1)$ and $\eta$ otherwise. To keep the baseline loss fixed as the prior varies, assign the two real labels

<a id="eq-1"></a>

$$
z_+=\sqrt{\frac{1-t}{t}},\qquad z_-=-\sqrt{\frac{t}{1-t}}. \tag{1}
$$

The labels have mean zero and second moment one. A constant guess $c$ has loss $1+c^2$, minimized at zero. Use the outcome of the spectral measurement of $Y=\sum_j y_jP_j$, a Hermitian score. Given input $X$, the mean squared error is

<a id="eq-u2"></a>

$$
L(X,z;Y)=\sum_j(z-y_j)^2\operatorname{Tr}(XP_j)=\operatorname{Tr}[X(zI-Y)^2].
$$

<a id="def-1"></a>

#### Definition 1. Prediction gain

Define $J_t(\rho,\eta;Y)=1-tL(\rho,z_+;Y)-(1-t)L(\eta,z_-;Y)$ by subtracting the weighted error from the baseline. Put $M_t=t\rho+(1-t)\eta$. Expanding the square and substituting the labels gives

<a id="eq-2"></a>

$$
J_t(\rho,\eta;Y)=2\sqrt{t(1-t)}\operatorname{Tr}[(\rho-\eta)Y]-\operatorname{Tr}(M_tY^2). \tag{2}
$$

The supremum of (2) over Hermitian $Y$ is the fraction of baseline loss removed. Zero is feasible and loss is nonnegative, so this total is in $[0,1]$. For Hermitian $A,B$ we have $\overline{\operatorname{Tr}(AB)}=\operatorname{Tr}(BA)=\operatorname{Tr}(AB)$, justifying the real trace pairing used in Lean.

#### Common unitary action

Conjugate $\rho,\eta,Y$ by the same unitary. Cyclicity preserves (2), and conjugation permutes the score space. Thus the total for any pair is invariant under a common unitary. Fixing each spectrum separately leaves the relative eigenbasis undetermined.

Hereafter set $\eta=u$, abbreviate the objective to $J_t(\rho,Y)$ and denote its optimum by $G_t(\rho)$. Every input now has the same reference.

**[Lean 4](verification/PROOFS.md#sec-2)**　[`Paper.D1`](verification/formal/Unified/Paper.lean#L28) · [`label_formulas`](verification/formal/Unified/Quadratic.lean#L10) · [`standardized`](verification/formal/Unified/Binary.lean#L14) · [`constant_risk`](verification/formal/Unified/Quadratic.lean#L26) · [`risk_by_levels`](verification/formal/Unified/Quadratic.lean#L47) · [`hermitian_pair_real`](verification/formal/Unified/Quadratic.lean#L38) · [`pair_risk`](verification/formal/Unified/Binary.lean#L53) · [`binary_gain`](verification/formal/Unified/Binary.lean#L84) · [`pair_conservation`](verification/formal/Unified/Binary.lean#L97)

<a id="sec-2-1"></a>

### 2.1  Optimal scores and the spectral formula

<a id="thm-1"></a>

> **Theorem 1.** Let $p=(p_1,\ldots,p_d)$ be the spectrum of $\rho$. Each interior prior admits a unique optimal Hermitian score. The optimal gain is

<a id="eq-3"></a>

$$
G_t(\rho)=\sum_{i=1}^d\frac{t(1-t)(p_i-a)^2}{t p_i+(1-t)a}. \tag{3}
$$

**Proof.** Work in an eigenbasis of $\rho$. Set $m_i=t p_i+(1-t)a$ and $b_i=\sqrt{t(1-t)}(p_i-a)$. We have $m_i>0$ even when $p_i=0$. Hermiticity gives $Y_{ii}\in\mathbb R$ and $(Y^2)_{ii}=\sum_j |Y_{ij}|^2$. Consequently

<a id="eq-u3"></a>

$$
J_t(\rho,Y)=2\sum_i b_i Y_{ii}-\sum_i m_i\sum_j|Y_{ij}|^2.
$$

Completing the square in each diagonal entry and retaining all off-diagonal terms yields

<a id="eq-4"></a>

$$
\sum_i\frac{b_i^2}{m_i}-J_t(\rho,Y)=\sum_i m_i\left(Y_{ii}-\frac{b_i}{m_i}\right)^2+\sum_i m_i\sum_{j\ne i}|Y_{ij}|^2. \tag{4}
$$

Since each $m_i>0$, the right side vanishes exactly for diagonal $Y$ with $Y_{ii}=b_i/m_i$. This score is scalar on each degenerate eigenspace and independent of the basis within it. This proves (3) and uniqueness.

#### Equal priors

At $t=1/2$ the labels return to $+1,-1$, giving

<a id="eq-5"></a>

$$
G_{1/2}(\rho)=\frac12\sum_i\frac{(p_i-a)^2}{p_i+a}. \tag{5}
$$

This is the normalization of (37) in [\[1\]](#ref-1), and half the triangular discrimination between the spectrum and the uniform distribution. We optimize over all Hermitian scores. Defining the experiment needs no eigenbasis. Attaining the optimum requires implementing the appropriate spectral score.

Every term in (3) is nonnegative. At any interior prior the gain vanishes exactly when $\rho=u$. This unique zero will matter in Section 6.1.

**[Lean 4](verification/PROOFS.md#sec-2-1)**　[`Paper.T1`](verification/formal/Unified/Paper.lean#L55) · [`diagonal_value`](verification/formal/Unified/Twirl.lean#L21) · [`experiment_gap`](verification/formal/Unified/Quadratic.lean#L80) · [`unique_value_optimum`](verification/formal/Unified/Quadratic.lean#L131) · [`value_witness`](verification/formal/Unified/Twirl.lean#L94) · [`half_atom`](verification/formal/Unified/Bridge.lean#L38) · [`first_paper`](verification/formal/Unified/Bridge.lean#L58) · [`gain_zero_iff`](verification/formal/Unified/Correspondence.lean#L30)

<a id="sec-3"></a>

## 3  Two optimizations for symmetry and order

Let $U$ be a continuous unitary representation of a compact Hausdorff group $K$ with normalized left Haar measure $\mu$. Define the twirled state and the admissible invariant scores by

<a id="eq-6"></a>

$$
\sigma=\int_K U_g\rho U_g^\dagger\,d\mu(g),\qquad V=\{C=C^\dagger:\ CU_g=U_g C\ \forall g\}. \tag{6}
$$

The state space is closed and convex, so the integral is a state. Left invariance gives $U_h\sigma U_h^\dagger=\sigma$. Continuous trace pairings pass through the integral. If $C\in V$, then $C^2$ is also invariant, whence

<a id="eq-u4"></a>

$$
\operatorname{Tr}(\rho C^j)=\operatorname{Tr}(\sigma C^j),\qquad j=1,2.
$$

<a id="def-2"></a>

#### Definition 2. The two experiments

Symmetry is the best gain under the restriction. Order uses a second experiment. First choose an invariant template. Then allow an arbitrary Hermitian correction to maximize the additional gain. The first choice minimizes this residual opportunity.

<a id="eq-7"></a>

$$
S_t=\max_{C\in V} J_t(\rho,C),\qquad O_t=\min_{C\in V}\max_{Y=Y^\dagger}\left[J_t(\rho,C+Y)-J_t(\rho,C)\right]. \tag{7}
$$

<a id="thm-2"></a>

> **Theorem 2.** Both optima are attained, with $S_t=G_t(\sigma)$ and $O_t=G_t(\rho)-G_t(\sigma)$. Both are nonnegative and their sum is $G_t(\rho)$.

**Proof.** For $C\in V$ the trace equalities give $J_t(\rho,C)=J_t(\sigma,C)$. The optimal score for $\sigma$ in Theorem 1 is a spectral function of $\sigma$. It commutes with every $U_g$, so the restricted optimum is exactly $G_t(\sigma)$.

For fixed $C$, translation $Y\mapsto C+Y$ is a bijection of the Hermitian scores. The inner optimum is $G_t(\rho)-J_t(\rho,C)$. Minimizing over $C$ proves the formula for order. The zero score and inclusion of the feasible sets prove nonnegativity.

**[Lean 4](verification/PROOFS.md#sec-3)**　[`Paper.D2`](verification/formal/Unified/Paper.lean#L38) · [`Paper.T2`](verification/formal/Unified/Paper.lean#L81) · [`compact_average`](verification/formal/Unified/Compact.lean#L47) · [`WeakAverage.invariant`](verification/formal/Unified/Haar.lean#L27) · [`WeakAverage.same_value`](verification/formal/Unified/Haar.lean#L54) · [`haar_optimum`](verification/formal/Unified/Haar.lean#L68) · [`haar_minimax`](verification/formal/Unified/Haar.lean#L82) · [`trial_parts`](verification/formal/Unified/Operational.lean#L83)

<a id="sec-3-1"></a>

### 3.1  Redistribution at fixed total information

Consider a qubit and the two-element group $\{I,Z\}$ with $Z=\operatorname{diag}(1,-1)$. Uniform averaging removes off-diagonal entries in the computational basis. Rotate the pure state along a great semicircle by setting

<a id="eq-u5"></a>

$$
|\psi_\theta\rangle=\cos(\theta/2)|0\rangle+\sin(\theta/2)|1\rangle,\qquad 0\le\theta\le\pi.
$$

Write $z=\cos\theta$. The original spectrum is $(1,0)$ and the averaged spectrum is $((1+z)/2,(1-z)/2)$. Equation (5) and Theorem 2 give

<a id="eq-8"></a>

$$
S_{1/2}=\frac{z^2}{4-z^2},\qquad O_{1/2}=\frac13-S_{1/2}. \tag{8}
$$

In bits, Section 4 will give the two components as $1-h_2((1+z)/2)$ and $h_2((1+z)/2)$, respectively. Here $h_2(x)=-x\log_2 x-(1-x)\log_2(1-x)$ with continuous endpoint values.

![Symmetry and order during a rotation at fixed total](figures/exchange.svg)

*Figure 1. Solid curves show symmetry and dashed curves show order. Units are fractions of baseline loss on the left and bits on the right.*

At $\theta=\pi/2$ the average is $u$ and all information lies in order. At both endpoints it lies in symmetry. Unitary motion can redistribute a fixed total for a fixed group.

A left crossing gives $z^2=4/7$, hence $|z|<7/9$. By symmetry and concavity, $h_2((1+z)/2)\ge h_2(8/9)=\log_2 9-8/3>1/2$, since $9^6>2^{19}$. Thus no crossing is shared.

**[Lean 4](verification/PROOFS.md#sec-3-1)**　[`rotation_coordinates`](verification/formal/Unified/Qubit.lean#L181) · [`Qubit.average`](verification/formal/Unified/Qubit.lean#L61) · [`Qubit.rotation_gain`](verification/formal/Unified/Qubit.lean#L196) · [`rotation_entropy`](verification/formal/Unified/Qubit.lean#L215) · [`distinct_crossings`](verification/formal/Unified/Qubit.lean#L167)

<a id="sec-4"></a>

## 4  One definition indexed by a prior measure

Fix the group action and Haar probability $\mu$. Choose a nonnegative Borel measure $\nu$ on the line, finite on compact sets. Its restriction to $(0,1)$ weights the prior readings. Normalization is optional and atoms at the endpoints do not contribute.

<a id="def-3"></a>

#### Definition 3. The information pair and its sum

For a state and a group action define

<a id="eq-9"></a>

$$
\mathcal I_\nu(\rho,U)=\left(\int_{(0,1)}\frac{S_t}{t}\,d\nu(t),\quad\int_{(0,1)}\frac{O_t}{t}\,d\nu(t)\right). \tag{9}
$$

Write $C_\nu$ for the sum of the components. Theorem 2 and the integrability established below give

<a id="eq-10"></a>

$$
C_\nu(\rho,U)=\int_{(0,1)}\frac{G_t(\rho)}{t}\,d\nu(t). \tag{10}
$$

<a id="thm-3"></a>

> **Theorem 3. Componentwise unification.** If $\nu=b\delta_b$ with $0<b<1$, then $\mathcal I_\nu=(S_b,O_b)$. At $b=1/2$ these are the single-state prediction quantities of [\[1\]](#ref-1) with the same invariant scores. The choice $d\nu=dt/\ln 2$ gives the two relative entropies of [\[2\]](#ref-2).

<a id="eq-11"></a>

$$
\mathcal I_{dt/\ln 2}(\rho,U)=\big(D_2(\sigma\Vert u),D_2(\rho\Vert\sigma)\big). \tag{11}
$$

**First step of the proof.** The mass $b$ cancels the denominator. At equal priors (1) gives the labels of [\[1\]](#ref-1) and (2) agrees with its objective at each score. Its residual objective equals $J_t(\rho,C+Y)-J_t(\rho,C)$. Taking optima over the same sets identifies each component. The next two sections prove (11).

The right side of (10) is independent of $U$. Totals can be compared even across different groups if dimension, reference and prior measure remain fixed. A comparison of components must specify the two symmetry restrictions.

**[Lean 4](verification/PROOFS.md#sec-4)**　[`Paper.D3`](verification/formal/Unified/Paper.lean#L49) · [`Paper.T3`](verification/formal/Unified/Paper.lean#L96) · [`point_information`](verification/formal/Unified/Correspondence.lean#L22) · [`prediction_case`](verification/formal/Unified/Information.lean#L42) · [`information_nonnegative`](verification/formal/Unified/Information.lean#L49) · [`information_integrable`](verification/formal/Unified/Information.lean#L79) · [`information_total`](verification/formal/Unified/Information.lean#L95) · [`compact_relative`](verification/formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-4-1"></a>

### 4.1  The integral kernel at the spectral boundary

#### From one eigenvalue to the entropy deficit

Fix $x\ge 0$ and $a=1/d>0$. By (3), each term in $G_t/t$ for $0<t<1$ is

<a id="eq-12"></a>

$$
K(a,x,t)=\frac{(1-t)(x-a)^2}{a+t(x-a)}. \tag{12}
$$

For $x>0$ the denominator stays positive on the closed interval. Combining the terms in the derivative gives

<a id="eq-u6"></a>

$$
K(a,x,t)=\frac{d}{dt}\left[x\ln(a+t(x-a))-t(x-a)\right].
$$

For $x=0$ cancellation of $1-t$ on the open interval gives the constant $a$, extending continuously to both endpoints. With $0\ln 0=0$, both cases yield

<a id="eq-13"></a>

$$
\int_0^1 K(a,x,t)\,dt=x\ln x-x\ln a-(x-a). \tag{13}
$$

The linear terms cancel upon summation. With $S_{\mathrm{vN}}(\rho)=-\sum_i p_i\log_2 p_i$ we obtain

<a id="eq-14"></a>

$$
E(\rho):=\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt. \tag{14}
$$

The continuous extension of the sum takes values $d\sum_i p_i^2-1$ at $t=0$ and $(\dim\ker\rho)/d$ at $t=1$. It is bounded on the closed interval. Apply this also to $\sigma$ and subtract as in Theorem 2. Both densities in (9) then extend continuously and are nonnegative and integrable since $\nu([0,1])<\infty$.

#### Relation to classical divergences

Put $m_i=t p_i+(1-t)a$. Then $\chi^2(p\Vert m)=\sum_i (p_i-m_i)^2/m_i=(1-t)G_t/t$. Thus (14) also follows from the relation between relative entropy and chi-squared divergence [\[5\]](#ref-5).

**[Lean 4](verification/PROOFS.md#sec-4-1)**　[`density_eq`](verification/formal/Unified/Integral.lean#L87) · [`density_continuous`](verification/formal/Unified/Endpoints.lean#L11) · [`density_at_zero`](verification/formal/Unified/Endpoints.lean#L16) · [`density_at_one`](verification/formal/Unified/Endpoints.lean#L33) · [`integrate_atom`](verification/formal/Unified/Integral.lean#L55) · [`prior_integral`](verification/formal/Unified/Law.lean#L21) · [`chi_square_identity`](verification/formal/Unified/Endpoints.lean#L39)

<a id="sec-4-2"></a>

### 4.2  Relative entropies after group averaging

#### Support inclusion

For states $X,Y$, the inclusion $\operatorname{supp}X\subseteq\operatorname{supp}Y$ is equivalent to $\ker Y\subseteq\ker X$. In this case set $D_2(X\Vert Y)=\operatorname{Tr}[X(\ln X-\ln Y)]/\ln 2$, with logarithms evaluated on their respective supports and extended by zero on the kernels. Otherwise set $D_2=+\infty$.

Since $\sigma$ commutes with each $U_g$, for every nonnegative integer $n$ we have

<a id="eq-15"></a>

$$
\operatorname{Tr}(\rho\sigma^n)=\operatorname{Tr}(\sigma^{n+1}). \tag{15}
$$

Polynomial interpolation on the distinct eigenvalues of $\sigma$ replaces $\sigma^n$ by any real spectral function $f(\sigma)$ in the trace pairing. Choosing the indicator of zero gives the kernel projection $P_0$ and

<a id="eq-u7"></a>

$$
0=\operatorname{Tr}(\sigma P_0)=\operatorname{Tr}(\rho P_0)=\operatorname{Tr}\big[(P_0\sqrt{\rho})^\dagger(P_0\sqrt{\rho})\big].
$$

Thus $P_0\sqrt{\rho}=0$. Taking the adjoint and multiplying on the left by $\sqrt{\rho}$ gives $\rho P_0=0$. Since $P_0$ fixes every vector in $\ker\sigma$, we get $\ker\sigma\subseteq\ker\rho$.

#### Completion of the proof of Theorem 3

Let $f(x)=\ln x$ on positive eigenvalues and set $f(0)=0$. The same interpolation gives $\operatorname{Tr}(\rho\ln\sigma)=\operatorname{Tr}(\sigma\ln\sigma)$, with no commutation assumption on $\rho$ and $\sigma$. Substitution and $\ln u=-(\ln d)I$ give

<a id="eq-16"></a>

$$
D_2(\sigma\Vert u)=E(\sigma),\qquad D_2(\rho\Vert\sigma)=E(\rho)-E(\sigma). \tag{16}
$$

Apply (14) to both states and use Theorem 2 to obtain (11). The second term equals the entropy increase under twirling [\[6\]](#ref-6). The experiment optimizes the invariant template at each prior and measures the residual gain. The reference state remains $u$ throughout.

<a id="eq-u8"></a>

$$
D_2(\sigma\Vert u)=\frac{1}{\ln 2}\int_0^1\frac{S_t}{t}\,dt,\qquad D_2(\rho\Vert\sigma)=\frac{1}{\ln 2}\int_0^1\frac{O_t}{t}\,dt.
$$

**[Lean 4](verification/PROOFS.md#sec-4-2)**　[`WeakAverage.matching`](verification/formal/Unified/Haar.lean#L63) · [`averaging_identity`](verification/formal/SymmetryOrderLaw/Twirl.lean#L33) · [`zero_block_sqrt`](verification/formal/Unified/Support.lean#L82) · [`supported_of_moments`](verification/formal/Unified/Support.lean#L97) · [`relative_uniform`](verification/formal/Unified/RelativeEntropy.lean#L90) · [`relative_twirl`](verification/formal/Unified/RelativeEntropy.lean#L59) · [`compact_relative`](verification/formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-5"></a>

## 5  A finite test for the full spectrum

<a id="thm-4"></a>

> **Theorem 4. Finite prior test.** Let the probability spectra $p,q$ have length $d$. Choose any $d-1$ distinct interior priors. Equality of the gains at those priors, equality of spectra with multiplicity and equality of the totals for every measure in Definition 3 are equivalent.

#### Writing the gain as a logarithmic derivative

Put $z=a(1-t)/t>0$. Distinct priors give distinct shifts. Let $P(z)=\prod_i(z+p_i)$ and $Q(z)=\prod_i(z+q_i)$. Using $P'/P=\sum_i 1/(z+p_i)$ and dividing $(p_i-a)^2$ by $p_i+z$ gives

<a id="eq-17"></a>

$$
G_t(p)=(1-t)\left(-1-dz+(z+a)^2\frac{P'(z)}{P(z)}\right). \tag{17}
$$

If the gains agree, let $H=P-Q$. Both $P,Q$ are positive on the positive axis, so $H'Q-HQ'=0$ at each sample. Both polynomials are monic with next coefficient one. Thus if $H\ne 0$, its degree $m$ is at most $d-2$.

#### Counting positive zeros

For any nonzero $H$ of degree $m$ and any $Q$ of higher degree with nonnegative coefficients, $H'Q-HQ'$ has at most $m$ distinct positive zeros. On the positive axis $Q,Q'>0$, settling $m=0$. For $m>0$ put

<a id="eq-18"></a>

$$
W=Q\frac{H'}{Q'}-H,\qquad W'=\frac{Q}{(Q')^2}(H''Q'-H'Q''). \tag{18}
$$

With $m+1$ positive zeros, $W$ would have the same zeros. Rolle’s theorem gives at least $m$ distinct positive zeros of $W'$, contradicting the induction bound for $H',Q'$. Thus $d-1$ points force $P=Q$. The multiset of roots recovers the entire spectrum, including zeros.

Equal spectra give all totals by (3) and (10). Taking $t\delta_t$ recovers the sampled gains. In dimension one the only spectrum is $(1)$, so no sample is needed.

**[Lean 4](verification/PROOFS.md#sec-5)**　[`Paper.T4`](verification/formal/Unified/Paper.lean#L116) · [`gain_resolvent`](verification/formal/Unified/Reconstruction.lean#L13) · [`step_deriv`](verification/formal/Unified/Rolle.lean#L58) · [`wr_zero_above`](verification/formal/Unified/Rolle.lean#L72) · [`enough_shifts`](verification/formal/Unified/Polynomial.lean#L94) · [`finite_test`](verification/formal/Unified/Sampling.lean#L55) · [`universal_iff`](verification/formal/Unified/Master.lean#L31)

<a id="sec-5-1"></a>

### 5.1  Reconstruction in dimension three

Theorem 4 tests equality of spectra. Its proof also suggests a reconstruction of the polynomial coefficients. The dimension and trace fix the first two terms in

<a id="eq-u9"></a>

$$
P(z)=z^d+z^{d-1}+\sum_{j=2}^d e_j z^{d-j}.
$$

Each optimum gives $R=P'(z)/P(z)$ by (17). The condition $P'(z)=R P(z)$ is linear in the unknowns. The true spectrum gives a solution $P$. The difference $H$ of any other solution and $P$ has degree at most $d-2$ if nonzero and satisfies $H'P-HP'=0$ at all samples, contradicting the zero bound. The candidate need not come from a spectrum.

#### Three eigenvalues from two rational readings

Let $d=3$ and use priors $1/3,2/3$ in that order. Suppose the observed gains are $4/105,1/24$. With $a=1/3$ we obtain

<a id="eq-u10"></a>

$$
(z_1,R_1)=\left(\frac23,\frac{107}{35}\right),\qquad (z_2,R_2)=\left(\frac16,\frac{13}{2}\right).
$$

Substituting $P(z)=z^3+z^2+e_2 z+e_3$ gives two equations of the form

<a id="eq-19"></a>

$$
(zR-1)e_2+R e_3=3z^2+2z-R(z^3+z^2). \tag{19}
$$

Solving gives $e_2=11/36$ and $e_3=1/36$. Factoring,

<a id="eq-u11"></a>

$$
P(z)=\left(z+\frac12\right)\left(z+\frac13\right)\left(z+\frac16\right).
$$

Thus the input has eigenvalues $(1/2,1/3,1/6)$. The eigenvectors remain undetermined.

#### Exact identification and statistical estimation

The count $d-1$ is sufficient for exact optimal values. An experiment must separately estimate each optimum. Nearby priors can yield ill-conditioned equations, and repeated roots can amplify reconstruction errors. This argument gives neither a stability bound nor a count of state preparations.

**[Lean 4](verification/PROOFS.md#sec-5-1)**　[`polynomial_fits`](verification/formal/Unified/Reconstruction.lean#L59) · [`unique_reconstruction`](verification/formal/Unified/Reconstruction.lean#L70) · [`cubic_data`](verification/formal/Unified/Reconstruction.lean#L127) · [`cubic_equation_iff`](verification/formal/Unified/Reconstruction.lean#L109) · [`cubic_solution`](verification/formal/Unified/Reconstruction.lean#L115) · [`cubic_recovery`](verification/formal/Unified/Reconstruction.lean#L137)

<a id="sec-6"></a>

## 6  Finite entropy tests by mixing

Mix the test state with an independently prepared maximally mixed state. Write $\Delta_i=p_i-a$ and set

<a id="eq-20"></a>

$$
\rho_r=r\rho+(1-r)u,\qquad m_i(r)=a+r\Delta_i,\qquad B_p(r)=E(\rho_r). \tag{20}
$$

Since $u$ is scalar, the $m_i(r)$ are the eigenvalues of $\rho_r$. Preparing this mixture requires no knowledge of an eigenbasis of $\rho$.

<a id="thm-5"></a>

> **Theorem 5. Mixture test.** Choose any $d-1$ distinct fractions $r\in(0,1]$. The entropy deficits of the two mixtures agree at every selected fraction if and only if the original states are isospectral. The same holds for equal-prior gains.

**Proof.** $B_p$ is continuous on $[0,1]$. For $0\le r<1$, every $m_i(r)>0$, allowing termwise differentiation. From $\sum_i\Delta_i=0$ we get $B_p(0)=B'_p(0)=0$. For $0<r<1$ we have

<a id="eq-u12"></a>

$$
(\ln 2) B'_p(r)=\sum_i\Delta_i(\ln m_i(r)+1).
$$

<a id="eq-21"></a>

$$
(\ln 2) B''_p(r)=\sum_i\frac{\Delta_i^2}{m_i(r)},\qquad G_r(\rho)=r(1-r)(\ln 2)B''_p(r). \tag{21}
$$

Let $H=B_p-B_q$. Order the selected zeros and adjoin $H(0)=0$. Between consecutive zeros, Rolle’s theorem gives $d-1$ distinct interior zeros of $H'$. Adjoin $H'(0)=0$ and repeat to get $d-1$ distinct interior zeros of $H''$. The endpoint $1$ can occur only in the first step, which requires just continuity there. Now apply (21) and Theorem 4.

For prediction, substitute (20) into (5) for $0<r\le 1$ to get

<a id="eq-22"></a>

$$
G_{1/2}(\rho_r)=\frac{r}{2-r}\,G_{r/2}(\rho). \tag{22}
$$

The factor is positive and the induced priors are distinct interior points. Theorem 4 proves the gain test. Both converses follow by permutation invariance.

**[Lean 4](verification/PROOFS.md#sec-6)**　[`Paper.T5`](verification/formal/Unified/Paper.lean#L133) · [`blend_spectrum`](verification/formal/Unified/Mixture.lean#L20) · [`slope_entropy`](verification/formal/Unified/Dilution.lean#L73) · [`curvature_entropy`](verification/formal/Unified/Dilution.lean#L85) · [`gain_curvature`](verification/formal/Unified/Dilution.lean#L97) · [`rolle_anchored`](verification/formal/Unified/Dilution.lean#L12) · [`entropy_samples`](verification/formal/Unified/EntropySamples.lean#L11) · [`dilution`](verification/formal/Unified/Law.lean#L30) · [`mixed_tests`](verification/formal/Unified/Mixture.lean#L72)

<a id="sec-6-1"></a>

### 6.1  When the two laws imply each other

Let $\Gamma$ be a family of histories, each mapping the real line to density matrices. For $\rho,\tau\in\Gamma$ require the pointwise mixture $s\mapsto r\rho(s)+(1-r)\tau(s)$ to lie in $\Gamma$ for every fixed $r\in[0,1]$. Assume also that some $\tau\in\Gamma$ attains $u$ at some time $s_0$.

<a id="thm-6"></a>

> **Theorem 6. Family equivalence.** Fix any action as in Section 3. The following are equivalent. (i) $G_{1/2}$ is constant on every history. (ii) $E$ is constant on every history. (iii) Every history is isospectral. (iv) For every admissible $\nu$, $C_\nu$ is constant on every history. Constants may depend on the history.

#### Proof

Equation (10) gives (iv) from (iii). The two weights in Theorem 3 yield (i) and (ii) from (iv). Conversely let $T$ be either scalar. Each has unique zero $u$. For gain use (3). For entropy, any nonuniform spectrum has positive gain at every interior prior, so (14) is strictly positive.

If $T$ is constant on every history, then $T(\tau(s))=T(\tau(s_0))=0$, so $\tau(s)=u$ for every $s$. For any $\rho\in\Gamma$ and any times $s_1,s_2$, mixture closure and family conservation therefore give

<a id="eq-23"></a>

$$
T(r\rho(s_1)+(1-r)u)=T(r\rho(s_2)+(1-r)u). \tag{23}
$$

Take $r_j=j/d$ for $1\le j\le d-1$. These distinct interior points work for either $T$. Theorem 5 gives (iii). No sample is needed for $d=1$.

#### The role of the quantifier

Differentiability is unnecessary. Here conservation covers the mixed histories too. The fourth clause quantifies over all measures. A single fixed measure can fail, as the zero measure shows. Section 11 separates necessary comparisons from sufficient preparation hypotheses.

**[Lean 4](verification/PROOFS.md#sec-6-1)**　[`Paper.T6`](verification/formal/Unified/Paper.lean#L147) · [`sampling_grid`](verification/formal/Unified/Family.lean#L15) · [`white_prediction`](verification/formal/Unified/Family.lean#L46) · [`white_entropy`](verification/formal/Unified/Family.lean#L61) · [`white_path`](verification/formal/Unified/Family.lean#L69) · [`convex_family_equivalence`](verification/formal/Unified/Family.lean#L88) · [`family_total_iff`](verification/formal/Unified/Correspondence.lean#L74)

<a id="sec-7"></a>

## 7  Conservation from preparation hypotheses

We now derive conservation from preparation and evolution hypotheses without assuming that either scalar is constant. We use the minimum spectral layer theorem of [\[2\]](#ref-2) and give the steps of its proof needed here.

#### Histories and the accessible state space

Let $\mathcal A$ be the set of accessible whole-system states and $\Gamma$ a family of differentiable histories on the entire real line. Every slice belongs to $\mathcal A$, and every accessible state occurs at time zero on some history. Histories are closed under pointwise mixtures with fixed probabilities. Whenever two histories, possibly identical, pass through the same state, even at different times, their instantaneous derivatives agree there.

#### Approximation of minimum overlap

Assume $\mathcal A$ contains a positive definite state. For every nonuniform full-rank $A\in\mathcal A$ and every $\varepsilon>0$, require some $W\in\mathcal A$ such that

<a id="eq-24"></a>

$$
\operatorname{Tr}(AW)\le\lambda_{\min}(A)+\varepsilon. \tag{24}
$$

The overlap is a convex combination of eigenvalues. Thus (24) specifies the infimum, allowing it to be unattained. Equivalently, the same $W$ must satisfy $\operatorname{Tr}(AW)\le\lambda_i(A)+\varepsilon$ for every $i$. This is the formal condition in [\[2\]](#ref-2).

<a id="thm-7"></a>

> **Theorem 7. Unified conservation law.** Under these hypotheses every history is isospectral with all multiplicities. For every continuous unitary representation $U$ of a compact Hausdorff group, every fixed measure $\nu$ of Definition 3 and any two times,

<a id="eq-25"></a>

$$
C_\nu(\rho(s_1),U)=C_\nu(\rho(s_2),U). \tag{25}
$$

These sufficient hypotheses do not presuppose access to $u$ or unitary dynamics. Theorem 3 gives both scalar conservation laws. Sections 7.1–7.2 give the proof.

**[Lean 4](verification/PROOFS.md#sec-7)**　[`Paper.T7`](verification/formal/Unified/Paper.lean#L159) · [`nonscalar_iff`](verification/formal/Unified/MinimumOverlap.lean#L26) · [`bottom_le`](verification/formal/Unified/MinimumOverlap.lean#L17) · [`minimum_iff`](verification/formal/Unified/MinimumOverlap.lean#L49) · [`minimum_glb`](verification/formal/Unified/MinimumOverlap.lean#L62) · [`law_from_full_rank`](verification/formal/SymmetryOrderLaw/FullRank.lean#L69) · [`conservation_from_overlap`](verification/formal/Unified/MinimumOverlap.lean#L84)

<a id="sec-7-1"></a>

### 7.1  From mixtures to the lowest spectral projection

#### A common linear evolution

On Hermitian matrices let $\langle A,B\rangle=\operatorname{Tr}(AB)$. The derivative is a function of the state, affine by differentiation of mixtures. In a nontrivial real relation $\sum_i c_i A_i=0$, traces give $\sum_i c_i=0$. Separating and normalizing the positive and negative coefficients gives two mixtures of the same state. Their derivatives agree, so the derivatives obey the original relation.

Difference quotients and their limits lie in the finite-dimensional span. Thus $\dot\rho=L\rho$ for a common real-linear $L$. Uniqueness gives the flow $e^{sL}A$. For each real $s$ this maps $\mathcal A$ into itself and by continuity preserves its compact convex closure $K_0$.

#### The minimum-norm point on the lowest face

Mixing in a vanishing fraction of a positive definite state makes full-rank accessible states dense in $K_0$. For any $B\in K_0$ and any state $Y$,

<a id="eq-26"></a>

$$
\exists W\in K_0,\qquad \langle B,W-Y\rangle\le0. \tag{26}
$$

Indeed apply (24) along full-rank approximants $B_n$, using $\lambda_{\min}(B_n)\le\langle B_n,Y\rangle$. Let the errors vanish and take a convergent subsequence of the witnesses. Uniform inputs give equality. Fix $A\in K_0$ with lowest projection $P$ and take $Y=P/\operatorname{Tr}P$. By (26) the face $F=\{X\in K_0:\langle A,X-Y\rangle=0\}$ is nonempty. All higher spectral weights vanish there, so $\operatorname{Tr}(PX)=1$ and $\langle Y,X-Y\rangle=0$.

Minimize the norm on $F$ at $Z$. Use (26) with $B=(1-e)A+eZ$, $0<e<1$. Since $\langle A,W_e-Y\rangle\ge0$, we get $\langle Z,W_e-Y\rangle\le0$. Take a subsequential limit $W\in F$ as $e\to0$. The right derivative of squared norm along $ZW$ gives $\langle Z,W-Z\rangle\ge0$. Thus $\|Z-Y\|^2=\langle Z,Z-Y\rangle\le0$ and $Y=Z\in K_0$.

**[Lean 4](verification/PROOFS.md#sec-7-1)**　[`HistoryData.generator`](verification/formal/SymmetryOrderLaw/Mixing.lean#L113) · [`HistoryData.flow`](verification/formal/SymmetryOrderLaw/Histories.lean#L56) · [`full_rank_dense`](verification/formal/SymmetryOrderLaw/FullRank.lean#L27) · [`closure_trials`](verification/formal/SymmetryOrderLaw/Approximation.lean#L28) · [`beats_of_dense`](verification/formal/SymmetryOrderLaw/Minimum.lean#L97) · [`minimum_layer`](verification/formal/SymmetryOrderLaw/Minimum.lean#L77) · [`recover_face`](verification/formal/SymmetryOrderLaw/Density.lean#L144)

<a id="sec-7-2"></a>

### 7.2  Recovering every layer and proving zero drift

#### Turning any layer into the lowest one

Proceed in increasing eigenvalue order. Suppose every normalized projection $P_b/\operatorname{Tr}P_b$ with $b<\lambda$ is already in $K_0$. Form

<a id="eq-27"></a>

$$
A'=A+\sum_{b<\lambda}(\lambda+1-b)P_b. \tag{27}
$$

After dividing by its trace this is a convex mixture of known states in $K_0$. The lower eigenvalues have been raised to $\lambda+1$ before normalization. Thus the target is now the lowest layer, and Section 7.1 gives $P_\lambda/\operatorname{Tr}P_\lambda\in K_0$. Induction covers every distinct eigenvalue.

#### Freeze the projection and use two-sided extrema

Fix a time $s_0$, put $A=\rho(s_0)$ and freeze $P=P_\lambda$. Let $w=\operatorname{Tr}(PA)$. If $0<w<1$, write $A=wY+(1-w)Z$ using $Y=P/\operatorname{Tr}P$ and the normalized mixture $Z$ of all remaining layers. Both states belong to $K_0$.

The functions $\operatorname{Tr}(P e^{sL}Y)$ and $\operatorname{Tr}(P e^{sL}Z)$ stay in $[0,1]$ and attain 1 and 0 respectively at $s=0$. Both derivatives vanish. Linearity of $L$ gives (28). When $w=0$ or $1$, apply the extremum argument directly to the original history.

<a id="eq-28"></a>

$$
\operatorname{Tr}(P_\lambda(s_0)\dot\rho(s_0))=0\quad\forall s_0\in\mathbb R,\ \forall\lambda\in\operatorname{spec}\rho(s_0). \tag{28}
$$

#### Power traces and multiplicities

For $k\ge1$ use the product rule and cyclicity, with $\lambda^0=1$, to obtain

<a id="eq-29"></a>

$$
\frac{d}{ds}\operatorname{Tr}(\rho^k)=k\sum_\lambda\lambda^{k-1}\operatorname{Tr}(P_\lambda\dot\rho). \tag{29}
$$

All power traces are constant, including the zeroth trace $d$. Interpolate each indicator on the union of two spectra and take traces to recover multiplicities. Conversely, isospectrality makes (29) vanish. Since $k-1$ runs over all nonnegative integers, interpolation at each time isolates every block in (28). Equation (10) completes Theorem 7. On any differentiable state history, (28) is also equivalent to conservation for all admissible measures, by Theorem 4.

**[Lean 4](verification/PROOFS.md#sec-7-2)**　[`raised_ray`](verification/formal/SymmetryOrderLaw/Lowest.lean#L41) · [`all_layers`](verification/formal/SymmetryOrderLaw/Lowest.lean#L142) · [`pairs_from_minimum`](verification/formal/SymmetryOrderLaw/Recovery.lean#L106) · [`branch_rate_zero`](verification/formal/SymmetryOrderLaw/Branches.lean#L41) · [`block_power_rate`](verification/formal/Unified/MinimumOverlap.lean#L76) · [`drift_iff_spectrum`](verification/formal/SymmetryOrderLaw/Equivalence.lean#L91) · [`drift_iff_every_total`](verification/formal/Unified/Correspondence.lean#L98)

<a id="sec-8"></a>

## 8  Finite tests for the scale family

Equation (2) of [\[1\]](#ref-1) also introduces a symmetry–order sum indexed by a nonnegative scale $c$. For a probability spectrum $p$, write

<a id="eq-30"></a>

$$
F_c(p)=\sum_{i=1}^d\frac{p_i^2}{1+c p_i^2},\qquad F_0(p)=\operatorname{Tr}(\rho^2). \tag{30}
$$

Theorem 7 implies conservation at each fixed scale under the preparation hypotheses. There is a finite converse.

<a id="thm-8"></a>

> **Theorem 8. Scale test.** Fix any $d-1$ distinct positive scales. Two states are isospectral if and only if the purities and the values of $F_c$ at all chosen scales agree. This test is equivalent to the finite prior test of Theorem 4.

**Proof.** Set $P_2(z)=\prod_i(z+p_i^2)$ and define $Q_2$ similarly for $q$. Equal purities give equal second coefficients. For positive scales, elementary division gives

<a id="eq-31"></a>

$$
\frac{1}{p_i^2+c^{-1}}=c-c^2\frac{p_i^2}{1+c p_i^2}. \tag{31}
$$

Summation gives $P_2'(1/c)/P_2(1/c)=dc-c^2 F_c(p)$. The logarithmic derivatives therefore agree at $d-1$ distinct positive shifts. The two leading coefficients agree, so a nonzero $P_2-Q_2$ has degree at most $d-2$. Since $Q_2$ has nonnegative coefficients, the zero bound in (18) forces $P_2=Q_2$. The squared spectra coincide, and nonnegativity allows taking square roots. The converse follows from (30).

#### What each test measures

The prior test varies preparation probabilities and labels. The mixture test varies the input for a fixed scoring rule. The scale test varies a nonlinear spectral function and also measures purity. These exact tests establish the same spectral statement. Their units, normalizations and experimental costs may differ.

**[Lean 4](verification/PROOFS.md#sec-8)**　[`Paper.T8`](verification/formal/Unified/Paper.lean#L179) · [`purity_zero_scale`](verification/formal/Unified/Endpoints.lean#L51) · [`scale_resolvent`](verification/formal/Unified/Scales.lean#L9) · [`enough_shifts`](verification/formal/Unified/Polynomial.lean#L94) · [`scale_test`](verification/formal/Unified/Scales.lean#L21) · [`scales_iff_priors`](verification/formal/Unified/Scales.lean#L62)

<a id="sec-8-1"></a>

### 8.1  Recovering entropy from the scale curve

Write $F_c(u)=d a^2/(1+c a^2)$. The scale totals of [\[1\]](#ref-1) determine the deficit of [\[2\]](#ref-2).

<a id="thm-9"></a>

> **Theorem 9. Scale integral.** For every probability spectrum the following integral converges absolutely and gives the same total as (14).

<a id="eq-32"></a>

$$
E(\rho)=-\frac{1}{2\pi\ln 2}\int_0^\infty\frac{\ln c}{\sqrt c}\big[F_c(\rho)-F_c(u)\big]\,dc. \tag{32}
$$

**Proof.** Put $L(y)=\ln y/(1+y^2)$. On $(0,1]$, $|L(y)|\le|\ln y|$ is integrable. In the tail use $y=1/z$, giving $L(1/z)/z^2=-L(z)$. The integral on the positive axis therefore converges absolutely and equals zero. We also have $\int_0^\infty (1+y^2)^{-1}\,dy=\pi/2$.

For $x>0$ substitute $y=vx$ to obtain

<a id="eq-33"></a>

$$
\int_0^\infty\frac{x^2\ln v}{1+v^2 x^2}\,dv=x\int_0^\infty\frac{\ln y-\ln x}{1+y^2}\,dy=-\frac{\pi}{2}x\ln x. \tag{33}
$$

When $x=0$ both sides vanish. Sum over the spectrum and subtract the corresponding uniform sum to get

<a id="eq-u13"></a>

$$
\int_0^\infty \ln v\,[F_{v^2}(\rho)-F_{v^2}(u)]\,dv=-\frac{\pi}{2}(\ln 2)E(\rho).
$$

Now set $c=v^2$, so $(\ln c)\,dc/\sqrt c=4\ln v\,dv$. This gives (32).

#### Why the transform concerns totals

The weight changes sign at $c=1$. In [\[1\]](#ref-1) the scale symmetry term is $\|P Y_c(\rho)\|_2^2$, where $P$ averages and $Y_c(\rho)=\rho(I+c\rho^2)^{-1/2}$. The norm is Hilbert–Schmidt. Take the pure state at $\theta=\pi/2$ in Section 3.1. Then $P\rho=u$ and $Y_1=\rho/\sqrt2$. Its symmetry term is $\operatorname{Tr}(u^2)/2=1/4$, whereas $F_1(u)=2/5$. Averaging first would change the answer.

**[Lean 4](verification/PROOFS.md#sec-8-1)**　[`Paper.T9`](verification/formal/Unified/Paper.lean#L197) · [`uniform_scale`](verification/formal/Unified/Endpoints.lean#L57) · [`logMoment_zero`](verification/formal/Unified/ScaleIntegral.lean#L46) · [`scale_atom_integral`](verification/formal/Unified/ScaleIntegral.lean#L55) · [`scale_entropy`](verification/formal/Unified/ScaleIntegral.lean#L96) · [`scale_transform`](verification/formal/Unified/ScaleIntegral.lean#L118) · [`scale_counterexample`](verification/formal/Unified/ScaleSplit.lean#L89)

<a id="sec-9"></a>

## 9  One input through a unital channel

Access to mixtures at every time is one way of deducing isospectrality from a scalar conservation law. If a unital channel of the same dimension connects two states, one scalar comparison on that pair suffices.

<a id="thm-10"></a>

> **Theorem 10. Single-input criterion.** Let $\Phi$ be completely positive and trace preserving with $\Phi(I)=I$. Let $p,q$ be the spectra of $\rho,\Phi(\rho)$. For any fixed $0<t<1$,

<a id="eq-34"></a>

$$
G_t(q)=G_t(p)\ \Longleftrightarrow\ E(q)=E(p)\ \Longleftrightarrow\ q\sim p. \tag{34}
$$

Here $q\sim p$ means equality up to permutation.

**Proof.** Choose input and output eigenbases $v_j,w_i$ and Kraus operators $K_\alpha$ [\[9\]](#ref-9). Set $T_{ij}=\sum_\alpha|\langle w_i,K_\alpha v_j\rangle|^2$. Trace preservation and unitality make every column and row sum one, and $q=Tp$. This is a doubly stochastic mixing [\[7\]](#ref-7).

Write $m(x)=tx+(1-t)a$ and $g(x)=t(1-t)(x-a)^2/m(x)$. For $x,y\ge0$, differentiation gives $g'(y)=(1-t)(1-a^2/m(y)^2)$ with exact remainder

<a id="eq-35"></a>

$$
g(x)-g(y)-g'(y)(x-y)=\frac{t(1-t)a^2(x-y)^2}{m(x)m(y)^2}. \tag{35}
$$

Set $x=p_j,y=q_i$ and sum with weights $T_{ij}$. Linear terms cancel in each row since $q=Tp$. The remainders give $G_t(p)\ge G_t(q)$ with equality exactly when $T_{ij}>0$ implies $p_j=q_i$. For any value $b$, the total weight from columns with $p_j=b$ then equals that received by rows with $q_i=b$. Unit column and row sums give equal multiplicities.

If the spectra differ, the drop is strict at every interior prior. Equation (14) then gives a strict drop in deficit. Equal spectra preserve both. One preserved input cannot certify a unitary channel. Complete dephasing, for example, fixes every diagonal state.

**[Lean 4](verification/PROOFS.md#sec-9)**　[`Paper.T10`](verification/formal/Unified/Paper.lean#L208) · [`representation`](verification/formal/SymmetryOrder/Quantum/Choi.lean#L63) · [`transition_doubly`](verification/formal/SymmetryOrder/Core.lean#L656) · [`atom_hasDerivAt`](verification/formal/Unified/OneInput.lean#L11) · [`remainder`](verification/formal/Unified/Strict.lean#L20) · [`transfer_remainder`](verification/formal/Unified/OneInput.lean#L26) · [`transition_equality`](verification/formal/Unified/OneInput.lean#L50) · [`unital_spectrum`](verification/formal/Unified/OneInput.lean#L86)

<a id="sec-9-1"></a>

### 9.1  Three inputs for a single channel

Assume only complete positivity and trace preservation in the same dimension. Following (5) of [\[1\]](#ref-1), choose three inputs in a fixed basis, with $p$ a probability vector of distinct entries. For $d=1$ all three coincide.

<a id="eq-36"></a>

$$
u,\qquad D=\operatorname{diag}(p),\qquad |+\rangle\langle+|,\quad |+\rangle=d^{-1/2}\sum_j|j\rangle. \tag{36}
$$

These inputs are related to the use of a nondegenerate state and a coherent state in gate characterization [\[8\]](#ref-8). We compare scalar readings before and after the channel, without specifying a target unitary.

<a id="thm-11"></a>

> **Theorem 11. Three-input criterion.** Fix $0\le c\le4/3$. Each of the following tests, applied to all three inputs, is equivalent to the existence of one unitary $V$ such that $\Phi(X)=VXV^\dagger$ for every $X$. The tests are preservation of $E$, preservation of $G_{1/2}$ and preservation of $F_c$.

**Proof.** Preservation of $E$ or $G_{1/2}$ fixes $u$ by uniqueness of the zero. Thus the channel is unital. Theorem 10 gives equal spectra for the other two inputs and their outputs. Order both spectra for $D$ identically. Equality of the gains after summing (35) allows $T_{ij}>0$ only when $p_i=p_j$. Distinctness and row sums give $T=I$.

Rotate the output basis back. Each off-diagonal sum of squared moduli vanishes, so every Kraus operator is diagonal. The sum of outer products of $K_\alpha|+\rangle$ has rank one, so these vectors are collinear. Every coordinate of $|+\rangle$ is nonzero, giving $K_\alpha=b_\alpha H$. Trace preservation yields $(\sum_\alpha |b_\alpha|^2)H^\dagger H=I$. Normalize and undo the rotation to obtain unitary conjugation.

Sufficiency of the scale test is the three-state theorem of [\[1\]](#ref-1) on the stated interval. The converse follows because unitary conjugation preserves every spectral function. All three inputs must pass through the same channel.

**[Lean 4](verification/PROOFS.md#sec-9-1)**　[`Paper.T11`](verification/formal/Unified/Paper.lean#L224) · [`entropy_white`](verification/formal/Unified/Channels.lean#L82) · [`entropy_criterion`](verification/formal/Unified/Probes.lean#L30) · [`criterion`](verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) · [`three_iff`](verification/formal/SymmetryOrder/Quantum/Exact.lean#L109) · [`three_tests`](verification/formal/Unified/Master.lean#L86)

<a id="sec-10"></a>

## 10  Two exact counterexamples in dimension three

#### Example 1. Equal deficits and unequal gains

Take diagonal states with $p=(1/6,1/6,2/3)$ and $q=(1/18,4/9,1/2)$. With denominator 18, the numerators are $(3,3,12)$ and $(1,8,9)$. Since $3^6\cdot12^{12}=8^8\cdot9^9$, the entropies agree. Expanding that of $p$ gives $\log_2 3-1/3$ bits. Thus

<a id="eq-37"></a>

$$
E(p)=E(q)=\frac13,\qquad G_{1/2}(p)=\frac19,\qquad G_{1/2}(q)=\frac{13}{105}. \tag{37}
$$

#### Example 2. Equal gains and unequal deficits

Take $x=(1/9,1/9,7/9)$ and $y=(0,1/2,1/2)$. Their entropies in natural units are $\ln9-(7/9)\ln7$ and $\ln2$. Since $9^9<2^9\cdot7^7$, we have

<a id="eq-38"></a>

$$
G_{1/2}(x)=G_{1/2}(y)=\frac15,\qquad E(y)<E(x). \tag{38}
$$

![Gain densities for the two counterexamples](figures/separation.svg)

*Figure 2. The ordinate is $G_t/t$. The left pair has equal areas and unequal midpoints. The right pair has equal midpoints and unequal areas. The continuous extension gives $1/3$ for $y$ at $t=1$.*

These are comparisons of two states. They do not supply the family hypotheses of Theorem 6. In dimension two, Theorems 4 and 5 require only one setting each, with $r=1$ in the latter.

**[Lean 4](verification/PROOFS.md#sec-10)**　[`Examples.integer_checks`](verification/formal/Unified/ExactExamples.lean#L26) · [`Examples.common_third`](verification/formal/Unified/ExactExamples.lean#L11) · [`Examples.same_bits_different_gain`](verification/formal/Unified/Examples.lean#L23) · [`Examples.same_gain_different_bits`](verification/formal/Unified/Examples.lean#L48) · [`Examples.matrix_separations`](verification/formal/Unified/ExactExamples.lean#L40)

<a id="sec-11"></a>

## 11  What survives without preparation assumptions?

Throughout the next sections a history is any map $\rho:\mathbb R\to\mathcal D_d$ into the density matrices of a fixed dimension. Write $G=G_{1/2}$, $E=\log_2d-S_{\mathrm{vN}}$, and $X\sim Y$ for equality of spectra. Let $I(\Gamma)$ mean that each history is isospectral. Set

<a id="eq-39"></a>

$$
K_F(\Gamma)\iff\forall\rho\in\Gamma\ \forall s,t,\quad F(\rho(s))=F(\rho(t)). \tag{39}
$$

<a id="thm-12"></a>

> **Theorem 12. Universal implications.** Fix either direction $F\to H$, with $(F,H)=(G,E)$ or $(E,G)$. The implication $K_F(\Gamma)\Rightarrow K_H(\Gamma)$ holds for every $\Gamma$ exactly when $d\le2$. Both predicates then coincide with $I(\Gamma)$.

**Proof.** In dimension one there is a single state. In dimension two use $r=1$ in Theorem 5. In dimension three a jump between the states in (37) or (38) suffices. Sections 11.8–11.9 give full-rank analytic examples for every $d\ge3$, ruling out a remedy by smoothness alone.

#### Equivalence and isospectrality

In any dimension $I(\Gamma)$ is equivalent to $K_{C_\nu}(\Gamma)$ for every admissible $\nu$, by Theorem 4 at each pair of times. The logical equivalence $K_G\Leftrightarrow K_E$ also holds when both predicates fail. Even joint truth need not imply $I(\Gamma)$, as Theorem 24 shows.

A weakest hypothesis depends on the scope of the guarantee. We distinguish a fixed family, all its subfamilies and all families subject to a restriction on pairs.

**[Lean 4](verification/PROOFS.md#sec-11)**　[`Paper.T12`](verification/formal/Unified/PaperExtension.lean#L24) · [`dimension_iff`](verification/formal/Unified/Threshold.lean#L134) · [`small_family`](verification/formal/Unified/Threshold.lean#L38) · [`all_measures`](verification/formal/Unified/Comparison.lean#L113) · [`separate_failures`](verification/formal/Unified/Threshold.lean#L108)

<a id="sec-11-1"></a>

### 11.1  Conservation as a finite balance of spectral gaps

<a id="def-4"></a>

#### Definition 4. A common grid and balance

For states $X,Y$ with spectra $p,q$, sort the distinct entries of both spectra together with $0,1$ as $x_0<\cdots<x_{n+1}$. Any strictly increasing nonnegative grid containing both spectra also works. Write $v_+=\max(v,0)$ and set

<a id="eq-40"></a>

$$
H_p(x)=\sum_i(p_i-x)_+,\qquad D_j=H_p(x_j)-H_q(x_j). \tag{40}
$$

For a scalar function $f$ take secant slopes and their differences, with $0\le i\le n$ and $1\le j\le n$.

<a id="eq-41"></a>

$$
m_i^f=\frac{f(x_{i+1})-f(x_i)}{x_{i+1}-x_i},\qquad w_j^f=m_j^f-m_{j-1}^f. \tag{41}
$$

Use $f_G(x)=(x-a)^2/[2(x+a)]$ and $f_E(x)=x\ln x$ with $f_E(0)=0$. For $F=G,E$, write $B_F(X,Y)$ when

<a id="eq-42"></a>

$$
\sum_{j=1}^n w_j^{f_F}(D_j)_+=\sum_{j=1}^n w_j^{f_F}(-D_j)_+. \tag{42}
$$

#### Both weights are positive

The secant of $f_G$ on $[x,y]$ has slope $1/2-2a^2/[(x+a)(y+a)]$, strictly increasing on successive intervals. The function $f_E$ is strictly convex on the positive axis. When $x_0=0$, the first slope is $\ln x_1$, still below the next slope. No derivative at zero is needed.

Equation (42) balances the two signs of the same gaps. Theorem 13 makes its truth independent of the grid.

**[Lean 4](verification/PROOFS.md#sec-11-1)**　[`Paper.D4`](verification/formal/Unified/PaperExtension.lean#L28) · [`exists_grid`](verification/formal/Unified/Interpolation.lean#L22) · [`gain_secant`](verification/formal/Unified/Balance.lean#L20) · [`gain_bend`](verification/formal/Unified/Balance.lean#L31) · [`log_bend`](verification/formal/Unified/Balance.lean#L13) · [`interpolation`](verification/formal/Unified/Interpolation.lean#L78)

<a id="sec-11-2"></a>

### 11.2  Exact decomposition and comparable spectra

<a id="thm-13"></a>

> **Theorem 13. Balance criterion.** Write $\Delta F=F(X)-F(Y)$. On every common grid of Definition 4,

<a id="eq-43"></a>

$$
\Delta G=\sum_j w_j^{f_G}D_j,\qquad (\ln 2)\Delta E=\sum_j w_j^{f_E}D_j. \tag{43}
$$

Thus $B_F(X,Y)\iff F(X)=F(Y)$. All interior gaps vanish exactly when $X\sim Y$. If the gaps are all nonnegative or all nonpositive, either balance is equivalent to equality of spectra.

#### Proof

For arbitrary nodal data $f$, the polygonal line below starts at the correct value. Its slope on interval $i$ telescopes to $m_i^f$. Thus at every knot $x$,

<a id="eq-44"></a>

$$
f(x)=f(x_0)+m_0^f(x-x_0)+\sum_{j=1}^n w_j^f(x-x_j)_+. \tag{44}
$$

Sum over each spectrum and subtract. The first two terms cancel by equal dimension and trace. The two choices of $f$ give (43). If all gaps vanish, the sums agree for every $f$. Node indicators recover all multiplicities. Permutation invariance gives the converse. Strict positivity of each weight proves the last assertion.

#### A sufficient condition without mixtures

Write $X\succeq Y$ if $H_p(x)\ge H_q(x)$ for all real $x$. Both functions are affine between knots and agree outside the grid. Comparability therefore takes finitely many checks. Equivalently $\sum_i f(p_i)\ge\sum_i f(q_i)$ for every real convex $f$. Use $w_j^f\ge0$ in (44) for one direction and $f(z)=(z-x)_+$ for the other. If every pair on each history is comparable, either conservation law is equivalent to isospectrality. For incomparable pairs, cancellation matters.

**[Lean 4](verification/PROOFS.md#sec-11-2)**　[`Paper.T13`](verification/formal/Unified/PaperExtension.lean#L33) · [`deltas`](verification/formal/Unified/Balance.lean#L77) · [`cancel_iff`](verification/formal/Unified/Balance.lean#L50) · [`balances`](verification/formal/Unified/Balance.lean#L88) · [`all_cuts`](verification/formal/Unified/Balance.lean#L96) · [`ordered_test`](verification/formal/Unified/Balance.lean#L114) · [`finite_order`](verification/formal/Unified/FiniteOrder.lean#L30) · [`convex_order`](verification/formal/Unified/FiniteOrder.lean#L34)

<a id="sec-11-3"></a>

### 11.3  Weakest conditions for three quantifiers

Fix $F\to H$. Let $W_F(\Gamma)$ assert that some two times on some history in $\Gamma$ fail $B_F$. Write $J(\Gamma)$ for $K_F(\Gamma)\Rightarrow K_H(\Gamma)$.

<a id="thm-14"></a>

> **Theorem 14. Necessary and sufficient tests.** For one family and for its subfamilies, respectively,

<a id="eq-45"></a>

$$
J(\Gamma)\iff\big(W_H(\Gamma)\Rightarrow W_F(\Gamma)\big), \tag{45}
$$

<a id="eq-46"></a>

$$
(\forall\Lambda\subseteq\Gamma,\ J(\Lambda))\iff\forall\rho\in\Gamma,\ J(\{\rho\}). \tag{46}
$$

If the only restriction is that every pair along a history belongs to a reflexive symmetric relation $R$, the largest relation guaranteeing $J$ for all such families is

<a id="eq-47"></a>

$$
R_{F\to H}=\{(X,Y):B_F(X,Y)\Rightarrow B_H(X,Y)\}. \tag{47}
$$

**Proof.** Theorem 13 gives $W_F=\neg K_F$, so (45) is contraposition. In (46) take singletons for necessity and apply the hypothesis history by history for sufficiency. Inclusion in (47) suffices. For any additional pair $X,Y$, use $X$ at time zero and $Y$ elsewhere. Reflexivity and symmetry admit every pair on this jump. The source is constant and the target varies. This argument permits discontinuities.

For both directions intersect the two relations. In (45) the witnesses can come from different histories. Combining the two jumps of §10 makes both conservation predicates false and their equivalence true. This logical boundary alone gives no preparation procedure. The next tests use structure instead. For continuous histories see §§13.7–13.8.

**[Lean 4](verification/PROOFS.md#sec-11-3)**　[`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`family_both`](verification/formal/Unified/Sharp.lean#L49) · [`every_subfamily`](verification/formal/Unified/Sharp.lean#L63) · [`allowed_iff`](verification/formal/Unified/Sharp.lean#L77) · [`jump_read`](verification/formal/Unified/Sharp.lean#L123) · [`largest`](verification/formal/Unified/Sharp.lean#L134)

<a id="sec-11-4"></a>

### 11.4  Finite comparisons across histories

Write $D_rX=rX+(1-r)u$ for $0<r\le1$. Take all density matrices as vertices. Join two if they occur on one allowed history or if they have the same spectrum. Finite chains, including paths of length zero, define an equivalence relation $\simeq_\Gamma$.

<a id="def-5"></a>

#### Definition 5. Available comparisons

For states $X,Y$ on one history put

<a id="eq-48"></a>

$$
A_\Gamma(X,Y)=\{r\in(0,1]:D_rX\simeq_\Gamma D_rY\}. \tag{48}
$$

Call the test complete if every such pair is comparable or $A_\Gamma(X,Y)$ contains at least $d-1$ distinct numbers. Each pair may use its own fractions and chains. The fraction 1 is always available.

<a id="thm-15"></a>

> **Theorem 15. Finite comparisons.** Completeness gives $K_G(\Gamma)\Leftrightarrow I(\Gamma)\Leftrightarrow K_E(\Gamma)$. It suffices to require completeness conditionally, whenever every history meeting $u$ stays at $u$ for all times.

**Proof.** Assume $K_F$. Both types of edge preserve $F$, hence so does each chain. For comparable endpoints apply Theorem 13. Otherwise use equality at the fractions in (48) and Theorem 5 to recover the original spectra. Isospectrality implies both laws. The conditional form follows because $F(X)=0\iff X=u$.

Only endpoints enter the test. Neither a full mixed history nor the preparation of $u$ is required.

**[Lean 4](verification/PROOFS.md#sec-11-4)**　[`Paper.D5`](verification/formal/Unified/PaperExtension.lean#L48) · [`Paper.T15`](verification/formal/Unified/PaperExtension.lean#L54) · [`linked_value`](verification/formal/Unified/Connections.lean#L18) · [`connected_tests`](verification/formal/Unified/Connections.lean#L39) · [`mixed_tests`](verification/formal/Unified/Mixture.lean#L72)

<a id="sec-11-5"></a>

### 11.5  When one contraction rule suffices

#### Choosing a fraction for each pair

Let $L$ contain all pairs on one history and be contained in $\simeq_\Gamma$. For each incomparable pair in $L$ require some $0<s<1$ such that

<a id="eq-49"></a>

$$
(X,Y)\in L\quad\Longrightarrow\quad (D_sX,D_sY)\in L. \tag{49}
$$

This suffices for completeness in Theorem 15. Indeed the diluted spectrum satisfies

<a id="eq-50"></a>

$$
H_{D_r p}(rx+(1-r)a)=rH_p(x),\qquad D_sD_r=D_{sr}. \tag{50}
$$

Each positive part scales by $r$, preserving incomparability. Iterating (49) yields $1,s_1,s_1s_2,\ldots$ in strictly decreasing order. Finite induction gives the required $d-1$ fractions with the resulting pairs still in $L$. Neither infinitely many preparations nor convergence of the products to zero is needed.

#### Relation to the original hypotheses

If $D_s\rho\in\Gamma$ for every $\rho\in\Gamma$ at one fixed $0<s<1$, take $L$ to be co-occurrence on a history. One repeatable operation suffices. Arbitrary histories need not be mixable and no history has to visit $u$.

Under Theorem 6, if every history meeting $u$ stays there, the constant history $u$ belongs to the family. Midpoints with it give the operation above. This proves the conditional test of Theorem 15 from the original hypotheses. A visit alone would not justify using a constant history.

**[Lean 4](verification/PROOFS.md#sec-11-5)**　[`scaled_cut`](verification/formal/Unified/Connections.lean#L79) · [`dominates_reflect`](verification/formal/Unified/Connections.lean#L88) · [`descending`](verification/formal/Unified/Adaptive.lean#L26) · [`adaptive_complete`](verification/formal/Unified/Adaptive.lean#L61) · [`one_step_iff`](verification/formal/Unified/Adaptive.lean#L82) · [`original_implies`](verification/formal/Unified/Adaptive.lean#L92) · [`stationary_iff`](verification/formal/Unified/Adaptive.lean#L102)

<a id="sec-11-6"></a>

### 11.6  Approximation at two times

<a id="def-6"></a>

#### Definition 6. Two-time mixing and limiting visits

Use the ordinary matrix topology for closures. Let $P_{st}$ be the pairs observed at prescribed times $s,t$ on one history and $V$ the set of all visited states,

<a id="eq-51"></a>

$$
P_{st}=\{(\rho(s),\rho(t)):\rho\in\Gamma\},\quad V=\bigcup_{\rho\in\Gamma}\rho(\mathbb R). \tag{51}
$$

For each $s,t$ require just one $r=r(s,t)\in(0,1)$ such that for all $P,Q\in P_{st}$, using the same fraction in both components,

<a id="eq-52"></a>

$$
rP+(1-r)Q\in\overline{P_{st}}. \tag{52}
$$

<a id="thm-16"></a>

> **Theorem 16. Limiting comparisons.** If $u\in\overline V$ and (52) holds, either conservation law is equivalent to isospectrality on each history. A separate sufficient condition is that every pair $P$ in every $\overline{P_{st}}$ admit some $0<b<1$ with $D_bP\in\overline{P_{st}}$. This condition needs no limiting visit.

**Proof.** Start with the second condition. Under $K_F$, continuity of $F$ extends equality to every pair in the closure. Iterate the contraction finitely as in (50) and apply Theorem 5. Lean encodes these pairs as auxiliary jumps so that the adaptive comparison applies.

Now take $\gamma_n(t_n)\to u$. For fixed $s,t$ compactness gives a convergent subsequence of $(\gamma_n(s),\gamma_n(t))$. Conservation forces both limiting readings to be $F(u)=0$, hence the limit is $(u,u)$. Continuity extends (52) to two closure points. Taking $Q=(u,u)$ gives the second condition.

**[Lean 4](verification/PROOFS.md#sec-11-6)**　[`Paper.D6`](verification/formal/Unified/PaperExtension.lean#L65) · [`Paper.T16`](verification/formal/Unified/PaperExtension.lean#L69) · [`pair_equal`](verification/formal/Unified/NearWhite.lean#L38) · [`simultaneous`](verification/formal/Unified/NearWhite.lean#L47) · [`local_suffices`](verification/formal/Unified/Approximate.lean#L39) · [`approximate`](verification/formal/Unified/Approximate.lean#L50)

<a id="sec-11-7"></a>

### 11.7  Continuity and a strict weakening

#### Why the limit is valid

The state space is compact. In its product with $[0,1]^d$ the equations $\operatorname{Tr}X^k=\sum_i p_i^k$ for $k\ge0$ define a closed set. Interpolation recovers multiplicities from power sums. For a continuous symmetric sum, impose membership in a closed set and project to states. The projection is compact and equals the inverse image in question. This works for $x\ln x$ at zero and for $f_G$.

#### A three-dimensional rotation

Rotate in the first coordinate plane, leaving the third coordinate fixed. Put

<a id="eq-u14"></a>

$$
U_s=\begin{pmatrix}\cos s&-\sin s&0\\ \sin s&\cos s&0\\ 0&0&1\end{pmatrix},\qquad p=(1/2,1/6,1/3).
$$

Set $\gamma(s)=U_s\operatorname{diag}(p)U_s^*$ and take the family

<a id="eq-53"></a>

$$
A=\{1\}\cup\big((0,1)\setminus\mathbb Q\big),\qquad\Gamma=\{D_r\gamma:r\in A\}. \tag{53}
$$

Every history is full rank, analytic and periodic. The first two diagonal entries switch between $s=0$ and $s=\pi/2$, so the original path varies. Equation (3) gives $G(\gamma)=1/60+1/36=2/45$. Density of $A$ gives limiting visits and approximate midpoints at any two times, proving (52). Each path is isospectral and positive fractions exclude $u$. A matrix at one time determines the fraction. Convexity fails at $1/2$, which lies between 1 and any irrational fraction below $1/2$.

No fixed $\lambda\in(0,1)$ preserves the family. Rational $\lambda$ sends 1 outside $A$. For irrational $\lambda$ take rational $0<q<\lambda$. Then $q/\lambda\in A$ but $q\notin A$.

**[Lean 4](verification/PROOFS.md#sec-11-7)**　[`continuous_reading`](verification/formal/Unified/Continuity.lean#L37) · [`level_continuous`](verification/formal/Unified/Continuity.lean#L60) · [`Rays.dense`](verification/formal/Unified/Rays.lean#L22) · [`Rays.no_step`](verification/formal/Unified/Rays.lean#L72) · [`Rays.not_convex`](verification/formal/Unified/DenseFamily.lean#L14) · [`Rays.two_time`](verification/formal/Unified/DenseFamily.lean#L68) · [`Rays.strict_example`](verification/formal/Unified/StrictExample.lean#L30) · [`Rays.rotation_unitary`](verification/formal/Unified/Rotation.lean#L18) · [`Rays.changes`](verification/formal/Unified/Rotation.lean#L65) · [`Rays.rotation_gain`](verification/formal/Unified/Rotation.lean#L54)

<a id="sec-11-8"></a>

### 11.8  Why neither original hypothesis suffices alone

<a id="thm-17"></a>

> **Theorem 17. Separate failures.** In every $d\ge3$ and for either direction $F\to H$, there are two counterfamilies. One is convex and misses $u$. The other visits $u$ and fails convexity. All histories are real analytic, periodic and everywhere positive definite.

#### Two independent readings on the open simplex

Start in $d=3$, write $p=(x,y,z)$ with $z=1-x-y$, and set $\Phi(x,y)=(E(p),G(p))$ near $p_*=(4,2,1)/7$. For $\xi=x,y$ the chain rule gives

<a id="eq-u15"></a>

$$
\partial_\xi E=\frac{\ln(\xi/z)}{\ln 2},\qquad \partial_\xi G=2a^2\left(\frac1{(z+a)^2}-\frac1{(\xi+a)^2}\right).
$$

Here $\partial_\xi z=-1$. At the centre the ratios $x/z$ and $y/z$ are 4 and 2. Thus

<a id="eq-54"></a>

$$
D\Phi_*=\begin{pmatrix}2&1\\ b&c\end{pmatrix},\qquad 2c-b>0, \tag{54}
$$

<a id="eq-55"></a>

$$
b=98\left(\frac1{100}-\frac1{361}\right),\quad c=98\left(\frac1{100}-\frac1{169}\right). \tag{55}
$$

Both components are real analytic in the interior. By the analytic inverse function theorem a ball around the central reading has a real analytic local inverse $\psi$ with image still in the open simplex. Take a positive $\varepsilon$ smaller than the radius. With $e_H$ the coordinate of the target reading, set

<a id="eq-56"></a>

$$
(x(s),y(s))=\psi\big(\Phi_*+\varepsilon\sin(s)e_H\big). \tag{56}
$$

This diagonal history exists for all real times. Its source coordinate stays fixed and its target increases strictly from $0$ to $\pi/2$. The two directions use different curves. Equality is exact. Linearization only certifies existence of the inverse.

**[Lean 4](verification/PROOFS.md#sec-11-8)**　[`Paper.T17`](verification/formal/Unified/PaperExtension.lean#L78) · [`Chart.nonsingular`](verification/formal/Unified/LocalChart.lean#L22) · [`Chart.log_ratios`](verification/formal/Unified/LocalChart.lean#L54) · [`Chart.derivative`](verification/formal/Unified/LocalChart.lean#L67) · [`Chart.independent`](verification/formal/Unified/LocalChart.lean#L115) · [`trace_bound`](verification/formal/Unified/AnalyticPaths.lean#L15)

<a id="sec-11-9"></a>

### 11.9  Lifting the paths to every higher dimension

#### Keeping the reference consistent

For $d\ge3$ put $\eta=3/d$. Send a three-point probability vector $p$ to

<a id="eq-57"></a>

$$
\widehat p=(\eta p_1,\eta p_2,\eta p_3,1/d,\ldots,1/d). \tag{57}
$$

The first three terms sum to $\eta$ and the other $d-3$ terms supply the missing mass. The new reference has entries $1/d=\eta/3$. Scaling both the eigenvalue and the reference in (3) multiplies the term by $\eta$. The new entries contribute zero. Thus for each $0<t<1$,

<a id="eq-58"></a>

$$
G_t^{(d)}(\widehat p)=\eta G_t^{(3)}(p),\qquad E^{(d)}(\widehat p)=\eta E^{(3)}(p). \tag{58}
$$

The second equality follows by integration or from $E(p)=\sum_i p_i\log_2(dp_i)$. Positivity and analyticity persist. Once a dimension has been chosen for the example, it stays fixed along the trajectory.

#### Conclusion of Theorem 17

Let $\rho$ be the resulting diagonal history. The singleton $\Gamma_1=\{\rho\}$ is convex. The source is conserved and the target varies. A visit to $u$ would force the entire path to equal $u$ by the unique-zero property. Add the constant history $u$ to obtain $\Gamma_2$. Since conservation is tested separately on each history, failure persists. Convexity of $\Gamma_2$ would contradict Theorem 6.

Thus for $d\ge3$, removing either assumption from the universal guarantee requires some other restriction on the admissible histories.

**[Lean 4](verification/PROOFS.md#sec-11-9)**　[`pad_density`](verification/formal/Unified/Padding.lean#L58) · [`pad_read`](verification/formal/Unified/Padding.lean#L72) · [`analytic_paths`](verification/formal/Unified/AnalyticPaths.lean#L36) · [`analytic_counter`](verification/formal/Unified/Threshold.lean#L53) · [`insert_constant`](verification/formal/Unified/Threshold.lean#L84) · [`separate_failures`](verification/formal/Unified/Threshold.lean#L108)

<a id="sec-11-10"></a>

### 11.10  Asymmetry on an autonomous linear orbit

<a id="thm-18"></a>

> **Theorem 18. A single orbit.** Even if $X(s)$ is a density matrix for every real $s$ and solves a fixed real-linear equation $\dot X=LX$, conservation of $G$ need not imply conservation of $E$.

Put $c=\cos s$, $h=\sin s$. Define the constant matrices $A,B,C$ by

<a id="eq-59"></a>

$$
X(s)=\frac1{18}\begin{pmatrix}7&\sqrt{35}c&\sqrt{14}h\\\sqrt{35}c&9&0\\\sqrt{14}h&0&2\end{pmatrix}=A+cB+hC. \tag{59}
$$

With indices starting at one, the following map gives $LX=cC-hB=\dot X$,

<a id="eq-60"></a>

$$
L(M)=\frac{18\,\mathrm{Re}\,M_{12}}{\sqrt{35}}C-\frac{18\,\mathrm{Re}\,M_{13}}{\sqrt{14}}B. \tag{60}
$$

The matrix is Hermitian, has trace one and is $2\pi$-periodic. With $x,y$ from (38), determinant expansion and $c^2+h^2=1$ give

<a id="eq-61"></a>

$$
P_s(z)=\det(zI+X(s))=c^2P_x(z)+h^2P_y(z). \tag{61}
$$

The right side is positive for $z>0$, excluding negative eigenvalues. Both endpoint polynomials satisfy $P'=(27/5)P$ at $z=1/3$, so the combination does too. Equation (17) yields $G(X(s))=1/5$, whereas (38) gives $E(X(\pi/2))<E(X(0))$.

Only this orbit must be physical. Theorem 28 proves the reverse implication in every dimension via isospectrality. Sections 15–16 supply the continuation argument of [\[2\]](#ref-2), §17. Section 19 needs only one level with a finite accumulation point.

**[Lean 4](verification/PROOFS.md#sec-11-10)**　[`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Orbit.shifted`](verification/formal/Unified/Orbit.lean#L28) · [`Orbit.state`](verification/formal/Unified/Orbit.lean#L55) · [`Orbit.resolvent`](verification/formal/Unified/Orbit.lean#L74) · [`Orbit.autonomous`](verification/formal/Unified/Autonomous.lean#L52) · [`exact_failure`](verification/formal/Unified/Autonomous.lean#L66) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T35`](verification/formal/Unified/PaperSamples.lean#L21)

<a id="sec-11-11"></a>

### 11.11  Checking two failures knot by knot

Return to the two pairs in §10 and plot their gaps from (40). Both polygonal lines change sign, so neither comparison follows from one-sided ordering. The rational spectra determine all knots and crossings.

![Positive-part differences and spectral knots](figures/gaps.svg)

*Figure 3. Spectral threshold on the horizontal axis and $H_p-H_q$ or $H_x-H_y$ on the vertical axis. Dots mark spectral knots. Entropy weights balance on the left and prediction weights on the right.*

#### Entropy balance on the left

The nonzero gaps in (37) occur at $1/6,4/9,1/2$ and equal $-1/9,1/6,1/6$. By (43) and the integer identity behind (37), the signed entropy sum vanishes. The prediction sum is $1/9-13/105=-4/315$.

#### Prediction balance on the right

In (38) the only nonzero gaps are $D(1/9)=-1/9$ and $D(1/2)=5/18$. Equation (41) gives prediction weights $9/10,9/25$. Each side contributes $1/10$, while $\Delta E>0$. Positive weights alone do not guarantee the same cancellations.

**[Lean 4](verification/PROOFS.md#sec-11-11)**　[`Examples.common_third`](verification/formal/Unified/ExactExamples.lean#L11) · [`Examples.same_gain_different_bits`](verification/formal/Unified/Examples.lean#L48) · [`gain_secant`](verification/formal/Unified/Balance.lean#L20) · [`Paper.T13`](verification/formal/Unified/PaperExtension.lean#L33) · [`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`plotted_cuts`](verification/formal/Unified/FiniteOrder.lean#L45) · [`plotted_weights`](verification/formal/Unified/FiniteOrder.lean#L55)

<a id="sec-12"></a>

## 12  How many fractions are necessary?

<a id="def-7"></a>

#### Definition 7. Fixed lists

A label $(F,r)$ measures $F(D_rX)$, with $F=G$ or $E$ and $0<r\le1$. A list contains distinct labels. For one type of reading write $R$ for the fractions and use the family

<a id="eq-62"></a>

$$
D_R\Gamma=\{s\mapsto D_r\rho(s):\rho\in\Gamma,\ r\in R\}. \tag{62}
$$

The predicate $K_F(D_R\Gamma)$ requires constancy separately for each original history and fraction. Choose the list before the family to be tested. We count distinct settings, not repetitions of an experiment.

<a id="thm-19"></a>

> **Theorem 19. Varying one reading.** Given any list of length at most $d-1$ containing at least one entropy reading, designate any entry. There exists a full-rank diagonal real analytic $2\pi$-periodic history on which exactly that entry of the list varies.

#### Reduction to spectral sums

Put $z_r=a(2-r)/r$ and $b_r=a(1-r)/r$. For positive probability vectors, equality of the two readings is equivalent, respectively, to equality of

<a id="eq-63"></a>

$$
\sum_i\frac1{p_i+z_r},\qquad\sum_i(p_i+b_r)\ln(p_i+b_r). \tag{63}
$$

For the first use (22) and (17), whose resolvent coefficient is positive. For the second use $m_i(r)=r(p_i+b_r)$ and $\sum_i m_i(r)=1$ to obtain

<a id="eq-64"></a>

$$
(\ln2) B_p(r)=\ln d+\ln r+r\sum_i(p_i+b_r)\ln(p_i+b_r). \tag{64}
$$

**[Lean 4](verification/PROOFS.md#sec-12)**　[`Paper.D7`](verification/formal/Unified/PaperExtension.lean#L93) · [`Paper.T19`](verification/formal/Unified/PaperExtension.lean#L97) · [`Settings.sample_iff`](verification/formal/Unified/Labels.lean#L73) · [`Settings.log_sample`](verification/formal/Unified/Labels.lean#L53) · [`gain_shift`](verification/formal/Unified/Sampling.lean#L34) · [`selective_matrix`](verification/formal/Unified/Realize.lean#L75)

<a id="sec-12-1"></a>

### 12.1  Independence of the derivatives

Pad a shorter list to $d-1$ entries with fresh prediction labels. Let $b$ be the least entropy shift $b_r$, possibly positive since the original state need not be listed. Adjoin the trace as a further coordinate. On $x>0$ collect the $d$ scalar summands in a vector $f(x)$. Write $V(x)=f'(x)$ and let $e$ index the least-shift entropy entry. The components are

<a id="eq-65"></a>

$$
1,\quad 1+\ln(x+b),\quad 1+\ln(x+c),\quad -(x+z)^{-2}, \tag{65}
$$

Here $c>b$ runs through the remaining entropy shifts and $z>0$ through the prediction shifts. Distinctness holds within each type. Different types may share a shift.

#### Independence after omitting coordinate $e$

Differentiate a vanishing linear combination of the remaining components on $(0,\delta)$ to get

<a id="eq-66"></a>

$$
\sum_c\frac{A_c}{x+c}+\sum_z\frac{2B_z}{(x+z)^3}=0. \tag{66}
$$

Among nonzero coefficients take the smallest shift $s$, then the highest pole order $m$ there. Multiply by $(x+s)^m$ and cancel the denominators at that point. The real analytic identity extends to $-s$, where just one nonzero coefficient survives, a contradiction. The constant coefficient in (65) must also vanish.

Keep the unit row $\mathbf e$ and choose the other $d-1$ rows as $V(p_i)$ with $0<p_i<1/d$ to obtain an invertible matrix. Replace identity rows one by one. Failure at a row would give a nonzero cofactor vector vanishing at $e$ and orthogonal to every $V(x)$, contrary to independence.

**[Lean 4](verification/PROOFS.md#sec-12-1)**　[`extend_list`](verification/formal/Unified/Selective.lean#L12) · [`first_exists`](verification/formal/Unified/Encode.lean#L15) · [`make_plan`](verification/formal/Unified/Encode.lean#L40) · [`Settings.curvature`](verification/formal/Unified/Sensors.lean#L86) · [`inverse_powers`](verification/formal/Unified/Poles.lean#L11) · [`separating`](verification/formal/Unified/Sensors.lean#L104) · [`replace_row`](verification/formal/Unified/Evaluation.lean#L31) · [`small_nodes`](verification/formal/Unified/Evaluation.lean#L71)

<a id="sec-12-2"></a>

### 12.2  Enforcing the trace constraint

The nodes so far are free. Replacing the unit row by a genuine sample must also enforce trace one. Choose another sampled row $j$, keep all others fixed and put $C=1-\sum_{i\ne e,j}p_i$. Then $C>p_j>0$. Set the two free nodes to

<a id="eq-67"></a>

$$
p_e=t-b,\qquad p_j=C+b-t,\qquad b<t<C+b. \tag{67}
$$

Multiply row $e$ by $g(x)=\prod_s(x+s)^2$, using all labelled shifts in (65) other than the distinguished entry, with repetitions. On the physical interval $g(t-b)>0$. Expanding in this row gives the scaled determinant

<a id="eq-68"></a>

$$
A(t)\ln t+B(t). \tag{68}
$$

Here $A$ is $g(t-b)$ times the determinant with row $\mathbf e$, analytic for $t<C+b$. Let $p_j^0$ be the old node in row $j$. Then

<a id="eq-u16"></a>

$$
t_0=C+b-p_j^0\in(b,C+b),\qquad A(t_0)=g(C-p_j^0)\det V_0\ne0.
$$

Here $V_0$ is the original matrix with a unit row. The multiplier clears all rational poles. Other logarithms have arguments $t+c-b>0$. Thus $B$ is analytic near every point of $0\le t<C+b$.

Vanishing throughout the physical interval would imply vanishing on $0<t<C+b$. At zero $A$ has finite order $n$. If $B$ has order $m\ge n$, then $-B/A$ is bounded, unlike $\ln t$. If $m<n$, then $t^{n-m}\ln t\to0$, contradicting the nonzero leading term of $B$. Local vanishing of $B$ is impossible too.

A nonsingular point exists inside (67). Only the determinant is continued. Every constructed state is strictly positive.

**[Lean 4](verification/PROOFS.md#sec-12-2)**　[`Settings.log_obstruction`](verification/formal/Unified/LogEdge.lean#L10) · [`Settings.log_continuation`](verification/formal/Unified/Normalize.lean#L43) · [`probability_nodes`](verification/formal/Unified/Normalize.lean#L66) · [`clearing_analytic`](verification/formal/Unified/Sensors.lean#L141) · [`boundary_analytic`](verification/formal/Unified/Sensors.lean#L148) · [`singular_split`](verification/formal/Unified/Sensors.lean#L164) · [`nonsingular_nodes`](verification/formal/Unified/Sensors.lean#L178)

<a id="sec-12-3"></a>

### 12.3  Changing a single reading

#### Analytic local inverse

Take a strictly positive probability vector $p^*$ from §12.2. Work on the open positive orthant before fixing the trace coordinate in the image. Define

<a id="eq-69"></a>

$$
\Psi(p)=\sum_{i=1}^d f(p_i),\qquad (D\Psi(p))_{ki}=V_k(p_i). \tag{69}
$$

The derivative is the transpose of the evaluation matrix in §12.2. Hence $\Psi$ has a real analytic local inverse $\psi$ near $\Psi(p^*)$. Shrink the ball in the image so that all coordinates of its inverse image are positive. For the designated entry $k$ take $\varepsilon>0$ smaller than the radius and set

<a id="eq-70"></a>

$$
p(s)=\psi\big(\Psi(p^*)+\varepsilon\sin(s)\mathbf e_k\big). \tag{70}
$$

Since $k$ is distinct from the trace coordinate, $\sum_i p_i(s)=1$. At two times the designated sum agrees exactly when the sines agree. Every other sum is constant. Equations (63) and (64) transfer the equalities and inequalities to the physical readings.

#### Matrix realization and scope

Set $\rho(s)=\operatorname{diag}p(s)$. This linear embedding in a fixed basis preserves analyticity and periodicity. The diluted eigenvalues are exactly $m_i(r)$. This proves Theorem 19. All states on the path commute, so the mechanism needs no eigenbasis variation.

The proof uses the singularity of one logarithmic derivative. The theorem requires an entropy entry. In the next section a prediction-only test acquires this entry by adjoining its entropy target.

**[Lean 4](verification/PROOFS.md#sec-12-3)**　[`record_derivative`](verification/formal/Unified/Control.lean#L28) · [`local_control`](verification/formal/Unified/Control.lean#L48) · [`prescribe`](verification/formal/Unified/Control.lean#L74) · [`selective`](verification/formal/Unified/Selective.lean#L33) · [`diag_regular`](verification/formal/Unified/Realize.lean#L58) · [`fixed_iff`](verification/formal/Unified/Realize.lean#L67) · [`selective_matrix`](verification/formal/Unified/Realize.lean#L75)

<a id="sec-12-4"></a>

### 12.4  A sharp bound for both directions

<a id="thm-20"></a>

> **Theorem 20. Optimal fixed settings.** Fix a finite $R\subset(0,1]$ and either direction $F\to H$. The list may be empty and need not contain 1.

<a id="eq-71"></a>

$$
\big[\forall\Gamma,\ K_F(D_R\Gamma)\Rightarrow K_H(\Gamma)\big]\iff |R|\ge d-1. \tag{71}
$$

#### Sufficiency

Choose $d-1$ fractions. For any pair of times on any original history, Theorem 5 gives isospectrality, hence $K_H$. In fact $K_F(D_R\Gamma)\Leftrightarrow I(\Gamma)$ because isospectrality preserves all diluted readings.

#### Necessity

If $1\le |R|\le d-2$, adjoin the target $(H,1)$ to the source list $\{(F,r):r\in R\}$. The result has an entropy entry and length at most $d-1$. Apply Theorem 19 to vary only the target. For $d\ge3$ and empty $R$, first add a source entry.

In dimension two with empty $R$, apply Theorem 19 to the single entry $(E,1)$. Theorem 12 then forces $G$ to vary too. In dimension one no measurements are necessary.

#### Counting the original reading

For $d\ge2$, count 1 if the source is already conserved. The worst case still requires $d-2$ additional fractions. A single operation in (49) may generate them by repetition. Equation (71) requires neither iteration on the transformed histories nor their membership in the original family.

**[Lean 4](verification/PROOFS.md#sec-12-4)**　[`Paper.T20`](verification/formal/Unified/PaperExtension.lean#L105) · [`batch_iff`](verification/formal/Unified/Cost.lean#L15) · [`enough`](verification/formal/Unified/Cost.lean#L46) · [`few_nonempty`](verification/formal/Unified/LowerBound.lean#L18) · [`few_settings`](verification/formal/Unified/LowerBound.lean#L47) · [`fixed_cost`](verification/formal/Unified/Cost.lean#L65)

<a id="sec-12-5"></a>

### 12.5  Exceptional fractions for a fixed family

Reverse the quantifiers. Fix a family independently of the fraction to be chosen. It may contain uncountably many histories. For each reading put

<a id="eq-72"></a>

$$
Z_F(\Gamma)=\{r\in(0,1]:K_F(D_{\{r\}}\Gamma)\}. \tag{72}
$$

<a id="thm-21"></a>

> **Theorem 21. Sharp exceptional sets.** If $I(\Gamma)$ holds, both sets equal $(0,1]$. Otherwise $d\ge2$ and each set has at most $d-2$ elements. For either direction, any prescribed set of $d-2$ fractions occurs as the exact $Z_F$ of a full-rank analytic periodic diagonal history on which the original target $H$ varies.

**Proof.** Passing $d-1$ fractions would force isospectrality on each history by Theorem 5. Conversely apply the necessity construction of Theorem 20. All prescribed fractions pass and the original target varies. The family is therefore not isospectral, and the bound leaves room for no further fractions.

#### Almost everywhere and uniformly

Finite sets have measure zero for any atomless law. Taking the union of the exceptional sets for the two readings gives, for almost every $r\in(0,1]$,

<a id="eq-73"></a>

$$
K_G(D_{\{r\}}\Gamma)\iff I(\Gamma)\iff K_E(D_{\{r\}}\Gamma). \tag{73}
$$

One random fraction also works simultaneously for any countable collection of families fixed in advance. For $d\ge3$ no single deterministic fraction works for all families. The test assumes exact constancy over a history. Finite time sampling, statistical noise and adaptive identification lie outside this model.

**[Lean 4](verification/PROOFS.md#sec-12-5)**　[`Paper.T21`](verification/formal/Unified/PaperExtension.lean#L110) · [`exceptional`](verification/formal/Unified/Exceptions.lean#L16) · [`prescribed_exceptions`](verification/formal/Unified/Exceptions.lean#L31) · [`almost_every`](verification/formal/Unified/Exceptions.lean#L57) · [`countable_tests`](verification/formal/Unified/Exceptions.lean#L77)

<a id="sec-13"></a>

## 13  Entropy equality on a polynomial segment

<a id="thm-22"></a>

> **Theorem 22. Strict equality criterion.** Let $p,q,w$ be probability spectra and $P_w=\lambda P_p+\mu P_q$ with $\lambda,\mu>0$ and $\lambda+\mu=1$. If $B_p(v)=B_q(v)=B_w(v)$ for some $0<v\le1$, then $P_p=P_q$.

**Proof.** With the notation of (20), for $0<r<1$ set

<a id="eq-74"></a>

$$
M_p(r)=\prod_i m_i(r)=r^d P_p\big(a(1-r)/r\big)>0. \tag{74}
$$

Since $m_i-rm_i'=a$ and $\sum_i m_i'=0$,

<a id="eq-75"></a>

$$
(\ln 2)(B_p(r)-rB_p'(r))=\ln d+a\ln M_p(r). \tag{75}
$$

Write $W=B_w-\lambda B_p-\mu B_q$. Then $M_w=\lambda M_p+\mu M_q$ by (74). Strict concavity of the logarithm gives, on $0<r<v$,

<a id="eq-76"></a>

$$
W-rW'=\frac{a}{\ln2}(\ln M_w-\lambda\ln M_p-\mu\ln M_q)\ge0. \tag{76}
$$

Equality holds exactly when $M_p=M_q$. Equivalently, apply $\ln x\le x-1$ to the two ratios with denominator $M_w$ and take the weighted sum. Section 6 gives $W(0)=W'(0)=0$, so $W(r)/r$ extends continuously by zero.  In the interior, (76) yields

<a id="eq-u17"></a>

$$
\frac{d}{dr}\left(\frac{W(r)}r\right)=-\frac{W(r)-rW'(r)}{r^2}\le0.
$$

Since $W(v)=0$, the nonincreasing quotient has value zero at both ends. It vanishes throughout, forcing equality everywhere in (76).

Equation (74) now gives agreement at infinitely many distinct positive arguments, hence equality of polynomials. At $v=1$ only continuity at the endpoint is used.

**[Lean 4](verification/PROOFS.md#sec-13)**　[`Paper.T22`](verification/formal/Unified/PaperExtension.lean#L120) · [`entropy_product`](verification/formal/Unified/Profile.lean#L41) · [`log_gap`](verification/formal/Unified/LogGap.lean#L10) · [`quotient_rigidity`](verification/formal/Unified/LogGap.lean#L37) · [`product_unique`](verification/formal/Unified/Profile.lean#L30) · [`strict_polynomial`](verification/formal/Unified/StrictPolynomial.lean#L12)

<a id="sec-13-1"></a>

### 13.1  At most two spectra for mixed readings

<a id="thm-23"></a>

> **Theorem 23. Two-spectrum bound.** Let $d\ge2$. If a collection of states has common gains at $d-2$ distinct interior priors and a common value of $B(v)$ for one $0<v\le1$, it has at most two spectra. A nonempty collection continuously parametrized by a connected space has just one.

**Proof.** Choose one additional prior $t_*\in(0,1)$. By Theorem 4 different spectra have different gains there. If three occur, label them $p,w,q$ in increasing order of that gain. Put $z=a(1-t_*)/t_*$ and $R_i=P_i'(z)/P_i(z)$. The positive coefficient in (17) gives $R_p<R_w<R_q$. Set

<a id="eq-77"></a>

$$
m=(R_q-R_w)P_q(z),\qquad n=(R_w-R_p)P_p(z). \tag{77}
$$

Both weights $\lambda=m/(m+n)$ and $\mu=n/(m+n)$ are positive. At the new point the polynomial $Q=\lambda P_p+\mu P_q$ satisfies

<a id="eq-78"></a>

$$
Q'(z)-R_w Q(z)=\lambda(R_p-R_w)P_p(z)+\mu(R_q-R_w)P_q(z)=0. \tag{78}
$$

At the other $d-2$ points both polynomials already satisfy the equations for $P_w$. Their combination has the same two leading terms $z^d+z^{d-1}$ since every spectrum has unit mass. Together with the $d-1$ equations, these are precisely the data used in the reconstruction proof of Theorem 4. Uniqueness in the linear system of §5.1 gives $Q=P_w$. This step needs no assumption that arbitrary polynomial mixtures are spectra. Theorem 22 gives a contradiction.

Finally $G_{t_*}$ is continuous. Two distinct values on a connected domain would give a third by the intermediate value property.

**[Lean 4](verification/PROOFS.md#sec-13-1)**　[`Paper.T23`](verification/formal/Unified/PaperExtension.lean#L127) · [`barycenter`](verification/formal/Unified/Between.lean#L10) · [`observed_increases`](verification/formal/Unified/Between.lean#L23) · [`polynomial_between`](verification/formal/Unified/Between.lean#L34) · [`no_middle`](verification/formal/Unified/Between.lean#L70) · [`at_most_two`](verification/formal/Unified/TwoSpectra.lean#L46)

<a id="sec-13-2"></a>

### 13.2  One entropy setting and several gain settings

Apply Theorem 23 to actual dilutions. Fix $d\ge2$, $v\in(0,1]$ and a finite $R\subset(0,1]$. On a continuous history $\rho$ require constancy of $E(D_v\rho)$ and of $G(D_r\rho)$ separately for all $r\in R$. The fraction $v$ may equal a member of $R$. Two different readings at that fraction still count as two labels.

#### Corollary of Theorem 23

Under this protocol, constancy of the readings forces isospectrality on every continuous history exactly when

<a id="eq-79"></a>

$$
|R|+2\ge d. \tag{79}
$$

**Sufficiency.** Select $d-2$ prediction fractions. By (22) they give $d-2$ distinct priors $r/2$. Apply Theorem 23 on the connected time axis. Conversely, an isospectral history keeps every labelled reading constant.

**Necessity.** If $|R|+2<d$, choose $x\in(0,1)\setminus R$ and adjoin $(G,x)$. The enlarged list contains entropy and has at most $d-1$ entries. Theorem 19 varies just the extra reading. All original tests pass but the changing extra reading excludes isospectrality.

#### Where continuity matters

The single-type protocol in Theorem 20 needs no continuity. The linear equations and entropy equality test in Theorem 23 exclude a third spectrum. Continuity rules out switching between two solutions. The distinction already appears in dimension three.

In dimension four, for instance, taking the original $G,E$ together with $G(D_{1/2}\rho)$ attains (79). If the last test is omitted, the construction on the next page varies just that reading.

**[Lean 4](verification/PROOFS.md#sec-13-2)**　[`Hybrid.matrix_data`](verification/formal/Unified/HybridLaw.lean#L15) · [`Hybrid.connected`](verification/formal/Unified/TwoSpectra.lean#L77) · [`Hybrid.hybrid_suffices`](verification/formal/Unified/HybridLaw.lean#L41) · [`Hybrid.hybrid_lower`](verification/formal/Unified/HybridCost.lean#L13) · [`Hybrid.hybrid_cost`](verification/formal/Unified/HybridCost.lean#L48)

<a id="sec-13-3"></a>

### 13.3  Joint conservation of the original readings

<a id="thm-24"></a>

> **Theorem 24. Joint threshold.** Joint conservation of $G,E$ forces isospectrality for every continuous density-matrix history exactly in dimensions $d\le3$. In dimension three the implication fails for jumps, even between full-rank commuting states.

#### Proof and higher-dimensional examples

Use Theorem 12 for $d\le2$. For $d=3$ take $v=1$ and $R=\{1\}$ in (79). If $d\ge4$, take the three labels

<a id="eq-80"></a>

$$
(E,1),\qquad(G,1),\qquad(G,1/2). \tag{80}
$$

Theorem 19 gives a full-rank diagonal analytic periodic history on which only the third reading varies. An isospectral history stays isospectral after dilution, a contradiction. Both conservation predicates are true on this singleton, yet the test in Theorem 15 is incomplete. Completeness is therefore sufficient and not necessary for mutual implication.

#### Preparing a three-dimensional jump

For $0\le x\le1/9$ put $p(x)=(x,l,h)$, where

<a id="eq-81"></a>

$$
D(x)=\frac{x(27x^2-66x+35)}{27x+4},\quad l,h=\frac{1-x\mp\sqrt{D(x)}}2. \tag{81}
$$

Here $0\le D\le9x$ and $D\le(1-3x)^2$. Clearing the denominator in the last inequality gives $4(1-9x)(1+x-6x^2)\ge0$. Thus $h\ge l\ge x$, the entries sum to one and $x$ is the minimum. The endpoints give the second and first spectra of (38), respectively.

**[Lean 4](verification/PROOFS.md#sec-13-3)**　[`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134) · [`three_continuous`](verification/formal/Unified/HybridLaw.lean#L51) · [`both_without_iso`](verification/formal/Unified/Both.lean#L12) · [`Doublet.three_jump`](verification/formal/Unified/Joint.lean#L37) · [`joint_threshold`](verification/formal/Unified/Joint.lean#L53)

<a id="sec-13-4"></a>

### 13.4  Two points on a three-dimensional level curve

By (81), $l+h=1-x$ and $(27x+4)lh=(2x-1)^2$. Combining fractions gives

<a id="eq-82"></a>

$$
\sum_{i=1}^3\frac1{p_i(x)+1/3}=\frac{27}{5},\qquad G(p(x))=\frac15. \tag{82}
$$

Write $e(x)=E(p(x))$ and take $\delta=2^{-21}$. Equation (38) gives $e(1/9)>e(0)$. For the opposite inequality apply $\ln z\le z-1$ to the last two terms. At $x>0$,

<a id="eq-83"></a>

$$
(\ln2)(e(x)-e(0))=\sum_i p_i\ln(2p_i)\le x\ln(2x)+x^2-x+D(x). \tag{83}
$$

Indeed $2(l^2+h^2)-l-h=x^2-x+D(x)$. Also $\ln2\ge1/2$, so $\ln(2\delta)=-20\ln 2\le-10$. Since $D(\delta)\le9\delta$, the upper bound is strictly negative. For any level strictly between $e(\delta)$ and $e(0)$, continuity gives

<a id="eq-84"></a>

$$
0<x_1<\delta<x_2<1/9,\qquad e(x_1)=e(x_2). \tag{84}
$$

The diagonal states are both full rank and differ in their least eigenvalue. Use the first at time zero and the second at every other time. Equations (82) and (84) preserve both original readings. This completes Theorem 24.

#### Logical distinction

Both conservation predicates hold on this jump. Its role is to disprove the inference to isospectrality from their conjunction. The pairs in §10 each disprove a single direction instead.

**[Lean 4](verification/PROOFS.md#sec-13-4)**　[`Doublet.bounds`](verification/formal/Unified/Arc.lean#L17) · [`Doublet.least`](verification/formal/Unified/Arc.lean#L29) · [`Doublet.inverse_sum`](verification/formal/Unified/Arc.lean#L48) · [`constant_gain`](verification/formal/Unified/Arc.lean#L59) · [`log_small`](verification/formal/Unified/Dip.lean#L15) · [`Doublet.falls`](verification/formal/Unified/Dip.lean#L28) · [`two_hits`](verification/formal/Unified/Dip.lean#L59)

<a id="sec-13-5"></a>

### 13.5  Reading the three thresholds

Figure 4 plots $e(x)-e(0)$ along (81) at constant gain. The second panel enlarges the left endpoint. At height $[e(\delta)-e(0)]/2$ the markers locate the two occurrences in (84).

![Entropy deficit on the arc and a close-up near zero](figures/doublet.svg)

*Figure 4. Full arc and detail, with the latter in units of $\delta=2^{-21}$ horizontally and millionths of a bit vertically. Bisection approximates the markers. Existence follows from (83) and continuity.*

#### Three distinct questions

**One original reading.** For all history families, either law forces the other exactly for $d\le2$. Analyticity and full rank leave this threshold unchanged.

**Both original readings.** Joint conservation on continuous histories determines isospectrality for $d\le3$. The two isolated solutions in dimension three explain the role of continuity.

**Fixed measurements.** A single-type list needs $d-1$ fractions to guarantee the other law universally. For continuous histories with $d\ge2$, one entropy reading plus $d-2$ gains also attains that total for isospectrality.

**[Lean 4](verification/PROOFS.md#sec-13-5)**　[`Doublet.entropy_continuous`](verification/formal/Unified/Dip.lean#L51) · [`Doublet.two_hits`](verification/formal/Unified/Dip.lean#L59) · [`Doublet.distinct`](verification/formal/Unified/Joint.lean#L16) · [`Paper.T12`](verification/formal/Unified/PaperExtension.lean#L24) · [`Paper.T20`](verification/formal/Unified/PaperExtension.lean#L105) · [`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134)

<a id="sec-13-6"></a>

### 13.6  Minimum total size across all allocations

Choose a fixed list $T$ with any allocation between the two types of reading. One label specifies a type and a fraction. Say that $T$ detects isospectrality if, on every continuous history, constancy of every listed reading forces a constant spectrum.

<a id="thm-25"></a>

> **Theorem 25. Minimum total size.** The shortest detecting list has length $d-1$. The lower bound persists even if detection is required only for full-rank, analytic, periodic paths diagonal in one fixed basis.

#### A stronger failure statement

Let $|T|\le d-2$ and choose any omitted label $k$. Whenever $T\cup\{k\}$ contains an entropy entry, Theorem 19 keeps all listed readings fixed while varying $k$. Write $K_l$ for conservation of label $l$. Choosing an unused entropy fraction $v$ always gives a path satisfying

<a id="eq-85"></a>

$$
(\forall l\in T,\ K_l)\ \land\ \neg K_{(E,v)}. \tag{85}
$$

Isospectrality would preserve every diluted reading. This path therefore changes spectrum. If the list includes the source and omits the original target of the other type, the same argument works with $k=(H,1)$.

#### Existence of an optimal list

In the other direction, take $d-1$ settings of a single type. The sufficiency proof of Theorem 20 even dispenses with continuity. For the collection $\mathcal T$ of detecting lists and every nonnegative integer $n$,

<a id="eq-86"></a>

$$
(\exists T\in\mathcal T,\ |T|\le n)\iff d\le n+1. \tag{86}
$$

This is an existence statement. It does not assert that every allocation at this size succeeds.

**[Lean 4](verification/PROOFS.md#sec-13-6)**　[`Paper.T25`](verification/formal/Unified/PaperExtension.lean#L139) · [`omitted_label`](verification/formal/Unified/AnyList.lean#L13) · [`short_list`](verification/formal/Unified/AnyList.lean#L42) · [`optimal_list`](verification/formal/Unified/AnyList.lean#L55)

<a id="sec-13-7"></a>

### 13.7  The weakest pair condition for continuous paths

The proof of the largest relation in §11.3 used a jump. If a model permits only continuous paths, one must ask whether the endpoints can be joined within a single level set. Fix a direction $F\to H$.

For a relation $R$ on states, call a set $S$ compatible if $R(X,Y)$ holds for all $X,Y\in S$, including $X=Y$. For every such set and real $c$, put

<a id="eq-87"></a>

$$
S_c=\{X\in S:F(X)=c\}. \tag{87}
$$

Write $X\sim_{S_c}Y$ when some continuous path $[0,1]\to S_c$ joins the two states. The subscript distinguishes this from spectral equality.

<a id="thm-26"></a>

> **Theorem 26. Path component criterion.** The implication $K_F\Rightarrow K_H$ holds for all families of continuous paths respecting $R$ at every pair of times if and only if for every compatible $S$ and every $c$,

<a id="eq-88"></a>

$$
X\sim_{S_c}Y\quad\Longrightarrow\quad H(X)=H(Y). \tag{88}
$$

**Necessity.** Extend a joining path constantly to the left of zero and to the right of one. The resulting real-time history is continuous, every pair is compatible, and the source stays at $c$. Apply the implication to its singleton family.

**Sufficiency.** Take the range of one history for $S$. Under source conservation the range lies in one $S_c$. Any two points are joined by the intervening trajectory segment. Hence the target is constant on that history. For an unrestricted choice of paths in a given state domain, it suffices to test the path components of each source level in that domain.

**[Lean 4](verification/PROOFS.md#sec-13-7)**　[`Paper.T26`](verification/formal/Unified/PaperExtension.lean#L143) · [`Arcs.curves_iff`](verification/formal/Unified/Components.lean#L23) · [`Arcs.components_iff`](verification/formal/Unified/Components.lean#L55)

<a id="sec-13-8"></a>

### 13.8  Why there need not be a largest relation

Require either one of the two directions, or both. A reflexive symmetric relation is safe if it guarantees the chosen implications for every family of continuous paths subject to it. A largest safe relation must contain every safe relation under inclusion.

<a id="thm-27"></a>

> **Theorem 27. Existence of a largest relation.** For continuous histories a largest safe relation exists exactly when $d\le2$. In higher dimensions (88) remains exact, but no single safe relation contains all the others.

#### Proof

For any states $X,Y$ let $\Delta$ be the diagonal relation and put

<a id="eq-89"></a>

$$
R_{XY}=\Delta\cup\{(X,Y),(Y,X)\}. \tag{89}
$$

Such a path takes at most two values. Any two distinct values would have to be $X,Y$. A continuous image of the real line is connected, whereas two distinct states form a disconnected set. Every such path is therefore constant. Both directions are safe. Lean uses the intermediate value property of the continuous target reading directly.

Any largest safe relation $R_*$ would contain each $R_{XY}$. Thus

<a id="eq-90"></a>

$$
R_*=\bigcup_{X,Y}R_{XY}=\mathcal D_d\times\mathcal D_d. \tag{90}
$$

In dimension at least three, Theorem 17 supplies an analytic counterexample to safety of the full relation in either prescribed direction. Through dimension two, Theorem 12 makes the full relation safe.

An exact test for a given restriction and the existence of one weakest restriction are separate questions. The latter depends on whether jumps are allowed.

**[Lean 4](verification/PROOFS.md#sec-13-8)**　[`Paper.T27`](verification/formal/Unified/PaperExtension.lean#L146) · [`Arcs.edge_pair`](verification/formal/Unified/Greatest.lean#L16) · [`Arcs.edge_three`](verification/formal/Unified/Greatest.lean#L24) · [`Arcs.edge_protects`](verification/formal/Unified/Greatest.lean#L29) · [`Arcs.greatest_full`](verification/formal/Unified/Greatest.lean#L51) · [`Arcs.greatest_iff`](verification/formal/Unified/Greatest.lean#L57)

<a id="sec-14"></a>

## 14  Entropy rigidity on one complete orbit

<a id="thm-28"></a>

> **Theorem 28. Complete orbit.** Let $A(s)$ be a density matrix in fixed finite dimension for every real time, with $\dot A(s)=L(A(s))$ for one fixed real-linear operator $L$. The following are equivalent. Each implies constant $G$.

<a id="eq-91"></a>

$$
E(A(s))=\mathrm{const}\ \Longleftrightarrow\ \mathrm{spec}\,A(s)=\mathrm{const} \tag{91}
$$

<a id="eq-92"></a>

$$
\Longleftrightarrow\quad \operatorname{Tr}(P_\lambda(s)\dot A(s))=0\quad(\forall s,\ \lambda\in\mathrm{spec}\,A(s)). \tag{92}
$$

Here $P_\lambda(s)$ projects onto the whole eigenspace. By §7.2 the remaining step is entropy to spectrum. Constant $G$ is insufficient by Theorem 18. Positivity for other initial data is unnecessary.

#### The sum and the complex trace

By §4.2, $D_2(\sigma\Vert u)+D_2(A\Vert\sigma)=E(A)$ for any fixed compact group action, with finite terms even for singular states. Real differentiation of $A^*=A$ gives $\dot A^*=\dot A$. Conjugation and cyclicity give $\overline{\operatorname{Tr}(P_\lambda\dot A)}=\operatorname{Tr}(\dot A P_\lambda)=\operatorname{Tr}(P_\lambda\dot A)$. Vanishing of the real part is thus equivalent to (92).

#### Plan of proof

Sections 14–16 prove Theorem 18 of [\[2\]](#ref-2), §17, including logarithm branches, finite covers and infinity. Section 17 gives a second proof using the product itself as parameter. Section 18 uses differential algebra without complex loops. Section 19 reduces the data to a sequence of equal readings with a finite accumulation point.

<a id="eq-93"></a>

$$
H_*(A)=\sum_j \lambda_j\ln\lambda_j=(\ln 2)E(A)-\ln d. \tag{93}
$$

We use the natural-log sum (93), with $0\ln0=0$.

**[Lean 4](verification/PROOFS.md#sec-14)**　[`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T28_source`](verification/formal/Unified/PaperOrbit.lean#L111) · [`Paper.T28_compact`](verification/formal/Unified/PaperOrbit.lean#L127) · [`Paper.full_trace_iff`](verification/formal/Unified/PaperOrbit.lean#L104) · [`monodromy_rigidity`](verification/formal/Unified/LoopOrbit.lean#L18) · [`loop_rigidity`](verification/formal/Unified/LoopOrbit.lean#L23) · [`EntropyOrbit.equivalence`](verification/formal/Unified/EntropyOrbit.lean#L38)

<a id="sec-14-1"></a>

### 14.1  Implications for families of orbits

<a id="thm-29"></a>

> **Theorem 29. Orbitwise consequence.** Suppose each history in $\Gamma$ meets the hypotheses of Theorem 28. The operator $L$ may depend on the history. Conservation of $E$ is equivalent to isospectrality along every history and implies conservation of $G$.

<a id="eq-94"></a>

$$
(\forall A\in\Gamma)(\exists L_A)(\forall s\in\mathbb R)\quad \dot A(s)=L_A(A(s)). \tag{94}
$$

**Proof.** Fix $A$, apply Theorem 28 and quantify over $A$. Conversely the spectral sums in (3) and (93) depend only on the spectrum with multiplicities. The argument never compares two different histories at a given time.

#### Relation to §11

Section 11 allows arbitrary histories. Preparation conditions turn one equality into equalities at several mixing fractions. Here a single operator constrains the time curve. The implication from $E$ to $G$ needs neither convexity of the family nor an actual visit to the maximally mixed state.

For the converse take just the orbit (59). Its singleton family is convex and $G=1/5$ throughout, yet $E$ varies. Even orbitwise isospectrality supplies no construction here of one unitary group implementing all histories at once.

With a compact group average $\sigma$, the same conversion applies at each time in (94). Even if the eigenprojections rotate, the sum still depends only on the spectrum. Separate conservation of the two terms is not assumed.

**[Lean 4](verification/PROOFS.md#sec-14-1)**　[`Paper.T29`](verification/formal/Unified/PaperOrbit.lean#L34) · [`EntropyOrbit.family`](verification/formal/Unified/EntropyOrbit.lean#L48) · [`EntropyOrbit.prediction`](verification/formal/Unified/EntropyOrbit.lean#L59) · [`Paper.T17`](verification/formal/Unified/PaperExtension.lean#L78) · [`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86)

<a id="sec-14-2"></a>

### 14.2  Differentiating scalar observations

Let $V$ be the real vector space of complex matrices. The solution $A(s)=\exp(sL)A(0)$ is real analytic. Consider the following complex space of functions, where complex scalars act on the output of an observation.

<a id="eq-95"></a>

$$
\mathcal V=\{s\mapsto b(A(s)):b\in\operatorname{Hom}_{\mathbb R}(V,\mathbb C)\}. \tag{95}
$$

It has finite dimension. Compactness of the state set bounds every function in it. Differentiation $T$ replaces $b$ by $b\circ L$. Uniqueness of derivatives makes this independent of the representative and makes $T$ complex linear.

#### Excluding Jordan chains of length two

Suppose $f'=wf+g$ and $g'=wg$. Fix any $a\in\mathbb R$ and set $r=2a-s$. The product rule cancels $w$, giving

<a id="eq-96"></a>

$$
g(s)g(r)=g(a)^2,\qquad \frac{d}{ds}[f(s)g(r)]=g(a)^2. \tag{96}
$$

The second product is bounded, so its constant slope is zero and $g(a)=0$. This holds at every $a$. For $D=T-wI$ we have $\ker D^2=\ker D$. Applying this to $D^{m-2}f$ repeatedly reduces all higher kernels to the first.

The square of $g(a)$ is an ordinary complex square. In fact the second product equals $f(a)g(a)+(s-a)g(a)^2$. A nonzero slope would give unbounded modulus as $s$ tends to positive infinity. The argument decomposes only scalar functions seen on this orbit. It places no restriction on Jordan blocks of $L$ in other subspaces.

**[Lean 4](verification/PROOFS.md#sec-14-2)**　[`Observations.time_operator`](verification/formal/Unified/OrbitObservations.lean#L37) · [`Observations.bounded`](verification/formal/Unified/OrbitObservations.lean#L52) · [`orbit_analytic`](verification/formal/Unified/OrbitObservations.lean#L61) · [`BoundedChain.reflection`](verification/formal/Unified/BoundedChain.lean#L35) · [`BoundedChain.no_chain`](verification/formal/Unified/BoundedModes.lean#L16)

<a id="sec-14-3"></a>

### 14.3  Frequencies and the phase closure

Over the complex numbers the generalized eigenspaces span $\mathcal V$. Each equals its ordinary eigenspace by the preceding argument. Take a finite spanning family of eigenfunctions. For $f'=wf$, multiplying by $\exp(-ws)$ gives zero derivative. Hence

<a id="eq-97"></a>

$$
f(s)=f(0)e^{ws},\qquad f\ne0\ \Longrightarrow\ \operatorname{Re} w=0. \tag{97}
$$

The final step uses boundedness in both time directions. Since every matrix entry is an observation, there are common real frequencies $\omega_j$ and constant matrices $B_j$ such that

<a id="eq-98"></a>

$$
u(s)_j=e^{i\omega_j s},\qquad A(s)=R(u(s)),\quad R(z)=\sum_j z_j B_j. \tag{98}
$$

#### Where constant entropy extends

Let $K$ be the closure of $u(\mathbb R)$ in the unit torus. It is compact, contains the identity and is closed under coordinatewise multiplication. If $H_*=c$ on the orbit, then

<a id="eq-99"></a>

$$
z\in K\quad\Longrightarrow\quad R(z)\ge0,\quad \operatorname{Tr}R(z)=1,\quad H_*(R(z))=c. \tag{99}
$$

Indeed the state set is compact and the spectral sum is continuous there, using the extension of $x\ln x$ at zero. Its level set stays compact in matrix space. Take the preimage under the continuous map $R$.

The closure can be a proper subset of the torus. For example, a zero frequency fixes one coordinate at $1$. We vary only directions realized in the closure. Sections 14.4–14.5 construct the directions and justify this approximation.

**[Lean 4](verification/PROOFS.md#sec-14-3)**　[`finite_modes`](verification/formal/Unified/BoundedModes.lean#L43) · [`Phases.solution`](verification/formal/Unified/Oscillations.lean#L15) · [`pure_frequency`](verification/formal/Unified/Oscillations.lean#L27) · [`Phases.expansion`](verification/formal/Unified/MatrixPhases.lean#L29) · [`joint_compact`](verification/formal/Unified/PhaseClosure.lean#L44) · [`extend_level`](verification/formal/Unified/MatrixPhases.lean#L64)

<a id="sec-14-4"></a>

### 14.4  Admissible integer directions

Frequencies may satisfy integer relations. For an integer vector $k$ put $v_k(\theta)_j=e^{ik_j\theta}$. Call the direction admissible when

<a id="eq-100"></a>

$$
n\in\mathbb Z^m,\quad n\cdot\omega=0\quad\Longrightarrow\quad n\cdot k=0. \tag{100}
$$

The additive group generated by the frequencies is finitely generated and torsion free. Take an integral basis $r_1,\ldots,r_\ell$. Expanding the frequencies in this basis, uniqueness makes every row $k_\alpha$ admissible and gives

<a id="eq-101"></a>

$$
\omega_j=\sum_{\alpha} k_{\alpha j} r_\alpha,\qquad u(s)=\prod_\alpha v_{k_\alpha}(r_\alpha s). \tag{101}
$$

#### A bounded primitive for a translation difference

Fix an admissible direction. Take a finite complex linear combination $F(s,\theta)$ of the following functions. Products add the indices $n$, so this class is closed under multiplication.

<a id="eq-102"></a>

$$
\exp\!\big(i[(n\cdot\omega)s+(n\cdot k)\theta]\big),\qquad n\in\mathbb Z^m. \tag{102}
$$

For any real $a,b$, the difference $F(s-a,0)-F(s,b)$ has a bounded primitive. Terms with $n\cdot\omega=0$ cancel by (100). For every other term divide by $i(n\cdot\omega)$ to obtain a bounded primitive, then sum.

**[Lean 4](verification/PROOFS.md#sec-14-4)**　[`ProductParameter.decompose`](verification/formal/Unified/IntegralCoordinates.lean#L22) · [`Phases.product_form`](verification/formal/Unified/PhaseReduction.lean#L33) · [`Phases.joint_mul`](verification/formal/Unified/PhaseClosure.lean#L50) · [`Phases.translated`](verification/formal/Unified/Resonance.lean#L51) · [`Phases.wave_primitive`](verification/formal/Unified/Waves.lean#L56)

<a id="sec-14-5"></a>

### 14.5  Why each whole circle lies in the closure

Use a positive function $P$ on the torus with a unique maximum at the identity. The function $P(u(s)v_k(\theta))$ and all its natural powers are sums of the preceding kind, since the real part of a unit complex number is half the sum of that number and its inverse.

<a id="eq-103"></a>

$$
P(z)=1+\sum_{j=1}^m(1+\operatorname{Re} z_j),\qquad P(1)=1+2m. \tag{103}
$$

If $v_k(b)\notin K$, the maximum $r$ of $P(zv_k(-b))$ on $K$ is below $P(1)$. Choose $r<q<P(1)$. For each $z\in K$, take $u(a)$ close enough to $z$ that $P(zu(-a))>q$. Compactness gives a finite cover by these open sets. Write $T$ for its times.

<a id="eq-104"></a>

$$
\sum_{a\in T}P(u(s-a))^N-\#T\,P(u(s)v_k(-b))^N\ge q^N-\#T\,r^N. \tag{104}
$$

Choose $N$ with $(q/r)^N>\#T$. The left side has a bounded primitive, but the right side is a positive constant. The mean value theorem on the real part gives a contradiction. Thus every admissible $v_k(b)$ lies in $K$. This proves precisely the phase approximation needed.

The left side of (104) sums translated differences, each covered by (102). At least one term from the finite cover exceeds $q^N$ and the others remain nonnegative. This is why the lower bound holds uniformly in $s$. Strict separation at a single time would not suffice.

**[Lean 4](verification/PROOFS.md#sec-14-5)**　[`Phases.cover`](verification/formal/Unified/PhasePeak.lean#L52) · [`Phases.peak_mem`](verification/formal/Unified/PeakCombination.lean#L35) · [`Phases.translate_nonpos`](verification/formal/Unified/FiniteTranslates.lean#L14) · [`Phases.impossible`](verification/formal/Unified/FiniteTranslates.lean#L28) · [`Phases.reaches`](verification/formal/Unified/PhaseReduction.lean#L15)

<a id="sec-14-6"></a>

### 14.6  Reduction to a single circle

Fix $z\in K$ and an admissible direction $k$. Then $zv_k(\theta)\in K$ for every real $\theta$. With $\zeta=e^{i\theta}$ as complex variable, the restriction to this circle is a matrix Laurent polynomial.

<a id="eq-105"></a>

$$
C(\theta)=R(zv_k(\theta))=\sum_j z_j \zeta^{k_j} B_j. \tag{105}
$$

Equation (99) gives the state condition and constant $H_*$ for $C(\theta)$. If every such circle is isospectral, set $F_n(z)=\operatorname{Re}\operatorname{Tr}(R(z)^n)$. Then

<a id="eq-106"></a>

$$
F_n(zv_k(\theta))=F_n(z),\qquad F_n(u(s))=F_n(1). \tag{106}
$$

For the second identity apply the first to successive factors in (101). With no nonzero frequency we have $u(s)=1$ directly. Finite interpolation recovers the spectrum with multiplicity from all power sums.

#### Local target on a circle

The next three pages treat real analytic density matrix curves. They reduce the circle to a local question. For positive real analytic germs algebraic over $\mathbb C(e^{i\theta})$, does constant $\sum f_j\ln f_j$ force each germ to be constant? Sections 15–16 prove that it does.

**[Lean 4](verification/PROOFS.md#sec-14-6)**　[`Phases.transfer`](verification/formal/Unified/PhaseReduction.lean#L46) · [`Phases.arc_field`](verification/formal/Unified/LaurentCircle.lean#L30) · [`Phases.circle_of`](verification/formal/Unified/LaurentCircle.lean#L55) · [`Phases.phase_moments`](verification/formal/Unified/EntropyCircles.lean#L31) · [`Phases.from_criterion`](verification/formal/Unified/EntropyCircles.lean#L43)

<a id="sec-14-7"></a>

### 14.7  Accumulation with fixed multiplicities

For a real analytic density matrix curve $C(s)$ take any labelling $p_i(s)$ of its eigenvalues. For each natural $n$ the following function is analytic. This needs only Hermiticity and analytic entries. Nonnegativity will be used for entropy.

<a id="eq-107"></a>

$$
m_n(s)=\sum_i p_i(s)^n=\operatorname{Re}\operatorname{Tr}(C(s)^n). \tag{107}
$$

#### Recording zeros and coincidences

Let $S$ be an uncountable set of equal-entropy times, for example the entire real line. Attach a finite discrete label and take the graph

<a id="eq-108"></a>

$$
s\longmapsto \big(s,p(s),\{i:p_i(s)=0\},\{(i,j):p_i(s)=p_j(s)\}\big). \tag{108}
$$

The graph is second countable. If every point were isolated, distinct points would require distinct isolating basic opens, making it countable. Thus at some $a\in S$ other samples approach $a$ with $p(s)\to x=p(a)$ and both discrete markers unchanged.

We check identities on these samples before using analytic uniqueness. The chosen point may have repeated roots. The markers need not agree at an arbitrary prescribed accumulation point. Section 19 treats that case separately.

**[Lean 4](verification/PROOFS.md#sec-14-7)**　[`TimeContinuation.moments`](verification/formal/Unified/TimeContinuation.lean#L17) · [`Recurring.graph`](verification/formal/Unified/RecurringPattern.lean#L15) · [`Recurring.recurring`](verification/formal/Unified/RecurringPattern.lean#L50) · [`Recurring.same_zero`](verification/formal/Unified/RecurringPattern.lean#L65) · [`SpectralChart.polynomials`](verification/formal/Unified/SpectralCoordinates.lean#L49)

<a id="sec-14-8"></a>

### 14.8  Analytic coordinates at a repeated root

For $x=p(a)$ put $B_i=\{j:x_j=x_i\}$. Interpolate at the distinct values $x_j$ and integrate the polynomial term by term to find $P_i$ satisfying

<a id="eq-109"></a>

$$
P_i'(x_j)=\frac{\mathbf 1_{\{j\in B_i\}}}{\#B_i}. \tag{109}
$$

For every vector $y$ define

<a id="eq-110"></a>

$$
\Phi_i(y)=y_i+\sum_j\big(P_i(y_j)-P_i'(x_j)y_j\big),\qquad D\Phi(x)=I. \tag{110}
$$

Each parenthesis has zero derivative at the relevant component of $x$. For $y$ constant on each block, the subtracted terms sum to $y_i$. Thus $\Phi_i(y)=\sum_j P_i(y_j)$. Let $\Psi$ be the local analytic inverse at $x$ and put

<a id="eq-111"></a>

$$
f(s)=\Psi\!\left(\left(\sum_j P_i(p_j(s))\right)_i\right). \tag{111}
$$

By (107) this is analytic near $a$. The inverse gives $f(a)=x$ and $f(s)=p(s)$ on the samples of §14.7 sufficiently close to the graph point. This avoids inverting the ordinary power-sum map at a repeated root.

Indeed $(D\Phi(x)h)_i=h_i+\sum_j(P_i'(x_j)-P_i'(x_j))h_j=h_i$ for any direction $h$. On the samples preserving equality within each block, the correction cancels because $\sum_{j\in B_i}y_j/\#B_i=y_i$. Invertibility holds on the full coordinate space. Recovery from the power sums is used only on selected samples.

**[Lean 4](verification/PROOFS.md#sec-14-8)**　[`SpectralChart.polynomials`](verification/formal/Unified/SpectralCoordinates.lean#L49) · [`SpectralChart.identity_jacobian`](verification/formal/Unified/SpectralCoordinates.lean#L85) · [`SpectralChart.chart_inverse`](verification/formal/Unified/LocalBranches.lean#L29) · [`SpectralChart.select`](verification/formal/Unified/LocalBranches.lean#L38)

<a id="sec-14-9"></a>

### 14.9  From local positive roots to the entire spectrum

Identify analytic functions agreeing near $a$ as one germ. Use the fraction field of complex-valued real analytic germs. If a subfield $B$ contains all matrix entry germs, each $f_i$ is algebraic over $B$. The following identity holds on the samples and its left side is real analytic, so it holds near $a$.

<a id="eq-112"></a>

$$
\det(f_i(s)I-C(s))=0. \tag{112}
$$

If $f_i(a)=0$, the zero marker supplies accumulating zeros, so this germ vanishes. Temporarily replace each such entry by $1$, obtaining $g_i$. Both contributions are zero. This auxiliary list need not have unit trace. Every other entry is strictly positive nearby. Thus

<a id="eq-113"></a>

$$
\sum_i g_i(s)\ln g_i(s)=c,\qquad g_i(a)>0. \tag{113}
$$

This follows by analytic uniqueness on the samples. For (105) use $B=\mathbb C(e^{is})$. Once the positive germs are constant, restore the zero slots. Every power sum is constant on the samples and therefore on the real axis by analyticity of $m_n$. Interpolation recovers the whole spectrum, including collisions away from the samples.

**[Lean 4](verification/PROOFS.md#sec-14-9)**　[`DeterminantGerm.continues`](verification/formal/Unified/DeterminantGerm.lean#L40) · [`DeterminantGerm.algebraic`](verification/formal/Unified/DeterminantGerm.lean#L63) · [`SpectralChart.via_positive`](verification/formal/Unified/ZeroBranches.lean#L46) · [`TimeContinuation.via_criterion`](verification/formal/Unified/TimeContinuation.lean#L38) · [`TimeContinuation.continue_spectrum`](verification/formal/Unified/TimeContinuation.lean#L23)

<a id="sec-15"></a>

## 15  Continuing algebraic roots and logarithms

Write $z(s)=e^{is}$ and relabel the positive germs in (113) as $f_i$. Assume each is algebraic over $\mathbb C(z)$. Since $z'(s)=iz(s)\ne0$, the germ of $z$ is transcendental over the constants. Otherwise its values on an interval belong to the finite root set of a nonzero polynomial and continuity makes it constant.

#### One equation per label

In $\mathbb C(z)[w]$ take the minimal polynomial $m$ of $f_i$. Its constant coefficient is nonzero. Characteristic zero implies separability, so $um+v\partial_wm=1$ for some $u,v$. Clear denominators separately in $m,u,v$, writing $P_i=bm$, $U=du$, $V=ev$. Then

<a id="eq-114"></a>

$$
(eU)P_i+(dV)\partial_wP_i=bde\ne0,\qquad P_i(z,0)\not\equiv0. \tag{114}
$$

<a id="eq-115"></a>

$$
P_i\in\mathbb C[z,w],\qquad P_i(z(s),f_i(s))=0. \tag{115}
$$

This implements the square-free step of [\[2\]](#ref-2) one root at a time. Repeated factors keep all their entropy slots. Roots of different equations may meet. Simplicity is required within each individual equation.

Here $b,d,e$ are nonzero polynomials in $z$. Clearing denominators first produces an identity of germs, hence an equality on a short right interval. Both sides are analytic, so it extends to a neighborhood of $a$ on both sides. Intersect the resulting neighborhoods for the finitely many labels.

**[Lean 4](verification/PROOFS.md#sec-15)**　[`Monodromy.angle_trans`](verification/formal/Unified/CircleElement.lean#L30) · [`BranchModel.parameter_model`](verification/formal/Unified/BranchModel.lean#L14) · [`ClearBranches.model`](verification/formal/Unified/ClearBranches.lean#L51) · [`ClearBranches.bezout`](verification/formal/Unified/ClearBranches.lean#L27) · [`BranchModel.local_equation`](verification/formal/Unified/BranchModel.lean#L72)

<a id="sec-15-1"></a>

### 15.1  Regular points and local logarithms

Call $z$ regular when each $P_i(z,\cdot)$ retains its degree, has nonzero constant coefficient and is separable. Write $\Omega$ for the regular locus. Excluding the zeros of the leading and constant coefficients and of the right side of (114) suffices. Thus $\mathbb C\setminus\Omega$ is finite and $\Omega$ is open. Infinity will be handled separately.

Choose $b$ near $a$ with $z_0=e^{ib}\in\Omega$, keeping all root equations, positivity and (113) valid near $b$. Finitely many bad values cannot cover a nonconstant arc.

#### Solving for the logarithm itself

<a id="eq-116"></a>

$$
\mathcal F(z,\ell)=(z,P_i(z,e^\ell)),\qquad \det D\mathcal F=e^\ell\partial_wP_i(z,e^\ell). \tag{116}
$$

At any $P_i(z_0,e^{\ell_0})=0$ this derivative is invertible. Apply the local holomorphic inverse to $(z,0)$ and take its second component. This gives the unique local solution $L_i$ with any specified initial logarithm $\ell_0$.

<a id="eq-117"></a>

$$
P_i(z,\exp L_i(z))=0,\qquad L_i(z_0)=\ell_0. \tag{117}
$$

Local uniqueness holds even for continuous solutions. If $z$ and $\ell$ are close enough to the initial data and satisfy the equation, $(z,\ell)$ lies in the region where the inverse is unique. Thus $\ell=L_i(z)$. This is the pointwise uniqueness used for paths in §15.2.

**[Lean 4](verification/PROOFS.md#sec-15-1)**　[`regular_cofinite`](verification/formal/Unified/RegularFiber.lean#L19) · [`BranchModel.simple`](verification/formal/Unified/RegularFiber.lean#L49) · [`BranchModel.invertible`](verification/formal/Unified/HolomorphicRoot.lean#L38) · [`BranchModel.log_chart`](verification/formal/Unified/HolomorphicRoot.lean#L64) · [`Monodromy.angle_avoid`](verification/formal/Unified/CircleElement.lean#L24)

<a id="sec-15-2"></a>

### 15.2  Uniform charts and lifts of continuous paths

<a id="thm-30"></a>

> **Theorem 30. Path lifting.** For this finite system let $\gamma:[0,1]\to\Omega$ be continuous and prescribe logarithms $\ell$ of roots at the start. A unique continuous lift $F$ satisfies the equations below. Locally along the path it is a holomorphic solution in the base coordinate composed with $\gamma$.

<a id="eq-118"></a>

$$
F(0)=\ell,\qquad P_i(\gamma(t),\exp F_i(t))=0. \tag{118}
$$

**Uniform chart.** Choose an initial log for every root of each equation at one point and apply (117). Shrink to one disk so that exponentials remain distinct within each equation. Their number still equals the degree, so every root at every point is covered. Any prescribed logarithm inside this disk is obtained by adding a constant integral period to the appropriate branch.

**Lift.** Consider parameters reachable by a lift from zero. Between nearby parameters the path stays in one disk. Extend by gluing forward or restrict backward. Reachability is locally constant and holds at zero, hence everywhere. Two lifts agree on an open set by local uniqueness and on a closed set by continuity. They agree throughout. The same local uniqueness supplies the holomorphic representation.

At each parameter $t$, choose the disk first, then a relatively open interval about $t$ mapping entirely into that disk. Given a lift up to an earlier parameter, paste on the next closed interval at the common value. The pasting lemma gives continuity, including at the two endpoints. No derivative of the path is required.

**[Lean 4](verification/PROOFS.md#sec-15-2)**　[`Paper.T30`](verification/formal/Unified/PaperOrbit.lean#L42) · [`BranchModel.neighborhood`](verification/formal/Unified/RootNeighborhood.lean#L50) · [`Monodromy.Good.disk`](verification/formal/Unified/RegularDisks.lean#L32) · [`Monodromy.path_lift`](verification/formal/Unified/PathLifting.lean#L56) · [`Monodromy.FollowsLog.unique`](verification/formal/Unified/UniquePathLift.lean#L21) · [`Monodromy.FollowsLog.germs`](verification/formal/Unified/UniquePathLift.lean#L37)

<a id="sec-15-3"></a>

### 15.3  Continuation chains and labelled returns

Keep the root labels fixed, write $e^\ell$ for coordinatewise exponentiation, and put $\tau=2\pi i$. The space of regular logarithm values is

<a id="eq-119"></a>

$$
\mathcal X=\{(z,\ell):z\in\Omega,\ P_j(z,e^{\ell_j})=0\ (\forall j)\}. \tag{119}
$$

A step joins two points on the graph of one tuple of holomorphic solutions over a connected open set. Allow zero steps and finite concatenations, writing $\sim$ for the resulting relation. Each step can be reversed or translated at both ends by the same $\tau n$.

This is exactly path connectivity in $\mathcal X$. A connected open subset of the plane is path connected, so each step has a graph path. Conversely a lifted path lies locally on a single chart, making its class locally constant. Connectedness of the parameter interval places its endpoints in the same class.

#### Fixing a base point and initial values

<a id="eq-120"></a>

$$
\mathcal N=\{n\in\mathbb Z^r:(z_0,\ell^0)\sim(z_0,\ell^0+\tau n)\}. \tag{120}
$$

Here $r$ is the list length. Loops may permute roots. Formula (120) keeps precisely the returns restoring each label, with every logarithmic increment recorded.

The increment in (120) is unambiguous. For a loop restoring the labels, the exponential of each difference between final and initial logarithms is $1$, so the difference is some $\tau n_i$. Conversely a path in the definition projects to just such a loop, whose lift is fixed by Theorem 30.

**[Lean 4](verification/PROOFS.md#sec-15-3)**　[`Monodromy.Chain.shift`](verification/formal/Unified/ContinuationChain.lean#L42) · [`Monodromy.along`](verification/formal/Unified/ReachableTuples.lean#L15) · [`Monodromy.chain_iff_joined`](verification/formal/Unified/PathMonodromy.lean#L52) · [`Monodromy.returns_iff`](verification/formal/Unified/PathMonodromy.lean#L56)

<a id="sec-15-4"></a>

### 15.4  From real entropy to a holomorphic identity

Choose $\ell^0_j=\ln f_j(b)$ and apply (117) at $z_0=e^{ib}$. On the nearby real arc, $\ln f_j(s)$ and $L_j(z(s))$ solve the same logarithmic equation continuously with the same initial value. They agree. The chosen logs there are real logs of positive roots.

<a id="eq-121"></a>

$$
\lambda_j(z)=e^{L_j(z)},\qquad \mathcal H_L(z)=\sum_j e^{L_j(z)}L_j(z). \tag{121}
$$

The function $\mathcal H_L$ is holomorphic and equals $c$ on the arc by (113). Since $z'(b)\ne0$, distinct arc points accumulate at the base point. The complex identity theorem gives

<a id="eq-122"></a>

$$
\mathcal H_L(z)\equiv c\quad (z\text{ near }z_0). \tag{122}
$$

#### Why the constant travels along a chain

At a junction, solutions with the same logarithm values have identical germs by local uniqueness. The identity holds first on a small part of the next chart, then throughout it by connectedness and analytic uniqueness. Induction along a finite chain gives the same constant germ at every reachable endpoint.

The identity theorem for the real arc needs an accumulation point interior to the holomorphic domain. The arc itself need have no complex interior. The logarithms in the identity are carried along with the solution. Resetting them to principal values in another chart would discard the increments recorded by (120).

**[Lean 4](verification/PROOFS.md#sec-15-4)**　[`ProductParameter.enter`](verification/formal/Unified/RealSheet.lean#L14) · [`Monodromy.angle_separate`](verification/formal/Unified/CircleElement.lean#L15) · [`ProductParameter.extend`](verification/formal/Unified/RegularStart.lean#L58) · [`Monodromy.positive_arc`](verification/formal/Unified/CircleProducts.lean#L16) · [`Monodromy.Chain.entropic`](verification/formal/Unified/EntropyPeriod.lean#L44)

<a id="sec-15-5"></a>

### 15.5  Constraints from return periods

<a id="thm-31"></a>

> **Theorem 31. Returns and products.** Given logarithm germs at a regular base point, (122) implies (123) for every $n\in\mathcal N$. For each integer vector $k$ orthogonal to all returns, the product (124) is constant at all reachable points. The product conclusion needs only the regular algebraic system and orthogonality.

<a id="eq-123"></a>

$$
\sum_j n_j\lambda_j(z)=0\quad (n\in\mathcal N,\ z\text{ near }z_0). \tag{123}
$$

The returned germs equal $L+\tau n$ by their values at the base point. Subtract (122) and divide by $\tau$. All relations hold on one disk. First choose a common disk of holomorphy for the $L_j$, then apply the identity theorem for each $n$.

<a id="eq-124"></a>

$$
H_k(\ell)=\sum_j k_j\ell_j,\qquad M_k(w)=\prod_j w_j^{k_j},\quad M_k(e^\ell)=e^{H_k(\ell)}. \tag{124}
$$

If reachable $\ell,m$ over the same $z$ have equal exponentials, write $\ell=m+\tau n$. Follow the first chain and reverse the second after shifting it by $\tau n$. Thus $n\in\mathcal N$ and $H_k(\ell)-H_k(m)=\tau\, k\cdot n=0$. Section 16 completes the product argument.

![Two logarithmic lifts combined by translation and reversal to form a labelled return](figures/returns.svg)

*Figure 5. Chains $\gamma_1,\gamma_2$ start at the same value (A). Translate the second chain, then follow it backwards (B). The resulting log increment is $\tau n$. Dashed arrows show translation.*

**[Lean 4](verification/PROOFS.md#sec-15-5)**　[`Paper.T31`](verification/formal/Unified/PaperOrbit.lean#L51) · [`Monodromy.period_relation`](verification/formal/Unified/EntropyPeriod.lean#L56) · [`Monodromy.agree_height`](verification/formal/Unified/ContinuationChain.lean#L65) · [`Monodromy.on_chain`](verification/formal/Unified/ClosedProducts.lean#L42) · [`Monodromy.simultaneous_relations`](verification/formal/Unified/PeriodSpace.lean#L31)

<a id="sec-15-6"></a>

### 15.6  Single-valued continuation on convex domains

For a punctured disk we will lift an entire domain along a holomorphic map $Z:U\to\Omega$. Let $U\subset\mathbb C$ be open and convex, with $s_0\in U$. Fix one equation $P$ and one allowed logarithm $\ell$. We prove the existence of a single-valued holomorphic function satisfying

<a id="eq-125"></a>

$$
P(Z(s),e^{L(s)})=0\quad(s\in U),\qquad L(s_0)=\ell. \tag{125}
$$

#### Gluing along a segment

For $x\in U$ and $t\in[0,1]$ put $F(t)=(1-t)s_0+tx$. Let $Q(t)$ mean that a solution exists on some open convex subset containing $s_0,F(t)$. Uniform charts give $Q(0)$. Around $F(t)$ choose a small convex open $W$ whose image under $Z$ lies in a uniform chart.

Given a solution on $V$ for $Q(t)$, extend it to $W$ from $F(t)$ whenever $F(t')\in W$. The solutions agree on the convex intersection. For $t'\le t$ the new segment lies in $V$ by convexity. For $t'>t$ the extra portion $F([t,t'])$ lies in $W$ by convexity. Thus the segment lies in $V\cup W$ and has a convex open thickening there by compactness. This proves $Q(t')$. Interchanging the points gives the converse, hence $Q(1)$ by connectedness.

For the thickening take the Minkowski sum of the compact segment and an open ball of radius smaller than its distance to the closed complement. If the complement is empty any positive radius works. Convexity keeps intersections connected when comparing solutions at the initial point.

Solutions for different endpoints agree on overlaps because each starts at $s_0$ with the prescribed value. They glue to (125).

**[Lean 4](verification/PROOFS.md#sec-15-6)**　[`Monodromy.uniform`](verification/formal/Unified/LogSection.lean#L26) · [`Monodromy.thicken`](verification/formal/Unified/ConvexTubes.lean#L18) · [`Monodromy.slide`](verification/formal/Unified/ConvexTubes.lean#L37) · [`Monodromy.radial`](verification/formal/Unified/ConvexTubes.lean#L50) · [`Monodromy.lift_convex`](verification/formal/Unified/ConvexLift.lean#L16)

<a id="sec-15-7"></a>

### 15.7  Enumerating reachable root tuples

At a regular point $z$ count only ordered exponential tuples reachable from the initial lift. Put

<a id="eq-126"></a>

$$
\mathcal A_z=\{e^\ell:(z_0,\ell^0)\sim(z,\ell)\},\qquad \#\mathcal A_z\le\prod_i\deg_w P_i. \tag{126}
$$

For $Z$ in (125) take $J=\mathcal A_{Z(s_0)}$. Choose reachable logarithms above each $j\in J$ and lift each coordinate over all of $U$, obtaining $L_{ji}(s)$. Define

<a id="eq-127"></a>

$$
j\longmapsto \big(\exp L_{ji}(s)\big)_i\in\mathcal A_{Z(s)}. \tag{127}
$$

To see that the image in (127) is reachable, take the segment from $s_0$ to $s$ in $U$. Its image under $Z$ and the chosen logarithms is a continuous path in $\mathcal X$. Concatenate it with the path witnessing the initial reachability.

#### Why this map is bijective

If two images coincide, their logarithms at $s$ differ coordinatewise by integral periods. Shift one tuple to agree there. Local uniqueness and the identity theorem give equal exponentials throughout $U$, in particular at $s_0$. Thus (127) is injective.

Repeat the construction starting at $s$ to obtain an injection in reverse. The finite sets have equal cardinality, so the original injection is onto. This excludes lost branches without a single-valued enumeration over the entire regular locus.

**[Lean 4](verification/PROOFS.md#sec-15-7)**　[`Monodromy.accessible_finite`](verification/formal/Unified/ReachableTuples.lean#L43) · [`Monodromy.Region.frame`](verification/formal/Unified/TupleEnumeration.lean#L37) · [`Monodromy.Frame.reached`](verification/formal/Unified/TupleEnumeration.lean#L45) · [`Monodromy.Frame.inj`](verification/formal/Unified/TupleEnumeration.lean#L56) · [`Monodromy.Frame.bij`](verification/formal/Unified/TupleEnumeration.lean#L65)

<a id="sec-15-8"></a>

### 15.8  A monic polynomial independent of labelling

Fix an integer vector $k$. Form a monic polynomial at each regular point. Its factors are indexed by reachable ordered tuples. Different tuples giving the same product still contribute separate factors.

<a id="eq-128"></a>

$$
Q_z(X)=\prod_{w\in\mathcal A_z}\big(X-M_k(w)\big). \tag{128}
$$

For arbitrary $\xi\in\mathbb C$ first study the scalar function $N_\xi(z)=Q_z(\xi)$. In any convex parameter domain put $H_j(s)=\sum_i k_i L_{ji}(s)$. The bijection (127) gives

<a id="eq-129"></a>

$$
N_\xi(Z(s))=\prod_{j\in J}\big(\xi-\exp H_j(s)\big). \tag{129}
$$

Each factor is holomorphic. Taking $Z$ to be the identity on a small disk proves that $N_\xi$ is single valued and holomorphic on $\Omega$. No global ordering and no division by a potentially zero $\xi-M_k(w)$ is needed.

#### The remaining step

Now require $k\cdot n=0$ for every $n\in\mathcal N$. We will show that $N_\xi$ has finite limits at every excluded point and at infinity, and hence is constant. Varying $\xi$ will give constancy of the whole polynomial.

If no label is reachable at a given point, (128) still makes sense as the empty product $1$. The base point contains at least the initial tuple. Extension works for an empty product as well, avoiding an extra global connectivity hypothesis.

**[Lean 4](verification/PROOFS.md#sec-15-8)**　[`Monodromy.monic_branches`](verification/formal/Unified/ReachablePolynomial.lean#L27) · [`Monodromy.vanishes`](verification/formal/Unified/ReachablePolynomial.lean#L34) · [`Monodromy.Frame.formula`](verification/formal/Unified/ReachablePolynomial.lean#L44) · [`Monodromy.analytic_value`](verification/formal/Unified/ReachablePolynomial.lean#L52)

<a id="sec-16"></a>

## 16  Punctured disks and finite returns

Use a punctured coordinate $u$. Take $\alpha(u)=z_*+u$ at a finite point $z_*$ and $\alpha(u)=1/u$ at infinity. Both are meromorphic at zero. As there are finitely many exceptions, for some real $R$ the following map is holomorphic with regular values.

<a id="eq-130"></a>

$$
Z(s)=\alpha(e^s),\qquad s\in D_R=\{s\in\mathbb C:\operatorname{Re}s<R\}. \tag{130}
$$

Here $s$ is complex. In (129) on $D_R$ fix one label and suppress it. Write $w_i(s)=\exp L_i(s)$ and $H(s)=\sum_i k_i L_i(s)$. All $s_*+m\tau$ for $m=0,1,\ldots$ have the same base value. By (126) two exponential tuples coincide with a positive separation of $q$ turns.

<a id="eq-131"></a>

$$
w_i(s+q\tau)=w_i(s),\qquad H(s+q\tau)=H(s). \tag{131}
$$

The first equality holds at one point. Align the logs there by a period and use uniqueness on the half-plane. For the second, both endpoints are reachable, so §15.5 applies. The integer $q$ may depend on the tuple. We handle each separately.

Explicitly, let the two occurrences be $m_1<m_2$ and put $q=m_2-m_1$. The solutions $L_i(s)$ and $L_i(s+q\tau)$ obey the same equation and have equal exponentials at $s_*+m_1\tau$. After a constant period shift, local uniqueness gives equality on an open set, then holomorphic uniqueness extends it.

**[Lean 4](verification/PROOFS.md#sec-16)**　[`Monodromy.small_exp`](verification/formal/Unified/LogOrder.lean#L15) · [`Monodromy.first_return`](verification/formal/Unified/FiniteReturn.lean#L55) · [`Monodromy.height_repeats`](verification/formal/Unified/FiniteReturn.lean#L74) · [`Monodromy.finite_center`](verification/formal/Unified/SphereExtension.lean#L41) · [`Monodromy.infinite_center`](verification/formal/Unified/SphereExtension.lean#L56)

<a id="sec-16-1"></a>

### 16.1  Removing branching by a power map

Set $u=v^q$ locally, with $0<|v|<\exp(R/q)$. For a holomorphic $F$ on $D_R$ with period $q\tau$, choose any logarithm of each $v$ and put

<a id="eq-132"></a>

$$
\widehat F(v)=F(q\log v),\qquad \widehat F(e^s)=F(qs). \tag{132}
$$

Two logs differ by an integral multiple of $\tau$, so the value is independent of the choice. Near each $v_0\ne0$ use $\log(v/v_0)+\log v_0$, evaluating the first term only near $1$. This is a local holomorphic representation, even when $v_0$ lies on the cut of a principal logarithm.

#### Roots and product on the cover

<a id="eq-133"></a>

$$
P_i(\alpha(v^q),\widehat w_i(v))=0,\qquad F_k(v)=\prod_i\widehat w_i(v)^{k_i}=\exp\widehat H(v). \tag{133}
$$

Equation (131) applies to $w_i$ and $H$. Each root in (133) is single valued, holomorphic and nonzero on the punctured disk. The product has a single-valued holomorphic logarithm. Removability at the center still requires a growth estimate.

The functions descending to the punctured disk are the $w_i$ and their weighted logarithm $H$. Individual $L_i$ may still pick up nonzero periods after $q$ turns. We need a single valued logarithm of the product alone.

**[Lean 4](verification/PROOFS.md#sec-16-1)**　[`Monodromy.local_log`](verification/formal/Unified/PowerDescent.lean#L15) · [`Monodromy.Repeats.on_exp`](verification/formal/Unified/PowerDescent.lean#L34) · [`Monodromy.Repeats.holomorphic`](verification/formal/Unified/PowerDescent.lean#L64) · [`Monodromy.root_after_power`](verification/formal/Unified/PunctureUnit.lean#L16)

<a id="sec-16-2"></a>

### 16.2  A root bound excludes essential singularities

Fix $p_v(w)=P_i(\alpha(v^q),w)=\sum_{j=0}^d a_j(v)w^j$, where $d$ on this page denotes the polynomial degree. Its coefficients are meromorphic at $0$, and regularity keeps $a_d(v)$ nonzero on the punctured disk. Put $b_j=a_j/a_d$. The Cauchy root bound gives

<a id="eq-134"></a>

$$
|\widehat w_i(v)|\le 1+\max_{0\le j<d}|b_j(v)|. \tag{134}
$$

For instance, if a root has modulus $r>1$, summing the lower terms gives $r^d\le B(r^d-1)/(r-1)$ with $B$ the maximum over those terms. Each $b_j$ extends analytically after multiplication by some nonnegative power. Choose $M$ strictly greater than all these powers and zero.

<a id="eq-135"></a>

$$
v^M b_j(v)\to0\quad(j<d),\qquad v^M\widehat w_i(v)\to0. \tag{135}
$$

The second limit follows from (134). Assign zero to the scaled root at the center. Continuity there and holomorphy off it give a removable singularity. Each $\widehat w_i$ is therefore meromorphic at zero. Integer powers and finite products preserve meromorphy, so $F_k$ is meromorphic and has no zeros off the center.

For a direct estimate fix $\varepsilon>0$ and make $|v^M|$ and all $|v^M b_j(v)|$ smaller than $\varepsilon/3$ simultaneously. Equation (134) gives $|v^M\widehat w_i(v)|\le2\varepsilon/3$. Constancy of the polynomial degree is needed only for $v\ne0$.

**[Lean 4](verification/PROOFS.md#sec-16-2)**　[`Monodromy.common_exponent`](verification/formal/Unified/ScaledCauchy.lean#L43) · [`Monodromy.scaled_cauchy`](verification/formal/Unified/ScaledCauchy.lean#L16) · [`Monodromy.root_limit`](verification/formal/Unified/MeromorphicRoots.lean#L14) · [`Monodromy.meromorphic_root`](verification/formal/Unified/MeromorphicRoots.lean#L39) · [`Monodromy.algebraic_pole`](verification/formal/Unified/MeromorphicRoots.lean#L64)

<a id="sec-16-3"></a>

### 16.3  How one turn determines the order

A nonzero meromorphic germ has an integer order $m$. Write $F_k(v)=v^m g(v)$ with $g$ holomorphic at zero and $g(0)\ne0$. Positive order means a zero and negative order a pole. Choose a holomorphic log $h$ of $g$ on a small disk by taking a log of $g(v)/g(0)$ near $1$ and adding a log of $g(0)$.

<a id="eq-136"></a>

$$
\exp H(qs)=F_k(e^s)=\exp\big(ms+h(e^s)\big). \tag{136}
$$

Equation (136) holds in a sufficiently far left half-plane. The difference of the exponents $D(s)=H(qs)-ms-h(e^s)$ is continuous with values in the discrete set $\tau\mathbb Z$, so it is constant. Compare $s$ with $s+\tau$.

<a id="eq-137"></a>

$$
0=D(s+\tau)-D(s)=-m\tau,\qquad m=0. \tag{137}
$$

This uses periodicity of $H$ itself in (131). Periodicity of $\exp H$ alone would allow a nonzero $m$. Since $\tau\ne0$, the extension of $F_k$ at the center of the cover is holomorphic with finite nonzero value.

This also explains cancellation along the outward and return paths. Section 15.5 turns two paths to the same ordered tuple into a labelled return. Their weighted logarithms agree exactly at the endpoints, leaving only the local integer order in (137).

**[Lean 4](verification/PROOFS.md#sec-16-3)**　[`Monodromy.exp_constant`](verification/formal/Unified/LogOrder.lean#L22) · [`Monodromy.order_zero`](verification/formal/Unified/LogOrder.lean#L50) · [`Monodromy.unit_after_power`](verification/formal/Unified/PunctureUnit.lean#L34) · [`Monodromy.covered_unit`](verification/formal/Unified/PunctureUnit.lean#L52)

<a id="sec-16-4"></a>

### 16.4  Returning to the original coordinate

Each label $j$ may have its own $q_j$ and extended function $g_j$. To compare them at the same $u$, choose one logarithm of $u$ pointwise and put

<a id="eq-138"></a>

$$
v_j(u)=\exp\!\big((\log u)/q_j\big),\qquad |v_j(u)|=|u|^{1/q_j}. \tag{138}
$$

Each $v_j(u)$ is nonzero and tends to zero as $u\to0$. In (132) take $s=(\log u)/q_j$ to obtain

<a id="eq-139"></a>

$$
\exp H_j(\log u)=g_j(v_j(u))\ \longrightarrow\ g_j(0)\ne0. \tag{139}
$$

This uses convergence in modulus alone. The selected root need not be a global holomorphic branch. Substituting (139) into (129) and taking the finite product of the limits gives

<a id="eq-140"></a>

$$
N_\xi(\alpha(u))\ \longrightarrow\ \prod_{j\in J}\big(\xi-g_j(0)\big). \tag{140}
$$

The left side is independent of the enumeration. Taking $\alpha(u)=z_*+u$ gives every finite punctured limit. Taking $\alpha(u)=u^{-1}$ gives the limit at infinity.

Use the same choice of $\log u$ for all $j$ in this enumeration to apply (129) directly. A different choice can permute the factors but leaves the product unchanged. Even for different $q_j$, all limits use the same $u\to0$ and can be controlled on the intersection of finitely many neighborhoods.

**[Lean 4](verification/PROOFS.md#sec-16-4)**　[`Monodromy.pickRoot_limit`](verification/formal/Unified/BranchLimits.lean#L16) · [`Monodromy.from_cover`](verification/formal/Unified/BranchLimits.lean#L34) · [`Monodromy.puncture_limit`](verification/formal/Unified/BranchLimits.lean#L51) · [`Monodromy.infinite_center`](verification/formal/Unified/SphereExtension.lean#L56)

<a id="sec-16-5"></a>

### 16.5  Extension to the sphere and constant products

Assign the punctured limit (140) at each finite point to define $\widetilde N_\xi$. At regular points this agrees with the original value. Near any exceptional point all other points are regular. Thus the extension is continuous there and holomorphic off the point, making the singularity removable. This gives an entire function.

It has a finite limit at infinity, so it is bounded outside a large disk and bounded inside it by compactness. Liouville's theorem makes it constant. Apply this to every $\xi$. Since the complex field is infinite,

<a id="eq-141"></a>

$$
N_\xi(z)=N_\xi(z_0)\quad(\forall\xi),\qquad Q_z=Q_{z_0}\quad(z\in\Omega). \tag{141}
$$

#### Recovering each product

The fixed polynomial $Q_{z_0}$ is monic and nonzero, so its root set is finite. On each chart of any reachable continuation chain, $M_k$ is continuous and takes values in that set. Connectedness makes the product constant there. Each junction fixes the value on the next chart. It follows that

<a id="eq-142"></a>

$$
(z_0,\ell^0)\sim(z,\ell)\ \Longrightarrow\ M_k(e^\ell)=M_k(e^{\ell^0}). \tag{142}
$$

This proves Theorem 31 without assuming a holomorphic root at any excluded point.

This recovers the coefficient formulation of [\[2\]](#ref-2) as well. For each regular $z$ the difference $Q_z-Q_{z_0}$ vanishes at every $\xi$. A nonzero polynomial has only finitely many roots. The corresponding coefficients therefore agree.

**[Lean 4](verification/PROOFS.md#sec-16-5)**　[`Monodromy.sphere`](verification/formal/Unified/SphereExtension.lean#L14) · [`Monodromy.value_constant`](verification/formal/Unified/SphereExtension.lean#L69) · [`Monodromy.branchPoly_constant`](verification/formal/Unified/ClosedProducts.lean#L17) · [`Monodromy.finite_choices`](verification/formal/Unified/ClosedProducts.lean#L21) · [`Monodromy.on_chain`](verification/formal/Unified/ClosedProducts.lean#L42)

<a id="sec-16-6"></a>

### 16.6  Integer coordinates in the orthogonal complement

Let $W=\operatorname{span}_{\mathbb R}\mathcal N$ with the ordinary real dot product. Write $K_{\mathbb Z}$ for the integral exponents allowed in (124). We need the second equality below.

<a id="eq-143"></a>

$$
K_{\mathbb Z}=\mathbb Z^r\cap W^\perp,\qquad W^\perp=\operatorname{span}_{\mathbb R}K_{\mathbb Z}. \tag{143}
$$

Take $x\in W^\perp$. Choose an integral basis $r_j$ of the additive subgroup of the reals generated by the $x_i$. Insert $x_i=\sum_j k_{ji}r_j$ into each return relation to obtain

<a id="eq-144"></a>

$$
0=n\cdot x=\sum_j (n\cdot k_j)r_j\quad(n\in\mathcal N). \tag{144}
$$

Every coefficient $n\cdot k_j$ is an integer and must vanish. Thus $x$ is a real combination of elements of $K_{\mathbb Z}$. The other inclusion is immediate. A maximal independent subset gives a finite real basis with integer coordinates. No claim that it generates the full integer lattice is needed.

Also $(W^\perp)^\perp=W$. If $v\notin W$, choose a linear functional vanishing on $W$ but nonzero on $v$. Its values on the standard basis form a vector in $W^\perp$ with nonzero dot product against $v$, proving the nontrivial inclusion.

**[Lean 4](verification/PROOFS.md#sec-16-6)**　[`IntegralSpace.orthogonality`](verification/formal/Unified/IntegralOrthogonal.lean#L39) · [`IntegralSpace.lattice`](verification/formal/Unified/IntegralOrthogonal.lean#L58) · [`IntegralSpace.integral_span`](verification/formal/Unified/IntegralOrthogonal.lean#L68) · [`IntegralSpace.finite_basis`](verification/formal/Unified/IntegralOrthogonal.lean#L86) · [`IntegralSpace.twice`](verification/formal/Unified/PeriodPairing.lean#L16)

<a id="sec-16-7"></a>

### 16.7  Strict monotonicity fixes each positive root

Compare two positive real root tuples $x,y$ on one chart at the base. By (123), $x,y\in W^\perp$. For each integer vector in the real basis from §16.6 the products agree by (142). Taking real logarithms gives

<a id="eq-145"></a>

$$
\sum_i k_i(\ln x_i-\ln y_i)=0\quad (k\in K_{\mathbb Z}). \tag{145}
$$

In fact (145) holds for all admissible integral exponents. By (143) and double orthogonality, $\ln x-\ln y\in W$ whereas $x-y\in W^\perp$. Therefore

<a id="eq-146"></a>

$$
\sum_i (x_i-y_i)(\ln x_i-\ln y_i)=0. \tag{146}
$$

Strict increase of the logarithm on the positive half-line makes every summand nonnegative and forces equality term by term. This two-point proof needs neither eigenvalue derivatives nor a prescribed lower bound on spectral gaps.

#### Role of multiplicity

Permanently equal slots still occur separately in (146). A constant $1$ used for a zero slot in (113) contributes zero.

The two orthogonality statements have different sources. The entropy identity gives the linear constraints on roots in (123). Behavior of algebraic branches at punctures gives the constraints on log differences in (145). Applying both to the same two positive tuples yields (146).

**[Lean 4](verification/PROOFS.md#sec-16-7)**　[`Monodromy.simultaneous_products`](verification/formal/Unified/PeriodSpace.lean#L41) · [`Monodromy.real_perp`](verification/formal/Unified/PeriodSpace.lean#L51) · [`IntegralSpace.log_difference`](verification/formal/Unified/PeriodPairing.lean#L35) · [`Monodromy.strict_pairing`](verification/formal/Unified/StrictLogPairing.lean#L22) · [`Monodromy.positive_points`](verification/formal/Unified/PeriodSpace.lean#L60)

<a id="sec-16-8"></a>

### 16.8  From an arc back to physical time

Near $b$ from §15.1 we have $f_i(s)=\exp L_i(e^{is})>0$. In (146) keep one tuple at the base and move the other along the real arc. Thus $f_i(s)=f_i(b)$. Each $f_i$ is analytic on the original connected real interval containing $a,b$, so

<a id="eq-147"></a>

$$
f_i(s)=f_i(a)\quad(s\text{ near }a). \tag{147}
$$

#### Three distinct continuations

First, continue labelled logs only over regular complex values and use the increments. Second, control the product on a power cover at each puncture and extend the evaluations of (128) in the original coordinate. Third, continue trace moments of the original matrix in real time. Each step concerns a different object and domain.

Section 14.9 recovers the spectrum on the entire circle from (147). Section 14.6 combines all circles to make every original moment $m_n$ constant. This fixes the spectrum with multiplicities. Equations (5), (93) and §7.2 finish Theorems 28 and 29.

Both proofs below start from the same dynamics. Section 17 retains the circle reduction. Section 18 uses the finite frequencies directly.

**[Lean 4](verification/PROOFS.md#sec-16-8)**　[`Monodromy.rigidity`](verification/formal/Unified/MonodromyRigidity.lean#L16) · [`Monodromy.positive_arc`](verification/formal/Unified/CircleProducts.lean#L16) · [`ProductParameter.travel`](verification/formal/Unified/RegularStart.lean#L39) · [`Phases.circle_of`](verification/formal/Unified/LaurentCircle.lean#L55) · [`Phases.monodromy_rigidity`](verification/formal/Unified/LoopOrbit.lean#L18) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22)

<a id="sec-17"></a>

## 17  A second proof using the product as parameter

<a id="thm-32"></a>

> **Theorem 32. One-parameter algebraic germs.** Let $f_i$ be real analytic near $a$ with $f_i(a)>0$. Suppose their germs $x_i$ are algebraic over one field $\mathbb C(z)$, where $z$ is any fraction of complex-valued real analytic germs. If $\sum_i f_i\ln f_i$ has one value at distinct times approaching $a$, every $f_i$ is constant near $a$.

Let $D$ differentiate in real time. Analytic uniqueness first gives a local entropy identity. Choose an integer vector $k$ satisfying the following condition on germs.

<a id="eq-148"></a>

$$
\sum_i n_i x_i=0\ \Longrightarrow\ k\cdot n=0\quad(n\in\mathbb Z^r),\qquad h=\prod_i x_i^{k_i}. \tag{148}
$$

If $Dh\ne0$, then $h$ is transcendental over $\mathbb C$, since a derivation killing constants kills their algebraic extensions. Yet $h$ is algebraic over $\mathbb C(z)$. Clearing denominators gives a nonzero bivariate relation. Transcendence of $h$ keeps the equation in $z$ nonzero after exchanging variables.

<a id="eq-149"></a>

$$
z\text{ algebraic over }\mathbb C(h)\quad\Longrightarrow\quad x_i\text{ algebraic over }\mathbb C(h). \tag{149}
$$

If $z$ is already algebraic over $\mathbb C$, each $x_i$ is algebraic over the constant field. Separability as in §18.2 immediately gives $Dx_i=0$. This is why Theorem 32 has no separate hypothesis of nonconstancy for $z$.

**[Lean 4](verification/PROOFS.md#sec-17)**　[`Paper.T32`](verification/formal/Unified/PaperOrbit.lean#L60) · [`ProductParameter.constant_product`](verification/formal/Unified/ConstantProducts.lean#L65) · [`ProductParameter.exchange`](verification/formal/Unified/ProductParameter.lean#L16) · [`ProductParameter.rigidity`](verification/formal/Unified/LoopFisher.lean#L51) · [`Phases.loop_rigidity`](verification/formal/Unified/LoopOrbit.lean#L23)

<a id="sec-17-1"></a>

### 17.1  Choosing a regular circle

Rebuild the equations of §15 with $h$ in place of the angle parameter and $w$ as base variable. By (114) only finitely many values, hence only finitely many radii, are bad. The real function $h(s)=\prod f_i(s)^{k_i}$ is positive, analytic and nonconstant on the interval. Choose $b$ near $a$ so the equations hold and

<a id="eq-150"></a>

$$
w_0=h(b)>0,\qquad \{w:|w|=w_0\}\subset\Omega. \tag{150}
$$

At $w_0$ choose $L_i$ agreeing with the real logs. The zeros of the nonconstant analytic function $h(s)-h(b)$ are isolated. Thus identities along $h(s)$ extend to a complex neighborhood without requiring $h'(b)\ne0$.

<a id="eq-151"></a>

$$
\sum_i e^{L_i}L_i=c,\qquad \exp\left(\sum_i k_i L_i(w)\right)=w. \tag{151}
$$

Pull any germ relation $\sum n_i e^{L_i}=0$ back along $w=h(s)$ near $b$ and continue on the real interval to $a$. By (148), $k\cdot n=0$. Retain this condition on all integral relations together with (151) on each chart.

Only finitely many radii are forbidden for the real values $h(s)>0$. If no such $b$ existed, the continuous image of an interval would be finite and connected, forcing $h$ to be constant there, contrary to $Dh\ne0$. Equation (149) uses only algebraic dependence. The change of parameter requires no single-valued expression for the old $z$ in terms of $w$.

**[Lean 4](verification/PROOFS.md#sec-17-1)**　[`ProductParameter.avoid`](verification/formal/Unified/RegularStart.lean#L26) · [`ProductParameter.ordinary`](verification/formal/Unified/RegularStart.lean#L33) · [`ProductParameter.accumulate`](verification/formal/Unified/RegularStart.lean#L46) · [`ProductParameter.from_real`](verification/formal/Unified/RealSheet.lean#L35) · [`LogPeriods.circles`](verification/formal/Unified/ClosedLoop.lean#L31)

<a id="sec-17-2"></a>

### 17.2  Finitely many weighted log values at one point

Call a local solution admissible here if it satisfies the root equations, (151) and the preceding condition on integral relations. Along a connected chart the equations and (151) continue forward. Each relation at the endpoint continues back to the start by analytic uniqueness, so $k$ kills it too. This reverse step transports the full condition.

<a id="eq-152"></a>

$$
\mathcal V_w=\{\sum_i k_i L_i(w): L\text{ admissible at }w\}. \tag{152}
$$

At a regular point, solutions with identical exponentials differ as log germs by $\tau n$. Subtracting the entropy identities gives $\sum_i n_i e^{L_i}=0$, so their weighted logs agree. Distinct members of $\mathcal V_w$ thus require distinct ordered root tuples. The set is finite.

#### Transport in the logarithm plane

If $v\in\mathcal V_{\exp v}$, take a solution attaining it. Near $v$, the functions $\sum k_i L_i(\exp u)$ and $u$ have equal exponentials and agree initially, so they agree. Uniform local charts allow transport in both directions. Thus $u\in\mathcal V_{\exp u}$ is locally constant as a proposition over regular points.

Choose a chart about $\exp v$ valid for every initial logarithm, then a disk about $v$ mapping into it under the exponential. Transport works backwards in the same disk. Thus local constancy covers both membership and nonmembership.

**[Lean 4](verification/PROOFS.md#sec-17-2)**　[`LogPeriods.periods`](verification/formal/Unified/LogPeriods.lean#L45) · [`LogPeriods.return_value`](verification/formal/Unified/LogPeriods.lean#L72) · [`LogPeriods.finite_heights`](verification/formal/Unified/LogPeriods.lean#L81) · [`LogPeriods.propagate`](verification/formal/Unified/SheetContinuation.lean#L46) · [`LogPeriods.local_transport`](verification/formal/Unified/HeightTransport.lean#L58)

<a id="sec-17-3"></a>

### 17.3  Repeated turns and a sum of squares

Take $v\in\mathcal V_{w_0}$ from (151). Then $e^v=w_0$. The exponential of $u(t)=v+t\tau$ stays on the regular circle (150). Local constancy and connectedness of the real line give $u(t)\in\mathcal V_{\exp u(t)}$ for every real $t$, so

<a id="eq-153"></a>

$$
\{v+m\tau:m\in\mathbb Z\}\subseteq\mathcal V_{w_0}. \tag{153}
$$

The left side is infinite, a contradiction. Hence $Dh=0$ for every $k$ in (148). Take an integral basis $r_j$ of the additive group generated by the $x_i$ and write $x_i=\sum_j k_{ji}r_j$. Every row satisfies (148). Logarithmic differentiation of the products gives

<a id="eq-154"></a>

$$
\sum_i k_{ji}\frac{Dx_i}{x_i}=0,\qquad \sum_i\frac{(Dx_i)^2}{x_i}=0. \tag{154}
$$

For the second identity multiply by $Dr_j$ and sum over $j$. On positive real representatives all terms are nonnegative, forcing every derivative to vanish on a small open interval. Analytic uniqueness gives constant germs, proving Theorem 32. Substitution into §14.9 proves Theorem 28 again.

**[Lean 4](verification/PROOFS.md#sec-17-3)**　[`LogPeriods.path`](verification/formal/Unified/ClosedLoop.lean#L16) · [`LogPeriods.loop`](verification/formal/Unified/ClosedLoop.lean#L44) · [`ProductParameter.constant_product`](verification/formal/Unified/ConstantProducts.lean#L65) · [`ProductParameter.fisher`](verification/formal/Unified/LoopFisher.lean#L32) · [`Germs.positive_rigidity`](verification/formal/Unified/GermRigidity.lean#L36)

<a id="sec-18"></a>

## 18  Differential algebra in the original time

<a id="thm-33"></a>

> **Theorem 33. Uncountable samples.** Under the hypotheses of Theorem 28, one common value of $E(A(s))$ on an uncountable set of times forces the entire orbit to be isospectral. Equivalently, every entropy level set of a nonisospectral orbit is at most countable.

First choose $a$ in that set by §14.7, keeping the collision and zero patterns fixed along an accumulating sequence. Return to the observation space of §14.2. Choose an eigenbasis for differentiation and let $S_0$ be the finite set of its germs at $a$. Write $D$ for the time derivative. All matrix entries as germs lie in the following field, with one rate per mode.

<a id="eq-155"></a>

$$
B=\mathbb C(S_0),\qquad Dz=w_z z,\quad w_z\in\mathbb C\quad(z\in S_0). \tag{155}
$$

Apply §§14.8–14.9 directly to $C=A$. Let $x_i$ be the germs of the positive functions in (113), with real logarithm germs $\ell_i$. We have

<a id="eq-156"></a>

$$
[B(x_1,\ldots,x_d):B]<\infty,\qquad \sum_i x_i\ell_i=c. \tag{156}
$$

We derive the sum of squares in (154) from these facts. Arbitrary integral relations between frequencies are allowed. This argument needs neither phase approximation nor complex loops.

**[Lean 4](verification/PROOFS.md#sec-18)**　[`Paper.T33`](verification/formal/Unified/PaperOrbit.lean#L65) · [`EntropyOrbit.uncountable`](verification/formal/Unified/EntropyOrbit.lean#L16) · [`EntropyOrbit.fibers`](verification/formal/Unified/EntropyOrbit.lean#L32) · [`Observations.matrix_modes`](verification/formal/Unified/OrbitModes.lean#L59) · [`Germs.rigidity`](verification/formal/Unified/GermRigidity.lean#L51)

<a id="sec-18-1"></a>

### 18.1  Analytic fractions and the constant field

For (156), let $F$ consist of right germs of quotients of complex valued functions real analytic at $a$. The denominator must be nonzero throughout some $(a,a+\varepsilon)$. Representatives agree if they agree pointwise after shrinking that interval.

<a id="eq-157"></a>

$$
F=\{[p/q]_{a+}:p,q\text{ analytic at }a,\ [q]_{a+}\ne0\}. \tag{157}
$$

A nonzero numerator germ also has isolated zeros, so exchange numerator and denominator to invert. Sums, products and derivatives are analytic fractions. Equality on an open interval entails equality of derivatives there, making $D$ well defined. If the derivative germ vanishes, the representative is constant on a right interval by the mean value theorem. Hence

<a id="eq-158"></a>

$$
\ker(D:F\to F)=\mathbb C,\qquad D\ell_i=Dx_i/x_i. \tag{158}
$$

For representatives analytic at $a$, agreement of right germs extends to a full neighborhood by analytic uniqueness. This returns the two-sided conclusion for the original curve.

A denominator may vanish at $a$. For example, $1/(t-a)$ is a valid element with no finite value there. When two fractions agree on the right, cross multiplication gives an analytic difference with zeros accumulating at $a$, hence a zero germ. In particular the map from two-sided analytic germs to this field is injective.

**[Lean 4](verification/PROOFS.md#sec-18-1)**　[`Germs.nonzero`](verification/formal/Unified/AnalyticFractions.lean#L51) · [`Germs.rep_iff`](verification/formal/Unified/GermValues.lean#L22) · [`Germs.rate_exists`](verification/formal/Unified/GermDerivative.lean#L36) · [`Germs.constants`](verification/formal/Unified/GermLogarithm.lean#L33) · [`Germs.log_rate`](verification/formal/Unified/GermLogarithm.lean#L65)

<a id="sec-18-2"></a>

### 18.2  Restricting differentiation to the extension

Set $K=B(x_1,\ldots,x_d)\subset F$. Equation (155) and the quotient rule give $DB\subseteq B$. For $y\in K$, write $P\in B[X]$ for its monic minimal polynomial and $P^D$ for the result of differentiating the coefficients.

<a id="eq-159"></a>

$$
0=P^D(y)+P'(y)Dy,\qquad Dy=-P^D(y)/P'(y). \tag{159}
$$

In characteristic zero $P'(y)\ne0$, whence $Dy\in B(y)$. Thus $D$ restricts to $K$, whose constant field remains $\mathbb C$. The same formula shows that derivations agreeing on the base field agree throughout an algebraic extension.

#### Existence of the extension

Conversely, in a simple algebraic extension prescribe $Dy$ by (159). Send $Q(y)$ to $Q^D(y)+Q'(y)Dy$. By the product rule the expression vanishes on multiples of $P$, so it descends to the field $B[X]/(P)$. Iterate for finite extensions.

Indeed, if $Q=PR$, all terms containing $P(y)$ vanish upon evaluation and the remaining term is $R(y)(P^D(y)+P'(y)Dy)=0$. This proves independence of representatives in the quotient. Irreducibility makes that quotient a field and the quotient rule then follows from the product rule.

We use $\ell_i$ in $F$. By (158) their derivatives already belong to $K$.

**[Lean 4](verification/PROOFS.md#sec-18-2)**　[`DiffField.stable_generated`](verification/formal/Unified/DifferentialFields.lean#L21) · [`DiffField.simple_root`](verification/formal/Unified/DifferentialFields.lean#L58) · [`DiffField.algebraic_rate`](verification/formal/Unified/DifferentialFields.lean#L70) · [`AlgebraicModes.stable_cover`](verification/formal/Unified/AlgebraicModes.lean#L57) · [`AlgebraicModes.cover_constants`](verification/formal/Unified/AlgebraicModes.lean#L64)

<a id="sec-18-3"></a>

### 18.3  Eliminating logarithmic relations

Write $q_i=Dx_i/x_i$. Consider the following $K$ vector space, with the dot denoting a bilinear pairing without conjugation.

<a id="eq-160"></a>

$$
R=\{b\in K^d:b\cdot\ell\in K\},\quad x\in R. \tag{160}
$$

Differentiate term by term and use $q_i\in K$ to get

<a id="eq-161"></a>

$$
(Db)\cdot\ell=D(b\cdot\ell)-b\cdot q\in K\quad(b\in R). \tag{161}
$$

#### Reduction to constant rows

Suppose every constant row in $R$ annihilates $q$. Induct on the size of the support. The zero row is immediate. Divide a nonzero row by a nonzero entry to make $b_j=1$. If $Db=0$, use (158) and the hypothesis. Otherwise choose $k$ with $v_k\ne0$ for $v=Db$.

<a id="eq-162"></a>

$$
v,\quad b-(b_k/v_k)v\ \in R. \tag{162}
$$

Both rows vanish off the original support and lose entries $j$ and $k$, respectively. By induction both annihilate $q$. A linear combination recovers $b$, and scaling back finishes the induction.

**[Lean 4](verification/PROOFS.md#sec-18-3)**　[`LogRows.scale`](verification/formal/Unified/LogRows.lean#L19) · [`LogRows.sub`](verification/formal/Unified/LogRows.lean#L23) · [`LogRows.differentiate`](verification/formal/Unified/EntropyRows.lean#L17) · [`LogRows.closed`](verification/formal/Unified/EntropyRows.lean#L27) · [`LogRows.eliminate`](verification/formal/Unified/LogRows.lean#L28)

<a id="sec-18-4"></a>

### 18.4  Independent modes and Euler derivations

For a constant row $b\in R\cap\mathbb C^d$, put $h=b\cdot\ell\in K$. Our goal is $Dh=b\cdot q=0$. Take a subset $S$ of $S_0$ of smallest size for which $K$ is finite over $\mathbb C(S)$. For $z\in S$ put

<a id="eq-163"></a>

$$
U=\mathbb C(S\setminus\{z\}),\qquad [K:U(z)]<\infty. \tag{163}
$$

If $z$ were algebraic over $U$, transitivity of finiteness would contradict minimality. Thus $z$ is transcendental. Differentiate rational functions in $U(z)$ formally by the quotient rule, multiply by $z$ and extend to $K$ as in §18.2. This gives

<a id="eq-164"></a>

$$
\delta_z z=z,\qquad \delta_z|_U=0,\qquad [D,\delta_z]=0. \tag{164}
$$

Independence of presentation follows by differentiating the polynomial identity obtained by cross multiplication. The commutator kills $U$ since $DU\subseteq U$, and kills $z$ by (155). Being a derivation, it vanishes on $K$ by (159).

The set $S_0$ itself satisfies the finiteness condition, so a smallest cardinality exists. For $p,q\in U[X]$ with $q\ne0$, the rule is $\delta_z(p(z)/q(z))=z(p'q-pq')(z)/q(z)^2$. The denominator is nonzero by transcendence of $z$ over $U$.

On the generator, $D(\delta_z z)=w_z z=\delta_z(Dz)$ since $w_z\in\mathbb C\subset U$. Expanding the two product rules cancels the mixed terms in the commutator, proving it is again a derivation.

**[Lean 4](verification/PROOFS.md#sec-18-4)**　[`DirectionBasis.minimal`](verification/formal/Unified/DirectionBasis.lean#L51) · [`DirectionBasis.remove_one`](verification/formal/Unified/DirectionBasis.lean#L43) · [`RationalDirection.unique`](verification/formal/Unified/RationalDirection.lean#L33) · [`RationalDirection.euler_exists`](verification/formal/Unified/RationalDirection.lean#L79) · [`Directions.commutes`](verification/formal/Unified/CommutingDirections.lean#L42)

<a id="sec-18-5"></a>

### 18.5  Absorbing a constant and exchanging parameters

Fix $z$ and write $\delta=\delta_z$. From $Dh=\sum_i b_i Dx_i/x_i$ and commutation, using $y\ne0$ in the first formula, we obtain

<a id="eq-165"></a>

$$
D\left(\frac{\delta y}{y}\right)=\delta\left(\frac{Dy}{y}\right),\quad D\left(\delta h-\sum_i b_i\frac{\delta x_i}{x_i}\right)=0. \tag{165}
$$

The difference in parentheses is a complex number $b_*$. Since $\delta z/z=1$, put $y_*=z,\ y_i=x_i$ and include the difference in the sum. We never apply $\delta$ to the $\ell_i$.

<a id="eq-166"></a>

$$
\delta h=\sum_{j\in I\cup\{*\}} b_j\,\frac{\delta y_j}{y_j}. \tag{166}
$$

If $\delta h\ne0$, then $h$ is transcendental over $U$ by (159). Yet $h$ is algebraic over $U(z)$. If $z$ were transcendental over $U(h)$ the pair would be algebraically independent over $U$, a contradiction. Hence $z$ is algebraic over $U(h)$ and the tower law gives

<a id="eq-167"></a>

$$
[K:U(h)]<\infty,\quad T=(\delta h)^{-1}\delta,\quad Th=1. \tag{167}
$$

To see the exchange explicitly, clear denominators in a relation for $h$ to get a nonzero $P\in U[X,Y]$ with $P(z,h)=0$. Viewed as a polynomial in $X$, it retains a nonzero coefficient upon setting $Y=h$, by transcendence of $h$. Thus $U(z,h)/U(h)$ is finite and the degree of $K/U(z,h)$ is bounded by the degree in (163).

**[Lean 4](verification/PROOFS.md#sec-18-5)**　[`Directions.mixed`](verification/formal/Unified/CommutingDirections.lean#L20) · [`Directions.discrepancy`](verification/formal/Unified/CommutingDirections.lean#L26) · [`DiffField.kills_algebraic`](verification/formal/Unified/DifferentialFields.lean#L63) · [`DirectionBasis.exchange`](verification/formal/Unified/DirectionBasis.lean#L15) · [`DirectionBasis.change_parameter`](verification/formal/Unified/DirectionBasis.lean#L33)

<a id="sec-18-6"></a>

### 18.6  Descent to rational functions by conjugation

Put $H=U(h)$. On $H$, $T$ is differentiation with respect to $h$. Embed $K$ in a finite normal closure $N$ over $H$. Characteristic zero makes $N/H$ Galois. By §18.2 the extension of $T$ to $N$ is unique, so it commutes with each $H$ automorphism.

Write $\Gamma=\operatorname{Gal}(N/H)$ and $n=|\Gamma|$. Take the field norm of $y\in N^\times$. Differentiating the product and dividing by it gives

<a id="eq-168"></a>

$$
u=\prod_{\sigma\in\Gamma}\sigma y\in H^\times,\qquad \frac{Tu}{u}=\sum_{\sigma\in\Gamma}\sigma\!\left(\frac{Ty}{y}\right). \tag{168}
$$

Divide (166) by $\delta h$ and sum over the conjugates. The coefficients $b_j$ and the left side $1$ lie in $H$. Taking $u_j$ to be the norm above of $y_j$ gives

<a id="eq-169"></a>

$$
n=\sum_j b_j\,\frac{Tu_j}{u_j},\qquad 0\ne n\in U. \tag{169}
$$

The essential point is that every $u_j$ is now rational in $h$ and every $b_j$ belongs to $U$.

Fix an embedding $\iota:K\to N$. Transporting the derivation along $\iota$ or restricting the derivation on $N$ gives the same extension on $\iota(K)$ by uniqueness over $H$. Likewise $\sigma^{-1}T\sigma$ extends the given derivation on $H$ and equals $T$ for each $\sigma\in\Gamma$. We can therefore use (168) for every $\iota(y_j)$.

**[Lean 4](verification/PROOFS.md#sec-18-6)**　[`BranchNorm.sum_branches`](verification/formal/Unified/BranchNorm.lean#L18) · [`BranchNorm.galois_descent`](verification/formal/Unified/BranchNorm.lean#L28) · [`BranchNorm.descent`](verification/formal/Unified/BranchNorm.lean#L42) · [`LogObstruction.normalized`](verification/formal/Unified/LogObstruction.lean#L17)

<a id="sec-18-7"></a>

### 18.7  The degree obstruction at infinity

Take $u=p(h)/q(h)$ with nonzero $p,q\in U[X]$. The quotient rule gives

<a id="eq-170"></a>

$$
\frac{Tu}{u}=\frac{p'(h)}{p(h)}-\frac{q'(h)}{q(h)}. \tag{170}
$$

Each fraction has smaller numerator degree than denominator degree, with degree $-\infty$ for zero. Addition over a common denominator and scaling by $U$ preserve this property. As $h$ is transcendental, such a proper fraction cannot be a nonzero constant. This contradicts (169), proving $\delta_z h=0$.

#### Reconstructing time differentiation

Repeat for each $z\in S$. The two derivations below agree on $\mathbb C$ and on each generator, hence on $K$ by the quotient rule and (159).

<a id="eq-171"></a>

$$
D=\sum_{z\in S}w_z\delta_z,\qquad Dh=0. \tag{171}
$$

If $S$ is empty, $K$ is algebraic over the constants and (159) directly gives $D=0$. This proves the constant row case required in §18.3.

**[Lean 4](verification/PROOFS.md#sec-18-7)**　[`AtInfinity.rat_log`](verification/formal/Unified/ProperFraction.lean#L84) · [`AtInfinity.sum_terms`](verification/formal/Unified/ProperFraction.lean#L47) · [`AtInfinity.excludes_constant`](verification/formal/Unified/ProperFraction.lean#L54) · [`LogObstruction.no_primitive`](verification/formal/Unified/LogObstruction.lean#L45) · [`Directions.primitive`](verification/formal/Unified/ModeRigidity.lean#L66)

<a id="sec-18-8"></a>

### 18.8  From a sum of squares to the global spectrum

Elimination in §18.3 gives $b\cdot q=0$ for every $b\in R$. Since $x\in R$, equation (161) permits the choice $b=Dx$. Thus

<a id="eq-172"></a>

$$
0=(Dx)\cdot q=\sum_i\frac{(Dx_i)^2}{x_i}. \tag{172}
$$

The squares in the field are ordinary squares. Take the positive real analytic representatives $g_i$. On a common short right interval this yields

<a id="eq-173"></a>

$$
0=\sum_i\frac{g_i'(s)^2}{g_i(s)},\qquad g_i'(s)=0\quad(\forall i). \tag{173}
$$

Each summand is nonnegative, forcing each derivative to vanish pointwise. Connectedness and analytic uniqueness make every $g_i$ constant near $a$. Restore the zero terms and extend the power sums along the real line as in §14.9. This proves Theorem 33.

Taking the whole line in Theorem 33 gives the key implication of Theorem 28. This argument retains all multiplicities but chooses a cluster point with recurring zero labels. We next handle any prescribed finite accumulation point.

**[Lean 4](verification/PROOFS.md#sec-18-8)**　[`LogRows.annihilate`](verification/formal/Unified/EntropyRows.lean#L35) · [`LogRows.fisher`](verification/formal/Unified/EntropyRows.lean#L50) · [`AlgebraicModes.fisher`](verification/formal/Unified/FisherIdentity.lean#L34) · [`Germs.positive_rigidity`](verification/formal/Unified/GermRigidity.lean#L36) · [`TimeContinuation.continue_spectrum`](verification/formal/Unified/TimeContinuation.lean#L23)

<a id="sec-19"></a>

## 19  Local analytic labels from power sums

<a id="thm-34"></a>

> **Theorem 34. Local analytic splitting.** Let $p:\mathbb R\to\mathbb R^I$ with $I$ finite. Assume each power sum $m_n(t)=\sum_i p_i(t)^n$ is real analytic on the line. For any $a$ there are real analytic functions $f_i$ near $a$ such that, for every $t$ in one common neighborhood and every real $y$,

<a id="eq-174"></a>

$$
\#\{i:f_i(t)=y\}=\#\{i:p_i(t)=y\}. \tag{174}
$$

The original labels may be discontinuous. Applying §14.8 at a prescribed $a$ is difficult because distinct branches may coalesce at the limit. We first separate them using meromorphic coefficients.

An expression $q$ applies a common polynomial to each entry of $p$, with coefficients real meromorphic at $a$, that is, locally quotients of real analytic functions. Work on punctured neighborhoods.

<a id="eq-175"></a>

$$
q_i=\sum_k c_k p_i^k,\qquad \langle q,r\rangle=\sum_i q_i r_i. \tag{175}
$$

Pairings are meromorphic scalars since expansion gives meromorphic linear combinations of finitely many $m_n$.

**[Lean 4](verification/PROOFS.md#sec-19)**　[`Paper.T34`](verification/formal/Unified/PaperSamples.lean#L16) · [`Splitting.Expr.pairing`](verification/formal/Unified/MomentPolynomials.lean#L93) · [`Splitting.split_samples`](verification/formal/Unified/SampleSplitting.lean#L45) · [`Splitting.local_spectrum`](verification/formal/Unified/AnalyticSplitting.lean#L32)

<a id="sec-19-1"></a>

### 19.1  Normalization by two-sided nonnegativity

If an expression $q$ vanishes identically on no punctured neighborhood, $\langle q,q\rangle$ is a nonzero meromorphic germ. Factor out its integer order. Nonnegativity on the right forces a positive analytic unit at $a$. On the left it forces even order, including for poles. Thus for some $k\in\mathbb Z$,

<a id="eq-176"></a>

$$
\langle q,q\rangle=(t-a)^{2k}g(t),\qquad g(a)>0. \tag{176}
$$

Put $v=(t-a)^{-k}q$. Its squared norm tends to a strictly positive finite number. Only integer powers are needed, so $v$ remains an expression.

#### Choosing a largest orthogonal family

Choose a finite family $\mathcal V$ of maximum size satisfying (177). Limits are taken as $t\to a$, and orthogonality is required on a punctured neighborhood.

<a id="eq-177"></a>

$$
\langle v,v\rangle\to L_v>0,\quad \langle v,w\rangle=0\quad(v\ne w). \tag{177}
$$

The empty family qualifies. Evaluating a finite candidate at one common nearby point gives nonzero orthogonal vectors, so its size is at most $|I|$. A nonzero expression orthogonal to the family could be normalized by (176) and added, a contradiction.

**[Lean 4](verification/PROOFS.md#sec-19-1)**　[`Splitting.even_order`](verification/formal/Unified/RealNormOrder.lean#L15) · [`Splitting.normalize`](verification/formal/Unified/RealNormOrder.lean#L48) · [`Splitting.Frame.bound`](verification/formal/Unified/OrthogonalFamily.lean#L29) · [`Splitting.Frame.enlarge`](verification/formal/Unified/OrthogonalFamily.lean#L50) · [`Splitting.maximal`](verification/formal/Unified/OrthogonalFamily.lean#L74)

<a id="sec-19-2"></a>

### 19.2  The projection commutes with multiplication

Subtract from an expression $q$ its orthogonal projection onto $\mathcal V$. Equation (175) makes the projection coefficients meromorphic. The residual is an expression orthogonal to the family, hence vanishes on a punctured neighborhood by maximality. Thus

<a id="eq-178"></a>

$$
q=Pq,\qquad P_{ij}=\sum_{v\in\mathcal V}\frac{v_i v_j}{\langle v,v\rangle}. \tag{178}
$$

The neighborhood may depend on $q$. We use (178) simultaneously only for the vector of ones and the finitely many products $p v$ taken entrywise. Set $M=\operatorname{diag}(p)$. Substituting $Mv=PMv$ into $MP$ gives

<a id="eq-179"></a>

$$
(MP)_{ij}=\sum_{v,w\in\mathcal V}\frac{\langle Mv,w\rangle w_i v_j}{\langle v,v\rangle\langle w,w\rangle}. \tag{179}
$$

Since $\langle Mv,w\rangle=\langle Mw,v\rangle$, the expression is symmetric in $i,j$. Hence $MP=PM$ and entrywise

<a id="eq-180"></a>

$$
(p_i-p_j)P_{ij}=0. \tag{180}
$$

All these matrices depend on the real parameter. At a fixed parameter value $P$ is symmetric and $M$ is real diagonal, so $(MP)^{\mathrm T}=PM$. Equation (180) says that wherever $p_i$ and $p_j$ differ, the projection entry joining the two slots is zero.

**[Lean 4](verification/PROOFS.md#sec-19-2)**　[`Splitting.Frame.project_expr`](verification/formal/Unified/MomentProjection.lean#L19) · [`Splitting.Frame.projects`](verification/formal/Unified/MomentProjection.lean#L26) · [`Splitting.weighted_symm`](verification/formal/Unified/MomentProjection.lean#L50) · [`Splitting.Frame.commutes`](verification/formal/Unified/MomentProjection.lean#L65)

<a id="sec-19-3"></a>

### 19.3  Selecting limits and identifying collisions

Choose an ultrafilter $\mathcal U$ containing every punctured neighborhood of $a$. A statement holds along the samples if its truth set belongs to $\mathcal U$. Finitely many such conditions hold simultaneously at points arbitrarily close to $a$ other than $a$ itself.

By (177) and continuity of $m_2$, the tuples $v$ and $p$ are locally bounded. In compact finite dimensional balls they have limits $X_v$ and $x$ along $\mathcal U$. Then $\|X_v\|^2=L_v$ and

<a id="eq-181"></a>

$$
P_{ij}\longrightarrow Q_{ij}=\sum_{v\in\mathcal V}\frac{X_{v,i} X_{v,j}}{L_v}. \tag{181}
$$

Since $P\mathbf1=\mathbf1$, also $Q\mathbf1=\mathbf1$. Each row has some $X_{v,i}\ne0$. If all limiting coordinates agree at $i,j$, then $Q_{ij}=Q_{ii}>0$. By (180), along the samples

<a id="eq-182"></a>

$$
(\forall v,\ X_{v,i}=X_{v,j})\quad\Longrightarrow\quad p_i(t)=p_j(t). \tag{182}
$$

Indeed, if all $X_{v,i}$ vanished, row $i$ would sum to zero. Otherwise its diagonal entry is a sum of squares with at least one positive term. When $Q_{ij}=Q_{ii}>0$, the inequality $|P_{ij}-Q_{ij}|<Q_{ii}/2$ holds along the samples, allowing cancellation of $P_{ij}$ in (180).

This rules out a separation of arbitrarily high order hidden in the limiting coordinates.

**[Lean 4](verification/PROOFS.md#sec-19-3)**　[`Splitting.tuple_limit`](verification/formal/Unified/LimitingFrame.lean#L23) · [`Splitting.base_limit`](verification/formal/Unified/LimitingFrame.lean#L45) · [`Splitting.Frame.limits`](verification/formal/Unified/LimitingFrame.lean#L53) · [`Splitting.Frame.support`](verification/formal/Unified/ProjectionBlocks.lean#L16) · [`Splitting.Frame.blocks`](verification/formal/Unified/ProjectionBlocks.lean#L39)

<a id="sec-19-4"></a>

### 19.4  Separating limit blocks with one expression

One real linear combination can retain the joint equality pattern of a finite list of vectors. Indeed, given $u,v\in\mathbb R^I$, take a sufficiently small nonzero real $c$. Every pair with $u_i\ne u_j$ stays distinct upon adding $cv$. Hence

<a id="eq-183"></a>

$$
u_i+cv_i=u_j+cv_j\ \Longrightarrow\ (u_i,v_i)=(u_j,v_j). \tag{183}
$$

Iterate for all $X_v$ and combine the original expressions with the same coefficients, obtaining $q\to y$. By (182), equal limits give $p_i=p_j$ along the samples and hence $q_i=q_j$. Distinct limits stay distinct along the samples. Consequently

<a id="eq-184"></a>

$$
y_i=y_j\ \Longleftrightarrow\ q_i(t)=q_j(t)\ \Longleftrightarrow\ p_i(t)=p_j(t). \tag{184}
$$

The reverse implication uses the definition of an expression. At a point where $p_i=p_j$, the vector of ones agrees in those slots. Addition, scalar multiplication and entrywise multiplication by $p$ preserve the agreement. Thus all expressions have equal values there.

Apply (183) again to $y,x$ to choose $c\ne0$. The tuple $r=q+cp$ has the same separation property. Subtract from each of $q,r$ a constant avoiding its finite set of limit values. Now both zero flags are empty and the equality patterns are unchanged.

**[Lean 4](verification/PROOFS.md#sec-19-4)**　[`Splitting.combine`](verification/formal/Unified/SeparatingTuple.lean#L14) · [`Splitting.compress`](verification/formal/Unified/SeparatingTuple.lean#L29) · [`Splitting.separator`](verification/formal/Unified/SeparatingTuple.lean#L51) · [`Splitting.Expr.same`](verification/formal/Unified/MomentPolynomials.lean#L49) · [`Splitting.separated_branches`](verification/formal/Unified/SampleSplitting.lean#L15)

<a id="sec-19-5"></a>

### 19.5  Removing poles of symmetric statistics

For now let $q,y$ denote the shifted expression and its limit. Use $y$ in place of $x$ in §14.8 to construct $P_i,\Phi,\Psi$. By (184) we have along the samples

<a id="eq-185"></a>

$$
Y_i(t)=\sum_j P_i(q_j(t))=\Phi_i(q(t))\longrightarrow\Phi_i(y). \tag{185}
$$

Each $Y_i$ is meromorphic at $a$. A pole would force its absolute value to diverge on every approach, contradicting (185). Filling in the limit gives an analytic vector $\widetilde Y$. The local inverse $\Psi(\widetilde Y)$ agrees entrywise with $q$ along the samples.

Two facts enter separately. Expanding $P_i$ into monomials and using (175) proves meromorphicity of each $Y_i$ even before analytic labels for the $q_j$ are known. As $q\to y$ along the samples, $q$ eventually lies in the neighborhood where $\Psi(\Phi(q))=q$.

Repeat for both expressions and undo the shifts, giving analytic vectors $F,G$ agreeing with the original $q,r$ respectively. Then

<a id="eq-186"></a>

$$
f_i=(G_i-F_i)/c,\qquad f_i(t)=p_i(t)\quad(\mathcal U). \tag{186}
$$

This recovers the given labels only on the selected samples. Power sums will extend the label independent conclusion to an entire neighborhood.

**[Lean 4](verification/PROOFS.md#sec-19-5)**　[`Splitting.remove_pole`](verification/formal/Unified/SampleChart.lean#L15) · [`Splitting.inverse_chart`](verification/formal/Unified/SampleChart.lean#L35) · [`Splitting.separated_branches`](verification/formal/Unified/SampleSplitting.lean#L15) · [`Splitting.split_samples`](verification/formal/Unified/SampleSplitting.lean#L45)

<a id="sec-19-6"></a>

### 19.6  All power sums on one neighborhood

Choose $r>0$ so that all $f_i$ are analytic on $J=(a-r,a+r)$. This uses only finiteness of $I$. Now fix any $n\in\mathbb N$ and form

<a id="eq-187"></a>

$$
H_n(t)=\sum_i f_i(t)^n-m_n(t) \tag{187}
$$

This analytic function vanishes on samples accumulating at $a$, hence on all of $J$. The interval is independent of $n$. No countable intersection of neighborhoods is needed. Thus at every $t\in J$ all power sums agree.

#### Recovering each multiplicity

Fix $t$. Let $Z$ be the set of distinct real values in the two lists. For each $y\in Z$ take the interpolation polynomial

<a id="eq-188"></a>

$$
P_y(X)=\prod_{z\in Z\setminus\{y\}}\frac{X-z}{y-z}. \tag{188}
$$

By (187) the sums of $P_y$ over the two lists coincide and each counts the multiplicity of $y$. Values outside $Z$ occur in neither list. This proves (174), including at $t=a$, and completes Theorem 34.

**[Lean 4](verification/PROOFS.md#sec-19-6)**　[`Splitting.analytic_splitting`](verification/formal/Unified/AnalyticSplitting.lean#L15) · [`Splitting.local_spectrum`](verification/formal/Unified/AnalyticSplitting.lean#L32) · [`Splitting.locate`](verification/formal/Unified/AnalyticSplitting.lean#L39) · [`Paper.T34`](verification/formal/Unified/PaperSamples.lean#L16)

<a id="sec-19-7"></a>

### 19.7  One finite accumulation point suffices

<a id="thm-35"></a>

> **Theorem 35. Entropy levels.** Under the hypotheses of Theorem 28, if an entropy level set has a real accumulation point $a$, the orbit is isospectral. Consequently every entropy level of a nonisospectral orbit meets every compact set in only finitely many points.

Apply Theorem 34 to the spectrum with any labels. The local analytic branches $f_i$ are nonnegative and preserve the entropy sum and all multiplicities. By (93), $\sum_i f_i\ln f_i=c$ at distinct times approaching $a$ for some $c$.

#### The logarithmic term at a rank drop

For a nonzero germ write $f_i=(t-a)^{n_i}g_i$ with integer $n_i\ge0$ and analytic $g_i$ satisfying $g_i(a)\ne0$. On a punctured neighborhood

<a id="eq-189"></a>

$$
f_i\ln f_i=f_i\ln|g_i|+n_i f_i\ln|t-a|. \tag{189}
$$

A zero germ contributes zero to both terms. Put $U=\sum_i f_i\ln|g_i|$ and $V=\sum_i n_i f_i$, omitting the zero germs. Both are analytic at $a$ and on the samples

<a id="eq-190"></a>

$$
c-U(t)=V(t)\ln|t-a|. \tag{190}
$$

**[Lean 4](verification/PROOFS.md#sec-19-7)**　[`Paper.T35`](verification/formal/Unified/PaperSamples.lean#L21) · [`EntropyOrbit.accumulating`](verification/formal/Unified/OrbitLevelSets.lean#L58) · [`Splitting.log_term`](verification/formal/Unified/RankEntropy.lean#L16) · [`Splitting.fixed_zeros`](verification/formal/Unified/RankEntropy.lean#L43)

<a id="sec-19-8"></a>

### 19.8  Analytic terms cannot cancel the logarithm

Suppose $V$ is a nonzero germ. Shrink the punctured neighborhood so that $V$ has no zeros there. Then $R=(c-U)/V$ is real meromorphic. Equation (190) gives $R(t)=\ln|t-a|$ only on the samples. Consider

<a id="eq-191"></a>

$$
w(t)=(t-a)R(t),\qquad \lim_{t\to a}(t-a)\ln|t-a|=0. \tag{191}
$$

Since $w$ tends to zero on the samples, it has no pole. Filling in $w(a)=0$ makes it analytic. Its difference quotient must tend to a finite derivative $w'(a)$, yet on the same samples

<a id="eq-192"></a>

$$
\frac{w(t)-w(a)}{t-a}=\ln|t-a|\longrightarrow-\infty. \tag{192}
$$

Thus $V$ is a zero germ, and so is $c-U$ by (190) and uniqueness. Every term of $V$ is nonnegative on the samples. A nonzero germ with $f_i(a)=0$ would have $n_i>0$, forcing zeros on accumulating samples and hence identical vanishing, a contradiction. Therefore

<a id="eq-193"></a>

$$
f_i(a)=0\quad\Longrightarrow\quad f_i=0\text{ near }a. \tag{193}
$$

We assume no analyticity of entropy at a rank drop. The analytic functions are the separated coefficients $U,V$. Testing the difference quotient only on the equal-entropy samples suffices. They can lie on one side of $a$ and may have measure zero.

**[Lean 4](verification/PROOFS.md#sec-19-8)**　[`Splitting.refine_samples`](verification/formal/Unified/LimitingFrame.lean#L16) · [`Splitting.remove_pole`](verification/formal/Unified/SampleChart.lean#L15) · [`Splitting.log_obstruction`](verification/formal/Unified/LogSingularGerm.lean#L18) · [`Splitting.log_coefficients`](verification/formal/Unified/LogSingularGerm.lean#L46) · [`Splitting.fixed_zeros`](verification/formal/Unified/RankEntropy.lean#L43)

<a id="sec-19-9"></a>

### 19.9  Global continuation and local finiteness

By (174), every $f_i(t)$ is an eigenvalue of $A(t)$. The mode field $B$ of §18 contains the matrix entry germs, so every $f_i$ is algebraic over $B$. By (193) replace zero germs by $1$. The remaining germs are positive at $a$.

Equal entropy samples and analytic uniqueness give (156). Section 18 makes all positive branches constant. Restoring the zero branches shows that every original power sum is locally constant at $a$. Analytic uniqueness on the line now gives

<a id="eq-194"></a>

$$
m_n(t)=m_n(a)\qquad(t\in\mathbb R,\ n\in\mathbb N). \tag{194}
$$

Finite interpolation recovers every multiplicity. If a nonisospectral orbit met a fixed level infinitely often in a compact set $K$, compactness would supply a real accumulation point, contradicting the result just proved. Thus

<a id="eq-195"></a>

$$
\#\{t\in K:E(A(t))=c\}<\infty. \tag{195}
$$

This proves Theorem 35. Covering the line by $[-m,m]$ recovers the countability conclusion of Theorem 33.

**[Lean 4](verification/PROOFS.md#sec-19-9)**　[`EntropyOrbit.accumulating_natural`](verification/formal/Unified/OrbitLevelSets.lean#L18) · [`EntropyOrbit.accumulating`](verification/formal/Unified/OrbitLevelSets.lean#L58) · [`EntropyOrbit.finite_on_compact`](verification/formal/Unified/OrbitLevelSets.lean#L69) · [`SpectralChart.nonnegative_rigidity`](verification/formal/Unified/ZeroBranches.lean#L81)

<a id="sec-19-10"></a>

### 19.10  Infinite recurrence can coexist with spectral change

<a id="thm-36"></a>

> **Theorem 36. A limit of infinite sampling.** A nonisospectral orbit satisfying the dynamical hypotheses of Theorem 28 can have an entropy level set unbounded above.

Take the orbit and generator of (59) and (60). Theorem 18 verifies the state condition at every time and gives

<a id="eq-196"></a>

$$
E(X(\pi/2))<E(X(0)),\qquad X(t+2\pi)=X(t). \tag{196}
$$

If the spectrum were constant, (93) would make the entropy constant, contrary to the strict inequality. On the other hand, for any proposed upper bound $b$ choose a natural number $n>b/(2\pi)$. Then

<a id="eq-197"></a>

$$
2\pi n>b,\qquad E(X(2\pi n))=E(X(0)). \tag{197}
$$

Thus an infinite sample alone cannot force isospectrality. Theorem 35 uses a finite accumulation point. The displayed sampling times escape to infinity, and each bounded interval contains only finitely many of them.

This example also has constant $G$. Even conservation of $G$ at every time together with these equal entropy samples does not suffice.

![Constant prediction gain and varying entropy deficit along a periodic unitary orbit](figures/orbit.svg)

*Figure 6. Numerical plot of (59). The gain stays at $1/5$ (A) while the deficit varies (B). Markers are spaced by $\pi/2$. Theorem 18 gives the exact comparison.*

**[Lean 4](verification/PROOFS.md#sec-19-10)**　[`Paper.T36`](verification/formal/Unified/PaperSamples.lean#L31) · [`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Orbit.periodic`](verification/formal/Unified/Autonomous.lean#L60) · [`Orbit.autonomous`](verification/formal/Unified/Autonomous.lean#L52) · [`EntropyOrbit.equivalence`](verification/formal/Unified/EntropyOrbit.lean#L38)

<a id="sec-20"></a>

## 20  Exactly which monomials are constant

<a id="thm-37"></a>

> **Theorem 37. Exact period criterion.** Take the regular algebraic setting, base point and local logarithms of §15. Let $W$ be the real span of the returns $\mathcal N$ in (120). Let $\mathcal K$ consist of the integer exponents $k$ for which $M_k(e^L)$ is constant near the base point. Then

<a id="eq-198"></a>

$$
\mathcal K=\mathbb Z^r\cap W^\perp,\qquad W^\perp=\operatorname{span}_{\mathbb R}\mathcal K. \tag{198}
$$

Moreover $W^\perp$ has a finite real basis in $\mathcal K$. No entropy hypothesis is needed. Section 16 proves constancy from orthogonality. In the reverse direction, a constant product gives on a small disk

<a id="eq-199"></a>

$$
H_k(L(z))-H_k(\ell^0)\in\tau\mathbb Z. \tag{199}
$$

The difference is continuous and zero at the base, hence identically zero. Continue the identity for $H_k$ itself along any returning chain to get

<a id="eq-200"></a>

$$
0=H_k(\ell^0+\tau n)-H_k(\ell^0)=\tau(k\cdot n). \tag{200}
$$

Thus $k\in W^\perp$. Sections 15.3 and 16.6 give the remaining assertions.

**[Lean 4](verification/PROOFS.md#sec-20)**　[`Paper.T37`](verification/formal/Unified/PaperPeriods.lean#L16) · [`Monodromy.returns_iff`](verification/formal/Unified/PathMonodromy.lean#L56) · [`Monodromy.constant_iff`](verification/formal/Unified/ConstantExponent.lean#L71) · [`Monodromy.spaces_exact`](verification/formal/Unified/PeriodSpace.lean#L27) · [`IntegralSpace.finite_basis`](verification/formal/Unified/IntegralOrthogonal.lean#L86)

<a id="sec-20-1"></a>

### 20.1  Positive tuples in one path component

<a id="thm-38"></a>

> **Theorem 38. Global uniqueness of a positive tuple.** In Theorem 37 assume also (122). Suppose $(z,\ell),(w,m)$ lie in the path component of the base point in (119). If $x=e^\ell$ and $y=e^m$ are entrywise positive real tuples, then $x_i=y_i$ for each label.

For each $n\in\mathcal N$, continue the holomorphic identity (123) along both chains. Evaluate at the endpoints and use injectivity of the inclusion of the reals to get

<a id="eq-201"></a>

$$
n\cdot x=n\cdot y=0,\qquad x-y\in W^\perp. \tag{201}
$$

By §16 each exponent in $\mathcal K$ gives a constant product along the accessible component. Positivity allows fresh real logarithms at the endpoints, so

<a id="eq-202"></a>

$$
M_k(x)=M_k(y)\ (k\in\mathcal K),\qquad \ln x-\ln y\in W. \tag{202}
$$

Equation (146) again gives entrywise equality. Intermediate roots can be complex and the endpoint logarithms can differ by periods. The result concerns exponential values. It requires no equality of $z,w$ and asserts no equality of $\ell,m$.

**[Lean 4](verification/PROOFS.md#sec-20-1)**　[`Paper.T38`](verification/formal/Unified/PaperPeriods.lean#L29) · [`Monodromy.Chain.relation`](verification/formal/Unified/PositiveReturn.lean#L19) · [`Monodromy.endpoint_perp`](verification/formal/Unified/PositiveReturn.lean#L35) · [`Monodromy.positive_connected`](verification/formal/Unified/PositiveReturn.lean#L48) · [`IntegralSpace.separate`](verification/formal/Unified/PeriodPairing.lean#L45)

<a id="sec-21"></a>

## 21  Formalization and verification

#### Mathematical objects and Lean declarations

The proofs use Lean 4.24.0 [\[10\]](#ref-10) and a pinned version of mathlib [\[11\]](#ref-11). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

We retain 36 source modules from [\[1\]](#ref-1) and 16 from [\[2\]](#ref-2), with 189 unified modules and one aggregate import. All three parts use the same mathlib revision.

#### What was checked

Five Paper modules check D1–D7 and T1–T38. Bilingual tables link the displays and key steps to Lean. Fourteen dependency checks trace actual proof terms and types to test inclusion and exclusion of specified lemmas on the different routes.

Starting with external dependencies alone, the kernel replays 3,235 declarations from 242 project modules. The audit checks 1,033 theorem names, 968 unified and 65 from the original works. The transitive axioms are propositional extensionality, classical choice and quotient soundness.

#### Scope of verification

The continuation argument, punctures and orbit results are formalized. Prose alignment is audited separately. Graphics, numerical markers, finite precision inference and physical realizability lie outside kernel verification.

[Review tables](REVIEW.en.md) · [Rebuild guide](verification/README.md) · [Statements](verification/SIGNATURES.txt) · [Kernel replay](verification/REPLAY.txt)

**[Lean 4](verification/PROOFS.md#sec-21)**　[`Paper.D1`](verification/formal/Unified/Paper.lean#L28) · [`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T30`](verification/formal/Unified/PaperOrbit.lean#L42) · [`Paper.T33`](verification/formal/Unified/PaperOrbit.lean#L65) · [`Paper.T35`](verification/formal/Unified/PaperSamples.lean#L21) · [`Paper.T38`](verification/formal/Unified/PaperPeriods.lean#L29)

<a id="sec-22"></a>

## 22  Discussion and conclusions

#### What is unified

With the maximally mixed reference and a common invariant score space, Definition 3 keeps both components. The weight $b\delta_b$ gives predictive gain at prior $b$, and $dt/\ln2$ gives relative entropy in bits. A single optimal gain uses a different normalization from a bit count.

With a free second preparation, the individual spectra leave the relative eigenbasis unspecified. At equal priors two preparations of $|0\rangle$ give zero total gain. The pair $|0\rangle,|1\rangle$ gives one, with both inputs still pure. A common unitary preserves the optimum of (2).

#### Levels of conservation

Equations (45), (46) and (47) treat a fixed family, subfamilies and endpoint constraints. For continuous paths use (88). No largest safe relation exists from dimension three on. Theorems 15 and 16 recover equivalence with isospectrality under weaker preparation rules. Theorems 20 and 21 distinguish costs of preselection from exceptional sets for fixed families.

A fixed real-linear equation on a complete orbit changes the result. Constant $E$ is equivalent to isospectrality and implies constant $G$. Theorem 18 refutes the converse. A finite accumulation point of one entropy level fixes the spectrum. Infinitely many unbounded sample times alone do not.

#### Conclusion

The common object identified by these tests is the whole finite-dimensional spectrum with its multiplicities. Symmetry and order may still be redistributed for a fixed group. Conservation of the sum alone establishes no law for subsystems, gravitational mass or spatial scale. The latter applications require the physical constraints and independent calibrations in [\[1\]](#ref-1).

**[Lean 4](verification/PROOFS.md#sec-22)**　[`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`Paper.T20`](verification/formal/Unified/PaperExtension.lean#L105) · [`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134) · [`Paper.T27`](verification/formal/Unified/PaperExtension.lean#L146) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T35`](verification/formal/Unified/PaperSamples.lean#L21) · [`Paper.T36`](verification/formal/Unified/PaperSamples.lean#L31)

<a id="sec-refs"></a>

## References

<a id="ref-1"></a>

\[1\] [Symmetry–order conservation, gravitational mass and spatial scale](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order) Preprint v5.5 (2026), §§3–5, 23–25.

<a id="ref-2"></a>

\[2\] [The Symmetry–Order Conservation Law](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law) Preprint v1.1 (2026), §§1–2, 5–6, 17.

<a id="ref-3"></a>

\[3\] S. D. Personick. [Application of quantum estimation theory to analog communication over quantum channels](https://doi.org/10.1109/TIT.1971.1054643). IEEE Transactions on Information Theory 17, 240–246 (1971).

<a id="ref-4"></a>

\[4\] M. D. Reid and R. C. Williamson. [Information, divergence and risk for binary experiments](https://jmlr.org/papers/v12/reid11a.html). Journal of Machine Learning Research 12, 731–817 (2011).

<a id="ref-5"></a>

\[5\] T. Nishiyama and I. Sason. [On relations between the relative entropy and χ²-divergence, generalizations and applications](https://doi.org/10.3390/e22050563). Entropy 22, 563 (2020).

<a id="ref-6"></a>

\[6\] G. Gour, I. Marvian and R. W. Spekkens. [Measuring the quality of a quantum reference frame: The relative entropy of frameness](https://doi.org/10.1103/PhysRevA.80.012307). Physical Review A 80, 012307 (2009).

<a id="ref-7"></a>

\[7\] R. Bhatia. [Matrix Analysis](https://doi.org/10.1007/978-1-4612-0653-8). Graduate Texts in Mathematics 169. Springer (1997), chapter II.

<a id="ref-8"></a>

\[8\] D. M. Reich, G. Gualdi and C. P. Koch. [Minimum number of input states required for quantum gate characterization](https://doi.org/10.1103/PhysRevA.88.042309). Physical Review A 88, 042309 (2013).

<a id="ref-9"></a>

\[9\] J. Watrous. [The Theory of Quantum Information](https://doi.org/10.1017/9781316848142). Cambridge University Press (2018), chapters 2–3.

<a id="ref-10"></a>

\[10\] L. de Moura and S. Ullrich. [The Lean 4 theorem prover and programming language](https://doi.org/10.1007/978-3-030-79876-5_37). CADE 28, LNCS 12699, 625–635 (2021).

<a id="ref-11"></a>

\[11\] The mathlib community. [The Lean mathematical library](https://doi.org/10.1145/3372885.3373824). CPP 2020, 367–381 (2020).
