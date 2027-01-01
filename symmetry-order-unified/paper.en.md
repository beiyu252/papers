# A Unified Definition and Conservation Law for Symmetry–Order Information

**From binary prediction and entropy rigidity to fields and gravity**

Preprint 1.6 · 1 January 2027 · Not peer reviewed

[PDF](paper.en.pdf) · [中文版](paper.md) · [Typst](paper.en.typ) · [Formal proofs and verification](verification/) · [Proof index](verification/PROOFS.md) · [Review tables](REVIEW.en.md)

<a id="sec-front"></a>

## Abstract

With a maximally mixed reference and fixed invariant scores, varying the prior of one binary experiment recovers symmetry and order for both definitions. The equal-prior gain $G$ is a point value. The entropy deficit $E$ is a weighted integral.

For optimal gain $G_t$ at prior $t$, including states with zero eigenvalues,

<a id="eq-u1"></a>

$$
\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt.
$$

The two conservation laws are universally equivalent on arbitrary histories exactly for $d\le2$. Under a fixed real-linear equation, validity and constant entropy on a nontrivial interval force isospectrality. Given the generator, the sharp guarantee for sampling within prescribed open sets is $d^2+1$.

Without assuming a global unitary we characterize finite all-state conservation by preparation histories. In infinite dimensions a spectral representation and cost comparison for two inputs yield conservation from complete Cauchy data. Quantized tensor modes on an expanding background give a positive finite example without endpoint implementation in the chosen Gaussian representation. Lean 4 checks the mathematics. Application to our universe needs physical evidence.

**Keywords**　symmetry–order conservation, quantum relative entropy, binary prediction, entropy rigidity, fields, gravity, Lean 4

<a id="sec-contents"></a>

## Contents I   Definitions and conservation laws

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

#### Conventions

Time $s$, preparation prior $t$ and retained fraction $r$ are independent. Fix $d\ge1$, $a=1/d$ and $u=aI$. Spectra include multiplicity and zeros. Sections 14–35 reuse letters locally, including $a$ for a limit point and $t$ for time.

We write $\ln$ for the natural logarithm. Von Neumann entropy and relative entropy $D_2$ use bits. The subscript is the base. The group has probability measure $\mu$ and the weight on priors is $\nu$.

#### Reading guide

Sections 11–13 compare the laws. Section 11.10 poses the orbit question and §§14–20 prove the global result. The next page covers finite intervals and sampling.

<a id="sec-window"></a>

## Contents II   Finite intervals and sampling

- [21  A finite interval determines the orbit](#sec-21)
  - [21.1  Validity and the reading as one observation](#sec-21-1)
  - [21.2  Uniqueness up to the endpoints](#sec-21-2)
  - [21.3  Why positivity needs a proof](#sec-21-3)
  - [21.4  Continuing the equality constraints first](#sec-21-4)
- [22  Analytic readings and rank](#sec-22)
  - [22.1  A one-sided test at a zero eigenvalue](#sec-22-1)
  - [22.2  From one accumulation point to the line](#sec-22-2)
  - [22.3  When rank permits analytic entropy](#sec-22-3)
  - [22.4  The dichotomy for one entropy level](#sec-22-4)
- [23  Drift data need one valid anchor](#sec-23)
  - [23.1  Differential equivalence of drift and spectrum](#sec-23-1)
  - [23.2  Observing the sum of two relative entropies](#sec-23-2)
  - [23.3  Two implications and their limits](#sec-23-3)
- [24  Testing for a generator without specifying one](#sec-24)
  - [24.1  Building the operator from observed relations](#sec-24-1)
  - [24.2  Why one fewer term fails](#sec-24-2)
  - [24.3  Embedding the example in positive states](#sec-24-3)
- [25  Recovering a model from local translates](#sec-25)
  - [25.1  How continuity leads to differentiability](#sec-25-1)
  - [25.2  Constructing and joining the local solutions](#sec-25-2)
  - [25.3  Unbounded internal variables and bounded output](#sec-25-3)
  - [25.4  Families without a common generator](#sec-25-4)
- [26  Conditions on the spectrum alone](#sec-26)
  - [26.1  From finitely many moments to analytic branches](#sec-26-1)
  - [26.2  Passing algebraicity through multiple roots](#sec-26-2)
  - [26.3  Two proved field criteria](#sec-26-3)
- [27  Exact sampling with no dimension bound](#sec-27)
  - [27.1  Matching velocities at any finite set of times](#sec-27-1)
  - [27.2  Encoding the harmonics in positive states](#sec-27-2)
  - [27.3  Matching samples with changing purity](#sec-27-3)
- [28  Finite tests at fixed dimension](#sec-28)
  - [28.1  Reducing infinitely many tests to finite times](#sec-28-1)
  - [28.2  Choosing times before the generator](#sec-28-2)
  - [28.3  Using the test on an interval](#sec-28-3)
- [29  Analytic zeros isolated at fixed parameters](#sec-29)
  - [29.1  Reducing dimension while preserving parameters](#sec-29-1)
  - [29.2  Analytic reading equations including zeros](#sec-29-2)
  - [29.3  Time tuples excluding all nonrigid solutions](#sec-29-3)
- [30  Explicit sufficient counts for entropy alone](#sec-30)
  - [30.1  Detecting Hermiticity and trace one first](#sec-30-1)
  - [30.2  Reduction to the trace-one Hermitian affine space](#sec-30-2)
  - [30.3  Counting parameters removed by unitary conjugation](#sec-30-3)
  - [30.4  The bound when the generator is given first](#sec-30-4)
- [31  A lower bound even for a known generator](#sec-31)
  - [31.1  Retaining a nonzero real signal](#sec-31-1)
  - [31.2  Constructing the common generator](#sec-31-2)
  - [31.3  Preliminary bounds for a given generator](#sec-31-3)
  - [31.4  Determination without finite accumulation](#sec-31-4)
- [32  An exact criterion with reading errors](#sec-32)
  - [32.1  Even approximation to the logarithm is impossible](#sec-32-1)
  - [32.2  Necessity for bounded sampling](#sec-32-2)
  - [32.3  A nonconstant amplitude within tolerance](#sec-32-3)
  - [32.4  From amplitude control to entropy control](#sec-32-4)
- [33  Allowing errors in the measured matrix](#sec-33)
  - [33.1  Comparing spectra by overlaps of eigenbases](#sec-33-1)
  - [33.2  When validity of the true samples is unknown](#sec-33-2)
  - [33.3  Excluding negative branches using the error bound](#sec-33-3)
- [34  Both errors must be controlled at common samples](#sec-34)
  - [34.1  An equivalent real polynomial test](#sec-34-1)
  - [34.2  Analytic and strictly positive tolerances](#sec-34-2)
- [35  Exact counts for a given generator](#sec-35)
  - [35.1  Two sampling requirements, one threshold](#sec-35-1)
  - [35.2  An entropy chart at the mixed state](#sec-35-2)
  - [35.3  A plane and a regular radius](#sec-35-3)
  - [35.4  Three phases at the same level](#sec-35-4)
  - [35.5  Making the remaining directions visible](#sec-35-5)
  - [35.6  One generator for the whole family](#sec-35-6)
  - [35.7  Separating the modes at full turns](#sec-35-7)
  - [35.8  Inverting the critical system](#sec-35-8)
  - [35.9  Preserving positivity on a compact interval](#sec-35-9)
  - [35.10  Placing the schedule inside the window](#sec-35-10)
  - [35.11  Minimality and the almost-everywhere test](#sec-35-11)
  - [35.12  Dimension one and the order of choices](#sec-35-12)
  - [35.13  Four hits in two dimensions](#sec-35-13)

#### How much time is needed?

For the finite interval see Theorem 39. Section 22 removes the logarithmic obstruction at zero eigenvalues before invoking §§14–19. Theorems 47 and 49 cover hidden variables and moment data respectively.

#### Which quantities are fixed?

With no bound on dimension see Theorem 51. For spectra or drift see Theorem 53. For entropy alone see Theorem 55 for an unknown generator and Theorems 69–70 for the sharp count with a given generator. For errors see Theorem 65 and (305).

The next page covers conservation without a global unitary and the formalization.

<a id="sec-cosmos"></a>

## Contents III   Fields and gravity

- [36  Conservation without a global unitary](#sec-36)
  - [36.1  How far back can a preparation be traced?](#sec-36-1)
  - [36.2  Constructing an inverse from arbitrarily deep predecessors](#sec-36-2)
  - [36.3  Why surjectivity preserves multiplicities](#sec-36-3)
  - [36.4  One reading across all inputs](#sec-36-4)
  - [36.5  The finite total and two counterexamples](#sec-36-5)
- [37  Information from two costs](#sec-37)
  - [37.1  An exact test for comparison of decisions](#sec-37-1)
  - [37.2  When does one integral suffice?](#sec-37-2)
  - [37.3  Quantum inputs and the order of multiplication](#sec-37-3)
  - [37.4  One-way operations and reverse simulation](#sec-37-4)
  - [37.5  An optimality certificate without inversion](#sec-37-5)
- [38  Where does the reference come from?](#sec-38)
  - [38.1  Recovering the original matrix gain](#sec-38-1)
  - [38.2  Matching both components and the total](#sec-38-2)
  - [38.3  How to compare different time slices](#sec-38-3)
- [39  Integration and spectra in infinite dimension](#sec-39)
  - [39.1  Connection with operator relative entropy](#sec-39-1)
  - [39.2  Scalar experiments on measurable spaces](#sec-39-2)
  - [39.3  Singular endpoints and extended relative entropy](#sec-39-3)
  - [39.4  A scalar spectrum for quantum experiments](#sec-39-4)
  - [39.5  The common null space and two real forms](#sec-39-5)
  - [39.6  One finite model for every prior](#sec-39-6)
  - [39.7  From finite tests to one limiting measure](#sec-39-7)
- [40  Priors with a limit point determine the spectrum](#sec-40)
  - [40.1  Recovering every moment by divided differences](#sec-40-1)
  - [40.2  A conservation test that is always finite](#sec-40-2)
  - [40.3  Blind spots of any finite prior list](#sec-40-3)
- [41  Physical histories, gauge and Cauchy data](#sec-41)
  - [41.1  Using complete initial data for gravity](#sec-41-1)
  - [41.2  Starting from one-sided source solutions](#sec-41-2)
  - [41.3  Moving a physical source into the band](#sec-41-3)
  - [41.4  Time slices for matter fields](#sec-41-4)
  - [41.5  Linearized gravity on flat spacetime](#sec-41-5)
  - [41.6  The constrained gravitational field](#sec-41-6)
- [42  Infinitely many modes on an expanding spacetime](#sec-42)
  - [42.1  From local existence to the entire interval](#sec-42-1)
  - [42.2  An explicit inverse from the symplectic form](#sec-42-2)
  - [42.3  The Cauchy problem without a common ultraviolet cutoff](#sec-42-3)
  - [42.4  Cosmological conservation on a field algebra](#sec-42-4)
  - [42.5  When is the result global?](#sec-42-5)
- [43  A quantum field in an expanding universe](#sec-43)
  - [43.1  Positivity of the Gaussian kernel](#sec-43-1)
  - [43.2  Hilbert completion and the Weyl relations](#sec-43-2)
  - [43.3  Regularity and infinite dimension](#sec-43-3)
  - [43.4  A direct obstruction to implementation](#sec-43-4)
  - [43.5  Radiation background and integer-frequency solutions](#sec-43-5)
  - [43.6  Unitary implementation at unchanged labels](#sec-43-6)
  - [43.7  Choosing a positive finite experiment](#sec-43-7)
  - [43.8  Two tensor polarizations at each nonzero wave vector](#sec-43-8)
  - [43.9  Four conclusions in a single model](#sec-43-9)
- [44  From field generators to a von Neumann algebra](#sec-44)
  - [44.1  Testing a square-summable family at once](#sec-44-1)
  - [44.2  A decision and its adjoint together](#sec-44-2)
  - [44.3  Two-way simulation and equality at closure](#sec-44-3)
  - [44.4  Verifying the states on the field algebra](#sec-44-4)
  - [44.5  The expanding example after closure](#sec-44-5)
  - [44.6  A nonzero lower bound from one field probe](#sec-44-6)
  - [44.7  From the prior curve to total information](#sec-44-7)
- [45  Empirical scope and a gravity derivation](#sec-45)
  - [45.1  Three levels of gravitational conclusions](#sec-45-1)
  - [45.2  How to test a proposed conservation law](#sec-45-2)
  - [45.3  Deriving the field relation by integration by parts](#sec-45-3)
  - [45.4  Trace reversal and the gauge test](#sec-45-4)
  - [45.5  Formal self-adjointness and solution labels](#sec-45-5)
  - [45.6  Time-band conservation from physical tests](#sec-45-6)
- [46  Formalization and verification](#sec-46)
- [47  Discussion and conclusions](#sec-47)
- [References I](#sec-refs)
- [References II   Fields and gravity](#sec-fieldrefs)

#### From preparation to dynamics

Section 36 keeps the finite-dimensional definition. Sections 37–40 extend it to two specified inputs, with prior $t$ or $s$ and $K$ in nats. Sections 41–44 derive conservation from field equations, using $\tau$ for conformal time. Section 45 separates physical inputs and conclusions.

#### Checking the proofs

Footer links lead to Lean sources. The review tables cover D1–D10, T1–T98, 484 numbered equations and 245 auxiliary steps. See §46 for verification.

<a id="sec-1"></a>

## 1  Problem, background and main results

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#### Two starting points

Sections 23–25 of [\[1\]](#ref-1) define symmetry and order by restricted prediction and a residual experiment. The single-state version uses $u$ as a reference. Section 1 of [\[2\]](#ref-2) uses $D_2(\sigma\Vert u)$ and $D_2(\rho\Vert\sigma)$ for a compact-group average $\sigma$. We match the two components by restricting the scores in [\[1\]](#ref-1) to the invariant space of that same action. Section 8 treats the separate nonlinear scale construction in Section 3 of [\[1\]](#ref-1).

Quantum estimation under quadratic loss goes back to Personick [\[3\]](#ref-3). Risk and divergence in binary experiments have a general theory [\[4\]](#ref-4). Integral relations between relative entropy and chi-squared divergence appear in [\[5\]](#ref-5). The entropy increase under twirling is the relative entropy of asymmetry [\[6\]](#ref-6). These results provide the background for our integral representation.

#### From definitions to conservation

Sections 2–4 derive both definitions from one experiment. Sections 5–10 study measurements and preparations forcing isospectrality. Sections 11–13 separate the quantifiers in the implications and give exact tests, optimal counts and dimension thresholds for continuous paths.

Section 11.10 poses the single-orbit problem. Sections 14–35 treat continuation, intervals and sampling. Sections 36–45 derive conditions from preparations, observables and Cauchy evolution and analyze gravitational examples.

**[Lean 4](verification/PROOFS.md#sec-1)**　[`first_paper`](verification/formal/Unified/Bridge.lean#L58) · [`prediction_case`](verification/formal/Unified/Information.lean#L42) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T71`](verification/formal/Unified/PaperCosmos.lean#L49) · [`Paper.T96`](verification/formal/Unified/PaperClosure.lean#L26)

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

Theorem 28 proves the converse for globally valid paths. Sections 15–16 justify the continuation in [\[2\]](#ref-2), §17. Theorem 39 needs validity and equal entropy only on a short open interval or on samples with a real cluster point.

**[Lean 4](verification/PROOFS.md#sec-11-10)**　[`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Orbit.shifted`](verification/formal/Unified/Orbit.lean#L28) · [`Orbit.state`](verification/formal/Unified/Orbit.lean#L55) · [`Orbit.resolvent`](verification/formal/Unified/Orbit.lean#L74) · [`Orbit.autonomous`](verification/formal/Unified/Autonomous.lean#L52) · [`exact_failure`](verification/formal/Unified/Autonomous.lean#L66) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T35`](verification/formal/Unified/PaperSamples.lean#L21) · [`Paper.T39`](verification/formal/Unified/PaperWindow.lean#L16)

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

## 21  A finite interval determines the orbit

Let $\mathcal D_d$ denote the density matrices of size $d\ge1$. Recall that $E=\log_2d-S_{\mathrm{vN}}$. In a fixed dimension, constant entropy and constant deficit express the same condition. We return to the time domain in §11.10.

<a id="thm-39"></a>

> **Theorem 39. Finite interval.** Let $a<b$ and let $A$ be continuous on $[a,b]$. On the open interval suppose it is a density matrix, solves one fixed real-linear equation and satisfies $E(A(t))=c$. There is a unique solution $B$ on the real line extending $A$. It is a density matrix at every real time, its spectrum with multiplicities is constant and $E(B(t))=c$.

<a id="eq-203"></a>

$$
\dot A(t)=L(A(t)),\qquad L:M_d(\mathbb C)\to M_d(\mathbb C). \tag{203}
$$

For any $s\in[a,b]$ the only possible extension is

<a id="eq-204"></a>

$$
B(t)=\exp((t-s)L)A(s),\qquad t\in\mathbb R. \tag{204}
$$

#### Order of proof

First construct an analytic matrix solution. Next recover validity and constant entropy on the entire line from the observations. Only then does the bounded-orbit argument of Theorem 28 apply. Sections 21.1–22.4 prove a stronger sampling statement that implies this theorem.

**[Lean 4](verification/PROOFS.md#sec-21)**　[`Paper.T39`](verification/formal/Unified/PaperWindow.lean#L16) · [`Paper.T39_samples`](verification/formal/Unified/PaperWindow.lean#L26) · [`Paper.T39_bounded`](verification/formal/Unified/PaperWindow.lean#L31) · [`Window.Solves.unique`](verification/formal/Unified/WindowFlow.lean#L82) · [`at_limit`](verification/formal/Unified/PartialOrbit.lean#L32)

<a id="sec-21-1"></a>

### 21.1  Validity and the reading as one observation

Let $J$ be any real interval, open, closed, half-open or unbounded. Write $\operatorname{Sol}_J(L,A)$ when $A$ is continuous on $J$ and differentiable with (203) in its interior. Any assigned values outside $J$ play no role.

<a id="eq-205"></a>

$$
R(X,c)\ \Longleftrightarrow\ X\in\mathcal D_d\ \text{ and }\ E(X)=c. \tag{205}
$$

In (205) entropy is read only on a state. Write $a\in S'$ if for every $r>0$ some $t\in S$ satisfies $0<|t-a|<r$. The point $a$ may be an omitted endpoint and the approach may be one-sided.

#### Sampling form of Theorem 39

Keep the interval equation and continuity. The remaining hypotheses can be reduced together to

<a id="eq-206"></a>

$$
S\subseteq J,\qquad S'\ne\varnothing,\qquad R(A(t),c)\quad(t\in S). \tag{206}
$$

All conclusions of Theorem 39 still hold. In particular, any bounded infinite set suffices. Every open subinterval of positive length supplies such samples. Section 27 proves that infinitude is also necessary for bounded schedules uniform over all finite dimensions.

#### A one-sided example

Take $J=(a,b)$ with $a<b$ and the same valid reading at $t_n=a+(b-a)/(n+2)$ for $n=0,1,\ldots$. The times decrease strictly to $a$. Even though $A(a)$ is unspecified, the solution on $J$ has a uniquely determined extension value there.

**[Lean 4](verification/PROOFS.md#sec-21-1)**　[`Paper.T39_samples`](verification/formal/Unified/PaperWindow.lean#L26) · [`Paper.T39_bounded`](verification/formal/Unified/PaperWindow.lean#L31) · [`read_iff`](verification/formal/Unified/AnalyticStates.lean#L20) · [`bounded_samples`](verification/formal/Unified/AccumulationSets.lean#L14) · [`Window.independent`](verification/formal/Unified/WindowSamples.lean#L31)

<a id="sec-21-2"></a>

### 21.2  Uniqueness up to the endpoints

Fix $u<v$ in $J$ and choose $m$ in $(u,v)$. A linear map in finite dimension is Lipschitz. Uniqueness for the equation on $[u,v]$ identifies $A$ with the global solution $B_m$ through $A(m)$. This uses derivatives in the interior and continuity at the two endpoints.

<a id="eq-207"></a>

$$
B_m(u)=A(u),\qquad B_m(v)=A(v). \tag{207}
$$

Fix $s\in J$ and take (204) as $B_s$. For any $t\in J$ distinct from $s$, use $s,t$ as the two endpoints. The solutions $B_m$ and $B_s$ agree at $s$, so global uniqueness for the same equation identifies them everywhere. Hence $A(t)=B_s(t)$. A singleton interval requires no comparison.

#### What is unique

Even extensions solving different fixed linear equations coincide as curves if they agree on a set with a real accumulation point. This follows by analytic uniqueness. Their operators need agree only on the real span of the trajectory.

<a id="eq-208"></a>

$$
(L_1-L_2)B(t)=0\qquad(t\in\mathbb R). \tag{208}
$$

#### Why endpoint continuity is explicit

For an open interval one may omit endpoint data entirely. If endpoint values are supplied without continuity, a constant pure state in the interior can be replaced at an endpoint by the maximally mixed state. In dimension at least two this changes its spectrum and prevents continuous extension with that endpoint.

At this stage positivity, normalization and boundedness of $B$ are still open.

**[Lean 4](verification/PROOFS.md#sec-21-2)**　[`segment`](verification/formal/Unified/WindowFlow.lean#L48) · [`Window.Solves.pair`](verification/formal/Unified/WindowFlow.lean#L62) · [`unique_at`](verification/formal/Unified/WindowFlow.lean#L35) · [`agree`](verification/formal/Unified/WindowFlow.lean#L68) · [`Window.independent`](verification/formal/Unified/WindowSamples.lean#L31)

<a id="sec-21-3"></a>

### 21.3  Why positivity needs a proof

A real-linear equation can have a solution on the whole real line whose lifetime as a density matrix is finite. Consider the following two-level example.

<a id="eq-209"></a>

$$
A(t)=\operatorname{diag}(t,1-t),\qquad H=\operatorname{diag}(1,-1). \tag{209}
$$

<a id="eq-210"></a>

$$
L(X)=\mathrm{Re}\,\operatorname{Tr}(X)\,H,\qquad \dot A(t)=L(A(t)). \tag{210}
$$

The trace is identically one. Positivity requires both diagonal entries to be nonnegative, hence

<a id="eq-211"></a>

$$
A(t)\in\mathcal D_2\quad\Longleftrightarrow\quad 0\le t\le1. \tag{211}
$$

The endpoints have the same spectrum and zero entropy. The midpoint is $I/2$. Validity throughout the interval and equal endpoint readings therefore fail to force a constant spectrum. Extending positivity by an analytic identity, as one can do for Hermiticity, would give a false conclusion here.

![Two-level spectrum and entropy on the interval of validity](figures/lifetime.svg)

*Figure 7. Solid curves give the two eigenvalues (A) and entropy (B) on the valid interval. Dashed segments extend the eigenvalues outside, where one is negative.*

#### The possible obstruction

An analytic eigenvalue branch could cross zero at a boundary. Can the crossing persist if equal-entropy samples converge to that point from one side? We show that the branch must vanish throughout a neighborhood.

**[Lean 4](verification/PROOFS.md#sec-21-3)**　[`ShortExamples.dynamics`](verification/formal/Unified/FiniteLifetime.lean#L33) · [`legal`](verification/formal/Unified/FiniteLifetime.lean#L22) · [`endpoints`](verification/formal/Unified/FiniteLifetime.lean#L52) · [`finite_lifetime`](verification/formal/Unified/FiniteLifetime.lean#L43) · [`level_finite`](verification/formal/Unified/FiniteLifetime.lean#L48)

<a id="sec-21-4"></a>

### 21.4  Continuing the equality constraints first

Suppose $B:\mathbb R\to M_d(\mathbb C)$ is real analytic. For now use only validity at the samples and $a\in S'$. The adjoint is continuous and real-linear, so both real-analytic maps below vanish on $S$.

<a id="eq-212"></a>

$$
t\mapsto B(t)^*-B(t),\qquad t\mapsto\mathrm{Re}\,\operatorname{Tr}B(t)-1. \tag{212}
$$

The identity principle makes both vanish on the real line. A Hermitian matrix has real trace, hence trace one here. The spectrum is real and $m_j(t)=\operatorname{Tr}(B(t)^j)$ is analytic. The splitting theorem of §19 needs only real roots and analytic power sums, giving analytic labels $u_1,\ldots,u_d$ near $a$.

<a id="eq-213"></a>

$$
\sum_i u_i(t)^j=m_j(t),\qquad j=0,1,\ldots \tag{213}
$$

In that neighborhood validity is exactly $u_i\ge0$ for every $i$. This is guaranteed only at the samples so far. The labels in (213) allow roots to meet, split or exchange order. No ordered eigenvalue is differentiated.

**[Lean 4](verification/PROOFS.md#sec-21-4)**　[`hermitian_global`](verification/formal/Unified/AnalyticStates.lean#L30) · [`trace_global`](verification/formal/Unified/AnalyticStates.lean#L42) · [`fit_iff`](verification/formal/Unified/ReadingPropagation.lean#L17) · [`analytic_splitting`](verification/formal/Unified/AnalyticSplitting.lean#L15)

<a id="sec-22"></a>

## 22  Analytic readings and rank

<a id="thm-40"></a>

> **Theorem 40. Continuation of an analytic reading.** Let $B:\mathbb R\to M_d(\mathbb C)$ and $r:\mathbb R\to\mathbb R$ be real analytic. If $R(B(t),r(t))$ holds at a set of times with a real accumulation point, it holds everywhere and the rank of $B$ is constant.

**Local form.** For an everywhere valid analytic curve, $E(B(t))$ is real analytic at $a$ exactly when the rank is constant near $a$. Existence of some global analytic reading as in Theorem 40 is likewise equivalent to validity and constant rank on the line.

#### Local equation

Let $a$ be a sample accumulation point. Using the labels of §21.4, convert the reading to natural logarithms. Put $\phi(x)=x\ln|x|$ with $\phi(0)=0$. At the sample times we have

<a id="eq-214"></a>

$$
u_i(t)\ge0,\qquad \sum_i\phi(u_i(t))=r(t)\ln2-\ln d=:C(t). \tag{214}
$$

Extending $\phi$ to negative arguments helps analyze the singularity. Quantum entropy remains defined only on states.

**[Lean 4](verification/PROOFS.md#sec-22)**　[`Paper.T40`](verification/formal/Unified/PaperWindow.lean#L36) · [`Paper.T40_local`](verification/formal/Unified/PaperWindow.lean#L41) · [`profile_iff_rank`](verification/formal/Unified/RankProfile.lean#L48) · [`rank_near`](verification/formal/Unified/RankContact.lean#L27) · [`open_profile`](verification/formal/Unified/ReadingPropagation.lean#L38)

<a id="sec-22-1"></a>

### 22.1  A one-sided test at a zero eigenvalue

For each $u_i$ with nonzero germ write $u_i(t)=(t-a)^{n_i}v_i(t)$ with $v_i(a)\ne0$. Define two analytic functions, summing over precisely these branches.

<a id="eq-215"></a>

$$
U=\sum_i u_i\ln|v_i|,\qquad V=\sum_i n_i u_i. \tag{215}
$$

On a punctured neighborhood the sum of the $\phi(u_i)$ equals $U+V\ln|t-a|$. Hence on the samples

<a id="eq-216"></a>

$$
C-U=V\ln|t-a|. \tag{216}
$$

By §19.8 both $C-U$ and $V$ vanish as germs. Indeed, if $V$ has nonzero germ, $(C-U)/V$ is meromorphic. After multiplication by $t-a$ its limit along the samples is zero, so the singularity is removable. Yet the difference quotients tend to minus infinity there. If $V$ vanishes as a germ, analytic uniqueness handles $C-U$ directly.

Crucially, every $n_i u_i$ is nonnegative on the samples. Their sum is zero. Thus every branch with $n_i>0$ vanishes at these samples and hence as a germ. No branch vanishing at $a$ can leave zero.

**[Lean 4](verification/PROOFS.md#sec-22-1)**　[`vanished`](verification/formal/Unified/EntropyContact.lean#L18) · [`pattern`](verification/formal/Unified/EntropyContact.lean#L37) · [`log_term`](verification/formal/Unified/RankEntropy.lean#L16) · [`log_coefficients`](verification/formal/Unified/LogSingularGerm.lean#L46) · [`Splitting.log_obstruction`](verification/formal/Unified/LogSingularGerm.lean#L18)

<a id="sec-22-2"></a>

### 22.2  From one accumulation point to the line

Continuity gives $u_i(a)\ge0$. By the preceding argument there is a single neighborhood on which each branch is identically zero or strictly positive. The sum in (214) is now analytic there, so uniqueness gives equality throughout that neighborhood.

<a id="eq-217"></a>

$$
H=\{t:R(B(t),r(t))\},\qquad H'\subseteq\operatorname{int}H. \tag{217}
$$

#### Continuation without global labels

Put $O=\operatorname{int}H$. The hypothesis and (217) give $O\ne\varnothing$. If $b\in\overline O\setminus O$, every punctured neighborhood of $b$ meets $O$ and therefore $H$. Equation (217) puts $b$ in $O$, a contradiction. Thus

<a id="eq-218"></a>

$$
\overline O=O,\qquad O=\mathbb R. \tag{218}
$$

This step gives both validity and the reading identity. Every point is now an accumulation point of $H$, so the number of positive local branches is locally constant. This number is the matrix rank and is constant on the line. This proves the forward assertion of Theorem 40.

**[Lean 4](verification/PROOFS.md#sec-22-2)**　[`Contact.neighborhood`](verification/formal/Unified/EntropyContact.lean#L59) · [`open_profile`](verification/formal/Unified/ReadingPropagation.lean#L38) · [`propagates`](verification/formal/Unified/AccumulationSets.lean#L24) · [`profile`](verification/formal/Unified/ReadingPropagation.lean#L50) · [`rank_near`](verification/formal/Unified/RankContact.lean#L27)

<a id="sec-22-3"></a>

### 22.3  When rank permits analytic entropy

Let $B$ be a real-analytic curve of states on the line. If $E(B(t))$ is analytic at $a$, use its own germ for the reading in (214). Section 22.1 uses analyticity of $r$ only near $a$, so every label zero at $a$ vanishes locally.

<a id="eq-219"></a>

$$
\operatorname{rank}B(t)=\#\{i:u_i(t)\ne0\}. \tag{219}
$$

Conversely, suppose the rank is locally constant. Those labels already nonzero at $a$ remain so on a smaller neighborhood. By (219) no other label can become nonzero there. Positive labels have analytic logarithms and zero labels make zero contribution. Thus entropy is analytic.

<a id="eq-220"></a>

$$
E\circ B\ \text{analytic at }a\quad\Longleftrightarrow\quad \operatorname{rank}B\ \text{locally constant at }a. \tag{220}
$$

If validity and rank constancy hold on the whole line, $r=E\circ B$ supplies the analytic reading in Theorem 40. Section 22.2 proved the converse. Individual positive eigenvalues can still vary.

**[Lean 4](verification/PROOFS.md#sec-22-3)**　[`Paper.T40_local`](verification/formal/Unified/PaperWindow.lean#L41) · [`rank_slots`](verification/formal/Unified/RankContact.lean#L22) · [`fixed_slots`](verification/formal/Unified/RankContact.lean#L45) · [`analytic_of_rank`](verification/formal/Unified/RankProfile.lean#L14) · [`profile_iff_rank`](verification/formal/Unified/RankProfile.lean#L48)

<a id="sec-22-4"></a>

### 22.4  The dichotomy for one entropy level

For any matrix solution $B$ on the line put $F_c=\{t:R(B(t),c)\}$. Call $B$ rigid when it is everywhere valid and its spectrum with multiplicities is independent of time.

<a id="thm-41"></a>

> **Theorem 41. Joint levels.** A solution of a fixed real-linear equation is rigid exactly when at least one $F_c$ has a real accumulation point. For each $c$, either $F_c$ is the whole line or it meets every compact interval in a finite set.

<a id="eq-221"></a>

$$
F_c'\ne\varnothing\quad\Longleftrightarrow\quad F_c=\mathbb R. \tag{221}
$$

**Proof.** The solution is analytic. Given an accumulation point, take $r=c$ in Theorem 40 to get (221). The entire trajectory now lies in the compact state space. Its boundedness makes the continuation proof of Theorem 28 applicable and yields isospectrality. The reverse implication follows from the spectral formula. Infinitely many hits in a compact set would supply a real accumulation point.

Apply this result to the unique extension of §21.2. Condition (206) gives rigidity and completes the proof of Theorem 39.

**[Lean 4](verification/PROOFS.md#sec-22-4)**　[`Paper.T41`](verification/formal/Unified/PaperWindow.lean#L46) · [`at_limit`](verification/formal/Unified/PartialOrbit.lean#L32) · [`accumulation_iff`](verification/formal/Unified/PartialOrbit.lean#L39) · [`Contact.finite_hits`](verification/formal/Unified/PartialOrbit.lean#L55) · [`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T39_samples`](verification/formal/Unified/PaperWindow.lean#L26)

<a id="sec-23"></a>

## 23  Drift data need one valid anchor

For Hermitian $X$ let $P_\lambda(X)$ project orthogonally onto the entire eigenspace at $\lambda$, including the zero level when present. Write $Q_L(X)$ when $X$ is Hermitian and

<a id="eq-222"></a>

$$
\operatorname{Tr}\big(P_\lambda(X)L(X)\big)=0\quad(\lambda\in\operatorname{spec}X). \tag{222}
$$

<a id="thm-42"></a>

> **Theorem 42. Drift samples.** Assume $\operatorname{Sol}_J(L,A)$ and validity at one $b\in J$. If $S\subseteq J$ has a real accumulation point and $Q_L(A(t))$ holds on $S$, the unique global extension is rigid. The anchor $b$ may lie outside $S$.

**Proof.** Extend to $B$ and recover Hermiticity everywhere. Put $m_n(t)=\mathrm{Re}\operatorname{Tr}(B(t)^n)$. For $n\ge1$, cyclicity and the spectral decomposition give at each sample

<a id="eq-223"></a>

$$
m_n'=n\sum_\lambda\lambda^{n-1}\mathrm{Re}\operatorname{Tr}(P_\lambda L(B))=0. \tag{223}
$$

Every $m_n'$ is analytic and thus identically zero. The spectrum equals that at $b$, giving validity. Conversely a rigid solution satisfies (222) everywhere. The zero matrix path passes every drift test, so validity cannot be inferred without an anchor.

**[Lean 4](verification/PROOFS.md#sec-23)**　[`Paper.T42`](verification/formal/Unified/PaperWindow.lean#L52) · [`drift_limit`](verification/formal/Unified/DriftSamples.lean#L60) · [`constant_moments`](verification/formal/Unified/DriftSamples.lean#L42) · [`Contact.stationary_iff`](verification/formal/Unified/DriftSamples.lean#L70) · [`drift`](verification/formal/Unified/WindowSamples.lean#L39)

<a id="sec-23-1"></a>

### 23.1  Differential equivalence of drift and spectrum

<a id="thm-43"></a>

> **Theorem 43. Interval equivalences.** A curve of states continuous on $J$ and differentiable in its interior is isospectral exactly when $\operatorname{Tr}(P_\lambda\dot A)=0$ at every interior point and spectral level. With a fixed real-linear equation on a nondegenerate $J$ we also have the following implications.

<a id="eq-224"></a>

$$
E\ \text{constant}\ \Longleftrightarrow\ \text{isospectral}\ \Longrightarrow\ G\ \text{constant}. \tag{224}
$$

**Proof.** Zero drift annihilates the derivatives of all trace powers as in (223). For $u<v$ in $J$ apply the mean value theorem on $[u,v]$. The power sums agree at the endpoints. Finite interpolation recovers multiplicities.

Conversely, all trace powers are constant. At a fixed interior time interpolate a polynomial equal to one at the chosen level and zero at the others. Combine the power derivatives divided by their orders to obtain zero real drift for that block. The velocity is Hermitian because adjoint commutes with real differentiation. The product of two Hermitian matrices has real trace, so the full complex trace vanishes.

Theorem 39 and the spectral formulas give (224).

**[Lean 4](verification/PROOFS.md#sec-23-1)**　[`Paper.T43`](verification/formal/Unified/PaperWindow.lean#L57) · [`Paper.T43_linear`](verification/formal/Unified/PaperWindow.lean#L61) · [`differential_iff`](verification/formal/Unified/IntervalDifferential.lean#L45) · [`hermitian_deriv`](verification/formal/Unified/IntervalDifferential.lean#L34) · [`zero_interior`](verification/formal/Unified/IntervalDifferential.lean#L18)

<a id="sec-23-2"></a>

### 23.2  Observing the sum of two relative entropies

Let $u=I/d$. At a sample suppose the two states $A=A(t)$ and $\sigma=\sigma(t)$ satisfy the moment matching of §4.2. For every $n\ge0$ this means

<a id="eq-225"></a>

$$
\mathrm{Re}\operatorname{Tr}(\sigma^n A)=\mathrm{Re}\operatorname{Tr}(\sigma^{n+1}). \tag{225}
$$

<a id="thm-44"></a>

> **Theorem 44. Sparse observations of the sum.** Assume $\operatorname{Sol}_J(L,A)$ and a subset $S\subseteq J$ with a real accumulation point. Require the preceding conditions and the common value $C$ below only on $S$. Then $C$ is finite and the unique global extension is rigid with deficit $C$ everywhere.

<a id="eq-226"></a>

$$
D_2(\sigma\Vert u)+D_2(A\Vert\sigma)=C,\qquad C\in\mathbb R\cup\{+\infty\}. \tag{226}
$$

**Proof.** Interpolation in (225) gives $\operatorname{supp}A\subseteq\operatorname{supp}\sigma$. Interpolate the logarithm on the positive spectrum next. Both terms are finite and sum to $E(A)$. One sample fixes a real constant. Each remaining observation gives (205), so Theorem 39 applies.

A compact-group average for a continuous unitary representation matches moments. In general the references need only be supplied at the samples, with no continuity or common averaging operation.

**[Lean 4](verification/PROOFS.md#sec-23-2)**　[`Paper.T44`](verification/formal/Unified/PaperWindow.lean#L67) · [`source_samples`](verification/formal/Unified/WindowTotals.lean#L16) · [`matching_bits`](verification/formal/Unified/WindowTotals.lean#L25) · [`compact_samples`](verification/formal/Unified/WindowTotals.lean#L44)

<a id="sec-23-3"></a>

### 23.3  Two implications and their limits

#### A fixed generator and constant prediction gain

Restrict the three-dimensional periodic orbit of §11.10 to $J=[0,\pi/2]$. The generator stays fixed and the deficits at the two endpoints differ. On this finite interval

<a id="eq-227"></a>

$$
G(A(t))=1/5,\qquad E(A(\pi/2))<E(A(0)). \tag{227}
$$

#### Analyticity and constant entropy

For every $d\ge3$ the local coordinates of §§11.8–11.9 also yield an everywhere positive definite, periodic, real-analytic curve of states. Fix the entropy coordinate and vary the prediction coordinate along a sufficiently small sinusoid. Then

<a id="eq-228"></a>

$$
E(A(t))=E(A(0)),\qquad G(A(\pi/2))\ne G(A(0)). \tag{228}
$$

By Theorem 43 this curve cannot solve any fixed real-linear equation even on $J$. Analyticity of the entries alone allows the use of Theorem 40 but cannot promote constant entropy to a constant spectrum.

The next three sections treat a generator on the observed matrices, a linear system with hidden variables and a condition on spectral moments alone. They address different questions of necessity.

**[Lean 4](verification/PROOFS.md#sec-23-3)**　[`prediction_only`](verification/formal/Unified/WindowExamples.lean#L25) · [`analytic_only`](verification/formal/Unified/WindowExamples.lean#L33) · [`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Paper.T43_linear`](verification/formal/Unified/PaperWindow.lean#L61)

<a id="sec-24"></a>

## 24  Testing for a generator without specifying one

Write $\mathcal R_J$ for continuity on $J$ and differentiability in the interior. Write $C_m$ if for all $0\le k\le m$, all interior times $t,s_1,\ldots,s_k$ and all real coefficients $a_i$, one has

<a id="eq-229"></a>

$$
A(t)=\sum_{i=1}^k a_i A(s_i)\ \Longrightarrow\ \dot A(t)=\sum_{i=1}^k a_i\dot A(s_i). \tag{229}
$$

<a id="thm-45"></a>

> **Theorem 45. Linear relations.** Let $J$ be an interval. For curves Hermitian in its interior the following equivalence holds. For unrestricted complex matrices replace the index by $2d^2$.

<a id="eq-230"></a>

$$
(\exists L)\ \operatorname{Sol}_J(L,A)\quad\Longleftrightarrow\quad\mathcal R_J\ \text{ and }\ C_{d^2}. \tag{230}
$$

Necessity follows by linearity. In particular a return to the same point forces equality of velocities. Sufficiency requires simultaneous preservation of all observed relations. A finite length bound still quantifies over all choices of times.

**[Lean 4](verification/PROOFS.md#sec-24)**　[`Paper.T45`](verification/formal/Unified/PaperDynamics.lean#L21) · [`general`](verification/formal/Unified/IntervalGenerator.lean#L37) · [`Relations.hermitian`](verification/formal/Unified/IntervalGenerator.lean#L49) · [`Relations.sufficient`](verification/formal/Unified/LinearConsistency.lean#L38)

<a id="sec-24-1"></a>

### 24.1  Building the operator from observed relations

Let $V$ be the real span of the interior values and let $r=\dim V$. Choose a basis $A(s_1),\ldots,A(s_r)$ among those values. A Hermitian matrix has $d$ real diagonal entries and $d(d-1)/2$ independent complex off-diagonal entries, so $r\le d^2$.

<a id="eq-231"></a>

$$
L_0\left(\sum_{i=1}^r b_i A(s_i)\right)=\sum_{i=1}^r b_i\dot A(s_i). \tag{231}
$$

Apply (229) to the basis expansion of every $A(t)$. This gives $L_0A(t)=\dot A(t)$. Extend $L_0$ by zero on a complement. Even if $V$ has dimension zero, the empty-sum test forces every corresponding velocity to be zero. This proves Theorem 45.

#### Actual dimension and uniform bound

If $r$ is known, $C_r$ suffices. In fact, after one such basis has been fixed, it suffices to test the corresponding expansion for each $t$. Trace-one Hermitian matrices lie in an affine hyperplane but their real linear span may still have dimension $d^2$.

**[Lean 4](verification/PROOFS.md#sec-24-1)**　[`extend_independent`](verification/formal/Unified/LinearConsistency.lean#L25) · [`Relations.sufficient`](verification/formal/Unified/LinearConsistency.lean#L38) · [`Relations.hermitian`](verification/formal/Unified/IntervalGenerator.lean#L49) · [`herm_dimension`](verification/formal/Unified/HermitianSpace.lean#L78)

<a id="sec-24-2"></a>

### 24.2  Why one fewer term fails

<a id="thm-46"></a>

> **Theorem 46. Sharp relation length.** For every $d\ge2$ there is a real-analytic curve of positive definite states on $[-1,1]$ satisfying $C_{d^2-1}$ but admitting no fixed real-linear generator. For unrestricted complex matrices even $2d^2-1$ terms need not suffice.

**Proof.** Work first in $\mathbb R^m$ with $m\ge2$. Set

<a id="eq-232"></a>

$$
q(t)=\frac{1+t^3}{2},\qquad v(t)=(1,q(t),\ldots,q(t)^{m-1}). \tag{232}
$$

Choose $j\le m$ distinct times. Restriction to the first $j$ coordinates gives a Vandermonde matrix at distinct nodes, so the vectors are independent. If $k\le m-1$ in (229), moving all terms to one side involves at most $m$ distinct times. After collecting repeated indices every coefficient is zero. Any assignment of velocities therefore passes these tests.

Yet $v'(0)=0$ and $v$ varies. If $Dv$ solved a fixed equation for a real-linear injection $D$, then $L(Dv(0))=0$. The stationary solution would meet $Dv$ at zero, contradicting uniqueness.

**[Lean 4](verification/PROOFS.md#sec-24-2)**　[`Paper.T46`](verification/formal/Unified/PaperDynamics.lean#L25) · [`moment_independent`](verification/formal/Unified/RelationOptimal.lean#L17) · [`automatic`](verification/formal/Unified/ShortRelations.lean#L18) · [`flat`](verification/formal/Unified/FlatCurve.lean#L40) · [`Relations.impossible`](verification/formal/Unified/FlatCurve.lean#L56)

<a id="sec-24-3"></a>

### 24.3  Embedding the example in positive states

Take $m=d^2$ and a real basis $H_1,\ldots,H_{m-1}$ of traceless Hermitian matrices. Choose $c_i\ge0$ with $c_iI+H_i$ positive semidefinite. For $0\le x_i\le1$ we have

<a id="eq-233"></a>

$$
c_iI+x_iH_i=(1-x_i)c_iI+x_i(c_iI+H_i)\succeq0. \tag{233}
$$

Put $C=1+\sum_i c_i$. Summing and adding $I$ gives strict positivity. Define

<a id="eq-234"></a>

$$
D(x)=\frac{x_0CI+\sum_{i=1}^{m-1}x_iH_i}{Cd}. \tag{234}
$$

The trace gives $x_0$, and the basis determines the remaining coefficients. Thus $D$ is injective. In (232), $v_0(t)=1$ and all coordinates lie in $[0,1]$ on the chosen interval. Hence $A=Dv$ is the required positive definite example. Without state constraints take $m=2d^2$ and any real-linear isomorphism onto the space of complex matrices.

#### Scope of the bound

Theorem 46 concerns existence of a generator. Less structure can suffice to infer the spectrum from readings.

**[Lean 4](verification/PROOFS.md#sec-24-3)**　[`cube`](verification/formal/Unified/PositiveCube.lean#L32) · [`segment_positive`](verification/formal/Unified/PositiveCube.lean#L22) · [`place_trace`](verification/formal/Unified/TraceEmbedding.lean#L28) · [`place_injective`](verification/formal/Unified/TraceEmbedding.lean#L38) · [`cube_image`](verification/formal/Unified/TraceEmbedding.lean#L47)

<a id="sec-25"></a>

## 25  Recovering a model from local translates

Allow the observed matrix to be a linear output of a finite-dimensional system. Let $J$ be a nondegenerate interval. At each $a\in J^\circ$ take open intervals $U\ni a$ and $H\ni0$ with $U+H\subseteq J^\circ$. Consider the following space of functions on the common domain $U$.

<a id="eq-235"></a>

$$
V_{U,H}=\operatorname{span}_{\mathbb R}\{t\mapsto A(t+h):h\in H\}. \tag{235}
$$

Say that $A$ has locally finite translation rank if it is continuous on $J$ and at every interior point the intervals can be chosen so this space is finite dimensional. Its dimension may depend on the point.

<a id="thm-47"></a>

> **Theorem 47. Realization criterion.** This condition is equivalent to existence of a unique function $B$ on the line agreeing with $A$ on $J$ and admitting the following representation with real-linear $M,b$ on a finite-dimensional internal space.

<a id="eq-236"></a>

$$
B(t)=b(e^{tM}v). \tag{236}
$$

Necessity follows from the exponential addition law. Each translate is the image of $w=e^{hM}v$ under the same linear map $w\mapsto(t\mapsto b(e^{tM}w))$. Theorem 39 uses the identity output.

**[Lean 4](verification/PROOFS.md#sec-25)**　[`Paper.T47`](verification/formal/Unified/PaperDynamics.lean#L33) · [`Realization.criterion`](verification/formal/Unified/TranslateCriterion.lean#L51) · [`finite_patch`](verification/formal/Unified/TranslateCriterion.lean#L22) · [`of_solves`](verification/formal/Unified/TranslateCriterion.lean#L60) · [`one_patch`](verification/formal/Unified/GlueModels.lean#L50)

<a id="sec-25-1"></a>

### 25.1  How continuity leads to differentiability

For sufficiency choose real coordinates $V=\mathbb R^k$ for (235). Let $p(t)$ be evaluation at $t$ in these coordinates and let $q(h)$ be the coordinates of the translate. Then

<a id="eq-237"></a>

$$
p(t)q(h)=A(t+h),\qquad \operatorname{span}q(H)=V. \tag{237}
$$

The map sending $h$ to its translate is continuous for pointwise convergence. Coordinates on the finite-dimensional subspace are continuous, so $q$ is continuous. Define a linear subspace

<a id="eq-238"></a>

$$
W=\{y\in V:\exists z\in V,\ (p(t)y)'=p(t)z\ \ (t\in U)\}. \tag{238}
$$

For $\alpha,\beta\in H$ let $y=\int_\alpha^\beta q(s)\,ds$. Move evaluation inside the integral. After substitution both endpoints move, so the fundamental theorem of calculus gives

<a id="eq-239"></a>

$$
(p(t)y)'=A(t+\beta)-A(t+\alpha)=p(t)(q(\beta)-q(\alpha)). \tag{239}
$$

Thus $y\in W$. As $\beta\to\alpha$ the averages $y/(\beta-\alpha)$ converge to $q(\alpha)$. The finite-dimensional subspace $W$ is closed and contains every $q(\alpha)$, so $W=V$.

**[Lean 4](verification/PROOFS.md#sec-25-1)**　[`factor`](verification/formal/Unified/TranslateSpace.lean#L23) · [`window_derivative`](verification/formal/Unified/MovingIntegral.lean#L15) · [`averaged`](verification/formal/Unified/DerivativeSubspace.lean#L27) · [`good_of_average`](verification/formal/Unified/DerivativeSubspace.lean#L42)

<a id="sec-25-2"></a>

### 25.2  Constructing and joining the local solutions

For each standard basis vector $e_j$ choose a witness $z_j$ in (238). Set $X_j(t)=p(t)e_j$. The tuple $X$ satisfies a constant-coefficient equation and gives back the observed function.

<a id="eq-240"></a>

$$
X'_j=\sum_i(z_j)_i X_i,\qquad A(t)=\sum_i q(0)_i X_i(t). \tag{240}
$$

Write $M$ for the operator on the right. Differentiation on $U$ makes $e^{-tM}X(t)$ constant. Thus near $a$, $A$ agrees with an analytic function on the whole line of the form (236). Repeating at every interior point proves real analyticity throughout the interior.

#### One local representation suffices

Fix any of the representations. The real analytic identity theorem gives agreement with $A$ on the connected set $J^\circ$. Continuity and $J\subseteq\overline{J^\circ}$ include the endpoints. Any two representations agreeing on $J$ agree on the line. If interior analyticity is given in advance, it suffices to check finite dimension in (235) at one interior point.

**[Lean 4](verification/PROOFS.md#sec-25-2)**　[`derive_system`](verification/formal/Unified/LocalSystem.lean#L30) · [`local_system`](verification/formal/Unified/LocalSystem.lean#L41) · [`local_model`](verification/formal/Unified/LocalRealization.lean#L44) · [`one_patch`](verification/formal/Unified/GlueModels.lean#L50) · [`glue`](verification/formal/Unified/GlueModels.lean#L60)

<a id="sec-25-3"></a>

### 25.3  Unbounded internal variables and bounded output

<a id="thm-48"></a>

> **Theorem 48. Output rigidity.** Under Theorem 47, suppose $S\subseteq J$ has a real cluster point and a common valid reading $c$ on $S$. The unique output extension $B$ is rigid on the line and retains the reading $c$.

By Theorem 40, $B$ is everywhere valid with constant reading, so its entries are bounded. For the internal solution $X(t)=e^{tM}v\in V$ take the finite-dimensional complex function space

<a id="eq-241"></a>

$$
\mathcal V=\{\ell\circ X:\ell\in\operatorname{Hom}_{\mathbb R}(V,\mathbb C),\ \sup_t|\ell(X(t))|<\infty\}. \tag{241}
$$

Translation preserves this space. For $f\in\mathcal V$, difference quotients with nonzero steps belong to it and converge pointwise to $f'$. A finite-dimensional subspace is closed for pointwise convergence, hence

<a id="eq-242"></a>

$$
D\mathcal V\subseteq\mathcal V,\qquad Df=f'. \tag{242}
$$

Uniqueness of derivatives makes $D$ complex linear. Applying the bounded-function argument of §§14.2–14.3 to this space places the entry germs in a field generated by finitely many exponential modes. Positive-spectrum rigidity in §18 and the spectral branches of §19 finish the proof.

**[Lean 4](verification/PROOFS.md#sec-25-3)**　[`Paper.T48`](verification/formal/Unified/PaperDynamics.lean#L37) · [`Realization.from_samples`](verification/formal/Unified/RankRigidity.lean#L24) · [`Realization.rigidity`](verification/formal/Unified/HiddenRigidity.lean#L42) · [`Realization.derivative`](verification/formal/Unified/BoundedPart.lean#L49) · [`fields`](verification/formal/Unified/HiddenRigidity.lean#L34)

<a id="sec-25-4"></a>

### 25.4  Families without a common generator

Let each history $A_k$ be valid and have locally finite translation rank on its own nondegenerate interval $J_k$. Apply Theorem 48 separately and quantify over $k$ to get

<a id="eq-243"></a>

$$
(\forall k,\ E_k\text{ const.})\iff(\forall k,\ A_k\text{ isospectral})\ \Longrightarrow\ (\forall k,\ G_k\text{ const.}). \tag{243}
$$

A non-isospectral history on a bounded interval hits each prescribed reading only finitely often. The following pure state shows that Theorem 48 genuinely enlarges the class of dynamics. Put

<a id="eq-244"></a>

$$
(x,y,z)=(\cos 2t,\ \sin 2t\cos t,\ \sin 2t\sin t), \tag{244}
$$

<a id="eq-245"></a>

$$
P(t)=\frac12\begin{pmatrix}1+x&y+iz\\y-iz&1-x\end{pmatrix}. \tag{245}
$$

Since $x^2+y^2+z^2=1$, we have $P^2=P$ and spectrum $\{1,0\}$. Translates involve only frequencies $0,1,2,3$. Yet $P(0)=P(\pi)$ while $P(\pi/4)\ne P(5\pi/4)$. A fixed $L$ on $[0,2\pi]$ would give a solution and its translate with the same initial value, violating uniqueness.

**[Lean 4](verification/PROOFS.md#sec-25-4)**　[`Paper.T48_family`](verification/formal/Unified/PaperDynamics.lean#L42) · [`Realization.equivalence`](verification/formal/Unified/RankRigidity.lean#L31) · [`Realization.finite_hits`](verification/formal/Unified/RankRigidity.lean#L42) · [`strict`](verification/formal/Unified/HiddenExample.lean#L28) · [`harmonic`](verification/formal/Unified/QubitLoop.lean#L37)

<a id="sec-26"></a>

## 26  Conditions on the spectrum alone

Now put the cluster point $a$ inside a connected open interval $J$. Suppose every punctured neighborhood of $a$ contains a time satisfying $R(A(t),c)$. Matrix entries need not be continuous. Let $G_a$ be the field of fractions of analytic germs in §18.1. Fix a subfield $F$ containing $\mathbb C$.

Require the following positive-branch criterion for $F$. If $d$ real analytic germs $u_i$ are positive at $a$, algebraic over $F$, and $\sum_i u_i\ln u_i$ has a common value at distinct times tending to $a$, then each germ is constant. Section 26.3 gives fields for which this condition is proved.

<a id="eq-246"></a>

$$
m_k(t)=\operatorname{Re}\operatorname{Tr}(A(t)^k),\quad 1\le k\le d. \tag{246}
$$

<a id="thm-49"></a>

> **Theorem 49. Moment criterion.** Under the stated observations, $A$ is valid and isospectral throughout $J$ if and only if it is Hermitian there, its first $d$ positive moments are analytic on $J$, and the germs of $m_2,\ldots,m_d$ at $a$ are algebraic over $F$.

**[Lean 4](verification/PROOFS.md#sec-26)**　[`Paper.T49`](verification/formal/Unified/PaperDynamics.lean#L52) · [`exact_trace`](verification/formal/Unified/ExactTrace.lean#L56) · [`rigid_of_test`](verification/formal/Unified/ExactTrace.lean#L23) · [`fixed_near`](verification/formal/Unified/SpectralContact.lean#L25)

<a id="sec-26-1"></a>

### 26.1  From finitely many moments to analytic branches

At each $t$ take any list of real eigenvalues with multiplicity. No ordering in time is needed. Write $e_j$ for their elementary symmetric functions, with $e_0=1$. Newton's identities give

<a id="eq-247"></a>

$$
ke_k=\sum_{j=1}^k(-1)^{j-1}e_{k-j}m_j. \tag{247}
$$

First obtain analyticity of $e_1,\ldots,e_d$ by induction. For $k>d$, we have $e_k=0$ and the same identity solves for $m_k$, giving analyticity of every higher moment. The zeroth moment is $d$.

#### Transferring the local problem to the line

Choose $r>0$ with $(a-r,a+r)\subseteq J$. Change the time variable by

<a id="eq-248"></a>

$$
u(s)=a+(r/2)\sin s,\qquad u(0)=a,\quad u'(0)=r/2. \tag{248}
$$

The composed moments are analytic on the line and have real representing lists at each time. The splitting theorem of §19 gives analytic labels near zero. Compose with a local analytic inverse of $u$ to obtain analytic functions $f_i$ on one neighborhood of $a$ representing every moment simultaneously.

**[Lean 4](verification/PROOFS.md#sec-26-1)**　[`newton`](verification/formal/Unified/NewtonRoots.lean#L14) · [`SpectralTest.recurrence`](verification/formal/Unified/PowerRegularity.lean#L21) · [`all`](verification/formal/Unified/PowerRegularity.lean#L57) · [`time_chart`](verification/formal/Unified/TimePatch.lean#L16) · [`local_split`](verification/formal/Unified/IntervalSplitting.lean#L16)

<a id="sec-26-2"></a>

### 26.2  Passing algebraicity through multiple roots

The analytic function $m_1-1$ vanishes at the samples, so its germ at $a$ is zero. The remaining required moments are algebraic by hypothesis. Write $[f]$ for a germ. Applying (247) to germs puts all $[e_j]$ in the relative algebraic closure $K$ of $F$ in $G_a$.

<a id="eq-249"></a>

$$
\prod_{i=1}^d(X-[f_i])=\sum_{j=0}^d(-1)^j[e_j]X^{d-j}\in K[X]. \tag{249}
$$

Thus each $[f_i]$ is algebraic over $F$, including at repeated roots. At sample times, matching all moments gives identical multiplicities, so the labels are nonnegative and their entropy sum agrees. By the zero analysis of §22, labels with $f_i(a)=0$ vanish identically nearby. All others are strictly positive there.

Replace each zero by one solely to apply the positive-branch criterion, using $1\ln1=0$. Normalization is unnecessary at this step. Constant label germs make all moments constant on $J$ by analytic continuation. One sample in $J$ propagates validity and the reading. Conversely constant moments are algebraic over any such $F$.

**[Lean 4](verification/PROOFS.md#sec-26-2)**　[`algebraic_slots`](verification/formal/Unified/AlgebraicSlots.lean#L29) · [`newton_root`](verification/formal/Unified/NewtonRoots.lean#L27) · [`algebraic_list`](verification/formal/Unified/MomentGerms.lean#L47) · [`fixed_near`](verification/formal/Unified/SpectralContact.lean#L25) · [`exact_test`](verification/formal/Unified/SpectralContact.lean#L47)

<a id="sec-26-3"></a>

### 26.3  Two proved field criteria

<a id="thm-50"></a>

> **Theorem 50. Two classes of base fields.** Theorem 49 holds for either field below. In the first class $z\in G_a$ is arbitrary. In the second $q$ is finite, $\omega_j\in\mathbb C$, and $D$ denotes differentiation in time.

<a id="eq-250"></a>

$$
F=\mathbb C(z),\qquad F=\mathbb C(z_1,\ldots,z_q),\quad Dz_j=\omega_j z_j. \tag{250}
$$

The first case uses the product-parameter theorem of §17. The second uses the differential-algebra theorem of §18. Both supply precisely the positive-branch criterion of §26. For example, taking the time coordinate as $z$ in the first case allows moments algebraic in time.

#### Quantifiers in a claim of minimality

Among paths with the stated accumulating observations, the conditions of Theorem 49 are necessary and sufficient. With a class of dynamics fixed in advance, a different question asks which observation times force rigidity. We distinguish whether the dimension is fixed, when the generator is chosen and which errors are allowed.

**[Lean 4](verification/PROOFS.md#sec-26-3)**　[`Paper.T50`](verification/formal/Unified/PaperDynamics.lean#L59) · [`one_parameter`](verification/formal/Unified/ExactTrace.lean#L63) · [`many_modes`](verification/formal/Unified/ExactTrace.lean#L67) · [`exact_trace`](verification/formal/Unified/ExactTrace.lean#L56)

<a id="sec-27"></a>

## 27  Exact sampling with no dimension bound

Fix a bounded set $S\subseteq\mathbb R$ of times. For all finite dimensions, fixed real-linear generators $L$ and global solutions $A$, ask separately whether each of three data sets forces rigidity.

(i) A common $R(A(t),c)$ on $S$. (ii) One valid time and $Q_L(A(t))$ on $S$. (iii) Positive definite states on the line and both readings on $S$.

<a id="thm-51"></a>

> **Theorem 51. Bounded sets of times.** For each of these data sets, universal determination of rigidity is equivalent to $S$ being infinite.

An infinite bounded set has a real cluster point, so sufficiency follows from Theorems 41 and 42. To prove necessity we construct an explicit example for a finite set. The empty set inherits a singleton example on dropping its one constraint.

#### Restriction to a finite interval

For a nondegenerate interval containing $S$, use (204) first to prove sufficiency. The example fails isospectrality on every nondegenerate interval. Otherwise its analytic moments would be constant on the line, contradicting the construction.

**[Lean 4](verification/PROOFS.md#sec-27)**　[`Paper.T51`](verification/formal/Unified/PaperSampling.lean#L18) · [`exact_bounded`](verification/formal/Unified/ExactSampling.lean#L57) · [`entropy_decides`](verification/formal/Unified/ExactSampling.lean#L37) · [`drift_decides`](verification/formal/Unified/ExactSampling.lean#L41) · [`together_infinite`](verification/formal/Unified/ExactSampling.lean#L50)

<a id="sec-27-1"></a>

### 27.1  Matching velocities at any finite set of times

<a id="thm-52"></a>

> **Theorem 52. Finite samples.** Given $m\ge1$ times, there are two globally positive definite state trajectories in dimension at most $4m+4$, each solving a fixed equation. Their matrices and velocities agree at all given times. One is rigid and the other is not.

Write $u(t)=e^{it}$ and $T=u(S)$, and let $r=|T|$ count distinct phases. Construct

<a id="eq-251"></a>

$$
p(X)=\prod_{w\in T}(X-w)^2=\sum_{j=0}^{2r} p_j X^j. \tag{251}
$$

<a id="eq-252"></a>

$$
x_j(t)=u(t)^j,\qquad f(x)=\frac{\sum_j p_j x_j}{1+\sum_j |p_j|}. \tag{252}
$$

We have $x'=Dx$ with $D_{jj}=ij$. Put $g(t)=f(x(t))$. The triangle inequality gives $|g|\le1$. Double roots make $g=g'=0$ at each sample. Infinitely many phases occur on the circle, so $g\ne0$ at some other time. This also works for unbounded sets of times having only finitely many phases.

**[Lean 4](verification/PROOFS.md#sec-27-1)**　[`Paper.T52`](verification/formal/Unified/PaperSampling.lean#L23) · [`finite_counter`](verification/formal/Unified/FiniteSchedule.lean#L48) · [`phases_counter`](verification/formal/Unified/FiniteSchedule.lean#L32) · [`witness`](verification/formal/Unified/ObservationFailure.lean#L35) · [`dimension_count`](verification/formal/Unified/FiniteSchedule.lean#L28)

<a id="sec-27-2"></a>

### 27.2  Encoding the harmonics in positive states

Set $N=2r+2$, $z(t)=(g(t),x(t))\in\mathbb C^N$ and $\sigma=1/(4N)$. With $Z=\operatorname{diag}(z)$ put

<a id="eq-253"></a>

$$
H(z)=\begin{pmatrix}0&Z\\Z^*&0\end{pmatrix},\qquad A(t)=\sigma(2I+H(z(t))). \tag{253}
$$

Each coordinate has modulus at most one, so $I+H(z)$ is positive semidefinite. Pairing coordinates in the quadratic form bounds the absolute cross term by the sum of two modulus squares. Adding $I$ gives positive definiteness and $\operatorname{Tr}A=1$.

Let $C$ extract the diagonal of the upper right block. Then $C(A(t))=\sigma z(t)$. Define

<a id="eq-254"></a>

$$
K_f(w,y)=(f(Dy),Dy),\qquad L_f=H\circ K_f\circ C. \tag{254}
$$

Since $z'=K_f z$, we get $A'=L_f(A)$. The entire matrix including the fixed background solves a homogeneous real-linear equation. Its dimension is $2N=4r+4\le4m+4$.

**[Lean 4](verification/PROOFS.md#sec-27-2)**　[`Sampling.valid`](verification/formal/Unified/PairedStates.lean#L57) · [`Sampling.positive`](verification/formal/Unified/PairedStates.lean#L54) · [`evolution`](verification/formal/Unified/PairedDynamics.lean#L38) · [`Sampling.dynamics`](verification/formal/Unified/ObservationBlock.lean#L55) · [`coordinate`](verification/formal/Unified/PairedStates.lean#L42)

<a id="sec-27-3"></a>

### 27.3  Matching samples with changing purity

Set $f$ to zero to obtain the reference path $B$. Every $x_j$ has modulus one, so its vectors at any two times differ only by coordinate phases. Let $U$ be the diagonal unitary of those phases. Conjugation by $\operatorname{diag}(U,I)$ takes one reference matrix to the other, proving rigidity of $B$.

<a id="eq-255"></a>

$$
t\in S\quad\Longrightarrow\quad A(t)=B(t),\qquad A'(t)=B'(t). \tag{255}
$$

All samples have the same entropy. The trace of the velocity on each spectral block agrees with that of the reference, hence vanishes. Squaring and taking the trace gives

<a id="eq-256"></a>

$$
\operatorname{Tr}(A(t)^2)=\sigma^2\left(8N+2\sum_j|z_j(t)|^2\right). \tag{256}
$$

Only $|g(t)|^2$ varies, attaining both zero and a positive value, so $A$ is nonrigid. By Theorems 39 and 43 it cannot have constant entropy or everywhere vanishing drift on any nondegenerate interval.

![Amplitude and purity gap between samples in the twelve-dimensional example](figures/samples.svg)

*Figure 8. Take $p(Z)=(Z^2-1)^2$, $d=12$. The amplitude is $|g|=4\sin^2(t)/5$. By (256) the purity gap is $\Delta=\operatorname{Tr}(A^2)-\operatorname{Tr}(B^2)=\sin^4(t)/450$. At the dark markers both state and velocity match.*

**[Lean 4](verification/PROOFS.md#sec-27-3)**　[`reference`](verification/formal/Unified/ObservationHits.lean#L31) · [`tangency`](verification/formal/Unified/ObservationHits.lean#L54) · [`purity`](verification/formal/Unified/PairedPurity.lean#L22) · [`Sampling.distinct`](verification/formal/Unified/ObservationFailure.lean#L17) · [`failure_on_interval`](verification/formal/Unified/ExactSampling.lean#L68)

<a id="sec-28"></a>

## 28  Finite tests at fixed dimension

Fix the dimension $d$. First allow observation of the full spectrum or testing the velocity trace in every spectral block. For a reference time $b$ put

<a id="eq-257"></a>

$$
M(X,Y)\iff X=X^*\ \land\ \forall n\ge0,\ \operatorname{Tr}(X^n)=\operatorname{Tr}(Y^n). \tag{257}
$$

Call a set $T$ containing $b$ a test set if, for every global solution valid at least once, each of the following conditions is equivalent to rigidity.

<a id="eq-258"></a>

$$
\forall t\in T,\ Q_L(A(t))\qquad\text{or}\qquad\forall t\in T,\ M(A(t),A(b)). \tag{258}
$$

<a id="thm-53"></a>

> **Theorem 53. Finite selection.** Given $L$, a set $S$ with a real cluster point and $b\in S$, one can choose a finite test subset containing $b$. There is also an integer $m$ depending only on the dimension such that the following test set with reference $a$ works for all $L$, all $a$ and all $\delta>0$.

<a id="eq-259"></a>

$$
T=\{a+\delta\operatorname{frac}(n\sqrt2):0\le n\le m,\ n\in\mathbb N\}. \tag{259}
$$

**[Lean 4](verification/PROOFS.md#sec-28)**　[`Paper.T53`](verification/formal/Unified/PaperSampling.lean#L29) · [`known`](verification/formal/Unified/StepParameters.lean#L21) · [`two_steps`](verification/formal/Unified/FixedDimension.lean#L21) · [`FiniteTests.uniform`](verification/formal/Unified/FixedDimension.lean#L65) · [`prefix_bound`](verification/formal/Unified/TestPrefix.lean#L72)

<a id="sec-28-1"></a>

### 28.1  Reducing infinitely many tests to finite times

First express drift by polynomial conditions. Spectral expansion and Lagrange interpolation give

<a id="eq-260"></a>

$$
Q_L(X)\iff X=X^*\ \land\ \forall n\ge0,\ \operatorname{Tr}(X^nL(X))=0. \tag{260}
$$

Expand $X^n$ as $\sum_\lambda\lambda^nP_\lambda$ in the forward direction. Conversely interpolate at the distinct eigenvalues to obtain $P_\lambda$. Applying the real-part interpolation lemma to $L(X)$ and $iL(X)$ recovers the complex trace.

For fixed $L$, $A(t)=e^{(t-b)L}A(b)$ is real linear in $A(b)$. The residuals in (257) and (260), including Hermiticity, are complex polynomials in finitely many real coordinates.

#### What finite generation selects

The ideal they generate is finitely generated. Each generator uses finitely many of the original polynomials. Collect their times. Passing all tests there annihilates the ideal, giving every identity on $S$. Analytic uniqueness at the cluster point and one valid time then give rigidity.

**[Lean 4](verification/PROOFS.md#sec-28-1)**　[`drift_iff`](verification/formal/Unified/MomentTests.lean#L18) · [`select_drift`](verification/formal/Unified/MomentTests.lean#L63) · [`select_spectrum`](verification/formal/Unified/MomentTests.lean#L71) · [`FiniteTests.compress`](verification/formal/Unified/NoetherianTests.lean#L38) · [`known`](verification/formal/Unified/StepParameters.lean#L21)

<a id="sec-28-2"></a>

### 28.2  Choosing times before the generator

If $S$ has a real cluster point and each time can be written $a+nh+mk$ for nonnegative integers $n,m$, finite selection can precede the choice of $L$. Introduce four independent parameters $X,L,U,V$ and consider

<a id="eq-261"></a>

$$
Y_{n,m}=V^m U^n X,\qquad L(Y_{n,m}). \tag{261}
$$

Choose one pair of indices per time. These expressions are polynomial in the real coordinates of all parameters, so the selection lemma of §28.1 applies. Only after selection substitute $X=A(a)$, $U=e^{hL}$ and $V=e^{kL}$. Then $Y_{n,m}$ is the solution at that time.

In (259) take $h=\delta\sqrt2$ and $k=-\delta$. The infinite sequence lies in $[a,a+\delta)$ and its points are distinct by irrationality of $\sqrt2$. It has a real cluster point. Select a finite subset at $a=0,\delta=1$ and take a prefix covering it.

<a id="eq-262"></a>

$$
\frac{d}{ds}A(a+\delta s)=\delta L(A(a+\delta s)). \tag{262}
$$

The scaled generator is still covered by the universal quantifier. Thus the same prefix length works on every interval.

**[Lean 4](verification/PROOFS.md#sec-28-2)**　[`polynomial_sample`](verification/formal/Unified/StepParameters.lean#L77) · [`two_steps`](verification/formal/Unified/FixedDimension.lean#L21) · [`schedule_inj`](verification/formal/Unified/FixedDimension.lean#L40) · [`schedule_grid`](verification/formal/Unified/FixedDimension.lean#L55) · [`rescale`](verification/formal/Unified/TestPrefix.lean#L36)

<a id="sec-28-3"></a>

### 28.3  Using the test on an interval

Let $J$ be a nondegenerate interval, $A$ a valid solution there and $b\in T\subseteq J$ with $T$ a test set of Theorem 53. Extend the solution. Either test in (258) is equivalent to constant entropy on the interval. Passing a test gives rigidity. The converse follows from Theorem 39 and the block conditions for a rigid solution.

#### Dimensions one and two

When $d\le2$ either individual reading separates different spectra. It suffices to test finitely many scalar identities. With $E_t=E(A(t))$ and $G_t=G(A(t))$, we obtain

<a id="eq-263"></a>

$$
E\text{ constant on }J\iff\forall t\in T,\ E_t=E_b, \tag{263}
$$

<a id="eq-264"></a>

$$
E\text{ constant on }J\iff\forall t\in T,\ G_t=G_b. \tag{264}
$$

In higher dimensions a common entropy can allow several spectra. For a finite test using entropy alone we next bound the size of the set of time tuples that could give a false conclusion.

**[Lean 4](verification/PROOFS.md#sec-28-3)**　[`local_test`](verification/formal/Unified/WindowCertificate.lean#L19) · [`small_readings`](verification/formal/Unified/WindowCertificate.lean#L43) · [`matches_iff`](verification/formal/Unified/MomentTests.lean#L47) · [`prefix_bound`](verification/formal/Unified/TestPrefix.lean#L72)

<a id="sec-29"></a>

## 29  Analytic zeros isolated at fixed parameters

Let $P,V$ be finite-dimensional real normed spaces. Write $p\in P$ for parameters and $y\in V$ for the remaining variables. A real-valued function $f$ need only be analytic at the points of a set $Z\subseteq P\times V$.

<a id="thm-54"></a>

> **Theorem 54. Dimension of isolated zeros.** Suppose for each $(p,y)\in Z$ that $y$ is an isolated zero of $f(p,\cdot)$. The Hausdorff dimension of $Z$ is bounded by the parameter dimension.

<a id="eq-265"></a>

$$
\dim_{\mathrm H} Z\le\dim_{\mathbb R} P. \tag{265}
$$

If $V$ has dimension zero the claim is immediate. Otherwise fix $0\ne u\in V$ and let $v=(0,u)$. The analytic restriction along $x+tv$ cannot have all Taylor coefficients zero at zero, by isolation. Taking the order preceding the first nonzero derivative gives a countable cover

<a id="eq-266"></a>

$$
Z=\bigcup_{k\ge0}\{x\in Z:D_v^k f(x)=0,\ D_v^{k+1} f(x)\ne0\}. \tag{266}
$$

**[Lean 4](verification/PROOFS.md#sec-29)**　[`Paper.T54`](verification/formal/Unified/PaperSampling.lean#L36) · [`dimension`](verification/formal/Unified/IsolatedDimension.lean#L57) · [`isolated_bound`](verification/formal/Unified/IsolatedDimension.lean#L26) · [`Incidence.regular`](verification/formal/Unified/DirectionalZeros.lean#L50)

<a id="sec-29-1"></a>

### 29.1  Reducing dimension while preserving parameters

On the $k$th set in (266) put $g=D_v^k f$. Choose a real linear functional $b$ with $b(u)=1$ and set $K=\ker b$. Near any point of this set use the change of coordinates

<a id="eq-267"></a>

$$
\Phi(p,y)=(p,y)+(g(p,y)-b(y))v. \tag{267}
$$

The new $b$ coordinate equals $g$. If $D\Phi$ kills a vector $w$, then $w$ is a multiple of $v$. But $D\Phi(v)=D_v g\cdot v\ne0$, so the derivative is invertible. Restrict the local analytic inverse to $P\times K$ and call it $\chi$.

Locally the set lies in the image of $\chi$. The parameters are unchanged and $\chi$ is locally injective, so the pulled-back zeros of $f\circ\chi$ are still isolated at fixed parameters. Induction bounds the pulled-back dimension by $\dim P$. Analytic maps are locally Lipschitz, so mapping back cannot increase Hausdorff dimension.

The local bounds give the same bound on each set. Their countable union proves Theorem 54.

**[Lean 4](verification/PROOFS.md#sec-29-1)**　[`change_deriv`](verification/formal/Unified/RegularGraph.lean#L35) · [`change_inverse`](verification/formal/Unified/RegularGraph.lean#L54) · [`pullback`](verification/formal/Unified/FiberChart.lean#L38) · [`reduction`](verification/formal/Unified/DimensionDrop.lean#L18) · [`analytic_image`](verification/formal/Unified/IsolatedDimension.lean#L18)

<a id="sec-29-2"></a>

### 29.2  Analytic reading equations including zeros

To use Theorem 54 for entropy we need analytic equations even at deficient rank. Adjoin real variables $x_i,w_i$ to a matrix $Y$ and a reading $c$. Combine the following equations by sums of squares of real residuals, separating real and imaginary parts of complex equations.

<a id="eq-268"></a>

$$
Y^*=Y,\quad\operatorname{Re}\operatorname{Tr}Y=1,\quad\sum_i x_i^k=\operatorname{Re}\operatorname{Tr}(Y^k)\quad(0\le k\le2d), \tag{268}
$$

<a id="eq-269"></a>

$$
(x_i^2+w_i^2)(x_i-e^{w_i})=0,\qquad\sum_i x_iw_i=c\ln2-\ln d. \tag{269}
$$

The second line forces each pair to be $(0,0)$ or $(x,\ln x)$ with $x>0$. The first line fixes the multiset of eigenvalues. Indeed on the union of the real spectrum and the $x_i$, interpolation of degree at most $2d-1$ can extract each multiplicity. Thus solvability is equivalent to $R(Y,c)$.

For fixed $Y,c$ only finitely many permutations of the auxiliary data are possible. Every equation is real analytic, with no logarithm evaluated at zero.

**[Lean 4](verification/PROOFS.md#sec-29-2)**　[`finite_powers`](verification/formal/Unified/FinitePowers.lean#L42) · [`log_zero`](verification/formal/Unified/LogEquation.lean#L32) · [`sound`](verification/formal/Unified/ReadingEquation.lean#L59) · [`complete`](verification/formal/Unified/ReadingEquation.lean#L76) · [`analytic_residual`](verification/formal/Unified/AnalyticResidual.lean#L51)

<a id="sec-29-3"></a>

### 29.3  Time tuples excluding all nonrigid solutions

Let $\mathcal B_{d,m}$ consist of time tuples for which some nonrigid global solution has the same valid reading at all $m$ times. Both generator and reading may depend on the tuple. First take parameters

<a id="eq-270"></a>

$$
p=(L,X,c),\qquad Y_p(t)=e^{tL}X. \tag{270}
$$

Introduce $(t_j,x_j,w_j)$ per sample and take $Y=Y_p(t_j)$ in (268) and (269). Retain the zeros corresponding to nonrigid solutions. For fixed parameters the sample times are isolated by Theorem 41. Finitely many choices for the auxiliary data then isolate the entire tuple.

Apply Theorem 54 and project onto the $t_j$. The projection is Lipschitz. The real matrix dimension is $2d^2$, giving

<a id="eq-271"></a>

$$
\dim_{\mathrm H}\mathcal B_{d,m}\le(2d^2)^2+2d^2+1. \tag{271}
$$

When $m$ exceeds the right side, the exceptional set is Lebesgue null with dense complement. Each time can therefore lie in a prescribed nonempty open set. We next reduce this upper bound.

**[Lean 4](verification/PROOFS.md#sec-29-3)**　[`isolated_fit`](verification/formal/Unified/IsolatedSamples.lean#L40) · [`isolated_incidence`](verification/formal/Unified/IsolatedSamples.lean#L71) · [`projection`](verification/formal/Unified/ExceptionalTimes.lean#L41) · [`exceptional_dimension`](verification/formal/Unified/ExceptionalTimes.lean#L84) · [`generic`](verification/formal/Unified/GenericEntropy.lean#L31)

<a id="sec-30"></a>

## 30  Explicit sufficient counts for entropy alone

Call a time tuple effective if for every interval $J$ containing its entries and every path continuous on $J$ solving (203) in its interior, a common valid reading at the samples forces its unique global extension to be valid, isospectral and to keep that reading. No validity between samples is assumed.

<a id="thm-55"></a>

> **Theorem 55. Unknown generator.** Let $d\ge1$. Under the following bound almost every $m$-tuple is effective simultaneously for all real-linear generators. Its entries can be chosen in any $m$ prescribed nonempty open intervals.

<a id="eq-272"></a>

$$
m>\max\{4d^2,\ d^4+1-d^2\}. \tag{272}
$$

For example, take $17$ at $d=2$ and $74$ at $d=3$. These are sufficient counts. First identify the paths that stay Hermitian of trace one on the line. Then eliminate redundant parameters due to unitary conjugation on those paths.

**[Lean 4](verification/PROOFS.md#sec-30)**　[`Paper.T55`](verification/formal/Unified/PaperSampling.lean#L42) · [`Paper.T55_refined`](verification/formal/Unified/PaperSlice.lean#L16) · [`Paper.T55_box`](verification/formal/Unified/PaperSlice.lean#L27) · [`slice_bound`](verification/formal/Unified/SliceBound.lean#L45) · [`slice_generic`](verification/formal/Unified/SliceBound.lean#L63) · [`succeeds_on`](verification/formal/Unified/GenericEntropy.lean#L49)

<a id="sec-30-1"></a>

### 30.1  Detecting Hermiticity and trace one first

The real matrix dimension is $n=2d^2$. For a real linear scalar observation $u$, set $y(t)=u(A(t))$. By Cayley–Hamilton there are real coefficients depending on $L$ such that

<a id="eq-273"></a>

$$
y^{(n)}=\sum_{j=0}^{n-1}\alpha_j y^{(j)},\qquad y^{(j)}(t)=u(L^jA(t)). \tag{273}
$$

Take the $n$ coefficients and $n$ initial derivative values including order zero as independent parameters. The companion exponential is analytic jointly in time and all $2n$ parameters. For fixed $r\in\{0,1\}$, unless $y$ is identically $r$, every solution of $y=r$ is isolated. Theorem 54 gives

<a id="eq-274"></a>

$$
\dim_{\mathrm H}\{(t_j):\exists y\not\equiv r,\ \forall j,\ y(t_j)=r\}\le 4d^2. \tag{274}
$$

Use $r=0$ for each real coordinate of $A-A^*$ and $r=1$ for the real trace. Outside these two exceptional sets, validity of all samples forces the corresponding identities on the line.

**[Lean 4](verification/PROOFS.md#sec-30-1)**　[`Incidence.recurrence`](verification/formal/Unified/ScalarRecurrence.lean#L17) · [`intertwine`](verification/formal/Unified/ScalarRecurrence.lean#L49) · [`scalar_representation`](verification/formal/Unified/ScalarResponse.lean#L72) · [`scalar_bound`](verification/formal/Unified/ScalarExceptions.lean#L60) · [`affine_of_samples`](verification/formal/Unified/AffineDetection.lean#L51)

<a id="sec-30-2"></a>

### 30.2  Reduction to the trace-one Hermitian affine space

Write $\mathcal H$ for the Hermitian space, $\mathcal H_0$ for its traceless part and $\Omega=I/d$. For an everywhere Hermitian solution of trace one, $A'(t)$ lies in $\mathcal H_0$. Take the Hermitian part and subtract its trace times $\Omega$ to define the projection $\Pi_0$.

<a id="eq-275"></a>

$$
g=\Pi_0 L|_{\mathcal H},\qquad X=A(0)-\Omega,\qquad A'=g(A). \tag{275}
$$

Thus $(g,X,c)$ describes every remaining exception. The map $g:\mathcal H\to\mathcal H_0$ can be arbitrary and is extended to all matrices by first taking the Hermitian part. The parameter dimension is

<a id="eq-276"></a>

$$
d^2(d^2-1)+(d^2-1)+1=d^4. \tag{276}
$$

Analytic substitution of model parameters preserves joint analyticity. Fixing the new parameters still determines one path and preserves isolation of the samples. Theorem 54 and (274) give the preliminary bound $\max(4d^2,d^4)$, equal to $d^4$ for $d\ge2$.

**[Lean 4](verification/PROOFS.md#sec-30-2)**　[`tangent_velocity`](verification/formal/Unified/TraceSpace.lean#L65) · [`reduced_solution`](verification/formal/Unified/ReducedModel.lean#L26) · [`reduced_dimension`](verification/formal/Unified/ReducedModel.lean#L48) · [`restricted_bound`](verification/formal/Unified/AnalyticSubfamily.lean#L39)

<a id="sec-30-3"></a>

### 30.3  Counting parameters removed by unitary conjugation

Use unitary conjugation to diagonalize $A(0)$, transforming the generator as well. Then conjugate by a diagonal unitary. Fix phase $a$ and choose the others column by column to make row $a$ of $g(I)$ real. Zero entries allow any phase. The initial value stays diagonal. All readings and nonrigidity are preserved.

Let $\operatorname{off}$ discard the diagonal. The transformed parameters belong to the kernel of

<a id="eq-277"></a>

$$
\Gamma(g,X,c)=\Pi_0\big(\operatorname{off}X+\operatorname{diag}_j\operatorname{Im}g(I)_{aj}\big). \tag{277}
$$

This map is onto $\mathcal H_0$. Given $Y\in\mathcal H_0$, take $X=Y$ and set

<a id="eq-278"></a>

$$
S_{ij}=i_{\mathbb C}(Y_{jj}-Y_{ii}),\qquad g(Z)=\frac{\operatorname{Tr}Z}{d} S\quad(Z\in\mathcal H). \tag{278}
$$

Before projection we obtain $Y-Y_{aa}I$, giving $Y$ after projection. The kernel has dimension $d^4-(d^2-1)$. Apply the substitution argument of §30.2 to the kernel and combine with (274) to prove Theorem 55. No free group action is assumed.

**[Lean 4](verification/PROOFS.md#sec-30-3)**　[`rotate_valid`](verification/formal/Unified/UnitaryCoordinates.lean#L47) · [`set_row`](verification/formal/Unified/RowPhases.lean#L36) · [`gauge_onto`](verification/formal/Unified/SliceCodimension.lean#L53) · [`slice_dimension`](verification/formal/Unified/SliceCodimension.lean#L72) · [`in_slice`](verification/formal/Unified/SliceWitness.lean#L27) · [`slice_bound`](verification/formal/Unified/SliceBound.lean#L45)

<a id="sec-30-4"></a>

### 30.4  The bound when the generator is given first

<a id="thm-56"></a>

> **Theorem 56. Known generator.** For each fixed $L$, if $m>d^2$, almost every $m$-tuple detects rigidity from common valid entropy readings for all solutions of this $L$.

The first exception is a path failing to be Hermitian of trace one somewhere. Choose one valid sample time $s$ and use its state as the initial condition. The parameters are $X\in\mathcal H_0$ and $s\in\mathbb R$.

<a id="eq-279"></a>

$$
Y(t)=e^{(t-s)L}(\Omega+X). \tag{279}
$$

Combine Hermiticity and trace-one residuals by sums of squares. The analytic function is nonzero somewhere and each sample is an isolated zero. Theorem 54 gives a bound of $d^2$.

The second exception stays Hermitian of trace one. Place the initial value at zero and use $X$ and the common reading $c$ as parameters instead. Section 29.3 gives $d^2$ again. The union retains that bound.

**[Lean 4](verification/PROOFS.md#sec-30-4)**　[`Paper.T56`](verification/formal/Unified/PaperSampling.lean#L53) · [`family_bound`](verification/formal/Unified/AnalyticFamily.lean#L34) · [`affine_from_anchor`](verification/formal/Unified/FixedGenerator.lean#L59) · [`fixed_dimension`](verification/formal/Unified/KnownBound.lean#L41) · [`fixed_generic`](verification/formal/Unified/KnownBound.lean#L49)

<a id="sec-31"></a>

## 31  A lower bound even for a known generator

<a id="thm-57"></a>

> **Theorem 57. A generator defeating every schedule.** For each $d\ge2$ one fixed generator has the following property. For every $1\le m\le d(d-1)$ and every tuple of $m$ times, some nonrigid solution has a common valid reading there. The solution can be positive definite everywhere.

<a id="thm-58"></a>

> **Theorem 58. Adding velocities.** If $1\le m$ and $2m\le d(d-1)$, then for every tuple the matrices and velocities of a rigid reference can also be matched as in Theorem 52 within dimension $d$.

#### Choosing the frequencies

Number the indices $0,\ldots,d-1$ and set

<a id="eq-280"></a>

$$
\omega_j=j\sqrt2+j^2,\qquad \nu_{ij}=\omega_i-\omega_j. \tag{280}
$$

Equality of two off-diagonal gaps forces equality of the index differences and of the differences of squares by irrationality of $\sqrt2$. Dividing by the nonzero difference gives equality of the sums, hence of the ordered pairs.

**[Lean 4](verification/PROOFS.md#sec-31)**　[`Paper.T57`](verification/formal/Unified/PaperBounds.lean#L16) · [`Paper.T58`](verification/formal/Unified/PaperBounds.lean#L22) · [`lower`](verification/formal/Unified/SamplingLowerBound.lean#L57) · [`all_fail`](verification/formal/Unified/SamplingLowerBound.lean#L36) · [`joint_fail`](verification/formal/Unified/SamplingLowerBound.lean#L45)

<a id="sec-31-1"></a>

### 31.1  Retaining a nonzero real signal

Conjugate a Hermitian matrix $X$ by diagonal unitaries. Write $D$ for the real-linear velocity operator and $\phi(Y)=\operatorname{Re}\sum_{i,j}Y_{ij}$. Put

<a id="eq-281"></a>

$$
(R_t X)_{ij}=e^{\mathrm i t\nu_{ij}}X_{ij},\qquad (DY)_{ij}=\mathrm i\nu_{ij}Y_{ij}. \tag{281}
$$

<a id="eq-282"></a>

$$
z(t)=\phi(R_t X)+w,\qquad z'(t)=\phi(DR_t X). \tag{282}
$$

The unknown pair $(X,w)$ has $d^2+1$ real degrees of freedom. Set the diagonal of $X$ to zero and impose zero values of $z$ at $m$ times and of its derivative at $k$ times. These are $d+m+k$ homogeneous real linear constraints. A nonzero solution exists whenever this count is at most $d^2$.

If $z$ vanished identically, independence of distinct complex characters of the real additive group would force every off-diagonal coefficient to vanish by (280). This gives $X=0$ and then $w=0$, a contradiction.

**[Lean 4](verification/PROOFS.md#sec-31-1)**　[`Lower.coefficient`](verification/formal/Unified/WaveCoefficients.lean#L53) · [`spin_follows`](verification/formal/Unified/DiagonalFlow.lean#L54) · [`amplitude_zero`](verification/formal/Unified/OffDiagonalSignal.lean#L33) · [`invisible`](verification/formal/Unified/Undersampling.lean#L45)

<a id="sec-31-2"></a>

### 31.2  Constructing the common generator

Fix two different indices. Let $B$ be diagonal with entries $1,-1$ at those indices and zero elsewhere. For the data just chosen take $C$ sufficiently large and write $\sigma=(Cd)^{-1}$. Set

<a id="eq-283"></a>

$$
Y(t)=\sigma(CI+R_tX),\qquad A(t)=Y(t)+\sigma z(t)B. \tag{283}
$$

Take $rI+X\succeq0$ and use unitary invariance of positivity. The signal is bounded, so $C>r+\sup_t|z(t)|$ guarantees positive definiteness. The zero diagonal and $\operatorname{Tr} B=0$ give normalization. Since $DI=DB=0$ we have

<a id="eq-284"></a>

$$
A'=L(A),\qquad L(W)=DW+\phi(DW)B. \tag{284}
$$

At $z=0$ we have $A=Y$, and imposing $z'=0$ matches velocities too. The reference $Y$ is isospectral and $\operatorname{Tr}(YB)=0$ gives

<a id="eq-285"></a>

$$
\operatorname{Tr}(A^2)-\operatorname{Tr}(Y^2)=2\sigma^2 z^2. \tag{285}
$$

The signal vanishes at the samples and is nonzero elsewhere. Taking $k=0$ or $k=m$ proves Theorems 57 and 58 respectively.

**[Lean 4](verification/PROOFS.md#sec-31-2)**　[`orbit_ode`](verification/formal/Unified/SignalOrbit.lean#L48) · [`reference_rigid`](verification/formal/Unified/SignalStates.lean#L54) · [`safe`](verification/formal/Unified/SignalStates.lean#L31) · [`excess`](verification/formal/Unified/SignalPurity.lean#L21) · [`not_rigid`](verification/formal/Unified/SignalPurity.lean#L35)

<a id="sec-31-3"></a>

### 31.3  Preliminary bounds for a given generator

Call a positive integer $m$ adequate if for each known generator and any $m$ prescribed nonempty open sets one can choose a time in each so that common valid readings force rigidity for that generator. Let $m_d$ be the least such integer.

<a id="thm-59"></a>

> **Theorem 59. Bounds on the minimum.** For $d\ge2$ this least integer exists and satisfies the bounds below.

<a id="eq-286"></a>

$$
d(d-1)+1\le m_d\le d^2+1. \tag{286}
$$

Theorem 57 gives the lower bound directly. Density of effective tuples in Theorem 56 gives the upper bound. Well-ordering gives the minimum. In §35 an open set of counterexamples proves that this minimum equals the upper endpoint.

#### Example in dimension three

One generator can defeat all six-time schedules. Theorem 68 gives a whole open box of failures even at nine times. Ten times can always be selected successfully. For selection before learning the generator, Theorem 55 gives a sufficient count of seventy-four.

**[Lean 4](verification/PROOFS.md#sec-31-3)**　[`Paper.T59`](verification/formal/Unified/PaperBounds.lean#L34) · [`adequate`](verification/formal/Unified/ScheduleBounds.lean#L44) · [`Incidence.necessary`](verification/formal/Unified/ScheduleBounds.lean#L49) · [`bracket`](verification/formal/Unified/ScheduleBounds.lean#L57) · [`Paper.T69`](verification/formal/Unified/PaperCritical.lean#L31)

<a id="sec-31-4"></a>

### 31.4  Determination without finite accumulation

<a id="thm-60"></a>

> **Theorem 60. Unbounded sampling.** Prescribe a nonempty open set $U_j$ for each natural number $j$. Times $t_j\in U_j$ exist such that common valid entropy readings there force rigidity in every finite dimension for every fixed generator. In particular an unbounded determining set with no real cluster point exists.

Use a pairing of natural numbers to allocate indices to dimensions $d=1,2,\ldots$. Reserve the following number of distinct indices for dimension $d$.

<a id="eq-287"></a>

$$
N_d=1+\max(4d^2,d^4). \tag{287}
$$

Choose each block using §30.2 and density. Any finite index set can be relabelled to fit a block, so that block alone suffices. With $U_j=(j,\infty)$ every bounded interval contains only finitely many selected times.

Conversely $2\pi\mathbb Z$ has no real cluster point either, yet has only one phase and admits the example of §27.1. Beyond bounded intervals neither infinitude nor the presence of a real cluster point fully characterizes determination.

**[Lean 4](verification/PROOFS.md#sec-31-4)**　[`Paper.T60`](verification/formal/Unified/PaperBounds.lean#L39) · [`select_in`](verification/formal/Unified/SparseSchedule.lean#L27) · [`escape`](verification/formal/Unified/SparseSchedule.lean#L55) · [`sparse`](verification/formal/Unified/SparseSchedule.lean#L70) · [`bad_transfer`](verification/formal/Unified/ChangeBasis.lean#L87) · [`phases_counter`](verification/formal/Unified/FiniteSchedule.lean#L32)

<a id="sec-32"></a>

## 32  An exact criterion with reading errors

Let $S\subseteq J$. Assume validity at the samples but allow the deficit to differ from the same $c$ by at most $\varepsilon(t)\ge0$ bits. Write

<a id="eq-288"></a>

$$
R_\varepsilon(t)\iff A(t)\in\mathcal D_d,\quad |E(A(t))-c|\le\varepsilon(t). \tag{288}
$$

Define $\mathcal C(S,\varepsilon,a)$ by requiring that for every $n\in\mathbb N$ and every $\rho>0$ there is $t\in S$ such that

<a id="eq-289"></a>

$$
0<|t-a|<\rho,\qquad \varepsilon(t)\le|t-a|^n. \tag{289}
$$

<a id="thm-61"></a>

> **Theorem 61. Contact to arbitrary order.** For an interval solution, assume (288) on $S$ and the condition above at some $a$. The unique global solution extending it is everywhere valid and isospectral with reading exactly $c$.

Equivalently take one sequence $t_n\in S$ satisfying (289) with $\rho=1/(n+1)$. Conversely for any prescribed order and radius choose a sufficiently large index. At distance below one, increasing the exponent decreases the bound.

**[Lean 4](verification/PROOFS.md#sec-32)**　[`Paper.T61`](verification/formal/Unified/PaperTolerance.lean#L16) · [`Paper.T61_sequence`](verification/formal/Unified/PaperTolerance.lean#L21) · [`sequence_iff`](verification/formal/Unified/ToleranceSequence.lean#L21) · [`exact_window`](verification/formal/Unified/ExactContact.lean#L51)

<a id="sec-32-1"></a>

### 32.1  Even approximation to the logarithm is impossible

Let $F,G$ be analytic at $a$. Suppose that for every $n$ there are points in arbitrarily small punctured neighborhoods satisfying

<a id="eq-290"></a>

$$
\left|F(t)-G(t)\ln|t-a|\right|\le |t-a|^n. \tag{290}
$$

Then both germs vanish. Indeed, factoring the leading term of a nonzero analytic germ $G$ gives $|G(t)|>|t-a|^q$ in a sufficiently small punctured neighborhood, with $q$ one above its order. Take $n=q+1$ to obtain

<a id="eq-291"></a>

$$
\left|\frac{F(t)}{G(t)}-\ln|t-a|\right|\le |t-a|. \tag{291}
$$

Along these points the meromorphic quotient times $t-a$ tends to zero, excluding any pole. Yet the quotient tends to minus infinity, a contradiction. Thus $G$ vanishes as a germ. The same power lower bound rules out nonzero $F$.

Apply this to $F=C-U,G=V$ of §22.1. Conversion of the error multiplies it by $\ln2<1$. The logarithmic sum is now exact throughout a punctured neighborhood. Valid samples there give exact readings, so the accumulation form of Theorem 39 applies.

**[Lean 4](verification/PROOFS.md#sec-32-1)**　[`minimum_power`](verification/formal/Unified/NearLog.lean#L19) · [`no_near_log`](verification/formal/Unified/NearLog.lean#L32) · [`flat_log`](verification/formal/Unified/FlatLog.lean#L19) · [`flat_sum`](verification/formal/Unified/FlatSamples.lean#L37) · [`exact_hits`](verification/formal/Unified/ExactContact.lean#L19)

<a id="sec-32-2"></a>

### 32.2  Necessity for bounded sampling

<a id="thm-62"></a>

> **Theorem 62. Exact tolerance criterion.** Let $J$ be nondegenerate and $S\subseteq J$ bounded, with nonnegative errors on $S$. Condition (288) forces validity and isospectrality on $J$ for solutions of all finite-dimensional fixed equations exactly when there exists $a$ satisfying all quantifiers of (289).

The criterion is unchanged for paths of locally finite translation rank. It also holds if we require only constant entropy on $J$ for globally positive definite solutions. Sufficiency follows from Theorem 61 and §25. For necessity suppose no $a$ satisfies the condition.

#### From pointwise failure to a finite cover

For each $a$ there is a neighborhood and an exponent $k$ such that every sample in it distinct from $a$ satisfies $\varepsilon(t)>|t-a|^k$. Compactness of $\overline S$ gives a finite subcover. Add $0$ to the centers $T$ to ensure nonemptiness. Let $N$ be the sum of the selected exponents. Each sample then satisfies

<a id="eq-292"></a>

$$
\exists a\in T,\quad t=a\ \lor\ \exists k\le N,\ |t-a|^k\le\varepsilon(t). \tag{292}
$$

**[Lean 4](verification/PROOFS.md#sec-32-2)**　[`Paper.T62`](verification/formal/Unified/PaperTolerance.lean#L24) · [`criterion_on`](verification/formal/Unified/ToleranceCriterion.lean#L67) · [`Tolerance.sufficient`](verification/formal/Unified/ToleranceCriterion.lean#L49) · [`Tolerance.necessary`](verification/formal/Unified/ToleranceCriterion.lean#L57) · [`power_cover`](verification/formal/Unified/ToleranceCover.lean#L26)

<a id="sec-32-3"></a>

### 32.3  A nonconstant amplitude within tolerance

Use the finitely many centers from (292) to form a polynomial. With $u(t)=e^{it}$ put

<a id="eq-293"></a>

$$
q(Z)=\prod_{a\in T}\frac{Z-u(a)}{2},\qquad p=q^{N+1}. \tag{293}
$$

Each factor has modulus at most one and a chord is no longer than its arc. Thus for every $a\in T$,

<a id="eq-294"></a>

$$
|q(u(t))|\le \min(1,|t-a|). \tag{294}
$$

The polynomial $p$ vanishes at the centers. For other samples take $a,k$ from (292). First reduce the exponent and then compare with the distance to obtain

<a id="eq-295"></a>

$$
|p(u(t))|\le |q(u(t))|^k\le |t-a|^k\le\varepsilon(t). \tag{295}
$$

Finitely many phases cannot cover the circle, so a nonzero value also occurs. Normalization as in (252) gives a linear observation $h(t)$ of finitely many harmonics. We have $|h|\le1$ on the line and $|h|\le\varepsilon$ on $S$, with both zero and nonzero values attained.

**[Lean 4](verification/PROOFS.md#sec-32-3)**　[`chord_time`](verification/formal/Unified/ChordMinorant.lean#L38) · [`chord_factor`](verification/formal/Unified/ChordMinorant.lean#L48) · [`minorant`](verification/formal/Unified/SmallClock.lean#L18) · [`small_clock`](verification/formal/Unified/SmallClock.lean#L37)

<a id="sec-32-4"></a>

### 32.4  From amplitude control to entropy control

Take $z=(s,1,\ldots,1)$ in (253) and denote the matrix by $P(s)$. It is analytic in $s$ and a positive definite state for $|s|\le1$. By §19 the analytic labels are strictly positive near zero, so $D(s)=E(P(s))$ is analytic at zero.

Thus for some $K,r>0$ we have $|D(s)-D(0)|\le K|s|$ for $|s|<r$. Choose $0<\delta\le1$ with $\delta<r$ and $K\delta\le1$.

<a id="eq-296"></a>

$$
|D(\delta y)-D(0)|\le y\qquad (0\le y\le1). \tag{296}
$$

Use the equation of §27.2 with extra coordinate $\delta h(t)$. Removing coordinate phases gives unitary similarity to $P(\delta|h(t)|)$. Hence (288) holds at every sample with $c=D(0)$. But (256) shows a change of purity. This globally positive definite solution fails constant entropy on every nondegenerate interval, proving Theorem 62.

**[Lean 4](verification/PROOFS.md#sec-32-4)**　[`proxy`](verification/formal/Unified/PositiveReading.lean#L19) · [`attenuate`](verification/formal/Unified/PositiveReading.lean#L45) · [`gain_control`](verification/formal/Unified/AmplitudeLine.lean#L43) · [`phase_control`](verification/formal/Unified/ToleranceWitness.lean#L21) · [`attenuated_orbit`](verification/formal/Unified/ToleranceWitness.lean#L33) · [`Tolerance.counter`](verification/formal/Unified/ToleranceWitness.lean#L54)

<a id="sec-33"></a>

## 33  Allowing errors in the measured matrix

Measure matrix error by the Hilbert–Schmidt norm, with $\|Z\|_2^2=\sum_{i,j}|Z_{ij}|^2$. The following bound includes rank-deficient states.

<a id="thm-63"></a>

> **Theorem 63. Continuity bound for the deficit.** If $X,Y\in\mathcal D_d$ and $\|X-Y\|_2\le\delta$ with $\delta\ge0$, then the following bound holds.

<a id="eq-297"></a>

$$
|E(X)-E(Y)|\le C_d\sqrt\delta,\qquad C_d=\frac{3d^{3/4}}{\ln2}. \tag{297}
$$

#### A scalar estimate near zero

Put $\phi(x)=x\ln x$ with $\phi(0)=0$. Let $0\le y\le x\le1$ and $q=x-y>0$. Write the difference as $q\ln x+y(\ln x-\ln y)$, taking the second term as zero at $y=0$. By $\ln z\le z-1$ that term lies between zero and $q$.

The first term has modulus at most $-q\ln q$. Applying the same logarithm inequality to $1/\sqrt q$ gives $-q\ln q\le2\sqrt q$. Symmetry and the equality case give

<a id="eq-298"></a>

$$
|\phi(x)-\phi(y)|\le3\sqrt{|x-y|}\quad(0\le x,y\le1). \tag{298}
$$

**[Lean 4](verification/PROOFS.md#sec-33)**　[`Paper.T63`](verification/formal/Unified/PaperTolerance.lean#L31) · [`scalar`](verification/formal/Unified/EntropyModulus.lean#L54) · [`comparison`](verification/formal/Unified/StateModulus.lean#L23) · [`distance_formula`](verification/formal/Unified/SpectralDistance.lean#L42) · [`square_root_average`](verification/formal/Unified/OverlapAverage.lean#L36)

<a id="sec-33-1"></a>

### 33.1  Comparing spectra by overlaps of eigenbases

Take unitary eigenbasis matrices $U,V$ of $X,Y$ with eigenvalues $x_i,y_j$. Let $w_{ij}=|(U^*V)_{ij}|^2$. Unitarity gives row and column sums one. Multiply the difference on the left by $U^*$ and on the right by $V$ to obtain

<a id="eq-299"></a>

$$
\|X-Y\|_2^2=\sum_{i,j} w_{ij}(x_i-y_j)^2. \tag{299}
$$

Write $\Delta_{ij}=|x_i-y_j|$. Total weight is $d$. Two applications of Cauchy–Schwarz give

<a id="eq-300"></a>

$$
\sum_{ij}w_{ij}\Delta_{ij}\le\sqrt d\,\delta,\qquad\sum_{ij}w_{ij}\sqrt{\Delta_{ij}}\le d^{3/4}\sqrt\delta. \tag{300}
$$

For states $x_i,y_j\in[0,1]$. Use the row and column sums to rewrite the difference of the two spectral sums. Apply (298) and the last bounds and divide by $\ln2$ to get (297).

#### The remaining positivity issue

A measured state may be close to a solution whose validity has yet to be proved. Applying Theorem 63 to the two matrices requires a further step.

**[Lean 4](verification/PROOFS.md#sec-33-1)**　[`weight_row`](verification/formal/Unified/MatrixDistance.lean#L44) · [`weight_column`](verification/formal/Unified/MatrixDistance.lean#L52) · [`distance_formula`](verification/formal/Unified/SpectralDistance.lean#L42) · [`Nearby.discrepancy`](verification/formal/Unified/OverlapAverage.lean#L28) · [`comparison`](verification/formal/Unified/StateModulus.lean#L23)

<a id="sec-33-2"></a>

### 33.2  When validity of the true samples is unknown

At each $t\in S$ require only one state $Y_t$ satisfying both error bounds. Let $\eta,\varepsilon$ be nonnegative on $S$ and write $\tau=\max(\eta,\varepsilon)$ pointwise.

<a id="eq-301"></a>

$$
\|A(t)-Y_t\|_2\le\eta(t),\qquad |E(Y_t)-c|\le\varepsilon(t). \tag{301}
$$

<a id="thm-64"></a>

> **Theorem 64. Observations by nearby states.** Suppose $S\subseteq J$ and $\mathcal C(S,\tau,a)$ holds. Given (301) on $S$, the unique global extension of an interval solution is valid, isospectral and has reading $c$ everywhere. The same conclusion holds for outputs of locally finite translation rank.

Take the global analytic extension $B$. If a real linear functional $b$ equals $w$ on states, the modulus of $b(B(t))-w$ at samples is at most a constant times $\tau(t)$. By (289) and the power lower bound for nonzero analytic germs, this function vanishes as a germ at $a$ and hence everywhere.

Apply this to the real trace and real coordinates of $B-B^*$ to get Hermiticity and trace one on the line.

**[Lean 4](verification/PROOFS.md#sec-33-2)**　[`Paper.T64`](verification/formal/Unified/PaperTolerance.lean#L36) · [`Paper.T64_hidden`](verification/formal/Unified/PaperTolerance.lean#L44) · [`Paper.T64_profile`](verification/formal/Unified/PaperTolerance.lean#L50) · [`linear_value`](verification/formal/Unified/ApproximateStates.lean#L37) · [`Nearby.affine`](verification/formal/Unified/ApproximateStates.lean#L57) · [`realized`](verification/formal/Unified/NearbyReadings.lean#L17)

<a id="sec-33-3"></a>

### 33.3  Excluding negative branches using the error bound

Choose analytic eigenvalue labels $u_i$ for $B$ near $a$. If $u_i(t)<0$ at a sample, write $y_j$ for the eigenvalues of $Y_t$. From (299) and $\sum_j w_{ij}=1$ we get

<a id="eq-302"></a>

$$
|u_i(t)|^2\le\sum_j w_{ij}(u_i(t)-y_j)^2\le\tau(t)^2. \tag{302}
$$

Finitely many nonzero germs admit a common power lower bound. In a smaller punctured neighborhood every nonzero branch value has modulus strictly above $|t-a|^k$ for some common $k$. Samples with $\tau(t)\le|t-a|^k$ are therefore valid. Restricting to valid samples preserves (289) by increasing the requested order to at least $k$.

We can now apply Theorem 63 to obtain

<a id="eq-303"></a>

$$
|E(B(t))-c|\le C_d\sqrt{\tau(t)}+\tau(t). \tag{303}
$$

The right side still satisfies (289), using order $2n+2$. Theorem 61 and its output version apply. For an analytic reading profile the same steps and Theorem 40 still recover validity, exact readings and constant rank.

**[Lean 4](verification/PROOFS.md#sec-33-3)**　[`negative`](verification/formal/Unified/NegativeCost.lean#L16) · [`power_gap`](verification/formal/Unified/NegativeCost.lean#L39) · [`Nearby.shrink`](verification/formal/Unified/SmallBudgets.lean#L31) · [`Nearby.transfer`](verification/formal/Unified/NearbyReadings.lean#L35) · [`near_hits`](verification/formal/Unified/NearbyReadings.lean#L42)

<a id="sec-34"></a>

## 34  Both errors must be controlled at common samples

Throughout this section let $J$ be nondegenerate and $S\subseteq J$ bounded, with both tolerances nonnegative on $S$. Determination means that (301) forces validity and isospectrality for every finite-dimensional interval solution.

<a id="thm-65"></a>

> **Theorem 65. Joint errors.** Determination is equivalent to existence of one point $a$ satisfying $\mathcal C(S,\max(\eta,\varepsilon),a)$. The equivalence persists with locally finite translation rank in place of interval dynamics.

Sufficiency is Theorem 64. If the condition fails, apply §§32.3–32.4 with $\tau$ to obtain a globally positive definite nonrigid solution $A$ and a rigid reference $B$. They differ only in the extra coordinate $\delta h(t)$. At the samples we have

<a id="eq-304"></a>

$$
\|A-B\|_2^2=2\sigma^2|\delta h|^2\le\tau^2,\qquad |E(A)-c|\le\tau. \tag{304}
$$

If $\eta(t)\ge\varepsilon(t)$ use $Y_t=B(t)$, with zero reading error. Otherwise use $Y_t=A(t)$, with zero matrix error. Thus (301) holds at every sample while the actual solution is nonrigid.

**[Lean 4](verification/PROOFS.md#sec-34)**　[`Paper.T65`](verification/formal/Unified/PaperNearby.lean#L15) · [`Paper.T65_pair`](verification/formal/Unified/PaperNearby.lean#L21) · [`Nearby.sharp`](verification/formal/Unified/JointCriterion.lean#L46) · [`Nearby.obstruction`](verification/formal/Unified/JointObstruction.lean#L27) · [`choose_witness`](verification/formal/Unified/JointBudget.lean#L29)

<a id="sec-34-1"></a>

### 34.1  An equivalent real polynomial test

<a id="thm-66"></a>

> **Theorem 66. Polynomial test.** Under the hypotheses of this section determination is equivalent to the implication below. Replacing real polynomials by real analytic functions on the line gives another equivalent condition.

<a id="eq-305"></a>

$$
\forall p\in\mathbb R[t],\quad (\forall t\in S,\ |p(t)|\le\tau(t))\ \Longrightarrow\ p=0. \tag{305}
$$

With a common cluster point as in (289), the lower power bound contradicts a nonzero germ of any analytic function satisfying the error bound. It vanishes nearby and hence everywhere. In particular a real polynomial vanishing as a function is the zero polynomial.

Conversely take $T,N$ from (292). Choose $R\ge1$ with $|t-a|\le R$ for all $t\in S,a\in T$. Construct the nonzero real polynomial

<a id="eq-306"></a>

$$
p(t)=\left(\prod_{a\in T}\frac{t-a}{R}\right)^{N+1}. \tag{306}
$$

The product has modulus at most one and at most each $|t-a|$. Repeating (295) gives $|p(t)|\le\tau(t)$, contradicting (305).

**[Lean 4](verification/PROOFS.md#sec-34-1)**　[`Paper.T66`](verification/formal/Unified/PaperNearby.lean#L26) · [`polynomial_test`](verification/formal/Unified/PolynomialTolerance.lean#L24) · [`analytic_test`](verification/formal/Unified/PolynomialTolerance.lean#L49) · [`poly_bound`](verification/formal/Unified/MinorantPolynomial.lean#L38) · [`poly_nonzero`](verification/formal/Unified/MinorantPolynomial.lean#L24)

<a id="sec-34-2"></a>

### 34.2  Analytic and strictly positive tolerances

<a id="thm-67"></a>

> **Theorem 67. Regularity of the tolerances.** If both tolerances are analytic at every point of $\overline S$, determination is equivalent to having infinitely many samples with both errors zero.

At a cluster point from Theorem 65 both error germs must vanish, since any nonzero germ has a power lower bound. Hence both vanish on a common neighborhood. Conversely an infinite bounded set has a real cluster point.

#### Two boundary cases

If some $K>0$, natural number $m$ and real $b$ satisfy

<a id="eq-307"></a>

$$
\tau(t)\ge K|t-b|^m\qquad(t\in S), \tag{307}
$$

then $K(t-b)^m$ violates (305). Yet for every infinite bounded set choose a cluster point $a$ and use the following strictly positive function for both errors.

<a id="eq-308"></a>

$$
\varepsilon(t)=\begin{cases}\exp(-1/|t-a|)&t\ne a,\\1&t=a.\end{cases} \tag{308}
$$

Since $s^n e^{-s}\to0$ as $s\to+\infty$, (289) holds. This example is discontinuous at $a$, consistent with Theorem 67.

**[Lean 4](verification/PROOFS.md#sec-34-2)**　[`Paper.T67`](verification/formal/Unified/PaperNearby.lean#L34) · [`Paper.T67_positive`](verification/formal/Unified/PaperNearby.lean#L40) · [`Paper.T67_power`](verification/formal/Unified/PaperNearby.lean#L47) · [`analytic_zeros`](verification/formal/Unified/AnalyticTolerance.lean#L40) · [`rapid_small`](verification/formal/Unified/RapidTolerance.lean#L23)

<a id="sec-35"></a>

## 35  Exact counts for a given generator

We return to §31.3. Fix the dimension $d$ and the real-linear generator $L$. After the times have been chosen, both the initial state and the common level $c$ may vary. A successful tuple must work for every such choice.

#### When sampling fails

Let $\mathcal B_L^m$ contain the labelled tuples hit at one common valid level by some nonrigid global solution. The equation is the only condition imposed at every real time.

<a id="eq-309"></a>

$$
\mathcal B_L^m=\{\tau\in\mathbb R^m:\exists A,c,\ \dot A=LA,\ \neg\operatorname{Rigid}(A),\ \forall j\,R(A(\tau_j),c)\}. \tag{309}
$$

<a id="thm-68"></a>

> **Theorem 68. An open set of counterexamples.** Let $d\ge2$ and $a<b$. There is one $L$ such that for every $1\le m\le d^2$ there are nonempty open sets $U_j\subseteq(a,b)$ with the following property. Each $\tau\in\prod_j U_j$ admits a solution of (203) and a level as below.

<a id="eq-310"></a>

$$
A(s)\in\mathcal D_d,\quad A(s)\succ0\quad(a\le s\le b),\qquad R(A(\tau_j),c)\quad(\forall j). \tag{310}
$$

<a id="eq-311"></a>

$$
\#\{s\in[a,b]:R(A(s),r)\}<\infty\qquad(r\in\mathbb R). \tag{311}
$$

These counterexamples survive full rank and validity throughout the interval. We state the counts before constructing the open set.

**[Lean 4](verification/PROOFS.md#sec-35)**　[`Paper.T68`](verification/formal/Unified/PaperCritical.lean#L17) · [`Paper.T69`](verification/formal/Unified/PaperCritical.lean#L31) · [`Paper.T70`](verification/formal/Unified/PaperCritical.lean#L40) · [`critical_windows`](verification/formal/Unified/CriticalWindows.lean#L45) · [`window`](verification/formal/Unified/CriticalWindows.lean#L87)

<a id="sec-35-1"></a>

### 35.1  Two sampling requirements, one threshold

<a id="thm-69"></a>

> **Theorem 69. Exact threshold.** Let $d\ge1$. Write $\mathcal A_d(m)$ for adequacy in §31.3. The following conditions are equivalent. Nullity is required separately for each $L$.

<a id="eq-312"></a>

$$
\mathcal A_d(m)\ \Longleftrightarrow\ (\forall L,\ |\mathcal B_L^m|=0)\ \Longleftrightarrow\ m>d^2. \tag{312}
$$

<a id="eq-313"></a>

$$
m_d=d^2+1. \tag{313}
$$

#### Validity given throughout the window

<a id="thm-70"></a>

> **Theorem 70. Positive definite window.** Let $d\ge2$ and $a<b$. Restrict to continuous, positive definite, trace-one Hermitian curves on $[a,b]$ satisfying (203) in the interior. The following guarantee holds if and only if $m>d^2$. For every $L$ and every family of nonempty open sets $U_j\subseteq(a,b)$ there exists a tuple $\tau_j\in U_j$ such that for every such solution agreement at the selected times forces the same reading throughout the window.

The order is $\forall L\;\forall(U_j)\;\exists\tau\;\forall A\;\forall c$. Times may depend on $L$ and must work simultaneously for all initial values and levels.

Theorem 39 then gives isospectrality. The same threshold holds for semidefinite states even with a unique global isospectral extension required, as shown in §35.11. In dimension one a valid curve is identically the scalar one.

For $d=3$ the exact count is ten. Choosing times before learning $L$ is the distinct problem of Theorem 55, for which 74 is a sufficient bound.

**[Lean 4](verification/PROOFS.md#sec-35-1)**　[`Paper.T59`](verification/formal/Unified/PaperBounds.lean#L34) · [`Paper.T69`](verification/formal/Unified/PaperCritical.lean#L31) · [`Paper.T69_minimum`](verification/formal/Unified/PaperCritical.lean#L36) · [`Paper.T70`](verification/formal/Unified/PaperCritical.lean#L40) · [`Paper.T70_one`](verification/formal/Unified/PaperCritical.lean#L44)

<a id="sec-35-2"></a>

### 35.2  An entropy chart at the mixed state

We prove Theorem 68. Write $\Omega=I_d/d$ and identify the real space $V$ of traceless Hermitian matrices with the coordinates used in (279). Its dimension is $d^2-1$. We need an analytic function $H$ on a neighbourhood of zero in $V$.

<a id="eq-314"></a>

$$
H(X)=E(\Omega+X)=\frac{\operatorname{Re}\operatorname{Tr}((\Omega+X)\log(I_d+dX))}{\ln 2}. \tag{314}
$$

#### Analyticity at a repeated eigenvalue

Regard the full matrix algebra as a real space. The derivative of the exponential at zero is the identity, so it has a real analytic inverse $g$ near the identity matrix. For Hermitian $Z$, the exponentials of $g(Z)^*$ and $g(Z)$ coincide. Shrink the neighbourhood so both lie in the injectivity domain. Then $g(Z)$ is Hermitian.

Set $Y=g(I_d+dX)$ and denote its eigenvalues by $q_i$. The same unitary diagonalizes $\Omega+X$, giving

<a id="eq-315"></a>

$$
p_i=d^{-1}e^{q_i}>0,\qquad \sum_i p_i=1,\qquad \ln d+\sum_i p_i\ln p_i=\sum_i p_i q_i. \tag{315}
$$

This proves (314). Trace and multiplication preserve analyticity. We never differentiate a sorted eigenvalue list.

**[Lean 4](verification/PROOFS.md#sec-35-2)**　[`SharpSamples.local_log`](verification/formal/Unified/EntropyChart.lean#L21) · [`SharpSamples.normalized`](verification/formal/Unified/EntropyChart.lean#L115) · [`chart`](verification/formal/Unified/EntropyChart.lean#L167) · [`full_rank`](verification/formal/Unified/SamplingWindow.lean#L22)

<a id="sec-35-3"></a>

### 35.3  A plane and a regular radius

Choose distinct indices $a_0,b_0$. Using matrix units $e_{ij}$, take the following elements of $V$.

<a id="eq-316"></a>

$$
U=e_{a_0 b_0}+e_{b_0 a_0},\qquad W=i(e_{a_0 b_0}-e_{b_0 a_0}). \tag{316}
$$

A diagonal unitary changes the selected entry by any phase and the opposite entry by the conjugate phase. Put $h(r)=H(rU)$. Whenever both inputs are in the chart,

<a id="eq-317"></a>

$$
H(xU+yW)=h(r),\qquad r=(x^2+y^2)^{1/2}>0. \tag{317}
$$

#### Choosing a nonzero derivative

We have $h(0)=0$ and $h(s)\ne0$ for small $s>0$, since otherwise uniqueness of the mixed state gives $sU=0$. The mean value theorem gives arbitrarily small $r>0$ with $h'(r)\ne0$. Differentiate along straight lines at points of that circle.

<a id="eq-318"></a>

$$
DH_{xU+yW}(uU+vW)=\frac{xu+yv}{r}\,h'(r). \tag{318}
$$

**[Lean 4](verification/PROOFS.md#sec-35-3)**　[`turn`](verification/formal/Unified/CoherencePlane.lean#L87) · [`phase`](verification/formal/Unified/CoherencePlane.lean#L118) · [`radius`](verification/formal/Unified/RadialFrame.lean#L39) · [`SharpSamples.radial`](verification/formal/Unified/RadialFrame.lean#L73) · [`polar`](verification/formal/Unified/RadialFrame.lean#L79)

<a id="sec-35-4"></a>

### 35.4  Three phases at the same level

We need repeated hits at one level with distinct responses to changes in the initial value. Take an ellipse with displaced centre in our plane. Put $\delta=r/5$ and set

<a id="eq-319"></a>

$$
(C,P,Q)=\delta(3W,4U,2W),\quad X_0(t)=C+P\cos t+Q\sin t. \tag{319}
$$

First require $r$ to be sufficiently small. Replace sine and cosine in (319) by any pair in the compact square $[-1,1]^2$. The resulting matrix tends to zero uniformly as $r\to0$. Hence the entire ellipse and a neighbourhood lie in the chart with positive definite states. Select a regular radius this small as above. Put $c_0=h(r)$.

<a id="eq-320"></a>

$$
H(C+P)=H(C+Q)=H(C-P)=c_0,\quad k=\frac{r h'(r)}{25}\ne0. \tag{320}
$$

#### The three directional derivatives

For $Y=uP+vQ$, write $g(X)=DH_X(Y)$. Apply (318) in the order above.

<a id="eq-321"></a>

$$
(g(C+P),g(C+Q),g(C-P))=k(16u+6v,10v,-16u+6v). \tag{321}
$$

In particular, $X_0'(0)=Q$. The reading crosses $c_0$ with speed $6k\ne0$ at zero. This will exclude constant readings for nearby initial values.

**[Lean 4](verification/PROOFS.md#sec-35-4)**　[`full_frame`](verification/formal/Unified/SamplingWindow.lean#L56) · [`scaled_hit`](verification/formal/Unified/RadialFrame.lean#L134) · [`cross_reading`](verification/formal/Unified/SamplingDirections.lean#L102)

<a id="sec-35-5"></a>

### 35.5  Making the remaining directions visible

Let $n=d^2-3$, so $2+n=\dim V$. Write a point of $\mathbb R^2\times\mathbb R^n$ as $(u,v,z)$, indexing $z$ from $0$ to $n-1$. Write $\ell=DH_{C+P}$ for the differential at the first sampling phase. By (321), $\ell(P)=16k\ne0$.

#### Extend the basis and adjust it

The vectors $P,Q$ are independent. Choose a complement of their span and identify it linearly with $\mathbb R^n$. This gives a linear isomorphism $B$ satisfying

<a id="eq-322"></a>

$$
B(u,v,0)=uP+vQ. \tag{322}
$$

If $\ell$ annihilates a complementary direction, the first variation along it vanishes at every return. Add a suitable multiple of $P$ to each complementary vector by defining

<a id="eq-323"></a>

$$
D(u,v,z)=B(u,v,z)+\frac{\sum_j z_j-\ell(B(0,0,z))}{\ell(P)}\,P. \tag{323}
$$

This is a shear in $u$ before applying $B$. Subtracting the same linear term reverses the shear. Thus $D$ is invertible, with

<a id="eq-324"></a>

$$
D(u,v,0)=uP+vQ,\qquad \ell(D(0,0,z))=\sum_{j=0}^{n-1}z_j. \tag{324}
$$

For $d=2$ there is exactly one additional direction. Even in this smallest example it must enter the sampling equations.

**[Lean 4](verification/PROOFS.md#sec-35-5)**　[`pair_inj`](verification/formal/Unified/VisibleModes.lean#L27) · [`complement`](verification/formal/Unified/VisibleModes.lean#L33) · [`tilted`](verification/formal/Unified/VisibleModes.lean#L65)

<a id="sec-35-6"></a>

### 35.6  One generator for the whole family

Let $R_t$ denote the planar rotation through $t$ counterclockwise. For an initial parameter $w=(u,v,z)$, define

<a id="eq-325"></a>

$$
\lambda_j=\frac{\ln(j+2)}{2\pi},\qquad M_t w=(R_t(u,v),(e^{\lambda_j t}z_j)_j). \tag{325}
$$

<a id="eq-326"></a>

$$
Jw=(-v,u,(\lambda_j z_j)_j),\qquad \frac{d}{dt}M_t w=JM_t w. \tag{326}
$$

Put $A_*=\Omega+C$. View $D$ as an injection into the real space of all complex matrices and take a real-linear left inverse $G$. The following operator works for every initial value.

<a id="eq-327"></a>

$$
A_w(t)=A_*+D M_t w,\qquad L(X)=DJG\bigl(X-(\operatorname{Re}\operatorname{Tr} X)A_*\bigr). \tag{327}
$$

#### Checking the original equation

The image of $D$ is traceless and Hermitian. Thus $A_w(t)$ is Hermitian with trace one. Substitution into (327) cancels $A_*$. With $GD=I$ and $w_0=(1,0,0)$ we obtain

<a id="eq-328"></a>

$$
L(A_w(t))=DJM_t w=\dot A_w(t),\qquad A_{w_0}(t)=\Omega+X_0(t). \tag{328}
$$

All parameters give global solutions. The base solution is everywhere positive definite. Perturbations with growing coordinates need positivity only on a prescribed compact interval.

**[Lean 4](verification/PROOFS.md#sec-35-6)**　[`march_ode`](verification/formal/Unified/SampleEvolution.lean#L44) · [`follow_analytic`](verification/formal/Unified/SampleEvolution.lean#L81) · [`realize`](verification/formal/Unified/SampleEvolution.lean#L86)

<a id="sec-35-7"></a>

### 35.7  Separating the modes at full turns

Use $n+1$ full turns including time zero, and two further phases, giving $n+3=d^2$ distinct times. The initial value has $d^2-1$ real parameters and the common level supplies one more. At fixed times the system is square.

<a id="eq-329"></a>

$$
\tau^*=(0,2\pi,\ldots,2\pi n,\pi/2,\pi),\quad F_i(\tau,w,c)=H(C+DM_{\tau_i}w)-c. \tag{329}
$$

At $(\tau^*,w_0,c_0)$, equation (320) gives $F=0$. Suppose $(u,v,z,\gamma)$ lies in the kernel of the differential in $(w,c)$, with $\gamma$ the variation in the level. Differentiating each sampling equation gives

<a id="eq-330"></a>

$$
DH_{X_0(\tau_i^*)}\bigl(D M_{\tau_i^*}(u,v,z)\bigr)=\gamma. \tag{330}
$$

#### Subtract adjacent equations

At $2\pi q$ the plane returns to its starting position. Combining (321), (324) and (325) gives

<a id="eq-331"></a>

$$
k(16u+6v)+\sum_{j=0}^{n-1}z_j(j+2)^q=\gamma\qquad(0\le q\le n). \tag{331}
$$

<a id="eq-332"></a>

$$
\sum_{j=0}^{n-1}(j+1)z_j(j+2)^q=0\qquad(0\le q<n). \tag{332}
$$

Equation (332) subtracts row $q$ from row $q+1$. The nodes $2,\ldots,n+1$ are distinct, so the Vandermonde matrix is invertible. Thus each $(j+1)z_j=0$ and $z=0$.

**[Lean 4](verification/PROOFS.md#sec-35-7)**　[`samples`](verification/formal/Unified/SamplingDirections.lean#L33) · [`row_return`](verification/formal/Unified/SamplingDirections.lean#L52) · [`SharpSamples.separate`](verification/formal/Unified/SampleEvolution.lean#L150) · [`SharpSamples.direction`](verification/formal/Unified/SamplingInverse.lean#L106)

<a id="sec-35-8"></a>

### 35.8  Inverting the critical system

The remaining perturbation is planar. Its coordinates at $0,\pi/2,\pi$ are $(u,v),(-v,u),(-u,-v)$, respectively. Inserting these coordinates into the corresponding components of (321) gives

<a id="eq-333"></a>

$$
k(16u+6v)=\gamma,\qquad 10ku=\gamma,\qquad k(16u-6v)=\gamma. \tag{333}
$$

Subtracting the last equation from the first gives $12kv=0$. The first two then give $6ku=0$. Since $k\ne0$, we obtain $u=v=\gamma=0$. The kernel is trivial and the dimensions agree, so $D_{(w,c)}F$ is invertible. Counting parameters alone would not prove this.

#### Moving all sampling times independently

Write $y=(w,c)$ and $y_0=(w_0,c_0)$. The map $F$ is real analytic near the base point. To handle times and parameters together, consider

<a id="eq-334"></a>

$$
\Psi(\tau,y)=(\tau,F(\tau,y)),\quad D\Psi(\xi,\eta)=(\xi,D_\tau F\,\xi+D_y F\,\eta). \tag{334}
$$

This triangular derivative is invertible. By the inverse function theorem the image of any neighbourhood $N$ of the base point contains a neighbourhood of $(\tau^*,0)$. Setting the second output to zero gives

<a id="eq-335"></a>

$$
\exists \varepsilon>0,\ \forall\tau\in B_\varepsilon(\tau^*),\ \exists y,\ (\tau,y)\in N,\quad F(\tau,y)=0. \tag{335}
$$

**[Lean 4](verification/PROOFS.md#sec-35-8)**　[`rows_separate`](verification/formal/Unified/SamplingDirections.lean#L66) · [`SharpSamples.nonsingular`](verification/formal/Unified/SamplingInverse.lean#L124) · [`line_test`](verification/formal/Unified/SamplingInverse.lean#L21) · [`vary`](verification/formal/Unified/SamplingInverse.lean#L43)

<a id="sec-35-9"></a>

### 35.9  Preserving positivity on a compact interval

Fix any compact $K\subset\mathbb R$. There are three requirements on $N$ in (335). First, the finitely many observations at the base point are inside the analytic chart. By continuity we can keep them there, so that $F=0$ gives a valid common reading.

#### From pointwise to uniform control

Second, the base state is positive definite at each $s\in K$. Positivity is open among Hermitian matrices and $(w,t)\mapsto A_w(t)$ is continuous. Choose product neighbourhoods of $w_0$ and $s$ preserving positivity. Cover $K$ by finitely many time neighbourhoods and intersect the corresponding initial neighbourhoods to obtain

<a id="eq-336"></a>

$$
\exists r>0,\ \forall w\in B_r(w_0),\ \forall s\in K,\quad A_w(s)\succ0,\quad \operatorname{Tr} A_w(s)=1. \tag{336}
$$

#### Excluding constant readings

Third, the nonzero derivative at zero gives a nearby $s_1$ where the base reading differs from that at zero. Both readings remain valid and distinct for nearby initial values. Thus

<a id="eq-337"></a>

$$
\exists r'>0,\ \forall w\in B_{r'}(w_0),\quad \neg\operatorname{Rigid}(A_w). \tag{337}
$$

Intersect the three neighbourhoods before applying (335). The generator is independent of $K$, while the permitted perturbations of the times can depend on $K$.

**[Lean 4](verification/PROOFS.md#sec-35-9)**　[`usable`](verification/formal/Unified/SamplingWindow.lean#L127) · [`open_failure`](verification/formal/Unified/SamplingDirections.lean#L126) · [`local_failure`](verification/formal/Unified/SamplingWindow.lean#L149) · [`bad_open`](verification/formal/Unified/SamplingWindow.lean#L165)

<a id="sec-35-10"></a>

### 35.10  Placing the schedule inside the window

Given $a<b$, take $s\in(a,b)$. There are only finitely many reference times, so we may fix $\rho>0$ large enough that

<a id="eq-338"></a>

$$
\phi(t)=\rho(t-s),\quad v_i=s+\tau_i^*/\rho\in(a,b)\quad(\forall i),\qquad K=\phi([a,b]). \tag{338}
$$

For each tuple $t$ near $v$, apply the preceding result to $(\phi(t_i))_i$ and this compact set $K$. Pull the resulting solution $A$ back to the original time variable.

<a id="eq-339"></a>

$$
B=A\circ\phi,\qquad \dot B=(\rho L)B,\qquad B(t_i)=A(\phi(t_i)). \tag{339}
$$

Surjectivity of $\phi$ preserves nonrigidity, and $B$ is positive definite throughout $[a,b]$. Shrinking the neighbourhood gives an open box $\prod_i U_i\subseteq(a,b)^{d^2}$. The generator $\rho L$ has been fixed before the times in the box are chosen.

#### Dropping times and restricting the path

Keep any $m\le d^2$ coordinates and fill the remaining positions with their centre values. Each shorter tuple now has a completion, and its solution satisfies all retained equations. By Theorem 41 each level has finitely many hits in $[a,b]$ and cannot cover $(a,b)$. Restriction to the interval proves Theorem 68.

**[Lean 4](verification/PROOFS.md#sec-35-10)**　[`fit_times`](verification/formal/Unified/SamplingClock.lean#L34) · [`retime`](verification/formal/Unified/SamplingClock.lean#L20) · [`failure_box`](verification/formal/Unified/CriticalWindows.lean#L20) · [`window`](verification/formal/Unified/CriticalWindows.lean#L87)

<a id="sec-35-11"></a>

### 35.11  Minimality and the almost-everywhere test

Let $d\ge2$. The construction of Theorem 68 gives both global nonrigid solutions and their positive definite restrictions. Hence for $1\le m\le d^2$ this generator satisfies

<a id="eq-340"></a>

$$
\varnothing\ne\prod_{j=1}^{m}U_j\subseteq\mathcal B_L^m,\qquad |\mathcal B_L^m|>0. \tag{340}
$$

Every choice inside the box fails, defeating both selection requirements. Theorem 70 asks only for the same reading throughout the given window, and even this is ruled out by (311).

#### Sufficiency for local solutions

Conversely, let $m>d^2$. For each given $L$, Theorem 56 gives

<a id="eq-341"></a>

$$
|\mathcal B_L^m|=0,\qquad (\prod_{j=1}^m U_j)\setminus\mathcal B_L^m\ne\varnothing. \tag{341}
$$

Choose such an effective tuple. Each local solution extends uniquely to the line and agrees at the samples. If the extension were nonrigid, (309) would put the tuple in the bad set. Rigidity gives a constant reading, and one sample fixes its value as $c$. Restricting back to the interval proves sufficiency in Theorem 70.

Both criteria thus hold exactly for $m\ge d^2+1$, proving Theorem 69 in these dimensions.

#### Admissible matrices on the window

More generally, require $A(s)\in P$ throughout the window, for any set $P$ containing all positive definite states. The threshold for forcing a unique global isospectral extension is unchanged. Sufficiency used validity only at samples. The counterexamples of Theorem 68 stay in $P$ throughout the window. Taking $P=\mathcal D_d$ allows zero eigenvalues.

**[Lean 4](verification/PROOFS.md#sec-35-11)**　[`sharp_volume`](verification/formal/Unified/CriticalWindows.lean#L125) · [`Paper.T70_extension`](verification/formal/Unified/PaperCritical.lean#L51) · [`Paper.T70_states`](verification/formal/Unified/PaperCritical.lean#L77) · [`fixed_window`](verification/formal/Unified/KnownBound.lean#L55)

<a id="sec-35-12"></a>

### 35.12  Dimension one and the order of choices

If $d=1$ and validity is required only at samples, a single time $s$ is insufficient. Take the identity operator as generator. The following path gives the unique state at $s$ and has trace $e$ at $s+1$.

<a id="eq-342"></a>

$$
L=\operatorname{Id},\qquad A(t)=e^{t-s}\Omega,\qquad \dot A=A. \tag{342}
$$

The global minimum is therefore $2=1^2+1$, completing Theorem 69. If the interval is known to be valid, the matrix is identically the scalar one. Any one reading fixes the level on the interval, the one-dimensional supplement to Theorem 70.

#### Three different questions

A particular generator may need fewer samples. For example one suffices when $L=0$. Theorem 69 gives the smallest guarantee over all generators when selection may depend on the generator.

For one tuple testing all unknown generators, Theorem 55 still gives only a sufficient bound. Theorem 57 defeats every tuple up to $d(d-1)$ with globally positive definite solutions. Theorem 68 reaches $d^2$ with positivity on the whole specified window and an open set of failing tuples.

**[Lean 4](verification/PROOFS.md#sec-35-12)**　[`scalar_failure`](verification/formal/Unified/SharpSampling.lean#L20) · [`Paper.T69_minimum`](verification/formal/Unified/PaperCritical.lean#L36) · [`Paper.T70_one`](verification/formal/Unified/PaperCritical.lean#L44) · [`Paper.T70_state_one`](verification/formal/Unified/PaperCritical.lean#L88)

<a id="sec-35-13"></a>

### 35.13  Four hits in two dimensions

To illustrate the base path in dimension two, set $\delta=1/20$. In units of $\delta$ the plane coordinates in (319) are $x=4\cos t$ and $y=3+2\sin t$. The eigenvalues are $1/2\pm\sqrt{x^2+y^2}/20$.

![Three observations on an equal-entropy circle and a two-level elliptical orbit](figures/ellipse.svg)

*Figure 9. The ellipse meets the circle of radius five at three points. The entropy deficit is shown at right. The first and last hits come from the same position.*

Since $x^2+y^2=25+12\sin t-12\sin^2 t\le28$, the state stays positive definite. At $0,\pi/2,\pi,2\pi$ the eigenvalues are $3/4,1/4$. At $3\pi/2$ they are $11/20,9/20$ and the reading has changed.

The plot illustrates only the base orbit. Moving all four times independently also requires the extra direction of (325), with growth factor two per turn. The minimum guarantee in Theorem 70 is five.

#### Moving the four times separately

In the supplementary script [critical.py](verification/critical.py) the times are $(1,158,323,636)$ in units of $\pi/320$. Rescaling $z$ in (325), put $Z=2^{t/(2\pi)}z$, $X=4(u\cos t-v\sin t)+Z$ and $Y=3+2(u\sin t+v\cos t)$. The diagonal entries are $1/2\pm Z/20$ and the upper right entry is $(X+iY)/20$.

A rational interval test solves the four equations for the initial value and the common squared radius. It places the common value of $X^2+Y^2+Z^2$ between 25 and 26. At $3\pi/2$ it is below 2. Both eigenvalues exceed $3/20$ on $[0,9\pi/4]$. Binary entropy decreases strictly with the larger eigenvalue above $1/2$, so the reading changes. This calculation is separate from the open-set proof in Lean.

**[Lean 4](verification/PROOFS.md#sec-35-13)**　[`full_frame`](verification/formal/Unified/SamplingWindow.lean#L56) · [`march_ode`](verification/formal/Unified/SampleEvolution.lean#L44) · [`samples`](verification/formal/Unified/SamplingDirections.lean#L33) · [`Paper.T68`](verification/formal/Unified/PaperCritical.lean#L17)

<a id="sec-36"></a>

## 36  Conservation without a global unitary

Here the universe means the complete physical system specified by a model. We must decide which data describe the same history, which experiments compare the preparations and how to transfer the reference between slices. A state at one time cannot settle a conservation law.

#### Three distinct questions

In finite dimensions consider a fixed step of a dynamical law. What preparation condition forces it to preserve every state spectrum? Sections 36.1–36.5 give an equivalence. The test uses different preparations. A single history can conserve the quantity under weaker conditions.

In infinite dimensions a uniform density matrix generally does not exist. Sections 37–40 reconstruct the readings from two inputs and two costs and recover the earlier total and components. Given one direction of information comparison, when is equality of a single finite integral enough?

Sections 41–44 address the mechanism. Complete Cauchy data determine observables on solutions. We derive this from supports, constraints and equations of motion and construct a field on an expanding spacetime. Its information is strictly positive and conserved, yet no unitary in the chosen Gaussian representation implements the specified label evolution.

*The conclusions concern models. Section 45 discusses the missing evidence for our universe.*

**[Lean 4](verification/PROOFS.md#sec-36)**　[`Paper.T71`](verification/formal/Unified/PaperCosmos.lean#L49) · [`Paper.T78`](verification/formal/Unified/PaperCosmos.lean#L243) · [`Paper.T88`](verification/formal/Unified/PaperCosmos.lean#L478) · [`Paper.T94`](verification/formal/Unified/PaperCosmos.lean#L604) · [`Paper.T96`](verification/formal/Unified/PaperClosure.lean#L26)

<a id="sec-36-1"></a>

### 36.1  How far back can a preparation be traced?

Let $D$ consist of all density matrices in $M_d(\mathbb C)$, $d\ge1$. Fix a complex-linear map $F$ subject only to $F(D)\subseteq D$. This entails forward validity and consistency on mixtures. We assume no complete positivity, unitality, inverse or Hamiltonian.

<a id="def-8"></a>

#### Definition 8. Preparations with predecessors and a common reachable set

<a id="eq-343"></a>

$$
\mathcal A(F):\quad\exists K\subseteq D,\quad\operatorname{span}_{\mathbb C} K=M_d,\qquad K\subseteq\overline{F(K)}. \tag{343}
$$

<a id="eq-344"></a>

$$
C_F=\bigcap_{n\ge0}\overline{F^n(D)},\qquad \mathcal C(F):\quad\operatorname{span}_{\mathbb C} C_F=M_d. \tag{344}
$$

Each Hermitian matrix is a real linear combination of rank-one states. Decomposing any matrix into Hermitian and skew-Hermitian parts shows that $D$ spans the complex space. Under $\mathcal C$, extract $d^2$ fixed targets from $C_F$. Compactness of each $F^n(D)$ makes every limiting target exactly reachable at that depth.

For any $B\in D$ and $0<r\le1$, the preparations $(1-r)B+rD$ still span. They include $B$, so subtraction recovers $rD$. Small variations can therefore suffice for spanning. The predecessor condition needs a separate test.

**[Lean 4](verification/PROOFS.md#sec-36-1)**　[`Paper.D8`](verification/formal/Unified/PaperCosmos.lean#L17) · [`Paper.T71`](verification/formal/Unified/PaperCosmos.lean#L49) · [`core_basis`](verification/formal/Unified/Calibration.lean#L71) · [`dilute_span`](verification/formal/Unified/Calibration.lean#L36)

<a id="sec-36-2"></a>

### 36.2  Constructing an inverse from arbitrarily deep predecessors

<a id="thm-71"></a>

> **Theorem 71. Finite-dimensional equivalences.** Under §36.1 fix any $0<t<1$. The following seven conditions are equivalent. Each conservation test quantifies over all input states.

<a id="eq-345"></a>

$$
\mathcal A(F)\iff\mathcal C(F)\iff F(D)=D\iff \operatorname{spec}(F\rho)=\operatorname{spec}(\rho)\ \ (\rho\in D). \tag{345}
$$

<a id="eq-346"></a>

$$
\mathcal C(F)\iff P\circ F=P\iff G_t\circ F=G_t\iff S\circ F=S. \tag{346}
$$

Start with $\mathcal A$. Compactness makes $F(\overline K)$ closed, giving $\overline K\subseteq F(\overline K)$. Iteration gives $K\subseteq C_F$. Surjectivity allows $K=D$. It remains to derive surjectivity from $\mathcal C$.

Evaluate operators on a fixed target basis $p_j$. The evaluation map has a continuous linear left inverse and the tuples for $F^n$ lie in the compact set $D^{d^2}$. Extract $F^{n_i}\to B$ with increasing indices. For each $j$ take a convergent subsequence of predecessors of $p_j$ at those depths. Then $p_j\in B(D)$, so $B$ is onto.

<a id="eq-347"></a>

$$
r_i=n_{i+1}-n_i-1,\quad F^{r_{i_k}}\to C,\qquad CFB=FCB=B. \tag{347}
$$

The same compactness gives the last subsequence. Cancel the surjection $B$ to get $CF=FC=1$. Closedness gives $C(D)\subseteq D$.

**[Lean 4](verification/PROOFS.md#sec-36-2)**　[`Paper.T71`](verification/formal/Unified/PaperCosmos.lean#L49) · [`access_core`](verification/formal/Unified/FiniteCosmos.lean#L18) · [`compact_steps`](verification/formal/Unified/DeepHistories.lean#L70) · [`reverse_step`](verification/formal/Unified/DeepHistories.lean#L90)

<a id="sec-36-3"></a>

### 36.3  Why surjectivity preserves multiplicities

Let $P_j,Q_i$ be rank-one projections in orthonormal eigenbases of the input and output. The following real matrix is nonnegative. Each column sums to one since $F(P_j)\in D$. It transports the two eigenvalue lists.

<a id="eq-348"></a>

$$
M_{ij}=\operatorname{Tr}(Q_i F(P_j)),\qquad p=\lambda(\rho),\quad q=\lambda(F\rho)=Mp. \tag{348}
$$

For each $i$, surjectivity on $D$ provides $Y\in D$ with $F(Y)=Q_i$. Write $Y=\sum_k u_k R_k$ in its own eigenbasis. Each $u_k\le1$ and all responses are nonnegative. Thus

<a id="eq-349"></a>

$$
1=\sum_k u_k\operatorname{Tr}(Q_iF(R_k))\le\operatorname{Tr}(Q_i F(1))=\sum_j M_{ij}. \tag{349}
$$

The total is $d$, forcing each row sum to one. The doubly stochastic comparison yields both strict inequalities below unless the lists agree up to permutation. Equivalently use strict convexity on each row. Equality requires mixing only equal input values, and column sums then force multiplicities.

<a id="eq-350"></a>

$$
G_t(F\rho)<G_t(\rho),\qquad E(F\rho)<E(\rho). \tag{350}
$$

The inverse from §36.2 is itself onto $D$. A spectral change would give the opposite strict inequalities on reversal. Thus the entire spectrum is preserved, including nullity.

**[Lean 4](verification/PROOFS.md#sec-36-3)**　[`Paper.T71`](verification/formal/Unified/PaperCosmos.lean#L49) · [`response_one`](verification/formal/Unified/FrameTransport.lean#L88) · [`frame_doubly`](verification/formal/Unified/FrameTransport.lean#L108) · [`eigen_transport`](verification/formal/Unified/FrameTransport.lean#L123) · [`reverse_spectrum`](verification/formal/Unified/PositiveStep.lean#L51)

<a id="sec-36-4"></a>

### 36.4  One reading across all inputs

If $G_t(F\rho)=G_t(\rho)$ for every input at one fixed prior, take $\rho=1/d$ with $1$ denoting the identity matrix. The gain is a sum of nonnegative terms with positive denominators. The output must be uniform. For entropy conservation the same follows from the unique zero of the entropy deficit. By linearity,

<a id="eq-351"></a>

$$
F(1/d)=1/d,\qquad F(1)=1. \tag{351}
$$

The row sums of §36.3 are now one directly. Either conservation test excludes the strict branch and forces equal spectra. Equal spectra preserve every symmetric spectral function.

#### Measuring only purity

Let $P(X)=\operatorname{Tr}(X^2)$ and use the Hilbert–Schmidt norm. Apply purity conservation to two states and their midpoint. Linearity and the following identity make $F$ an isometry on $D$.

<a id="eq-352"></a>

$$
\|X-Y\|_2^2=2P(X)+2P(Y)-4P((X+Y)/2). \tag{352}
$$

If $X\notin F(D)$, compactness gives positive distance $\delta$ from the image. For $m>n$ the distance between iterates equals $\|F^{m-n}X-X\|_2\ge\delta$, contradicting compactness. This proves surjectivity and completes Theorem 71.

**[Lean 4](verification/PROOFS.md#sec-36-4)**　[`Paper.T71`](verification/formal/Unified/PaperCosmos.lean#L49) · [`prior_spectrum`](verification/formal/Unified/PositiveStep.lean#L79) · [`entropy_spectrum`](verification/formal/Unified/PositiveStep.lean#L96) · [`purity_onto`](verification/formal/Unified/PurityReturn.lean#L70)

<a id="sec-36-5"></a>

### 36.5  The finite total and two counterexamples

<a id="thm-72"></a>

> **Theorem 72. Conservation from preparations.** If $F(D)\subseteq D$ and $\mathcal A(F)$ holds, then $F(1)=1$. All gains relative to the maximally mixed input and their totals are conserved. In (353) take a prior measure $\nu$ finite on compact sets. Section 38 identifies the experiments.

<a id="eq-353"></a>

$$
\int_{(0,1)}G_t(F\rho)\,\frac{d\nu(t)}{t}=\int_{(0,1)}G_t(\rho)\,\frac{d\nu(t)}{t}. \tag{353}
$$

By Theorem 71 only the order of eigenvalues can change. Take $d=2$ for both examples. Transposition $X\mapsto X^\top$ satisfies the conclusions. It reverses products, and the units $E_{01},E_{10}$ exclude implementation by a single unitary conjugation. This example tests the stated assumptions.

#### An invertible linear formula can lose information

<a id="eq-354"></a>

$$
F(X)=X/2+\operatorname{Tr}(X)1/4,\qquad (1,0)\longmapsto(3/4,1/4). \tag{354}
$$

The map is the identity on scalars and halves traceless matrices. It is injective, but the equal-prior gain falls from $1/3$ to $1/15$. For any $N$ choose a basis in $F^N(D)$. It is reachable at every depth $m\le N$. A basis independent of $N$ would contradict the strict loss by Theorem 71.

**[Lean 4](verification/PROOFS.md#sec-36-5)**　[`Paper.T72`](verification/formal/Unified/PaperCosmos.lean#L66) · [`Paper.T72_transpose`](verification/formal/Unified/PaperCosmos.lean#L81) · [`Paper.T72_noise`](verification/formal/Unified/PaperCosmos.lean#L93) · [`Paper.T72_panels`](verification/formal/Unified/PaperCosmos.lean#L106)

<a id="sec-37"></a>

## 37  Information from two costs

Drop the dimension bound. An experiment $A$ specifies a set $S$ of decisions and two nonnegative real costs $m,a$. For each real $r$ require a constant decision with costs $((1-r)^2,r^2)$. This calibration supplies a common baseline across experiments.

<a id="def-9"></a>

#### Definition 9. Risk, gain and integrated total

<a id="eq-355"></a>

$$
R_t(z)=t m(z)+(1-t)a(z),\quad b_A(t)=\inf_{z\in S} R_t(z),\qquad 0<t<1. \tag{355}
$$

<a id="eq-356"></a>

$$
G_A(t)=1-\frac{b_A(t)}{t(1-t)},\qquad I_\nu(A)=\int_{(0,1)}G_A(t)\,\frac{d\nu(t)}{t}. \tag{356}
$$

Choosing $r=t$ gives $0\le b_A(t)\le t(1-t)$ and $0\le G_A\le1$. An infimum of affine functions is concave. It is finite and hence continuous in the open interval. Thus $G_A$ is continuous and measurable. No topology on decisions or attainment of the infimum is needed.

For $S\subseteq T$ with the same costs, $G_S\le G_T$. As in the earlier decomposition, integrate the restricted reading and the increase obtained by adding decisions separately.

<a id="eq-357"></a>

$$
I_\nu(T)=I_\nu(S)+\int_{(0,1)}\frac{G_T(t)-G_S(t)}{t}\,d\nu(t). \tag{357}
$$

**[Lean 4](verification/PROOFS.md#sec-37)**　[`Paper.D9`](verification/formal/Unified/PaperCosmos.lean#L29) · [`bayes_bounds`](verification/formal/Unified/DecisionRisk.lean#L57) · [`continuous_profile`](verification/formal/Unified/DecisionRisk.lean#L84) · [`split_total`](verification/formal/Unified/PriorLaws.lean#L24)

<a id="sec-37-1"></a>

### 37.1  An exact test for comparison of decisions

Use the error vector $e_A(x)=(m_A(x),a_A(x))$ with coordinatewise order. Write $A\preceq_\delta B$ if $B$ can simulate $A$ to tolerance $\delta\ge0$ as follows. The same $y$ must control both costs. Write $\preceq=\preceq_0$.

<a id="eq-358"></a>

$$
\forall x\in S_A\ \forall\varepsilon>0\ \exists y\in S_B,\quad e_B(y)\le e_A(x)+(\delta+\varepsilon)(1,1). \tag{358}
$$

<a id="thm-73"></a>

> **Theorem 73. Comparison.** Both experiments are calibrated. If $U_B=e_B(S_B)+[0,\infty)^2$ is convex, the following equivalence holds.

<a id="eq-359"></a>

$$
A\preceq_\delta B\iff \forall t\in(0,1),\quad b_B(t)\le b_A(t)+\delta. \tag{359}
$$

For necessity take the weighted sum, send $\varepsilon$ to zero and take the infimum. Conversely fix $x$ and put $p=e_A(x)+\delta(1,1)$. If $p$ lies outside $\overline{U_B}$, strict separation supplies a linear functional $\ell$ and a constant $c$.

<a id="eq-360"></a>

$$
\ell(p)<c<\ell(u)\quad (u\in\overline{U_B}),\qquad \ell(v)=\alpha v_1+\beta v_2. \tag{360}
$$

Upward rays force $\alpha,\beta\ge0$. A zero coefficient contradicts $p\ge0$ and a calibration point $(1,0)$ or $(0,1)$. Normalize by $\alpha+\beta$ to get $t=\alpha/(\alpha+\beta)$ in the interior. Then $b_B(t)>R_t^A(x)+\delta$, a contradiction. Thus $p$ is in the closure and arbitrarily small neighborhoods supply $y$.

**[Lean 4](verification/PROOFS.md#sec-37-1)**　[`Paper.T73`](verification/formal/Unified/PaperCosmos.lean#L120) · [`sharp_comparison`](verification/formal/Unified/ErrorComparison.lean#L86) · [`error_closure`](verification/formal/Unified/ErrorComparison.lean#L68) · [`positive_axes`](verification/formal/Unified/ErrorComparison.lean#L44)

<a id="sec-37-2"></a>

### 37.2  When does one integral suffice?

<a id="thm-74"></a>

> **Theorem 74. Converse from one finite total.** Suppose $A\preceq B$, both experiments are calibrated, and $U_A$ is convex. Let $\nu$ charge each nonempty open interval and $I_\nu(A)<\infty$. Then

<a id="eq-361"></a>

$$
I_\nu(A)=I_\nu(B)\iff G_A|_{(0,1)}=G_B|_{(0,1)}\iff B\preceq A. \tag{361}
$$

The gap $G_B-G_A$ is nonnegative, so equality of finite integrals forces it to vanish almost everywhere. A positive value would persist on an open interval by continuity. Theorem 73 gives reverse simulation. Conversely the two simulation inequalities give pointwise equality and equality of every total. Separate choices for individual decisions do not entail a common recovery channel.

#### Equal infinite totals can hide loss

Take three outcomes with $p=(1/2,1/2,0)$ and $q=(0,0,1)$ under squared loss. Unrestricted real scores distinguish perfectly. When the last two outcomes are merged the optimal score is $(1,t/(2-t),t/(2-t))$.

<a id="eq-362"></a>

$$
G_A(t)=\frac{1-t}{2-t}<1=G_B(t),\qquad I_{dt}(A)=I_{dt}(B)=+\infty. \tag{362}
$$

**[Lean 4](verification/PROOFS.md#sec-37-2)**　[`Paper.T74`](verification/formal/Unified/PaperCosmos.lean#L134) · [`Paper.T74_infinite`](verification/formal/Unified/PaperCosmos.lean#L147) · [`one_finite`](verification/formal/Unified/PriorLaws.lean#L40) · [`infinite_warning`](verification/formal/Unified/SingularLoss.lean#L99)

<a id="sec-37-3"></a>

### 37.3  Quantum inputs and the order of multiplication

Let $\mathcal M$ be a unital real star algebra with involution compatible with real scalars. A complex operator algebra may be viewed as real while retaining all elements. Use $\omega,\eta$ for actual and reference readings in the following sense. The real part of a complex state gives such a functional.

<a id="def-10"></a>

#### Definition 10. Quantum experiment for two inputs

<a id="eq-363"></a>

$$
\omega\in\operatorname{Hom}_{\mathbb R}(\mathcal M,\mathbb R),\quad \omega(1)=1,\quad\omega(X^*)=\omega(X),\quad\omega(X^*X)\ge0. \tag{363}
$$

<a id="eq-364"></a>

$$
m(Z)=\omega((1-Z)^*(1-Z)),\qquad a(Z)=\eta(ZZ^*). \tag{364}
$$

Decisions $Z$ need not be self-adjoint. The order in the second term corresponds to the variational formula for relative entropy, as the substitution in §39.1 shows. Any real linear decision space containing $1$ has the constant decisions $r1$ with the required costs.

Write $Q(X)=\omega(X^*X)$. For $a+b=1$, expansion and real linearity give

<a id="eq-365"></a>

$$
Q(aX+bY)=aQ(X)+bQ(Y)-abQ(X-Y). \tag{365}
$$

For nonnegative weights both costs are convex. A convex decision set thus has a convex upper cost set, as needed in Theorem 73.

**[Lean 4](verification/PROOFS.md#sec-37-3)**　[`Paper.D10`](verification/formal/Unified/PaperCosmos.lean#L34) · [`opposite`](verification/formal/Unified/FieldStates.lean#L28) · [`Cosmos.normalized`](verification/formal/Unified/FieldStates.lean#L41) · [`quantum_convex`](verification/formal/Unified/QuantumComparison.lean#L15) · [`Paper.T75`](verification/formal/Unified/PaperCosmos.lean#L162)

<a id="sec-37-4"></a>

### 37.4  One-way operations and reverse simulation

Consider a real-linear unital star-preserving map $L:\mathcal M\to\mathcal N$. Specify source inputs $(\omega,\eta)$ and target inputs $(\rho,\sigma)$. Demand compatible readings and test the Schwarz inequalities only against these two target inputs.

<a id="eq-366"></a>

$$
\rho L=\omega,\quad\sigma L=\eta,\qquad \tau((LX)^*LX)\le\tau(L(X^*X))\quad(\tau=\rho,\sigma). \tag{366}
$$

<a id="thm-75"></a>

> **Theorem 75. Two-input transport.** Let $A,B$ use all decisions in the respective algebras. The displayed conditions imply $A\preceq B$. If $\nu$ charges nonempty open sets and $I_\nu(A)$ is finite, its conservation is equivalent to $B\preceq A$.

Insert $1-Z$ into the first comparison and $Z^*$ into the second. The same decision $LZ$ realizes both bounds, and Theorem 74 applies. For a homomorphism the costs are identical for each image decision. One must still check whether decisions outside the image provide extra information.

#### Density supplies the other direction

If a decision set contains constants and is dense in a topology making both costs continuous, intersect the two admissible neighborhoods to get simulation. Continuity of multiplication, subtraction, involution and the inputs is sufficient. Section 44 obtains the required approximation directly from the bicommutant.

**[Lean 4](verification/PROOFS.md#sec-37-4)**　[`Paper.T75`](verification/formal/Unified/PaperCosmos.lean#L162) · [`schwarz`](verification/formal/Unified/QuantumComparison.lean#L31) · [`exact_observables`](verification/formal/Unified/QuantumComparison.lean#L42) · [`complete_slice`](verification/formal/Unified/QuantumComparison.lean#L59)

<a id="sec-37-5"></a>

### 37.5  An optimality certificate without inversion

For the unrestricted quantum experiment introduce the positive semidefinite real symmetric form $B_t$ and the linear residual $d_Z$. Symmetry follows from invariance of readings under the adjoint.

<a id="eq-367"></a>

$$
B_t(X,Y)=t\omega(X^*Y)+(1-t)\eta(YX^*),\qquad d_Z(Y)=t\omega(Y)-B_t(Z,Y). \tag{367}
$$

<a id="eq-368"></a>

$$
R_t(Z+rY)-R_t(Z)=r^2B_t(Y,Y)-2r d_Z(Y). \tag{368}
$$

Writing $b$ for the unrestricted infimum gives an exact certificate for any $\delta\ge0$,

<a id="eq-369"></a>

$$
R_t(Z)\le b+\delta\iff \forall Y,\quad d_Z(Y)^2\le\delta B_t(Y,Y). \tag{369}
$$

The left side says the increment plus $\delta$ is nonnegative along every line. Complete the square for positive quadratic coefficient. For coefficient zero, nonnegativity on the real line forces the linear term to vanish. Conversely set $Y=W-Z$ and $r=1$ and take the infimum over $W$.

Consequently a restriction is lossless exactly when its decisions satisfy the right side for arbitrarily small positive $\delta$. If the residual vanishes identically at $Z$, substituting $Y=Z$ gives $b=t-t\omega(Z)$. The certificate needs neither compactness, invertible normal equations nor attainment.

**[Lean 4](verification/PROOFS.md#sec-37-5)**　[`certificate`](verification/formal/Unified/SquareGap.lean#L71) · [`increment`](verification/formal/Unified/SquareGap.lean#L39) · [`scalar_increment`](verification/formal/Unified/SquareGap.lean#L49) · [`sufficient_decisions`](verification/formal/Unified/SquareGap.lean#L100)

<a id="sec-38"></a>

## 38  Where does the reference come from?

<a id="thm-76"></a>

> **Theorem 76. Scope of a tracial reference.** Suppose the input $\tau$ is cyclic, so $\tau(XY)=\tau(YX)$. On a full matrix algebra there is exactly one such input. In an algebra with two isometries of orthogonal ranges there is none.

<a id="eq-370"></a>

$$
\tau(X)=\frac{\operatorname{Re}\operatorname{Tr}X}{d}\quad (X\in M_d(\mathbb C)). \tag{370}
$$

Matrix units give $\tau(E_{ii})=\tau(E_{ij}E_{ji})=\tau(E_{jj})$. These diagonal values sum to one. Cycling diagonal projections kills off-diagonal terms. Taking adjoints kills the readings on $iE_{jj}$. Real linearity proves the formula, and cyclicity of ordinary trace gives existence.

Now suppose $u^*u=v^*v=1$ and $u^*v=0$. The projections $P=uu^*$ and $Q=vv^*$ are orthogonal. Cyclicity requires $\tau(P)=\tau(Q)=1$. Hence

<a id="eq-371"></a>

$$
0\le\tau((1-P-Q)^*(1-P-Q))=1-1-1=-1. \tag{371}
$$

For example, sending a countable orthonormal basis to its even and odd positions gives such isometries. The physical source of the second input must therefore be specified in the extension. Different references generally give different values.

**[Lean 4](verification/PROOFS.md#sec-38)**　[`Paper.T76`](verification/formal/Unified/PaperCosmos.lean#L180) · [`Paper.T76_infinite`](verification/formal/Unified/PaperCosmos.lean#L193) · [`mixed_cyclic`](verification/formal/Unified/IntrinsicTrace.lean#L93) · [`no_trace`](verification/formal/Unified/IntrinsicTrace.lean#L16)

<a id="sec-38-1"></a>

### 38.1  Recovering the original matrix gain

Take $\omega(X)=\operatorname{Re}\operatorname{Tr}(\rho X)$ and the tracial reference of §38. Write $a=1/d$ and $\rho=V\operatorname{diag}(p)V^*$. For fixed $0<t<1$ set

<a id="eq-372"></a>

$$
z_i=\frac{t p_i}{t p_i+(1-t)a},\qquad Z=V\operatorname{diag}(z)V^*. \tag{372}
$$

Multiply by each denominator and conjugate back. Multiply the resulting identity on the right by $Y$ and take the real trace. Self-adjointness of $Z$ and cyclicity give a vanishing residual in §37.5.

<a id="eq-373"></a>

$$
t\rho Z+(1-t)a Z=t\rho,\qquad b(t)=t-t\operatorname{Tr}(\rho Z). \tag{373}
$$

Thus inclusion of non-self-adjoint decisions leaves the optimum unchanged. Using $\sum_i p_i=\sum_i a=1$ gives

<a id="eq-374"></a>

$$
G_{\omega,\tau}(t)=\sum_i\frac{t(1-t)(p_i-a)^2}{tp_i+(1-t)a}=G_t(\rho). \tag{374}
$$

Every matrix commuting with $\rho$ preserves its eigenspaces and hence commutes with $Z$. This remains true at degeneracies and will be needed for the symmetry restriction.

**[Lean 4](verification/PROOFS.md#sec-38-1)**　[`matrix_minimizer`](verification/formal/Unified/MatrixPrior.lean#L93) · [`matrix_profile`](verification/formal/Unified/MatrixPrior.lean#L124) · [`stationarity`](verification/formal/Unified/MatrixPrior.lean#L61) · [`decision_identity`](verification/formal/Unified/MatrixPrior.lean#L72)

<a id="sec-38-2"></a>

### 38.2  Matching both components and the total

Use the unitary action, probability measure and weak averaging hypotheses of the earlier sections. Write $\bar\rho$ for the averaged state. Within all matrix decisions $T$, let $S$ consist of the $Z$ for which both $Z$ and $Z^*$ commute with every $U_g$.

<a id="thm-77"></a>

> **Theorem 77. Agreement with Definition 3.** For the tracial reference and a prior measure $\nu$ finite on compact sets, the restricted integral gives the earlier symmetry term and the increment gives order. Their sum is the original total.

<a id="eq-375"></a>

$$
G_S(t)=G_t(\bar\rho),\quad G_T(t)=G_t(\rho),\quad G_T(t)-G_S(t)=O_t. \tag{375}
$$

<a id="eq-376"></a>

$$
\mathcal I_\nu(\rho,U)=\left(I_\nu(S),\int_{(0,1)}(G_T-G_S)\,\frac{d\nu(t)}{t}\right),\quad C_\nu=I_\nu(T). \tag{376}
$$

Proof. For $Z\in S$, the square $(1-Z)^*(1-Z)$ is invariant. The original and averaged states therefore give identical values for this cost. The other cost uses only the reference. The averaged state commutes with the representation. By §38.1 its unrestricted optimum belongs to $S$. This proves the pointwise identities. Integration finishes the proof.

Conservation of the total still permits transfer between components. For fields without a specified restriction we discuss the total alone.

**[Lean 4](verification/PROOFS.md#sec-38-2)**　[`Paper.T77`](verification/formal/Unified/PaperCosmos.lean#L208) · [`Paper.T77_total`](verification/formal/Unified/PaperCosmos.lean#L227) · [`fixed_risk`](verification/formal/Unified/MatrixSplit.lean#L38) · [`fixed_profile`](verification/formal/Unified/MatrixSplit.lean#L51)

<a id="sec-38-3"></a>

### 38.3  How to compare different time slices

Fix two inputs $\omega,\eta$ on a solution algebra $\mathcal B$. A unital real star homomorphism $j_s$ maps the slice algebra $\mathcal A_s$ into $\mathcal B$. The slice inputs are obtained by composition. The same solution can then have different coordinate readings at different times.

<a id="eq-377"></a>

$$
\omega_s=\omega\circ j_s,\qquad \eta_s=\eta\circ j_s,\qquad G_s(t)=G_{j_s(\mathcal A_s)}(t). \tag{377}
$$

<a id="thm-78"></a>

> **Theorem 78. Slice conservation.** Suppose each of two slice images can simulate the full solution algebra at zero tolerance in the sense of §37.1. Then the gains coincide at every prior and all prior integrals agree.

A homomorphism sends both squares to the corresponding image squares. This proves the display. The inclusion gives simulation in the other direction, so the forward argument of Theorem 73 suffices. Both readings equal the solution-algebra reading. The argument also applies after quotienting out gauge directions if both inputs descend to the quotient.

For full matrix slices of the same size, assume density-matrix actual readings and a cyclic reference on the solution algebra. Cyclicity survives pullback. Theorems 76–77 recover the original $G_t$ and all prior integrals. Without a cyclic reference the conserved quantity describes distinguishability of the specified pair.

**[Lean 4](verification/PROOFS.md#sec-38-3)**　[`Paper.T78`](verification/formal/Unified/PaperCosmos.lean#L243) · [`Paper.T78_finite`](verification/formal/Unified/PaperCosmos.lean#L265) · [`pull_cost`](verification/formal/Unified/CovariantSlice.lean#L36) · [`slice_independence`](verification/formal/Unified/CovariantSlice.lean#L58)

<a id="sec-39"></a>

## 39  Integration and spectra in infinite dimension

Write $K$ for the total of Definition 9 with $d\nu=dt$, measured in nats. We first give a variational identity for all calibrated experiments. We then construct a unique scalar spectral representation for the gains of any real linear space of quantum decisions containing the unit.

#### A change of variables for nonnegative integrands

<a id="eq-378"></a>

$$
k(r)=\inf_z\left(\frac{m(z)}{r}+a(z)\right),\qquad t=(1+r)^{-1},\quad r>0. \tag{378}
$$

Since $t/(1-t)=1/r$, we have $k(r)=b(t)/(1-t)$. Constant decisions give $k(r)\le t$. The substitution is a decreasing bijection from the positive half-line onto the open unit interval with derivative $-t^2$.

<a id="eq-379"></a>

$$
\frac1{1+r}-k(r)=t^2\frac{G(t)}t,\qquad K=\int_0^\infty\left(\frac1{1+r}-k(r)\right)dr. \tag{379}
$$

Keep the difference inside the integral. Integrating the two terms separately can give divergent expressions. The derivation allows $K=+\infty$ and does not require an optimizer at any scale. Division by $\ln 2$ converts to bits. In the matrix experiment of §38.1 this yields the original entropy deficit.

**[Lean 4](verification/PROOFS.md#sec-39)**　[`kosaki_identity`](verification/formal/Unified/KosakiRisk.lean#L75) · [`parallel_eq`](verification/formal/Unified/KosakiRisk.lean#L44) · [`Paper.T79`](verification/formal/Unified/PaperCosmos.lean#L283) · [`Paper.T80`](verification/formal/Unified/PaperCosmos.lean#L310)

<a id="sec-39-1"></a>

### 39.1  Connection with operator relative entropy

Allow decisions in the full algebra of Definition 10. Put $s=1-t$. Use the quadratic expression of [\[13\]](#ref-13), Proposition 3.5, equation (39), with normalized inputs and natural logarithm units.

<a id="eq-380"></a>

$$
V_s(A)=\frac{1+\omega(A+A^*)+(1-s)\omega(A^*A)+s\eta(AA^*)}{s}. \tag{380}
$$

Set $Z=-tA$. Expand $m(Z)$ and use $a(Z)=t^2\eta(AA^*)$ to get

<a id="eq-381"></a>

$$
V_{1-t}(A)=\frac1t\left(\frac{R_t(-tA)}{t(1-t)}-1\right),\quad \inf_A V_{1-t}(A)=-\frac{G(t)}t. \tag{381}
$$

<a id="eq-382"></a>

$$
K=\int_0^1-\inf_A V_{1-t}(A)\,dt. \tag{382}
$$

#### Which identification uses the literature?

For normal states on a von Neumann algebra, in the setting of the Kosaki variational formula, this unrestricted integral gives Araki relative entropy $D(\omega\Vert\eta)$, see [\[12\]](#ref-12) [\[13\]](#ref-13). The squares and signs fix the order of the arguments. Incompatible supports can lead to infinity.

Lean verifies the identity from the quadratic expression to our integral. Identification with the definition by relative modular operators uses the cited results. The spectral representation and conservation proofs below take place entirely within the quadratic experiment and also apply to real linear subspaces.

**[Lean 4](verification/PROOFS.md#sec-39-1)**　[`Paper.T79_variational`](verification/formal/Unified/PaperCosmos.lean#L296) · [`variational_glb`](verification/formal/Unified/VariationalEntropy.lean#L29) · [`cost_substitution`](verification/formal/Unified/VariationalEntropy.lean#L18)

<a id="sec-39-2"></a>

### 39.2  Scalar experiments on measurable spaces

Let $\lambda$ be a countable sum of finite measures and $p,q$ nonnegative measurable probability densities. Decisions are bounded measurable real functions. The costs integrate $(1-z)^2p$ and $z^2q$ respectively. Put $h_t=tp+(1-t)q$. Set fractions to zero at common zeros.

<a id="eq-383"></a>

$$
z_t=\frac{tp}{h_t},\qquad H_t(p,q)=\frac{(1-t)(p-q)^2}{h_t}. \tag{383}
$$

For pointwise weighted loss $r_t(z)=tp(1-z)^2+(1-t)qz^2$, completing the square gives

<a id="eq-384"></a>

$$
r_t(z)=t(1-t)\big((1-t)p+tq-tH_t(p,q)\big)+h_t(z-z_t)^2. \tag{384}
$$

The first term is nonnegative, so $H_t\le ((1-t)p+tq)/t$. This ensures integrability for each interior prior. Integrate for every admissible decision and use attainment by $z_t$ and normalization of both densities to obtain

<a id="eq-385"></a>

$$
b(t)=\int\frac{t(1-t)pq}{h_t}\,d\lambda,\qquad \frac{G(t)}t=\int H_t(p,q)\,d\lambda. \tag{385}
$$

**[Lean 4](verification/PROOFS.md#sec-39-2)**　[`Paper.T79`](verification/formal/Unified/PaperCosmos.lean#L283) · [`scalar_gap`](verification/formal/Unified/SpectralKernel.lean#L35) · [`bayes_formula`](verification/formal/Unified/SpectralRisk.lean#L74) · [`kernel_profile`](verification/formal/Unified/SpectralEntropy.lean#L25)

<a id="sec-39-3"></a>

### 39.3  Singular endpoints and extended relative entropy

<a id="thm-79"></a>

> **Theorem 79. Scalar entropy formula.** Under §39.2, $K$ equals the extended relative entropy of the probability densities. The identities remain valid for an infinite value.

Put $\Psi(p,q)=p\ln(p/q)-p+q$, with $\Psi(0,q)=q$ and $\Psi(p,0)=+\infty$ for $p>0$. For $p,q>0$ write $h=q+t(p-q)$. When $p\ne q$, $H_t=p(p-q)/h-(p-q)$. Integration gives

<a id="eq-386"></a>

$$
\int_0^1 H_t(p,q)\,dt=\Psi(p,q). \tag{386}
$$

For $p=0<q$ the kernel is $q$. For $q=0<p$ it is $p(1-t)/t$ and diverges on integration near zero. Common zeros contribute zero. The kernel and its pointwise integral are nonnegative. Tonelli gives

<a id="eq-387"></a>

$$
K=\int_0^1\!\int H_t(p,q)\,d\lambda\,dt=\int\Psi(p,q)\,d\lambda. \tag{387}
$$

The correction $-p+q$ is integrable with zero integral. It keeps the proof within nonnegative integration and bounds the negative part of the usual logarithmic expression.

**[Lean 4](verification/PROOFS.md#sec-39-3)**　[`Paper.T79`](verification/formal/Unified/PaperCosmos.lean#L283) · [`integrate_kernel`](verification/formal/Unified/SpectralKernel.lean#L89) · [`singular_atom`](verification/formal/Unified/SpectralKernel.lean#L68) · [`kernel_tonelli`](verification/formal/Unified/SpectralEntropy.lean#L36)

<a id="sec-39-4"></a>

### 39.4  A scalar spectrum for quantum experiments

<a id="thm-80"></a>

> **Theorem 80. Unique spectral representation.** Let $\omega,\eta$ be as in Definition 10 and $S\subseteq\mathcal M$ a real linear space containing $1$. There is a unique finite positive Borel measure $\mu$ satisfying the following identities, with $s\in[0,1]$ and all $\mu$ integrals taken on this closed interval.

<a id="eq-388"></a>

$$
\int s\,d\mu=\int(1-s)\,d\mu=1,\qquad \mu([0,1])=2. \tag{388}
$$

<a id="eq-389"></a>

$$
b_S(t)=\int v_t(s)\,d\mu(s),\quad v_t(s)=\frac{t(1-t)s(1-s)}{ts+(1-t)(1-s)},\quad 0<t<1. \tag{389}
$$

These densities give a probability pair of the kind in §39.2. By Theorem 79,

<a id="eq-390"></a>

$$
\frac{G_S(t)}t=\int H_t(s,1-s)\,d\mu(s),\qquad K_S=\int\Psi(s,1-s)\,d\mu(s). \tag{390}
$$

The two quadratic forms, the unit and the decision space determine this measure. Its definition survives the absence of a trace or density matrix. In general it cannot reconstruct all quantum correlations of the pair. The next three pages prove existence and §40 gives uniqueness.

**[Lean 4](verification/PROOFS.md#sec-39-4)**　[`Paper.T80`](verification/formal/Unified/PaperCosmos.lean#L310) · [`Paper.T80_integral`](verification/formal/Unified/PaperCosmos.lean#L324) · [`Pencil.representation`](verification/formal/Unified/PencilRepresentation.lean#L21) · [`unique_spectrum`](verification/formal/Unified/SparseSpectrum.lean#L40)

<a id="sec-39-5"></a>

### 39.5  The common null space and two real forms

First restrict to any finite-dimensional real subspace $V\subseteq S$ containing the unit. Consider the symmetric positive semidefinite forms

<a id="eq-391"></a>

$$
P(X,Y)=\omega(X^*Y),\qquad Q(X,Y)=\eta(YX^*),\qquad N=\ker P\cap\ker Q. \tag{391}
$$

If $P(X,X)=0$, nonnegativity of $P(Y+rX,Y+rX)$ for every real $r$ gives $P(Y,X)=0$. The same argument applies to $Q$. Thus $(P+Q)(X,X)=0$ exactly on $N$, and each quadratic form is constant on its cosets.

Take $V=N\oplus U$ with inner product $P+Q$ on $U$. Finite-dimensional representation gives a self-adjoint $D$ with $P(X,Y)=\langle DX,Y\rangle$. Thus $Q$ is represented by $1-D$, putting the eigenvalues $s_j$ of $D$ in $[0,1]$.

Project onto $U$ and take coordinates in an orthonormal eigenbasis. This gives a surjection $r:V\to\mathbb R^n$ with

<a id="eq-392"></a>

$$
P(Z,Z)=\sum_j s_j r_j(Z)^2,\qquad Q(Z,Z)=\sum_j(1-s_j)r_j(Z)^2. \tag{392}
$$

**[Lean 4](verification/PROOFS.md#sec-39-5)**　[`null_iff`](verification/formal/Unified/RemoveKernel.lean#L37) · [`finite_diagonal`](verification/formal/Unified/RemoveKernel.lean#L73) · [`normalized_model`](verification/formal/Unified/JointForms.lean#L55) · [`positive_diagonal`](verification/formal/Unified/RemoveKernel.lean#L47)

<a id="sec-39-6"></a>

### 39.6  One finite model for every prior

Put $u_j=r_j(1)$ and $w_j=u_j^2$. Both square readings at the identity equal one, so

<a id="eq-393"></a>

$$
\sum_j w_js_j=\sum_j w_j(1-s_j)=1,\qquad \sum_j w_j=2. \tag{393}
$$

For $x_j=r_j(Z)$ the risk sums $t s_j(u_j-x_j)^2+(1-t)(1-s_j)x_j^2$ over coordinates. Set $d_j=t s_j+(1-t)(1-s_j)>0$. Completing each square gives

<a id="eq-394"></a>

$$
R_t(Z)=\sum_j w_j v_t(s_j)+\sum_j d_j\left(x_j-\frac{t s_j u_j}{d_j}\right)^2. \tag{394}
$$

Coordinate surjectivity makes the second sum vanish for an admissible decision. A single finite atomic measure therefore works for every prior.

<a id="eq-395"></a>

$$
\mu_V=\sum_j w_j\delta_{s_j},\qquad b_V(t)=\int v_t\,d\mu_V. \tag{395}
$$

Increasing the space can only lower optimal risk. Different priors can use different decisions while the atoms and weights for all optimal values come from a single finite-dimensional problem.

**[Lean 4](verification/PROOFS.md#sec-39-6)**　[`Pencil.finite_model`](verification/formal/Unified/FinitePencil.lean#L76) · [`diagonal_gap`](verification/formal/Unified/FinitePencil.lean#L67) · [`mass`](verification/formal/Unified/FinitePencil.lean#L48) · [`packet_cut`](verification/formal/Unified/FieldCuts.lean#L36)

<a id="sec-39-7"></a>

### 39.7  From finite tests to one limiting measure

Direct the finite subsets $J$ of $S$ by inclusion. Let $V_J$ be the real span of $J$ and the unit. For any fixed $t$ and $\varepsilon>0$ take $Z$ of risk below $b_S(t)+\varepsilon$. Whenever $J$ contains $Z$,

<a id="eq-396"></a>

$$
b_S(t)\le\int v_t\,d\mu_{V_J}=b_{V_J}(t)<b_S(t)+\varepsilon. \tag{396}
$$

Choose one ultrafilter $\mathcal U$ containing all tails. For every continuous real $f$ the finite-model integrals are bounded by $2\|f\|_\infty$ in absolute value. They have a unique limit along this ultrafilter in a compact real interval. Using the same $\mathcal U$ throughout makes the functional linear and positive. Riesz–Markov–Kakutani representation gives

<a id="eq-397"></a>

$$
\Lambda(f)=\lim_{\mathcal U}\int f\,d\mu_{V_J}=\int_{[0,1]} f\,d\mu. \tag{397}
$$

All continuous functions on the compact interval have compact support. Test with $s$ and $1-s$ to get both normalizations. For each interior prior, $v_t$ is continuous and the optimal risks converge along the full net. The formula therefore gives $b_S(t)$ simultaneously for all priors. No preassigned spectrum, separability or operator norm convergence is needed.

**[Lean 4](verification/PROOFS.md#sec-39-7)**　[`cut_limit`](verification/formal/Unified/FieldCuts.lean#L62) · [`limit_functional`](verification/formal/Unified/PencilMeasure.lean#L34) · [`weak_limit`](verification/formal/Unified/PencilMeasure.lean#L57) · [`Pencil.representation`](verification/formal/Unified/PencilRepresentation.lean#L21)

<a id="sec-40"></a>

## 40  Priors with a limit point determine the spectrum

<a id="thm-81"></a>

> **Theorem 81. Uniqueness from sparse priors.** For experiments as in Theorem 80, suppose the gains agree on a set of distinct priors with a limit point in $(0,1)$. Then the representing measures agree, as do all gains.

Use divided differences of rational functions to avoid differentiating an infinite series for an unknown measure. Write $\Delta=2s-1$ and introduce a point-separating coordinate,

<a id="eq-398"></a>

$$
y_t(s)=\frac{\Delta}{ts+(1-t)(1-s)}=2\Delta-\frac{2t-1}{1-t}H_t(s,1-s). \tag{398}
$$

Since $\int\Delta\,d\mu=0$, Theorem 80 gives the transform identity. A common denominator yields the second identity.

<a id="eq-399"></a>

$$
\int y_t\,d\mu=-\frac{2t-1}{t(1-t)}G(t),\qquad y_t-y_c=(c-t)y_c y_t. \tag{399}
$$

Consequently the two measures give equal integrals of $y_t$ at every observed prior. The next step extracts moments successively.

**[Lean 4](verification/PROOFS.md#sec-40)**　[`Paper.T81`](verification/formal/Unified/PaperCosmos.lean#L341) · [`Pencil.transform`](verification/formal/Unified/ResolventTests.lean#L69) · [`divided`](verification/formal/Unified/ResolventTests.lean#L28) · [`coord_inj`](verification/formal/Unified/ResolventTests.lean#L22)

<a id="sec-40-1"></a>

### 40.1  Recovering every moment by divided differences

Let $c$ be an interior limit point and take observed $t_k\ne c$ tending to $c$. For $n\ge0$ put

<a id="eq-400"></a>

$$
M_n^\mu(t)=\int y_c^n y_t\,d\mu,\qquad M_n^\mu(t)-M_n^\mu(c)=(c-t)M_{n+1}^\mu(t). \tag{400}
$$

On a compact neighborhood of $c$ in the interior the denominator is bounded below by its distance to the endpoints. Thus $M_n^\mu$ is continuous. The previous page gives the sample identity for $n=0$. An identity at the samples for index $n$ extends to $c$ by continuity. Subtract and divide by $c-t_k$ to get equality at the samples for index $n+1$.

<a id="eq-401"></a>

$$
\int y_c^{n+1}\,d\mu=M_n^\mu(c)=M_n^{\mu'}(c)=\int y_c^{n+1}\,d\mu'. \tag{401}
$$

Cross multiplication gives injectivity of $y_c$. Its polynomial algebra contains constants and separates points. Real Stone–Weierstrass gives uniform density. Continuity of integration yields equality on all continuous tests, hence equality of finite Borel measures. The risk representation then gives equality of the full curves. Applying this to two representations of one risk proves uniqueness in Theorem 80.

**[Lean 4](verification/PROOFS.md#sec-40-1)**　[`moment_cont`](verification/formal/Unified/PriorMoments.lean#L14) · [`moment_step`](verification/formal/Unified/PriorMoments.lean#L28) · [`interior_moments`](verification/formal/Unified/PriorMoments.lean#L40) · [`Pencil.determined`](verification/formal/Unified/AxisDetermination.lean#L38)

<a id="sec-40-2"></a>

### 40.2  A conservation test that is always finite

Take a finite positive measure $\pi$, possibly concentrated on countably many points. For any calibrated experiment integrate its bounded gain. Normalization of $\pi$ is optional.

<a id="eq-402"></a>

$$
J_\pi(A)=\int_{(0,1)} G_A(t)\,d\pi(t)=I_{t\,d\pi}(A)\le\pi((0,1)). \tag{402}
$$

<a id="thm-82"></a>

> **Theorem 82. A single finite integral.** Let $A,B$ satisfy Theorem 80 and $A\preceq B$. Suppose some $c\in(0,1)$ has the property that every open neighborhood of $c$ has positive $\pi$ measure after removal of $c$. Then

<a id="eq-403"></a>

$$
J_\pi(A)=J_\pi(B)\iff B\preceq A. \tag{403}
$$

The gain difference is nonnegative by simulation. Equality of finite integrals forces it to vanish $\pi$-almost everywhere. Every sufficiently small punctured neighborhood therefore contains a point of equality. Theorems 81 and 73 give full curve equality and reverse simulation. The converse follows by integration.

For example choose $t_n=1/2+1/(4n)$ with weights $2^{-n}$ for $n\ge1$. Even when both relative entropies diverge, this average detects any strict loss under the one-sided comparison.

**[Lean 4](verification/PROOFS.md#sec-40-2)**　[`Paper.T82`](verification/formal/Unified/PaperCosmos.lean#L359) · [`mean_finite`](verification/formal/Unified/SparseRecovery.lean#L41) · [`mean_ae`](verification/formal/Unified/SparseRecovery.lean#L51) · [`accumulation_filter`](verification/formal/Unified/SparseRecovery.lean#L15)

<a id="sec-40-3"></a>

### 40.3  Blind spots of any finite prior list

<a id="thm-83"></a>

> **Theorem 83. Finite-list counterexample.** For any set $L$ of $k$ interior priors, there are strictly positive probability laws on $k+2$ outcomes and a real linear decision space containing constants whose gain equals the unrestricted gain exactly on $L$. Every other interior prior incurs strict loss.

Take uniform $q$ and $p_i$ proportional to $i+1$, starting at zero. The ratios $a_i=p_i/q_i$ are distinct. Put

<a id="eq-404"></a>

$$
D(X)=\prod_{u\in L}(uX+1-u),\quad S=\left\{\left(\frac{P(a_i)}{D(a_i)}\right)_i:\deg P\le k\right\}. \tag{404}
$$

Constants belong to $S$. The unrestricted optimal score is $z_i=ta_i/(ta_i+1-t)$. Completing squares bounds excess risk below by $(1-t)q_i$ times each squared coordinate error. Closedness in finite dimensions makes equality of infima equivalent to $z\in S$. Listed priors permit cancellation of the corresponding factor. For an unlisted prior, the polynomial on the left below has degree at most $k+1$ and vanishes at the $k+2$ distinct points $a_i$. Hence

<a id="eq-405"></a>

$$
P(X)(tX+1-t)-tX D(X)\equiv0. \tag{405}
$$

Setting $X=-(1-t)/t$ kills the first term with $XD(X)\ne0$, a contradiction. The dimension may grow with the list. This is consistent with finite tests at fixed dimension and fixed decision rules.

**[Lean 4](verification/PROOFS.md#sec-40-3)**　[`Paper.T83`](verification/formal/Unified/PaperCosmos.lean#L372) · [`listed`](verification/formal/Unified/RationalDecisions.lean#L44) · [`only_listed`](verification/formal/Unified/RationalDecisions.lean#L60) · [`PriorObstruction.exact_test`](verification/formal/Unified/FiniteScores.lean#L71)

<a id="sec-41"></a>

## 41  Physical histories, gauge and Cauchy data

Let $H$ be the allowed spacetime histories, $q:H\to Q$ their physical equivalence classes and $d:H\to D$ a candidate data record. When coordinates have gauge freedom the data should carry the corresponding identification. Call the data complete if

<a id="eq-406"></a>

$$
d(x)=d(y)\iff q(x)=q(y)\qquad(x,y\in H). \tag{406}
$$

<a id="thm-84"></a>

> **Theorem 84. Relational observables.** Given complete data, fix a candidate class of decisions and their costs. Restriction to decisions depending only on $d$ or only on $q$ yields identical gains, integrated totals and $K$. Conversely, with all bounded real scores, equality of the gains for every pair of point states at one interior prior implies completeness.

Proof. A function factors through the image of a map precisely when constant on its fibers. The fibers agree and bounded functions extend by zero off the image. Point states with the same data have only the constant baseline. For different data an indicator of one data value gives zero risk.

<a id="eq-407"></a>

$$
G^d_{x,y}(t)=\mathbf{1}_{d(x)\ne d(y)}. \tag{407}
$$

**[Lean 4](verification/PROOFS.md#sec-41)**　[`Paper.T84`](verification/formal/Unified/PaperCosmos.lean#L387) · [`Paper.T84_detection`](verification/formal/Unified/PaperCosmos.lean#L402) · [`descends`](verification/formal/Unified/RelationalGravity.lean#L20) · [`bounded_factor`](verification/formal/Unified/RelationalGravity.lean#L37)

<a id="sec-41-1"></a>

### 41.1  Using complete initial data for gravity

#### Application to classical gravity

In vacuum general relativity take maximal globally hyperbolic developments with a specified initial embedding. Use constraint-satisfying induced metric and extrinsic curvature, fixing normal and time orientation and the required boundary markings. Identifying developments by isometries compatible with the embedding, classical Cauchy uniqueness gives the implication from identical initial data to the same physical history [\[17\]](#ref-17). The converse follows by preservation of those data under isometry.

This application takes classical existence and uniqueness as external input. If topology, boundary flux or matter data can vary, the ability of the record to separate physical histories must be checked again. With no distinguished slice, specify a relational clock or markings that identify the slice.

#### From classical histories to quantum fields

Theorem 84 is a classical criterion. For quantum fields one also needs an argument showing how the field equation permits generation of the observables from different time bands. We derive the time-slice property from locality and one-sided source solutions in the solution-algebra approach of [\[14\]](#ref-14) [\[15\]](#ref-15) [\[16\]](#ref-16).

*Completeness depends on the chosen system. A local region, a record inside a cosmological horizon and data on an entire Cauchy surface require separate tests.*

**[Lean 4](verification/PROOFS.md#sec-41-1)**　[`Paper.T84`](verification/formal/Unified/PaperCosmos.lean#L387) · [`bounded_factor`](verification/formal/Unified/RelationalGravity.lean#L37) · [`point_profile`](verification/formal/Unified/RelationalGravity.lean#L71) · [`Paper.T85`](verification/formal/Unified/PaperCosmos.lean#L418) · [`Paper.T86`](verification/formal/Unified/PaperCosmos.lean#L441)

<a id="sec-41-2"></a>

### 41.2  Starting from one-sided source solutions

Let spacetime be a topological space $M$ with compact subsets $\mathcal K(M)$. A support is the closure of the nonzero set. Use an additive subgroup $R$ of regular sections with values in a real vector space, an auxiliary class $W$ and operators $P:R\to R$, $D:R\to W$, $T:W\to R$. The operators $P,D$ are local in the sense that agreement near a point gives agreement of outputs there. Require additivity of $D$ on regular sections and $P0=T0=0$. Assume

<a id="eq-408"></a>

$$
DP=0,\qquad L=P+TD,\qquad \mathcal F=\{f\in R:\operatorname{supp}f\in\mathcal K(M),\ Df=0\}. \tag{408}
$$

A band $O$ comes with a switch $\chi$ locally equal to zero or one at each exterior point. Require regularity of $(1-\chi)u+\chi v$ for regular $u,v$. Given $f\in\mathcal F$, require for each of $\alpha=1-\chi$ and $\alpha=\chi$ a regular $u$ and a set $K$ with

<a id="eq-409"></a>

$$
Lu=f,\qquad \operatorname{supp}u\subseteq K,\qquad K\cap\operatorname{supp}\alpha\in\mathcal K(M). \tag{409}
$$

In each such $K$ require uniqueness for the homogeneous auxiliary equation. Only these conditions will be used.

<a id="eq-410"></a>

$$
w\in W,\quad\operatorname{supp}w\subseteq K,\quad DTw=0\quad\Longrightarrow\quad w=0. \tag{410}
$$

**[Lean 4](verification/PROOFS.md#sec-41-2)**　[`green_representative`](verification/formal/Unified/GreenCut.lean#L139) · [`subsidiary`](verification/formal/Unified/GreenCut.lean#L116) · [`local_support`](verification/formal/Unified/GreenCut.lean#L19) · [`constraint_zero`](verification/formal/Unified/GreenCut.lean#L113)

<a id="sec-41-3"></a>

### 41.3  Moving a physical source into the band

#### Enforce the constraint before cutting off

Apply $D$ to each one-sided solution. Locality and $D0=0$ put the support of $Du$ inside $K$. The preceding assumptions give

<a id="eq-411"></a>

$$
0=Df=D(Pu)+D(TDu)=DT(Du),\quad Du=0,\quad Pu=f. \tag{411}
$$

Write $u,v$ for the solutions associated to $1-\chi,\chi$ respectively. From the same physical source form

<a id="eq-412"></a>

$$
g=(1-\chi)u+\chi v,\qquad f_O=f-Pg. \tag{412}
$$

The supports of both products are closed subsets of the respective compact intersections. Thus $g$ has compact support, as does $Pg$ by locality and preservation of zero. Since $DP=0$, we have $Df_O=0$. Near each point outside the band, $g$ equals one of the one-sided solutions. Locality gives $Pg=f$ on that neighborhood. Consequently

<a id="eq-413"></a>

$$
f_O\in\mathcal F,\qquad\operatorname{supp} f_O\subseteq O,\qquad f-f_O=Pg. \tag{413}
$$

If the generators satisfy the field equation $\Phi(f-Pg)=\Phi(f)$, every global generator therefore has a representative inside the band. Equality of the band algebras follows from the source construction.

**[Lean 4](verification/PROOFS.md#sec-41-3)**　[`subsidiary`](verification/formal/Unified/GreenCut.lean#L116) · [`cut_compact`](verification/formal/Unified/GreenCut.lean#L47) · [`stays_physical`](verification/formal/Unified/GreenCut.lean#L130) · [`green_representative`](verification/formal/Unified/GreenCut.lean#L139)

<a id="sec-41-4"></a>

### 41.4  Time slices for matter fields

Fix a real star algebra $\mathcal B$ and generators $\Phi$. Require $\Phi(f-Pg)=\Phi(f)$ for all physical sources $f$ and compactly supported regular $g$. Allow a common collection $C$ of additional observables. Write $\operatorname{alg}^*$ for generation of a unital real star algebra.

<a id="eq-414"></a>

$$
\mathcal B_O=\operatorname{alg}^*(C\cup\{\Phi(f):f\in\mathcal F,\ \operatorname{supp}f\subseteq O\})=\mathcal B_M. \tag{414}
$$

<a id="thm-85"></a>

> **Theorem 85. Matter fields.** Set $D=T=0$. Assume $P$ preserves regularity, is local and preserves zero, and that splicing preserves regularity. For each compactly supported regular source and each cutoff give a regular solution of $Pu=f$ with the compact intersection of §41.2. Then the display holds. If $\mathcal B_M$ is dense in $\mathcal B$ for a topology making both costs continuous, the band and full algebra give equal gains, all integrated totals and $K$.

Proof. Use auxiliary class $\{0\}$ and $K=\operatorname{supp}u$. Section 41.3 gives representatives in the band. The opposite inclusion follows by definition. Apply §37.4 for density. For comparison of two such bands, equality of their algebras suffices without a topology.

**[Lean 4](verification/PROOFS.md#sec-41-4)**　[`Paper.T85`](verification/formal/Unified/PaperCosmos.lean#L418) · [`time_slice`](verification/formal/Unified/FieldNet.lean#L24) · [`equality_algebra`](verification/formal/Unified/FieldNet.lean#L41) · [`field_costs`](verification/formal/Unified/FieldConservation.lean#L19)

<a id="sec-41-5"></a>

### 41.5  Linearized gravity on flat spacetime

On a flat four-dimensional background take $\gamma=\operatorname{diag}(-1,1,1,1)$. Describe perturbations by a trace-reversed symmetric tensor $h$. The calculation needs only four commuting real-linear partial derivatives. Use $\gamma$ to raise and lower indices and $\Box=\partial^\mu\partial_\mu$.

<a id="eq-415"></a>

$$
(Dh)_\nu=\partial^\mu h_{\mu\nu},\quad (Tw)_{\mu\nu}=\partial_\mu w_\nu+\partial_\nu w_\mu-\gamma_{\mu\nu}\partial^\alpha w_\alpha. \tag{415}
$$

<a id="eq-416"></a>

$$
P h=\Box h-TDh,\qquad DTw=\Box w,\qquad P+TD=\Box. \tag{416}
$$

In the second identity $\partial^\mu\partial_\nu w_\mu$ cancels $\partial_\nu\partial^\alpha w_\alpha$. Commutation of derivatives gives $D\Box=\Box D$ and $\Box T=T\Box$ term by term. Consequently,

<a id="eq-417"></a>

$$
DP=D\Box-DTD=0,\qquad PT=\Box T-TDT=0. \tag{417}
$$

These differential identities concern the flat background. Covariant derivatives on curved backgrounds generally fail to commute, so direct substitution misses curvature terms. The expanding model in §42 starts from a separate tensor-mode action.

**[Lean 4](verification/PROOFS.md#sec-41-5)**　[`subsidiary_wave`](verification/formal/Unified/FlatEinstein.lean#L67) · [`linear_bianchi`](verification/formal/Unified/FlatEinstein.lean#L100) · [`fixed_wave`](verification/formal/Unified/FlatEinstein.lean#L108) · [`pure_gauge`](verification/formal/Unified/FlatEinstein.lean#L118)

<a id="sec-41-6"></a>

### 41.6  The constrained gravitational field

<a id="thm-86"></a>

> **Theorem 86. Band conservation for linearized gravity.** Realize the operators of §41.5 locally on regular fields. Assume the wave data below on both sides, regular splicing, the on-shell relation of §41.4, dense generation and continuity of both costs. Then $PT=0$ and each such band recovers the two-input gain, every integrated total and $K$ of the full algebra.

Require additive tensor and vector realizations compatible with $P,D,T$, with injective vector realization. Regular fields are images of symmetric tensors. For every compactly supported regular $f$ and each cutoff $\alpha$ there are symmetric $h$ and a set $K$ such that

<a id="eq-418"></a>

$$
\Box h=f,\quad\operatorname{supp}h\subseteq K,\quad K\cap\operatorname{supp}\alpha\in\mathcal K(M). \tag{418}
$$

Require also that homogeneous vector waves supported in the same $K$ vanish. The identity $DT=\Box$ and injectivity give auxiliary uniqueness. Now $P+TD=\Box$ and $DP=0$ permit the construction in §§41.2–41.4. This proves the theorem.

Existence and support uniqueness for Green operators can be checked separately in suitable globally hyperbolic problems [\[15\]](#ref-15) [\[16\]](#ref-16). Sections 45.3–45.6 derive the generator relation from integration by parts. We do not construct these operators from manifold geometry or quantize the full nonlinear metric.

**[Lean 4](verification/PROOFS.md#sec-41-6)**　[`Paper.T86`](verification/formal/Unified/PaperCosmos.lean#L441) · [`gravity_band`](verification/formal/Unified/GravitySystem.lean#L119) · [`from_waves`](verification/formal/Unified/GravitySystem.lean#L107) · [`green_representative`](verification/formal/Unified/GreenCut.lean#L139)

<a id="sec-42"></a>

## 42  Infinitely many modes on an expanding spacetime

Use conformal time $\tau$ and scale factor $a(\tau)$ on a spatially flat Friedmann–Lemaître–Robertson–Walker background. Fix a compact interval $J=[l,h]$ with $a$ continuous and strictly positive. Start with a reduced action for real modes. For each label $i$ give a constant $\lambda_i$ and a continuous real potential $V_i$.

<a id="eq-419"></a>

$$
L_i=\frac{a^2}{2}\big((q_i')^2-(\lambda_i+V_i)q_i^2\big),\qquad p_i=a^2 q_i'. \tag{419}
$$

Set $r=a^{-2}$ and $k_i=a^2(\lambda_i+V_i)$. The Legendre transform and its partial derivatives give

<a id="eq-420"></a>

$$
\mathcal H_i=\tfrac12(rp_i^2+k_i q_i^2),\qquad q_i'=rp_i,\quad p_i'=-k_i q_i. \tag{420}
$$

Where $a$ is differentiable, elimination of $p_i$ gives

<a id="eq-421"></a>

$$
q_i''+2(a'/a)q_i'+(\lambda_i+V_i)q_i=0. \tag{421}
$$

For example, minimally coupled free scalar modes use $V_i=m^2a^2$. Source-free transverse traceless tensor modes use $V_i=0$. The second variation of the Einstein action, tensor reduction and harmonic expansion enter as model input [\[18\]](#ref-18). The Lean derivation starts with the reduced Lagrangian above.

**[Lean 4](verification/PROOFS.md#sec-42)**　[`legendre`](verification/formal/Unified/FLRWModes.lean#L23) · [`hamilton_eq`](verification/formal/Unified/HamiltonMode.lean#L27) · [`friction`](verification/formal/Unified/FLRWModes.lean#L41) · [`Paper.T87`](verification/formal/Unified/PaperCosmos.lean#L463)

<a id="sec-42-1"></a>

### 42.1  From local existence to the entire interval

First consider $z'=A(\tau)z$ in a real Banach space. Assume the bounded linear operator $A$ is continuous in operator norm on $J$. Compactness supplies $K>0$ with $\|A(\tau)\|\le K$ throughout. For arbitrary data $x$ at the left end of a subinterval put

<a id="eq-422"></a>

$$
R=\|x\|+1,\qquad L=2KR,\qquad \delta=(2K)^{-1}. \tag{422}
$$

In the closed ball of radius $R$ about $x$ one has $\|z\|\le2R$. The vector field is bounded by $L$ and has Lipschitz constant at most $K$. On intervals of length at most $\delta$, $L\delta=R$ gives the Picard–Lindelöf existence bound.

#### The equation at junctions

Use the right endpoint value of one piece as initial data for the next. The two one-sided derivatives at the junction equal $A(\tau)z(\tau)$, so the glued function solves the equation on the union. Finitely many pieces cover $J$. At the endpoints derivatives are taken within the interval.

Apply this to $A_i(q,p)=(rp,-k_iq)$ for each mode. Each mode has its own bound and partition. What matters is existence on the entire interval for each mode, without a uniform bound on all $K_i$.

**[Lean 4](verification/PROOFS.md#sec-42-1)**　[`linear_steps`](verification/formal/Unified/LinearSlab.lean#L13) · [`Slab.glue`](verification/formal/Unified/PatchFlow.lean#L15) · [`across`](verification/formal/Unified/PatchFlow.lean#L65) · [`cauchy`](verification/formal/Unified/HamiltonMode.lean#L44)

<a id="sec-42-2"></a>

### 42.2  An explicit inverse from the symplectic form

For solutions $u,v$ in the same mode put $[u,v]=u_q v_p-u_p v_q$. Differentiating with the canonical equations gives

<a id="eq-423"></a>

$$
[u,v]'=r u_pv_p-k_i u_qv_q+k_i u_qv_q-r u_pv_p=0. \tag{423}
$$

Take $u(l)=(1,0)$ and $v(l)=(0,1)$. Then $[u,v]=1$ throughout. Define linear maps

<a id="eq-424"></a>

$$
F_\tau(x)=x_q u(\tau)+x_p v(\tau),\qquad B_\tau(y)=([y,v(\tau)],[u(\tau),y]). \tag{424}
$$

Expanding determinants gives three identities below. The two brackets of any solution $z$ against this basis are constant, so $B_\tau z(\tau)=z(l)$. Applying $F_\tau$ gives uniqueness.

<a id="eq-425"></a>

$$
B_\tau F_\tau=F_\tau B_\tau=1,\qquad [F_\tau x,F_\tau y]=[x,y]. \tag{425}
$$

For data $x$ at any $\sigma\in J$, the full solution is $\tau\mapsto F_\tau B_\sigma x$. This inverse comes from the differential equation. A symplectic transformation alone does not supply a unitary implementer in an infinite-dimensional quantum representation.

**[Lean 4](verification/PROOFS.md#sec-42-2)**　[`wronskian`](verification/formal/Unified/HamiltonMode.lean#L59) · [`area`](verification/formal/Unified/CanonicalFlow.lean#L52) · [`reconstruction`](verification/formal/Unified/CanonicalFlow.lean#L61) · [`Slab.determined`](verification/formal/Unified/CanonicalFlow.lean#L79)

<a id="sec-42-3"></a>

### 42.3  The Cauchy problem without a common ultraviolet cutoff

Let $I$ be any index set. Use the algebraic direct sum of canonical planes for phase space. Each label has finite support, while the experiment can involve arbitrarily many modes and unbounded frequencies.

<a id="eq-426"></a>

$$
\mathcal P=\bigoplus_{i\in I}\mathbb R^2,\qquad \Omega(x,y)=\sum_{i\in I}[x_i,y_i]. \tag{426}
$$

The form is bilinear and alternating. A nonzero coordinate pairs nontrivially with a vector supported at that coordinate, proving nondegeneracy. Take the modewise sums $\mathbf{F}_\tau,\mathbf{B}_\tau$. Zero data remain zero, preserving finite support.

<a id="eq-427"></a>

$$
\mathbf{B}_\tau=\mathbf{F}_\tau^{-1},\qquad \Omega(\mathbf{F}_\tau x,\mathbf{F}_\tau y)=\Omega(x,y). \tag{427}
$$

<a id="thm-87"></a>

> **Theorem 87. Cauchy problem on the whole interval.** Under the continuity and positivity conditions of §42, for every $\sigma\in J$ and $x\in\mathcal P$ there is a unique modewise solution with value $x$ at $\sigma$. Uniqueness is on $J$.

Take $z(\tau)=\mathbf{F}_\tau\mathbf{B}_\sigma x$. Section 42.2 proves the equation and the specified data in every coordinate. Another solution agrees in every coordinate and hence as a finitely supported function.

**[Lean 4](verification/PROOFS.md#sec-42-3)**　[`Paper.T87`](verification/formal/Unified/PaperCosmos.lean#L463) · [`nondegenerate`](verification/formal/Unified/ModeSpace.lean#L62) · [`canonical`](verification/formal/Unified/SlabDynamics.lean#L31) · [`canonical_back`](verification/formal/Unified/SlabDynamics.lean#L35) · [`cauchy_data`](verification/formal/Unified/SlabDynamics.lean#L56)

<a id="sec-42-4"></a>

### 42.4  Cosmological conservation on a field algebra

Let $W_\tau(x)$ be slice-labelled generators in one solution algebra. Identify labels propagated along the same classical solution, requiring for each solution $z$ that

<a id="eq-428"></a>

$$
W_\tau(z(\tau))=W_l(z(l)),\qquad \mathcal B_\tau=\operatorname{alg}^*(C\cup W_\tau(\mathcal P)). \tag{428}
$$

<a id="thm-88"></a>

> **Theorem 88. Conservation for the complete mode system.** Under Theorem 87 and the solution relation above, any fixed pair of inputs on the solution algebra yields the same gains, all prior totals, $K$ and the unique spectral measure of Theorem 80 on every slice.

Proof. For any label $x$ at $\tau$, Theorem 87 constructs a solution through it. Its generator therefore belongs to the initial range. Arbitrary initial data give the opposite inclusion. Hence

<a id="eq-429"></a>

$$
W_\tau(\mathcal P)=W_l(\mathcal P),\qquad \mathcal B_\tau=\mathcal B_l,\qquad \mu_\tau=\mu_l. \tag{429}
$$

The identity reduces the optimizations to one decision set. It does not require $W_\tau(x)=W_l(x)$ at a fixed label or postulate a global unitary group acting on the pair.

**[Lean 4](verification/PROOFS.md#sec-42-4)**　[`Paper.T88`](verification/formal/Unified/PaperCosmos.lean#L478) · [`slice_range`](verification/formal/Unified/SlabDynamics.lean#L76) · [`equal_sector`](verification/formal/Unified/CosmicField.lean#L21) · [`local_relation`](verification/formal/Unified/SlabDynamics.lean#L70)

<a id="sec-42-5"></a>

### 42.5  When is the result global?

<a id="thm-89"></a>

> **Theorem 89. Extension to a specified full algebra.** Retain Theorem 88. Suppose the real star algebra generated on the initial slice is dense in an ambient algebra in a topology making the two costs continuous. Every slice then has the same gains, all integrated totals and $K$ as the ambient algebra.

Proof. The range argument in Theorem 88 identifies the generated algebras. Continuity gives simultaneous approximation of the two costs of each ambient decision. Inclusion supplies the other direction of simulation and proves the equalities.

#### Roles of dynamics and of the comparison

The equations provide two-way determination of slice data. The quantization rule identifies labels for the same solution. Inputs come from a common pair of preparations on solutions. The proof uses all three steps. Choosing an instantaneous vacuum anew at each time may fail to give pullbacks of one $\eta$.

The next section constructs a realization from scratch and proves coexistence with failure of unitary implementation in that representation. Section 44 then gives an extension without operator-norm density.

**[Lean 4](verification/PROOFS.md#sec-42-5)**　[`Paper.T89`](verification/formal/Unified/PaperCosmos.lean#L499) · [`cosmic_complete`](verification/formal/Unified/CosmicField.lean#L44) · [`Paper.T78`](verification/formal/Unified/PaperCosmos.lean#L243) · [`Paper.T95`](verification/formal/Unified/PaperClosure.lean#L11)

<a id="sec-43"></a>

## 43  A quantum field in an expanding universe

Take any mode set $I$ and positive widths $d_i$. Start with a Gaussian representation on the initial slice. Write $\mathrm i$ for the imaginary unit and take the complex inner product linear in the second argument. For $x=(q_i,p_i)_i\in\mathcal P$ set

<a id="eq-430"></a>

$$
z_i(x)=d_iq_i+\mathrm i\,p_i/(2d_i),\qquad N(x)=\sum_i |z_i(x)|^2. \tag{430}
$$

Label supports make the following sums finite. Taking real and imaginary parts gives

<a id="eq-431"></a>

$$
g(x,y)=\sum_i\overline{z_i(x)}z_i(y)=\frac{N(x)+N(y)-N(y-x)}2+\frac{\mathrm i}2\Omega(x,y). \tag{431}
$$

Write $A(x)=e^{-N(x)/2}$. Define the proposed coherent-vector inner product by

<a id="eq-432"></a>

$$
\mathcal K(x,y)=A(y-x)e^{\mathrm i\Omega(x,y)/2}=\overline{A(x)}A(y)e^{g(x,y)}. \tag{432}
$$

Here $N$ is the quadratic form of the chosen representation. Symplectic evolution preserves $\Omega$ and may change $N$. This distinction lets us test conservation and unitary implementation separately.

**[Lean 4](verification/PROOFS.md#sec-43)**　[`Paper.T90`](verification/formal/Unified/PaperCosmos.lean#L518) · [`Paper.T91`](verification/formal/Unified/PaperCosmos.lean#L532) · [`Paper.T92_field`](verification/formal/Unified/PaperCosmos.lean#L571) · [`Paper.T94`](verification/formal/Unified/PaperCosmos.lean#L604) · [`Paper.T96`](verification/formal/Unified/PaperClosure.lean#L26)

<a id="sec-43-1"></a>

### 43.1  Positivity of the Gaussian kernel

Given finitely many labels $S$ and complex coefficients $c_x$, take $M$ to be the finite union of their supports. Consider the forms of the entrywise powers

<a id="eq-433"></a>

$$
Q_n(c)=\sum_{x,y\in S}\overline{c_x}c_y\,g(x,y)^n,\qquad Q_0(c)=\left|\sum_x c_x\right|^2. \tag{433}
$$

Expand one extra factor $g$, interchange the finite sums and obtain the recursion

<a id="eq-434"></a>

$$
Q_{n+1}(c)=\sum_{i\in M}Q_n\big((c_x z_i(x))_{x\in S}\big). \tag{434}
$$

The complex exponential series converges entrywise and can be interchanged with a finite quadratic sum. The coefficients $1/n!$ are nonnegative, and the limiting real part stays nonnegative. Hermitian symmetry makes the form real. Multiplying the coefficients by $A(x)$ gives

<a id="eq-435"></a>

$$
\sum_{x,y\in S}\overline{c_x}c_y\mathcal K(x,y)=\sum_{n=0}^\infty\frac{Q_n(cA)}{n!}\ge0. \tag{435}
$$

We can now use the kernel on finite formal sums. The separated completion identifies zero-norm vectors, so strict positive definiteness of the Gram matrices is unnecessary.

**[Lean 4](verification/PROOFS.md#sec-43-1)**　[`gram_power`](verification/formal/Unified/GramPositive.lean#L19) · [`exp_gram`](verification/formal/Unified/GramPositive.lean#L44) · [`Coherent.positive`](verification/formal/Unified/GaussianKernel.lean#L68) · [`Coherent.factor`](verification/formal/Unified/GaussianKernel.lean#L58)

<a id="sec-43-2"></a>

### 43.2  Hilbert completion and the Weyl relations

<a id="thm-90"></a>

> **Theorem 90. Gaussian realization.** For any positive widths there exist a complex Hilbert space $\mathcal H$, a total family of unit vectors $e_x$ with overlap $\mathcal K$ and Weyl operators $W(u)$ acting as follows. Totality means density of the linear span.

<a id="eq-436"></a>

$$
W(u)e_x=e^{-\mathrm i\Omega(u,x)/2}\,e_{u+x}. \tag{436}
$$

Use the kernel to define a semi-inner product on finite formal sums $\sum_x c_x e_x$. Cancellation of phases gives

<a id="eq-437"></a>

$$
\langle W(u)e_x,W(u)e_y\rangle=\mathcal K(x,y). \tag{437}
$$

These maps preserve the null space and extend continuously to the separated completion. Apply the action twice to each $e_x$, use bilinearity of $\Omega$ and extend by density to obtain

<a id="eq-438"></a>

$$
W(0)=1,\quad W(u)W(v)=e^{-\mathrm i\Omega(u,v)/2}W(u+v),\quad W(u)^*=W(-u). \tag{438}
$$

With $x=0$ we see that $e_0$ is cyclic and $\langle e_0,W(u)e_0\rangle=A(u)$ is the vacuum expectation.

**[Lean 4](verification/PROOFS.md#sec-43-2)**　[`Paper.T90`](verification/formal/Unified/PaperCosmos.lean#L518) · [`ket_pair`](verification/formal/Unified/KetSpace.lean#L45) · [`isometry`](verification/formal/Unified/KetSpace.lean#L63) · [`canonical_relations`](verification/formal/Unified/WeylRelations.lean#L39)

<a id="sec-43-3"></a>

### 43.3  Regularity and infinite dimension

Fix $x,y$. Since $N(rx)=r^2N(x)$, the kernel gives $\langle e_{rx+y},e_{sx+y}\rangle\to1$ as $s\to r$. Squared distance between unit vectors is two minus twice the real overlap. Hence coherent vectors are continuous along lines. Including the phase gives continuity of $W(rx)v$ for finite coherent sums $v$.

<a id="eq-439"></a>

$$
\|W(rx)v-W(rx)v_n\|=\|v-v_n\|. \tag{439}
$$

This gives Weyl regularity, namely strong continuity of $r\mapsto W(rx)$. Take a label $k_j(b)$ supported on the momentum of mode $j$ only. Set

<a id="eq-440"></a>

$$
k_j(b)_j=(0,2d_j b),\quad g_b=e^{-b^2/2},\quad f_j=e_{k_j(1)}-g_1e_0. \tag{440}
$$

Different indices give disjoint supports and zero symplectic pairing. Their overlap factors as a product of two amplitudes. Therefore

<a id="eq-441"></a>

$$
\langle f_j,f_k\rangle=0\quad(j\ne k),\qquad f_j\ne0. \tag{441}
$$

The diagonal calculation gives $\|f_j\|^2=1-e^{-1}>0$. For infinite $I$ this produces infinitely many pairwise orthogonal nonzero vectors. The constructed space is therefore infinite dimensional.

**[Lean 4](verification/PROOFS.md#sec-43-3)**　[`ket_line`](verification/formal/Unified/RegularWeyl.lean#L29) · [`Weyl_on_span`](verification/formal/Unified/RegularWeyl.lean#L46) · [`strong`](verification/formal/Unified/RegularWeyl.lean#L58) · [`Coherent.independent`](verification/formal/Unified/InfiniteField.lean#L34) · [`unbounded_dimension`](verification/formal/Unified/InfiniteField.lean#L46)

<a id="sec-43-4"></a>

### 43.4  A direct obstruction to implementation

For finite linear combinations $v,w$ of coherent vectors, $k_j(b)$ is disjoint from all the relevant supports outside a finite set of indices. The kernel and Weyl action give

<a id="eq-442"></a>

$$
\langle v,W(k_j(b))w\rangle=g_b\langle v,w\rangle\qquad (j\notin F_{v,w},\ |F_{v,w}|<\infty). \tag{442}
$$

We need the following consequence. If $\langle v,W(k_j(b))v\rangle=z$ for infinitely many $j$ for some $v\in\mathcal H$, then $z=g_b\|v\|^2$. For any finite sum $w$ choose one such $j$ outside its exceptional set. Unitarity and Cauchy–Schwarz give

<a id="eq-443"></a>

$$
\left|z-g_b\|w\|^2\right|\le\|v-w\|(\|v\|+\|w\|). \tag{443}
$$

<a id="thm-91"></a>

> **Theorem 91. An isometric obstruction.** For $b>1$ there is no complex-linear isometry $U$ for which the next identity holds for infinitely many $j$.

<a id="eq-444"></a>

$$
W(k_j(b))Ue_0=U W(k_j(1))e_0. \tag{444}
$$

Otherwise take $v=Ue_0$. The preceding consequence gives $g_1=g_b$, contradicting $b>1$.

**[Lean 4](verification/PROOFS.md#sec-43-4)**　[`Paper.T91`](verification/formal/Unified/PaperCosmos.lean#L532) · [`finite_coeff`](verification/formal/Unified/FiniteExcitation.lean#L53) · [`tail_frequent`](verification/formal/Unified/NoImplementer.lean#L23) · [`no_spatial_unitary`](verification/formal/Unified/NoImplementer.lean#L55)

<a id="sec-43-5"></a>

### 43.5  Radiation background and integer-frequency solutions

<a id="thm-92"></a>

> **Theorem 92. Expansion and nonimplementability.** Take $J=[0,2\pi]$, $a(\tau)=1+\tau$, $\kappa>0$ and zero cosmological constant. The following background satisfies the reduced flat radiation equations. For $V_i=0$, if infinitely many $\lambda_i$ are squares of positive integers, the original slice labels on the next page have no common unitary implementer in the Gaussian representation of Theorem 90, and Theorem 88 holds.

<a id="eq-445"></a>

$$
\rho=\frac{3}{\kappa a^4},\qquad P=\frac{\rho}{3},\qquad \mathcal H=\frac{a'}a. \tag{445}
$$

<a id="eq-446"></a>

$$
3\mathcal H^2=\kappa a^2\rho,\quad 2a''/a-\mathcal H^2=-\kappa a^2 P,\quad\rho'=-3\mathcal H(\rho+P). \tag{446}
$$

When $\lambda_i=n^2$ with positive integer $n$, the exact solution starting at $(q,p)=(0,m)$ is

<a id="eq-447"></a>

$$
q=\frac{m\sin(n\tau)}{na},\qquad p=m\left(a\cos(n\tau)-\frac{\sin(n\tau)}n\right). \tag{447}
$$

Differentiation gives $a^2q'=p$ and $p'=-a^2n^2q$. At the endpoint the sine vanishes and the cosine is one. Uniqueness gives $\mathbf{F}_{2\pi}(0,m)=(0,bm)$ on these modes with $b=1+2\pi>1$.

**[Lean 4](verification/PROOFS.md#sec-43-5)**　[`Paper.T92`](verification/formal/Unified/PaperCosmos.lean#L543) · [`Paper.T92_response`](verification/formal/Unified/PaperCosmos.lean#L559) · [`pulse_mode`](verification/formal/Unified/Radiation.lean#L37) · [`endpoint`](verification/formal/Unified/Radiation.lean#L46)

<a id="sec-43-6"></a>

### 43.6  Unitary implementation at unchanged labels

In the representation of Theorem 90 define

<a id="eq-448"></a>

$$
W_\tau(x)=W(\mathbf{B}_\tau x),\qquad W_\tau(\mathbf{F}_\tau x)=W(x)=W_0(x). \tag{448}
$$

Reconstruction makes $W_\tau(z(\tau))$ constant along every solution $z$. Symplecticity of the inverse gives the same Weyl relations on each slice. Theorem 88 proves conservation for any common pair of inputs. Now suppose a unitary $U$ satisfied

<a id="eq-449"></a>

$$
W_{2\pi}(x)U=UW_0(x)\qquad(x\in\mathcal P). \tag{449}
$$

Substitute $x=\mathbf{F}_{2\pi}y$ and rearrange to get

<a id="eq-450"></a>

$$
W(\mathbf{F}_{2\pi}y)U^{-1}=U^{-1}W(y). \tag{450}
$$

Apply Theorem 91 on the vacuum to get a contradiction. The Gaussian representation and the unrescaled canonical variables are fixed. Changing the field variables, complex structure or representation requires a new implementation analysis.

*This excludes spatial implementation of the specified label change. It gives no general verdict on unitarity in quantum gravity.*

**[Lean 4](verification/PROOFS.md#sec-43-6)**　[`Paper.T92_field`](verification/formal/Unified/PaperCosmos.lean#L571) · [`label_CCR`](verification/formal/Unified/ExpandingWeyl.lean#L44) · [`label_law`](verification/formal/Unified/ExpandingWeyl.lean#L35) · [`Radiation.impossible`](verification/formal/Unified/ExpandingWeyl.lean#L54) · [`dilation`](verification/formal/Unified/ExpandingWeyl.lean#L17)

<a id="sec-43-7"></a>

### 43.7  Choosing a positive finite experiment

<a id="thm-93"></a>

> **Theorem 93. A half-bit bound.** In a real linear decision space containing the unit, suppose some $Y$ gives $\omega(Y)\ne\sigma(Y)$. Take $\eta=(3\omega+\sigma)/4$. Every interior gain is positive and satisfies the following bounds.

<a id="eq-451"></a>

$$
0<G_{\omega,\eta}(t)\le\frac{t}{2(1+t)},\qquad 0<K_{\omega,\eta}\le\frac{\ln 2}2. \tag{451}
$$

If the gain vanished, the constant $Z=t1$ would be optimal. The residual along $Y$ is $t(1-t)(\omega(Y)-\eta(Y))\ne0$, contradicting the line test of §37.5. Integration of the continuous positive gain is strictly positive.

First take $\beta=(\omega+\sigma)/2$. Using $\omega(X)^2\le\omega(X^*X)$ with $u=\omega(Z)$ gives

<a id="eq-452"></a>

$$
R^{\omega,\beta}_t(Z)\ge t(1-u)^2+(1-t)u^2/2\ge\frac{t(1-t)}{1+t}. \tag{452}
$$

Hence $G_{\omega,\beta}\le t/(1+t)$. Mix the reference equally with $\omega$ again. For identical inputs risk is at least $t(1-t)$. The mixed infimum is at least the mean of the two infima, so the gain is at most half the previous gain. Integration yields the bound.

**[Lean 4](verification/PROOFS.md#sec-43-7)**　[`Paper.T93`](verification/formal/Unified/PaperCosmos.lean#L592) · [`finite_signal`](verification/formal/Unified/FiniteSignal.lean#L35) · [`prior_positive`](verification/formal/Unified/MixedReference.lean#L21) · [`dilute_total`](verification/formal/Unified/HalfBit.lean#L40)

<a id="sec-43-8"></a>

### 43.8  Two tensor polarizations at each nonzero wave vector

Use a flat three-torus of period $2\pi$ in each direction. Wave vectors are $k\in\mathbb Z^3\setminus\{0\}$ with $\lambda_k=|k|^2$. For a pair $\{k,-k\}$ one label denotes a cosine and the other a sine. Homogeneous tensor modes are omitted.

On real symmetric three by three matrices consider the following linear map. Its kernel imposes transversality and zero trace.

<a id="eq-453"></a>

$$
\mathcal L_k(H)=(Hk,\operatorname{tr}H)\in\mathbb R^3\times\mathbb R. \tag{453}
$$

For prescribed $(x,s)$ let $N=k^\top k>0$ and $D=x^\top k$. The following symmetric matrix is a preimage.

<a id="eq-454"></a>

$$
H=\frac{xk^\top+kx^\top}{N}-\frac{Dkk^\top}{N^2}+\frac{s-D/N}{2}\left(1-\frac{kk^\top}{N}\right). \tag{454}
$$

The first two terms together send $k$ to $x$ and have trace $D/N$. Thus the rank is four and the nullity is $6-4=2$. This supplies two independent real polarization coordinates. Absorb the reduced tensor action's constant into mode normalization and use §42 with $V_i=0$.

**[Lean 4](verification/PROOFS.md#sec-43-8)**　[`Paper.T94_tensor`](verification/formal/Unified/PaperCosmos.lean#L626) · [`onto`](verification/formal/Unified/TensorTrace.lean#L32) · [`positive_freq`](verification/formal/Unified/TensorTorus.lean#L17) · [`band`](verification/formal/Unified/TensorTorus.lean#L39)

<a id="sec-43-9"></a>

### 43.9  Four conclusions in a single model

Labels pair nonzero lattice vectors with two polarizations. Fix $d_i=\sqrt{\sqrt{\lambda_i}/2}$. Choose the first polarization $j$ at $(1,0,0)$ and take the vacuum $e_0$ and displaced vector $e_v$ for $\omega,\sigma$. Use $\eta=(3\omega+\sigma)/4$.

<a id="eq-455"></a>

$$
v_j=(\pi/(2d_j),0),\quad v_i=0\ (i\ne j),\quad \Omega(v,k_j(1))=\pi. \tag{455}
$$

<a id="eq-456"></a>

$$
Y=W(k_j(1)),\qquad \omega(Y)=e^{-1/2},\qquad \sigma(Y)=-e^{-1/2}. \tag{456}
$$

<a id="thm-94"></a>

> **Theorem 94. Radiation on the torus.** For any $\kappa>0$ the background equations of §43.5 hold and each nonzero wave vector has two tensor polarizations. There is an infinite-dimensional regular Weyl representation without a unitary implementing the endpoint change of the original labels. In it the stated pair satisfies the conservation of Theorem 88 and the positive finite bound of Theorem 93 on every slice.

Proof. The vectors $(n,0,0)$, $n=1,2,\ldots$, provide infinitely many resonances. Theorems 87 and 90 construct the solutions and representation. Section 43.3 proves regularity and infinite dimension. Theorem 92 excludes implementation. The display supplies the distinguishing decision of Theorem 93.

**[Lean 4](verification/PROOFS.md#sec-43-9)**　[`Paper.T94`](verification/formal/Unified/PaperCosmos.lean#L604) · [`regular_infinite`](verification/formal/Unified/PhysicalSector.lean#L17) · [`Torus.witness`](verification/formal/Unified/TensorTorus.lean#L75) · [`signal`](verification/formal/Unified/GaussianSignal.lean#L45) · [`opposite_value`](verification/formal/Unified/GaussianSignal.lean#L26)

<a id="sec-44"></a>

## 44  From field generators to a von Neumann algebra

Field measurements often use a closure of the generator algebra. Since the reading uses an infimum over all allowed decisions, enlarging the algebra could improve the gain. We prove invariance under passage to the bicommutant for an explicit class of states.

Let $H$ be any complex Hilbert space and $S\subset B(H)$ a unital complex star subalgebra. A prime denotes the commutant in all bounded operators. Set $M=S''$. Take two inputs of Definition 10 on $B(H)$, implemented by square-summable families $x=(x_i)_{i\in I}$ and $y=(y_j)_{j\in J}$ in this sense.

<a id="eq-457"></a>

$$
\omega(L^*L)=\sum_i\|Lx_i\|^2,\qquad \eta(L^*L)=\sum_j\|Ly_j\|^2\qquad (L\in B(H)). \tag{457}
$$

<a id="thm-95"></a>

> **Theorem 95. Invariance under closure.** The algebra $M$ is the smallest von Neumann algebra containing $S$. For each decision in $M$ a single decision in $S$ can approximate both costs to any prescribed accuracy. Consequently

<a id="eq-458"></a>

$$
G_S(s)=G_M(s)\ (0<s<1),\quad I_\nu(S)=I_\nu(M)\ (\forall\nu),\quad K_S=K_M. \tag{458}
$$

Proof. Taking commutants reverses inclusion and $S\subseteq S''$, so $S'''=S'$. Hence $M=M''$ and $M\subseteq N$ whenever $S\subseteq N=N''$. We now prove the cost approximation.

**[Lean 4](verification/PROOFS.md#sec-44)**　[`Paper.T95`](verification/formal/Unified/PaperClosure.lean#L11) · [`sub_generated`](verification/formal/Unified/NormalCosts.lean#L31) · [`smallest`](verification/formal/Unified/ClosedField.lean#L12) · [`generated_eq`](verification/formal/Unified/NormalCosts.lean#L19) · [`implements_iff`](verification/formal/Unified/NormalVectors.lean#L21)

<a id="sec-44-1"></a>

### 44.1  Testing a square-summable family at once

Let $L^{(I)}$ act coordinatewise on $H_I=\ell^2(I,H)$. It is bounded and lifting respects adjoints. Write $\iota_j$ for insertion into coordinate $j$ and $\pi_i$ for projection onto coordinate $i$.

<a id="eq-459"></a>

$$
\|L^{(I)}x\|^2\le\|L\|^2\|x\|^2,\qquad P_{ij}=\pi_i P\iota_j\quad(P\in B(H_I)). \tag{459}
$$

<a id="eq-460"></a>

$$
P L^{(I)}=L^{(I)}P\iff \forall i,j,\quad P_{ij}L=LP_{ij}. \tag{460}
$$

If $P$ commutes with every lift from $S$, then all $P_{ij}$ lie in $S'$. Given $T\in S''$, it commutes with each $P_{ij}$. The converse implication gives commutation of $P$ with $T^{(I)}$.

Let $P$ be the orthogonal projection onto the following closed subspace. Its range is invariant under the lifts of $L\in S$ and their adjoints because $S$ is closed under multiplication and adjoints. The orthogonal complement is invariant too, giving the required commutation.

<a id="eq-461"></a>

$$
K_x=\overline{\{L^{(I)}x:L\in S\}},\qquad T^{(I)}x=T^{(I)}Px=PT^{(I)}x\in K_x. \tag{461}
$$

**[Lean 4](verification/PROOFS.md#sec-44-1)**　[`amplify_commutation`](verification/formal/Unified/OperatorMatrices.lean#L59) · [`joint_approximation`](verification/formal/Unified/JointOrbit.lean#L55) · [`Amplify.commutes`](verification/formal/Unified/JointOrbit.lean#L41) · [`lift_at`](verification/formal/Unified/Amplification.lean#L56)

<a id="sec-44-2"></a>

### 44.2  A decision and its adjoint together

The false-alarm cost uses $LL^*$, so we also need to approximate $L^*$. Separate approximations using different operators would leave a gap. Regard $H_I$ as a real Hilbert space. For binary selectors $b_i$ define a real-linear test.

<a id="eq-462"></a>

$$
F_x(L)_i=\begin{cases} Lx_i & b_i=1,\\ L^*x_i & b_i=0.\end{cases} \tag{462}
$$

Take $z$ orthogonal to $F_x(S)$. Set $(u_i,v_i)=(x_i,z_i)$ when $b_i=1$ and $(z_i,x_i)$ otherwise. Conjugation preserves real parts, so summing over coordinates gives

<a id="eq-463"></a>

$$
\langle F_x(L),z\rangle_{\mathbb R}=\langle L^{(I)}u,v\rangle_{\mathbb R}. \tag{463}
$$

The right side vanishes for $L\in S$. Apply §44.1 to $u$ and use continuity of the inner product to get zero also at $T\in S''$. Thus $F_x(T)$ belongs to the double real orthogonal complement of $F_x(S)$.

<a id="eq-464"></a>

$$
F_x(T)\in F_x(S)^{\perp\perp}=\overline{F_x(S)}. \tag{464}
$$

**[Lean 4](verification/PROOFS.md#sec-44-2)**　[`double_approximation`](verification/formal/Unified/StrongStar.lean#L67) · [`Amplify.pairing`](verification/formal/Unified/StrongStar.lean#L58) · [`tests_at`](verification/formal/Unified/StrongStar.lean#L47) · [`real_sum`](verification/formal/Unified/StrongStar.lean#L53)

<a id="sec-44-3"></a>

### 44.3  Two-way simulation and equality at closure

Use the disjoint union of $I$ and $J$, with $x$ and selector one on the first part, $y$ and selector zero on the second. Restriction to each set of coordinates is continuous. Section 44.2 now gives

<a id="eq-465"></a>

$$
(T^{(I)}x,(T^*)^{(J)}y)\in\overline{\{(L^{(I)}x,(L^*)^{(J)}y):L\in S\}}. \tag{465}
$$

For a vector pair $(u,v)$ on either side, implementation writes the two costs as continuous functions.

<a id="eq-466"></a>

$$
m=\|x-u\|^2,\qquad a=\|v\|^2. \tag{466}
$$

For any $\varepsilon>0$ the open set where both costs lie within $\varepsilon$ of their targets contains the image of some $L\in S$. Thus $M\preceq S$. Inclusion gives $S\preceq M$. Both contain all real scalar decisions, so two-way comparison proves Theorem 95.

#### Scope of the assumptions

The proof requires no norm density of operators, separability or optimal decision. We assume the two vector implementations directly. For inputs given only on an abstract algebra one must check this condition in the chosen representation.

**[Lean 4](verification/PROOFS.md#sec-44-3)**　[`Amplify.simultaneous`](verification/formal/Unified/PairedTest.lean#L51) · [`realizes`](verification/formal/Unified/NormalCosts.lean#L40) · [`normal_recovery`](verification/formal/Unified/NormalCosts.lean#L51) · [`same_information`](verification/formal/Unified/NormalCosts.lean#L71) · [`Paper.T95`](verification/formal/Unified/PaperClosure.lean#L11)

<a id="sec-44-4"></a>

### 44.4  Verifying the states on the field algebra

For a unit vector $v$ use the real reading $\omega_v(L)=\operatorname{Re}\langle v,Lv\rangle$. A singleton and a pair suffice to implement the inputs of §43.9. The two vectors need not be orthogonal.

<a id="eq-467"></a>

$$
\omega_v(L^*L)=\|Lv\|^2,\quad x=(v),\quad y=(\sqrt{3/4}\,v,\ w/2),\quad \|w\|=1. \tag{467}
$$

Let $W_\tau$ be the solution readout of Theorem 88. Upon adjoining $i1$ to the common set, the real star algebra is closed under complex scalars. Indeed $z1=(\operatorname{Re}z)1+(\operatorname{Im}z)i1$, so viewing it as a complex star algebra preserves its underlying decisions.

<a id="eq-468"></a>

$$
S_\tau=\operatorname{alg}_{\mathbb C}^{*}\{1,W_\tau(f):f\in\mathcal P\},\qquad M_\tau=S_\tau''. \tag{468}
$$

Two-sided extension of solutions gives $S_l=S_\tau$. Apply Theorem 95. For any implemented pair and any background allowed in §42 we obtain

<a id="eq-469"></a>

$$
G_{S_l}=G_{M_\tau},\qquad I_\nu(S_l)=I_\nu(M_\tau),\qquad K_{S_l}=K_{M_\tau}. \tag{469}
$$

**[Lean 4](verification/PROOFS.md#sec-44-4)**　[`vector_square`](verification/formal/Unified/NormalVectors.lean#L31) · [`pure_test`](verification/formal/Unified/NormalVectors.lean#L38) · [`mixed_test`](verification/formal/Unified/NormalVectors.lean#L44) · [`smallest`](verification/formal/Unified/ClosedField.lean#L12) · [`von_neumann_field`](verification/formal/Unified/ClosedField.lean#L43)

<a id="sec-44-5"></a>

### 44.5  The expanding example after closure

<a id="thm-96"></a>

> **Theorem 96. Conservation in the same infinite-dimensional representation.** There exist a regular representation, solutions and inputs as in Theorem 94 giving both the conclusions of §43.9 and the following closed-algebra statements. For every $\tau\in[0,2\pi]$,

<a id="eq-470"></a>

$$
G_{M_\tau}=G_{M_0},\quad I_\nu(M_\tau)=I_\nu(M_0)\ (\forall\nu),\quad K_{M_\tau}=K_{M_0}. \tag{470}
$$

<a id="eq-471"></a>

$$
0<G_{M_\tau}(s)\le\frac{s}{2(1+s)}\quad(0<s<1),\qquad 0<K_{M_\tau}\le\frac{\ln 2}{2}. \tag{471}
$$

Proof. Use the mode solutions $F$ and Gaussian family $G$ of Theorem 94. Substitute the vacuum and displaced vectors in §44.4 and apply its last identities at $\tau$ and zero. The readings all agree with those of the initial algebra, giving the bounds and conservation. The obstruction at the endpoints still needs only the original Weyl operators.

The conclusion requires neither $M_\tau=B(H)$ nor a prescribed form of time-dependent vacuum at every instant. Choosing an instantaneous vacuum afresh as reference requires a separate comparison with the original reference.

**[Lean 4](verification/PROOFS.md#sec-44-5)**　[`Paper.T96`](verification/formal/Unified/PaperClosure.lean#L26) · [`Paper.T94`](verification/formal/Unified/PaperCosmos.lean#L604) · [`closed_signal`](verification/formal/Unified/ClosedTorus.lean#L24) · [`regular_infinite`](verification/formal/Unified/PhysicalSector.lean#L17) · [`Paper.T92_field`](verification/formal/Unified/PaperCosmos.lean#L571)

<a id="sec-44-6"></a>

### 44.6  A nonzero lower bound from one field probe

<a id="thm-97"></a>

> **Theorem 97. Explicit two-sided bounds.** In the model of Theorem 96 the following hold on every slice for either $D=S_\tau$ or $D=M_\tau$.

<a id="eq-472"></a>

$$
\frac{s(1-s)}{4e}\le G_D(s)\le\frac{s}{3+s}\quad(0<s<1),\qquad \frac{1}{8e}\le K_D\le\ln\frac43. \tag{472}
$$

Proof. Let a unital real decision space contain a unitary probe $Y$. Put $\Delta=\omega(Y)-\eta(Y)$ and $d=s(1-s)\Delta$. As $Y^*Y=YY^*=1$, the quadratic coefficient along $Y$ is one. Expanding risk around the scalar baseline gives

<a id="eq-473"></a>

$$
R_s(s1+dY)=s(1-s)-2d^2+d^2,\qquad G_D(s)\ge s(1-s)\Delta^2. \tag{473}
$$

For $Y$ from §43.9 we get $\Delta=e^{-1/2}/2$. For any decision $Z$ set $u=\omega(Z)$. Drop the nonnegative contribution from $\sigma$ and use nonnegative variances for both squares.

<a id="eq-474"></a>

$$
R_s(Z)\ge s(1-u)^2+\tfrac34(1-s)u^2\ge\frac{3s(1-s)}{3+s}. \tag{474}
$$

Take the infimum to get the upper bound on gain. Both bounds hold in $S_\tau$ and pass to $M_\tau$ by Theorem 95. Integration follows on the next page.

**[Lean 4](verification/PROOFS.md#sec-44-6)**　[`Paper.T97`](verification/formal/Unified/PaperSignal.lean#L18) · [`signal_size`](verification/formal/Unified/ProbeAmplitude.lean#L12) · [`probe_lower`](verification/formal/Unified/SignalBounds.lean#L14) · [`reference_upper`](verification/formal/Unified/SignalBounds.lean#L33) · [`signal_interval`](verification/formal/Unified/ProbeAmplitude.lean#L28)

<a id="sec-44-7"></a>

### 44.7  From the prior curve to total information

The total $K_D$ is the area under $G_D(s)/s$ on the unit interval. The factor $s$ in the lower bound cancels the singular weight. Both endpoints lie outside the integration domain.

<a id="eq-475"></a>

$$
\int_0^1\frac{1-s}{4e}\,ds=\frac{1}{8e}\le K_D\le\int_0^1\frac{ds}{3+s}=\ln\frac43. \tag{475}
$$

![Analytic envelopes for the prior integrand with the half-bit comparison](figures/bounds.svg)

*Figure 10. The horizontal axis is the prior $s$. Shading shows the region allowed by the analytic bounds from a single probe and the reference weight. Dashes show the looser upper bound of Theorem 93.*

Divide by $\ln 2$ to convert to bits. The two endpoints are approximately $0.06634223$ and $0.41503750$ bits. The theorem gives an interval. The plot assumes no optimizer and specifies no exact gain curve.

**[Lean 4](verification/PROOFS.md#sec-44-7)**　[`Paper.T97`](verification/formal/Unified/PaperSignal.lean#L18) · [`Cosmos.between`](verification/formal/Unified/SignalIntegral.lean#L45) · [`integral_lower`](verification/formal/Unified/SignalIntegral.lean#L30) · [`log_upper`](verification/formal/Unified/SignalIntegral.lean#L9)

<a id="sec-45"></a>

## 45  Empirical scope and a gravity derivation

#### Model implications and empirical evidence

These theorems do not establish conservation for the observable universe or for our entire universe. Theorem 96 answers a more precise question. A model with a gravitational background, infinitely many quantum modes and no global unitary implementing the specified evolution can have a strictly positive finite total that is constant over a nonzero time interval.

There are two steps. The equations allow recovery of all solution labels from a complete slice, so the same tests can be performed on another slice. Both preparations transfer along this identification, preserving the two costs of each test together. Optimization and integration come afterwards.

#### What remains a physical input

Specify the system boundary and the algebra of physical observations, treating gauge equivalence classes and boundary charges when constraints are present. Give a preparation rule for the actual and reference states. In infinite dimensions Theorem 76 blocks direct use of a maximally mixed reference on many algebras. Different references can give different numbers.

Finally establish data completeness or prove two-way cost simulation for that pair. Calling the system closed, citing energy conservation or writing local equations alone leaves transfer and completeness unverified. The noise example in Theorem 72 already shows loss under a valid injective forward evolution.

**[Lean 4](verification/PROOFS.md#sec-45)**　[`Paper.T71`](verification/formal/Unified/PaperCosmos.lean#L49) · [`Paper.T78`](verification/formal/Unified/PaperCosmos.lean#L243) · [`Paper.T82`](verification/formal/Unified/PaperCosmos.lean#L359) · [`Paper.T84`](verification/formal/Unified/PaperCosmos.lean#L387) · [`Paper.T96`](verification/formal/Unified/PaperClosure.lean#L26) · [`Paper.T97`](verification/formal/Unified/PaperSignal.lean#L18)

<a id="sec-45-1"></a>

### 45.1  Three levels of gravitational conclusions

#### Physical equivalence classes of classical spacetimes

For a chosen family of general relativistic developments, geometric uniqueness of Cauchy evolution can identify a physical history, see [\[17\]](#ref-17). Applying Theorem 84 also requires equivalence relations on data, embeddings and histories that give both fiber implications. The theorem constructs no Einstein development and makes no assertion of continuation through singularities.

#### Physical algebras in linear theory

Theorems 85–86 derive time-band conclusions from one-sided solutions, support control, splicing, constraints and field-algebra relations. Component calculations with commuting derivatives give the operator identities in four flat dimensions. Green solutions and uniqueness on concrete regular function spaces are analytic inputs in an application.

#### Quantized tensor modes on an expanding background

Starting with the reduced tensor action, Theorems 87–97 include solution existence and uniqueness, two polarizations, regular representation and quantitative conservation on the chosen interval. The background satisfies the reduced Friedmann equations. The tensor perturbations are linear, omitting backreaction, zero modes, general matter perturbations and quantized background geometry.

*A universal law in full nonlinear quantum gravity remains open.*

**[Lean 4](verification/PROOFS.md#sec-45-1)**　[`Paper.T84`](verification/formal/Unified/PaperCosmos.lean#L387) · [`Paper.T85`](verification/formal/Unified/PaperCosmos.lean#L418) · [`Paper.T86`](verification/formal/Unified/PaperCosmos.lean#L441) · [`Paper.T87`](verification/formal/Unified/PaperCosmos.lean#L463) · [`Paper.T88`](verification/formal/Unified/PaperCosmos.lean#L478) · [`Paper.T92`](verification/formal/Unified/PaperCosmos.lean#L543) · [`Paper.T94_tensor`](verification/formal/Unified/PaperCosmos.lean#L626) · [`Paper.T96`](verification/formal/Unified/PaperClosure.lean#L26)

<a id="sec-45-2"></a>

### 45.2  How to test a proposed conservation law

#### From an observation window to the full system

Suppose visible decisions $A$ form part of the complete decisions $B$. Inclusion gives $A\preceq B$. An observation can estimate a restricted statistic without exhausting $B$. Degrees of freedom across a horizon or flux at a boundary can make visible data incomplete. A changing visible reading is compatible with conservation for the full system.

Under Theorem 82, equality of the finite integrals $J_\pi$ certifies reverse simulation. This is an exact mathematical equality. Equal infinite totals can miss loss by the counterexample to the converse in Theorem 74. For any prescribed finite list of priors, Theorem 83 also shows that equality there can coexist with strict loss.

#### Totals, components and calibration

Separate conservation of the two components requires a further comparison for the chosen restricted experiment. Thermodynamic entropy, horizon area or matter energy requires an additional correspondence law to serve as a reading here. Extending the mass calibration of [\[1\]](#ref-1) to a dynamical spacetime in particular requires a mass definition, units and a reference.

An empirical test should specify the system, reference, observation range and potentially missing physical degrees of freedom before assessing evidence for conservation. We return to linear gravity to remove an assumption using integration by parts on test fields.

**[Lean 4](verification/PROOFS.md#sec-45-2)**　[`Paper.T74_infinite`](verification/formal/Unified/PaperCosmos.lean#L147) · [`Paper.T77`](verification/formal/Unified/PaperCosmos.lean#L208) · [`Paper.T81`](verification/formal/Unified/PaperCosmos.lean#L341) · [`Paper.T82`](verification/formal/Unified/PaperCosmos.lean#L359) · [`Paper.T83`](verification/formal/Unified/PaperCosmos.lean#L372) · [`Paper.T95`](verification/formal/Unified/PaperClosure.lean#L11)

<a id="sec-45-3"></a>

### 45.3  Deriving the field relation by integration by parts

Return to the flat linear system of §41.5. Section 41.4 requires sources differing by a field equation to define the same observable. We derive that relation from tests on solutions and explain the physical source constraint.

Let $E$ be a real space of component fields and $U$ a test subspace stable under the four real-linear derivatives $\partial_i$. For a bilinear pairing $p:U\times E\to\mathbb R$ require for every $f,g\in U$ and $h\in E$

<a id="eq-476"></a>

$$
p(f,g)=p(g,f),\qquad p(\partial_i f,h)=-p(f,\partial_i h). \tag{476}
$$

A typical interpretation uses compactly supported smooth functions to test smooth fields. For algebraic convenience choose a linear complement and let $R$ project onto $U$. Define

<a id="eq-477"></a>

$$
b(x,y)=p(Rx,y)+p(Ry,x)-p(Rx,Ry). \tag{477}
$$

For $x\in U$ the last two terms cancel, so $b$ extends $p$. Every actual test has at least one argument in $U$ and is independent of the complement. No convergent product integral for two noncompact solutions is needed.

**[Lean 4](verification/PROOFS.md#sec-45-3)**　[`Paper.T98`](verification/formal/Unified/PaperSources.lean#L22) · [`Paper.T98_gauge`](verification/formal/Unified/PaperSources.lean#L13) · [`extend_tests`](verification/formal/Unified/TestExtension.lean#L12) · [`same_test_probe`](verification/formal/Unified/TestExtension.lean#L36)

<a id="sec-45-4"></a>

### 45.4  Trace reversal and the gauge test

Write $\epsilon_i=\gamma^{ii}$ and $c(f)=\sum_i\epsilon_i f_{ii}$. Take a symmetric test tensor $f$ with all components in $U$. In trace-reversed variables use the pairing

<a id="eq-478"></a>

$$
B(f,h)=\sum_{i,j}\epsilon_i\epsilon_j b(f_{ij},h_{ij})-\tfrac12 b(c(f),c(h)). \tag{478}
$$

In the diagonal contraction of $T$ in §41.5, two divergences are added and four subtracted. Thus the metric term cancels the trace correction in the pairing. Symmetry equates the two remaining terms.

<a id="eq-479"></a>

$$
c(Tw)=-2\partial^j w_j,\qquad B(f,Tw)=2\sum_{i,j}\epsilon_i\epsilon_j b(f_{ij},\partial_i w_j). \tag{479}
$$

Put $V(v,w)=\sum_j\epsilon_j b(v_j,w_j)$. Integration by parts gives the next identity. Its converse test uses separation, meaning that $x\in U$ with $p(x,y)=0$ for all $y\in E$ implies $x=0$.

<a id="eq-480"></a>

$$
B(f,Tw)=-2V(Df,w),\qquad \big(\forall w,\ B(f,Tw)=0\big)\iff Df=0. \tag{480}
$$

Vary component $j$ of $w$ alone. Since $\epsilon_j\ne0$ and $(Df)_j\in U$, separation gives the claim component by component.

**[Lean 4](verification/PROOFS.md#sec-45-4)**　[`gauge_trace`](verification/formal/Unified/TracePair.lean#L54) · [`contract_trace`](verification/formal/Unified/TracePair.lean#L65) · [`probe_gauge`](verification/formal/Unified/TracePair.lean#L75) · [`gauge_adjoint`](verification/formal/Unified/TraceDivergence.lean#L27) · [`gauge_constraint`](verification/formal/Unified/TraceDivergence.lean#L51) · [`Paper.T98_gauge`](verification/formal/Unified/PaperSources.lean#L13)

<a id="sec-45-5"></a>

### 45.5  Formal self-adjointness and solution labels

Take symmetric $g$ with components in $U$ and symmetric $h$ with components in $E$. Two integrations by parts cancel the signs on test components. Contraction commutes with the wave operator, hence

<a id="eq-481"></a>

$$
b(\Box x,y)=b(x,\Box y)\ (x\in U),\qquad B(\Box g,h)=B(g,\Box h). \tag{481}
$$

With a test gauge parameter, moving the derivative onto the general tensor also gives the identity in §45.4. The components of $Dg$ remain in $U$, so symmetry gives

<a id="eq-482"></a>

$$
B(TDg,h)=-2V(Dh,Dg)=B(g,TDh),\qquad B(Pg,h)=B(g,Ph). \tag{482}
$$

Let $\mathscr H$ consist of all symmetric solutions of $Ph=0$. Define $\ell_f(h)=B(f,h)$. Formal self-adjointness and §45.4 give

<a id="eq-483"></a>

$$
\ell_{f-Pg}=\ell_f,\qquad Df=0\ \Longrightarrow\ \ell_f(h-Tw)=\ell_f(h). \tag{483}
$$

Only $g$ needs to be a test tensor in the first identity. The second removes pure gauge directions. Both hold before choosing a quantization rule.

**[Lean 4](verification/PROOFS.md#sec-45-5)**　[`tensor_box_pair`](verification/formal/Unified/FormalAdjoint.lean#L25) · [`gauge_dual`](verification/formal/Unified/TraceDivergence.lean#L39) · [`einstein_pair`](verification/formal/Unified/FormalAdjoint.lean#L34) · [`on_solutions`](verification/formal/Unified/FormalAdjoint.lean#L42) · [`label_gauge`](verification/formal/Unified/SolutionGravity.lean#L35)

<a id="sec-45-6"></a>

### 45.6  Time-band conservation from physical tests

<a id="thm-98"></a>

> **Theorem 98. Generators from solutions.** Use the realization, commuting derivatives, wave data on both sides and regular splicing of §41.6. Assume the realization $J$ of symmetric tensors is injective and compact support of $Jf$ implies test components. Assume the pairing conditions of §45.3. Take any map $Q:\mathbb R^{\mathscr H}\to\mathcal B$ assigning a generator to each real function on solutions. The following choice satisfies the field relation in §41.4.

<a id="eq-484"></a>

$$
\Phi(Jf)=Q(\ell_f),\qquad\Phi(Jf-J(Pg))=\Phi(Jf). \tag{484}
$$

Proof. Injectivity recovers a symmetric tensor from $Jf$. Values off the image are arbitrary. For compactly supported regular $Jg$, the tensor $f-Pg$ is symmetric and §45.5 equates the labels. Apply the same $Q$. Injectivity of the vector realization reduces the source constraint to $Df=0$, so the labels are gauge invariant as well.

Section 41.3 now equates the generator sets from the band and from all physical sources. With dense generation and continuous costs, the readings of Theorem 86 follow. The field relation is derived for $Q$. A meaningful choice of $Q$ that distinguishes preparations remains a modeling task.

**[Lean 4](verification/PROOFS.md#sec-45-6)**　[`Paper.T98`](verification/formal/Unified/PaperSources.lean#L22) · [`generate_shell`](verification/formal/Unified/SolutionGravity.lean#L52) · [`realized_constraint`](verification/formal/Unified/SolutionGravity.lean#L42) · [`quantum_gravity`](verification/formal/Unified/QuantumGravity.lean#L13) · [`time_slice`](verification/formal/Unified/FieldNet.lean#L24)

<a id="sec-46"></a>

## 46  Formalization and verification

#### Mathematical objects and Lean declarations

The proofs use Lean 4.24.0 [\[10\]](#ref-10) and a pinned version of mathlib [\[11\]](#ref-11). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

We retain 36 modules from [\[1\]](#ref-1) and 16 from [\[2\]](#ref-2), with 444 unified modules and a root import. Field inputs are real-linear on star algebras. Concrete representations use complex Hilbert spaces.

#### What was checked

Seventeen Paper modules check D1–D10 and T1–T98. Tracing proof terms and types at 110 entries checks 802 required and 197 excluded dependencies.

Starting with external dependencies alone, kernel replay checks 6,143 declarations across 497 project modules. Of 2,258 theorem names, 2,193 belong to the unified theory and 65 to the sources. Transitive axioms are propositional extensionality, classical choice and quotient soundness.

#### Scope of verification

The kernel checks formal statements. Prose is reviewed separately. See §§39, 41, 42 and 45 for modular identification, concrete Green operators, tensor action reduction and empirical applicability.

[Cosmology](verification/CosmosCheck.lean) · [Review tables](REVIEW.en.md) · [Rebuild guide](verification/README.md) · [Statements](verification/SIGNATURES.txt) · [Kernel replay](verification/REPLAY.txt) · [Proof paths](verification/ROUTE_PATHS.txt)

**[Lean 4](verification/PROOFS.md#sec-46)**　[`Paper.T28`](verification/formal/Unified/PaperOrbit.lean#L22) · [`Paper.T70`](verification/formal/Unified/PaperCritical.lean#L40) · [`Paper.T86`](verification/formal/Unified/PaperCosmos.lean#L441) · [`Paper.T94`](verification/formal/Unified/PaperCosmos.lean#L604) · [`Paper.T95`](verification/formal/Unified/PaperClosure.lean#L11) · [`Paper.T98`](verification/formal/Unified/PaperSources.lean#L22)

<a id="sec-47"></a>

## 47  Discussion and conclusions

#### What is unified

With the maximally mixed reference and a common invariant score space, Definition 3 keeps both components. The weight $b\delta_b$ gives predictive gain at prior $b$, and $dt/\ln2$ gives relative entropy in bits. A single optimal gain uses a different normalization from a bit count.

With a free second preparation, the individual spectra leave the relative eigenbasis unspecified. At equal priors two preparations of $|0\rangle$ give zero total gain. The pair $|0\rangle,|1\rangle$ gives one, with both inputs still pure. A common unitary preserves the optimum of (2).

#### Levels of conservation

Equations (45), (46) and (47) treat a fixed family, subfamilies and endpoint constraints. For continuous paths use (88). No largest safe relation exists from dimension three on. Theorems 15 and 16 recover equivalence with isospectrality under weaker preparation rules. Theorems 20 and 21 distinguish costs of preselection from exceptional sets for fixed families.

For a fixed real-linear equation, validity and constant entropy on any nontrivial interval imply isospectrality and constant $G$. Theorem 18 refutes the converse. Bounded schedules require infinitely many distinct samples across unrestricted dimensions. At fixed dimension, with the generator given, the sharp guarantee for selection in arbitrary open sets is $d^2+1$.

#### Conclusion

In infinite dimensions the common object is the spectral measure of a specified binary experiment. Complete slices can preserve it even without a global implementer in the chosen representation. The components may exchange information. Gravitational mass and scale still require the physical constraints and independent calibration in [\[1\]](#ref-1).

**[Lean 4](verification/PROOFS.md#sec-47)**　[`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Paper.T39`](verification/formal/Unified/PaperWindow.lean#L16) · [`Paper.T69`](verification/formal/Unified/PaperCritical.lean#L31) · [`Paper.T80`](verification/formal/Unified/PaperCosmos.lean#L310) · [`Paper.T96`](verification/formal/Unified/PaperClosure.lean#L26) · [`Paper.T98`](verification/formal/Unified/PaperSources.lean#L22)

<a id="sec-refs"></a>

## References I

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

<a id="sec-fieldrefs"></a>

## References II   Fields and gravity

<a id="ref-12"></a>

\[12\] H. Kosaki. [Relative entropy of states: a variational expression](https://www.jstor.org/stable/24714805). Journal of Operator Theory 16 (1986), 335–348.

<a id="ref-13"></a>

\[13\] P. Brown, H. Fawzi and O. Fawzi. [Device-independent lower bounds on the conditional von Neumann entropy](https://arxiv.org/abs/2106.13692). arXiv:2106.13692, Prop. 3.5, Eq. (39).

<a id="ref-14"></a>

\[14\] R. Brunetti, K. Fredenhagen and R. Verch. [The generally covariant locality principle: a new paradigm for local quantum field theory](https://arxiv.org/abs/math-ph/0112041). arXiv:math-ph/0112041.

<a id="ref-15"></a>

\[15\] C. Bär. [Green-hyperbolic operators on globally hyperbolic spacetimes](https://arxiv.org/abs/1310.0738). arXiv:1310.0738, Thm. 3.8 and Cor. 3.9.

<a id="ref-16"></a>

\[16\] T.-P. Hack and A. Schenkel. [Linear bosonic and fermionic quantum gauge theories on curved spacetimes](https://arxiv.org/abs/1205.3484). arXiv:1205.3484, Ex. 3.8 and Prop. 4.11.

<a id="ref-17"></a>

\[17\] J. Sbierski. [On the existence of a maximal Cauchy development for the Einstein equations: a dezornification](https://arxiv.org/abs/1309.7591). arXiv:1309.7591.

<a id="ref-18"></a>

\[18\] D. Baumann. [TASI Lectures on Inflation](https://arxiv.org/abs/0907.5424). arXiv:0907.5424, §12.3.1, Eqs. (208)–(212).
