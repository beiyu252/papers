# A Unified Definition and Conservation Law for Symmetry–Order Information

**From binary prediction gain to quantum relative entropy**

Preprint 1.0 · 30 December 2026 · Not peer reviewed

[PDF](paper.en.pdf) · [中文版](paper.md) · [Typst](paper.en.typ) · [Formal proofs and verification](verification/) · [Proof index](verification/PROOFS.md)

<a id="sec-front"></a>

## Abstract

We study two ways of quantifying structure in a finite quantum system. One measures the optimal prediction gain in a binary preparation experiment. The other uses relative entropies before and after group averaging. With the maximally mixed reference and the same symmetry restriction, a single family of experiments recovers both components of each description.

Let $G_t$ be the optimal gain at preparation prior $t$. Evaluation at equal priors gives the predictive sum. Integration gives the entropy deficit in bits. The identity holds even for singular density matrices.

$$
\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt.
$$

In dimension $d$, exact gains at any $d-1$ distinct interior priors determine whether two spectra agree. So do entropy measurements at $d-1$ distinct positive mixing fractions with the maximally mixed state. For a convex family of histories that visits this state, conservation of either scalar on every history is equivalent to isospectrality on each history. Under separate preparation hypotheses, approximation of the least spectral overlap implies conservation for every prior measure.

Lean 4 proofs cover the main theorems, channel criteria and two three-dimensional counterexamples.

**Keywords**　symmetry–order conservation, quantum relative entropy, binary prediction, group averaging, isospectral evolution, Lean 4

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
  - [6.1  When the two conservation laws imply each other](#sec-6-1)
- [7  Conservation from preparation hypotheses](#sec-7)
  - [7.1  From mixtures to the lowest spectral projection](#sec-7-1)
  - [7.2  Recovering every layer and proving zero drift](#sec-7-2)
- [8  Finite tests for the scale family](#sec-8)
  - [8.1  Recovering entropy from the scale curve](#sec-8-1)
- [9  One input through a unital channel](#sec-9)
  - [9.1  Three inputs for a single channel](#sec-9-1)
- [10  Two exact counterexamples in dimension three](#sec-10)
- [11  Formalization and verification](#sec-11)
- [12  Discussion and conclusions](#sec-12)
- [References](#sec-refs)

#### Conventions

Physical time is $s$. The prior $t$ is the probability of preparing $\rho$. The mixing fraction $r$ specifies how much of $\rho$ is retained in a test input. These variables are independent. We fix the physical dimension $d$, write $a=1/d$ and $u=aI$, and count eigenvalues with all multiplicities, including zeros.

We use natural logarithms for $\ln$. The von Neumann entropy and ordinary quantum relative entropy $D_2$ are in bits. The subscript 2 indicates the logarithm base only. The group has probability measure $\mu$. The measure on priors is $\nu$.

#### Reading guide

For the componentwise correspondence see Theorem 3. For a pair of states use Theorems 4, 5 or 10. For a whole family use Theorem 6. For conservation from preparation assumptions see Theorem 7. The Lean names at the foot of each section link to the proof index.

<a id="sec-1"></a>

## 1  Problem, background and main results

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#### Two starting points

Sections 23–25 of [\[1\]](#ref-1) define symmetry and order by restricted scores and a residual experiment. The single-state version uses $u$ as an independent reference. Section 1 of [\[2\]](#ref-2) uses the quantities $D_2(\sigma\Vert u)$ and $D_2(\rho\Vert\sigma)$ for a compact-group average $\sigma$. We retain the quadratic loss of [\[1\]](#ref-1), the whole-system description of [\[2\]](#ref-2) and a common symmetry restriction.

Quantum estimation under quadratic loss goes back to Personick [\[3\]](#ref-3). Risk and divergence in binary experiments have a general theory [\[4\]](#ref-4). Integral relations between relative entropy and chi-squared divergence appear in [\[5\]](#ref-5). The entropy increase under twirling is the relative entropy of asymmetry [\[6\]](#ref-6). These results provide the background for our integral representation.

#### Three questions

Can one experiment recover the two components separately? Sections 2–4 construct the two optimizations and their prior integrals. Which finite data determine the spectrum? Sections 5–6 use resolvents and two applications of Rolle’s theorem, distinguishing two snapshots from a family of histories. What forces conservation? Section 7 treats physical preparations. Sections 8–10 cover scales, channels and counterexamples.

The object throughout is a whole density matrix of fixed dimension. Observing a subsystem, changing the dimension or allowing an arbitrary second preparation requires specifying the reference and the available scores anew.

**[Lean 4](verification/PROOFS.md#sec-1)**　[`first_paper`](verification/formal/Unified/Bridge.lean#L58) · [`second_paper`](verification/formal/Unified/Bridge.lean#L64) · [`master_conservation`](verification/formal/Unified/Master.lean#L64)

<a id="sec-2"></a>

## 2  The binary prediction experiment

Let $\rho,\eta$ be density matrices on the same $d$-dimensional complex Hilbert space, positive semidefinite with trace one. Prepare $\rho$ with probability $t\in(0,1)$ and $\eta$ otherwise. To keep the baseline loss fixed as the prior varies, assign the two real labels

<a id="eq-1"></a>

$$
z_+=\sqrt{\frac{1-t}{t}},\qquad z_-=-\sqrt{\frac{t}{1-t}}. \tag{1}
$$

The mean is zero and the second moment is one. The best constant prediction is zero, with unit loss. Use the outcome of a spectral measurement of a Hermitian matrix $Y$ as the prediction. For $Y=\sum_j y_jP_j$ and input $X$, the conditional mean squared error is

$$
L(X,z;Y)=\sum_j(z-y_j)^2\operatorname{Tr}(XP_j)=\operatorname{Tr}[X(zI-Y)^2].
$$

#### Definition 1. Prediction gain

Define $J_t(\rho,\eta;Y)=1-tL(\rho,z_+;Y)-(1-t)L(\eta,z_-;Y)$ by subtracting the weighted error from the baseline. Put $M_t=t\rho+(1-t)\eta$. Expanding the square and substituting the labels gives

<a id="eq-2"></a>

$$
J_t(\rho,\eta;Y)=2\sqrt{t(1-t)}\operatorname{Tr}[(\rho-\eta)Y]-\operatorname{Tr}(M_tY^2). \tag{2}
$$

The total prediction gain is the supremum of (2) over all Hermitian $Y$. The zero score is available and loss is nonnegative, so the total lies in $[0,1]$. It is the fraction of baseline loss removed.

#### Common unitary action

Conjugate $\rho,\eta,Y$ by the same unitary. Cyclicity preserves (2), and conjugation permutes the score space. Thus the total for any pair is invariant under a common unitary. Fixing each spectrum separately leaves the relative eigenbasis undetermined.

Hereafter set $\eta=u$, abbreviate the objective to $J_t(\rho,Y)$ and denote its optimum by $G_t(\rho)$. Every input now has the same reference.

**[Lean 4](verification/PROOFS.md#sec-2)**　[`standardized`](verification/formal/Unified/Binary.lean#L14) · [`pair_risk`](verification/formal/Unified/Binary.lean#L53) · [`binary_gain`](verification/formal/Unified/Binary.lean#L84) · [`pair_conservation`](verification/formal/Unified/Binary.lean#L97)

<a id="sec-2-1"></a>

### 2.1  Optimal scores and the spectral formula

> **Theorem 1.** Let $p=(p_1,\ldots,p_d)$ be the spectrum of $\rho$. An optimal Hermitian score exists at each interior prior. The optimal gain is

<a id="eq-3"></a>

$$
G_t(\rho)=\sum_{i=1}^d\frac{t(1-t)(p_i-a)^2}{t p_i+(1-t)a}. \tag{3}
$$

**Proof.** Work in an eigenbasis of $\rho$. Set $m_i=t p_i+(1-t)a$ and $b_i=\sqrt{t(1-t)}(p_i-a)$. We have $m_i>0$ even when $p_i=0$. Hermiticity gives $Y_{ii}\in\mathbb R$ and $(Y^2)_{ii}=\sum_j |Y_{ij}|^2$. Consequently

$$
J_t(\rho,Y)=2\sum_i b_i Y_{ii}-\sum_i m_i\sum_j|Y_{ij}|^2.
$$

Completing the square in each diagonal entry and retaining all off-diagonal terms yields

<a id="eq-4"></a>

$$
\sum_i\frac{b_i^2}{m_i}-J_t(\rho,Y)=\sum_i m_i\left(Y_{ii}-\frac{b_i}{m_i}\right)^2+\sum_i m_i\sum_{j\ne i}|Y_{ij}|^2. \tag{4}
$$

The right side vanishes precisely for a diagonal $Y$ with $Y_{ii}=b_i/m_i$. This score is scalar on every degenerate eigenspace and independent of the basis within it. Substitution proves (3).

#### Equal priors

At $t=1/2$ the labels return to $+1,-1$, giving

<a id="eq-5"></a>

$$
G_{1/2}(\rho)=\frac12\sum_i\frac{(p_i-a)^2}{p_i+a}. \tag{5}
$$

This is the normalization of equation (37) in [\[1\]](#ref-1), and half the triangular discrimination between the spectrum and the uniform distribution. The optimization ranges over all Hermitian scores. The eigenbasis enters the proof, so the operational definition does not require the apparatus to be supplied with one.

Every term in (3) is nonnegative. At any interior prior the gain vanishes exactly when $\rho=u$. This unique zero will matter in Section 6.1.

**[Lean 4](verification/PROOFS.md#sec-2-1)**　[`complete_square`](verification/formal/Unified/Measurement.lean#L15) · [`measurement_optimum`](verification/formal/Unified/Measurement.lean#L60) · [`value_bound`](verification/formal/Unified/Twirl.lean#L82) · [`value_witness`](verification/formal/Unified/Twirl.lean#L94) · [`first_paper`](verification/formal/Unified/Bridge.lean#L58)

<a id="sec-3"></a>

## 3  Two optimizations for symmetry and order

Let $U$ be a continuous unitary representation of a compact Hausdorff group $K$ with normalized left Haar measure $\mu$. Define the twirled state and the admissible invariant scores by

<a id="eq-6"></a>

$$
\sigma=\int_K U_g\rho U_g^\dagger\,d\mu(g),\qquad V=\{C=C^\dagger:\ CU_g=U_g C\ \forall g\}. \tag{6}
$$

The state space is closed and convex, so the integral is a state. Left invariance gives $U_h\sigma U_h^\dagger=\sigma$. Continuous trace pairings pass through the integral. If $C\in V$, then $C^2$ is also invariant, whence

$$
\operatorname{Tr}(\rho C^j)=\operatorname{Tr}(\sigma C^j),\qquad j=1,2.
$$

#### Definition 2. The two experiments

Symmetry is the best gain under the restriction. Order uses a second experiment. First choose an invariant template. Then allow an arbitrary Hermitian correction to maximize the additional gain. The first choice minimizes this residual opportunity.

<a id="eq-7"></a>

$$
S_t=\max_{C\in V} J_t(\rho,C),\qquad O_t=\min_{C\in V}\max_{Y=Y^\dagger}\left[J_t(\rho,C+Y)-J_t(\rho,C)\right]. \tag{7}
$$

> **Theorem 2.** Both optima are attained, with $S_t=G_t(\sigma)$ and $O_t=G_t(\rho)-G_t(\sigma)$. Both are nonnegative and their sum is $G_t(\rho)$.

**Proof.** For $C\in V$ the trace equalities give $J_t(\rho,C)=J_t(\sigma,C)$. The optimal score for $\sigma$ in Theorem 1 is a spectral function of $\sigma$. It commutes with every $U_g$, so the restricted optimum is exactly $G_t(\sigma)$.

For fixed $C$, translation $Y\mapsto C+Y$ is a bijection of the Hermitian scores. The inner optimum is $G_t(\rho)-J_t(\rho,C)$. Minimizing over $C$ proves the formula for order. The zero score and inclusion of the feasible sets prove nonnegativity.

**[Lean 4](verification/PROOFS.md#sec-3)**　[`compact_average`](verification/formal/Unified/Compact.lean#L47) · [`WeakAverage.invariant`](verification/formal/Unified/Haar.lean#L27) · [`haar_optimum`](verification/formal/Unified/Haar.lean#L68) · [`haar_minimax`](verification/formal/Unified/Haar.lean#L82) · [`trial_parts`](verification/formal/Unified/Operational.lean#L83)

<a id="sec-3-1"></a>

### 3.1  Redistribution at fixed total information

Consider a qubit and the two-element group $\{I,Z\}$ with $Z=\operatorname{diag}(1,-1)$. Uniform averaging removes off-diagonal entries in the computational basis. Rotate the pure state along a great semicircle by setting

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

*Figure 1. Solid curves give symmetry and dashed curves give order. The left panel uses fractions of baseline loss and the right panel bits. Each sum is constant, yet the crossover angles differ.*

At $\theta=\pi/2$ the average is $u$ and all the gain lies in order. At both endpoints it lies in symmetry. This example separates the decomposition from the dynamics. Even unitary motion can change both components for a fixed group.

On the first half of the path the left crossing occurs at $z=2/\sqrt7$, while the right one solves $h_2((1+z)/2)=1/2$. Equal shares occur at different input angles.

**[Lean 4](verification/PROOFS.md#sec-3-1)**　[`restricted_optimum`](verification/formal/Unified/Twirl.lean#L148) · [`minimax_order`](verification/formal/Unified/Residual.lean#L31) · [`integrated_components`](verification/formal/Unified/Law.lean#L49)

<a id="sec-4"></a>

## 4  One definition indexed by a prior measure

The group probability law $\mu$ fixes the averaging operation. Choose a nonnegative Borel measure $\nu$ on the real line, finite on compact sets, and use its restriction to $(0,1)$. This second measure specifies how to combine readings at different priors. It need not be a probability measure.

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

> **Theorem 3. Componentwise unification.** If $\nu=b\delta_b$ with $0<b<1$, then $\mathcal I_\nu=(S_b,O_b)$. At $b=1/2$ these are the single-state prediction quantities of [\[1\]](#ref-1) with the same invariant scores. The choice $d\nu=dt/\ln 2$ gives the two relative entropies of [\[2\]](#ref-2).

<a id="eq-11"></a>

$$
\mathcal I_{dt/\ln 2}(\rho,U)=\big(D_2(\sigma\Vert u),D_2(\rho\Vert\sigma)\big). \tag{11}
$$

**First step of the proof.** The mass $b$ cancels the denominator. At equal priors the labels in (1) coincide with those of [\[1\]](#ref-1) and (2) agrees score by score with its objective. Taking optima over the same sets and applying the residual formula identifies both components. We prove (11) in the next two steps.

The right side of (10) is independent of $U$. Totals can be compared even across different groups if dimension, reference and prior measure remain fixed. A comparison of components must specify the two symmetry restrictions.

**[Lean 4](verification/PROOFS.md#sec-4)**　[`prediction_case`](verification/formal/Unified/Information.lean#L42) · [`entropy_case`](verification/formal/Unified/Information.lean#L61) · [`information_integrable`](verification/formal/Unified/Information.lean#L79) · [`information_total`](verification/formal/Unified/Information.lean#L95) · [`trial_parts`](verification/formal/Unified/Operational.lean#L83) · [`operational_integrals`](verification/formal/Unified/Operational.lean#L103)

<a id="sec-4-1"></a>

### 4.1  The integral kernel at the spectral boundary

#### From one eigenvalue to the entropy deficit

Fix $x\ge 0$ and keep $a=1/d>0$. By (3) each term in the density $G_t/t$ has the form

<a id="eq-12"></a>

$$
K(a,x,t)=\frac{(1-t)(x-a)^2}{a+t(x-a)}. \tag{12}
$$

For $x>0$ the denominator stays positive on the closed interval. Combining the terms in the derivative gives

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

A finite sum of continuous extensions is bounded on the closed interval. Applying the same argument to $\sigma$ and subtracting as in Theorem 2 gives bounded continuous extensions for both densities in (9). Thus each measure in Definition 3 gives two finite nonnegative numbers.

#### Relation to classical divergences

Put $m_i=t p_i+(1-t)a$. Then $\chi^2(p\Vert m)=\sum_i (p_i-m_i)^2/m_i=(1-t)G_t/t$. Thus (14) is also a special case of the relative entropy and chi-squared divergence relation [\[5\]](#ref-5). The derivation fixes the prediction normalization and handles the zero eigenvalues explicitly.

**[Lean 4](verification/PROOFS.md#sec-4-1)**　[`kernel_continuous`](verification/formal/Unified/Integral.lean#L46) · [`integrate_atom`](verification/formal/Unified/Integral.lean#L55) · [`integrate_gain`](verification/formal/Unified/Integral.lean#L97) · [`prior_integral`](verification/formal/Unified/Law.lean#L21) · [`bits_deficit`](verification/formal/Unified/Bridge.lean#L16)

<a id="sec-4-2"></a>

### 4.2  Relative entropies after group averaging

#### Support inclusion

When $\operatorname{supp}X\subseteq\operatorname{supp}Y$, set $D_2(X\Vert Y)=\operatorname{Tr}[X(\ln X-\ln Y)]/\ln 2$, evaluating logarithms on the respective supports and extending by zero on the kernels. Otherwise the relative entropy is infinite. We first show that $\rho$ puts no weight on the kernel of $\sigma$.

Since $\sigma$ commutes with each $U_g$, for every nonnegative integer $n$ we have

<a id="eq-15"></a>

$$
\operatorname{Tr}(\rho\sigma^n)=\operatorname{Tr}(\sigma^{n+1}). \tag{15}
$$

Polynomial interpolation on the distinct eigenvalues of $\sigma$ replaces $\sigma^n$ by any real spectral function $f(\sigma)$ in the trace pairing. Choosing the indicator of zero gives the kernel projection $P_0$ and

$$
0=\operatorname{Tr}(\sigma P_0)=\operatorname{Tr}(\rho P_0)=\operatorname{Tr}\big[(P_0\sqrt{\rho})^\dagger(P_0\sqrt{\rho})\big].
$$

Hence $P_0\sqrt{\rho}=0$, proving $\operatorname{supp}\rho\subseteq\operatorname{supp}\sigma$.

#### Completion of the proof of Theorem 3

Let $f(x)=\ln x$ on positive eigenvalues and set $f(0)=0$. The same interpolation gives $\operatorname{Tr}(\rho\ln\sigma)=\operatorname{Tr}(\sigma\ln\sigma)$, with no commutation assumption on $\rho$ and $\sigma$. Substitution and $\ln u=-(\ln d)I$ give

<a id="eq-16"></a>

$$
D_2(\sigma\Vert u)=E(\sigma),\qquad D_2(\rho\Vert\sigma)=E(\rho)-E(\sigma). \tag{16}
$$

Apply (14) to both states and use Theorem 2 to obtain (11). The second term equals the entropy increase under twirling [\[6\]](#ref-6). The experiment optimizes the invariant template at each prior and measures the residual gain. The reference state remains $u$ throughout.

$$
D_2(\sigma\Vert u)=\frac{1}{\ln 2}\int_0^1\frac{S_t}{t}\,dt,\qquad D_2(\rho\Vert\sigma)=\frac{1}{\ln 2}\int_0^1\frac{O_t}{t}\,dt.
$$

**[Lean 4](verification/PROOFS.md#sec-4-2)**　[`WeakAverage.matching`](verification/formal/Unified/Haar.lean#L63) · [`averaging_identity`](verification/formal/SymmetryOrderLaw/Twirl.lean#L33) · [`kernel_weight_zero`](verification/formal/SymmetryOrderLaw/Twirl.lean#L60) · [`integrated_components`](verification/formal/Unified/Law.lean#L49) · [`haar_components`](verification/formal/Unified/Haar.lean#L93)

<a id="sec-5"></a>

## 5  A finite test for the full spectrum

> **Theorem 4. Finite prior test.** Let the probability spectra $p,q$ have length $d$. Choose any $d-1$ distinct interior priors. Equality of the gains at those priors, equality of spectra with multiplicity and equality of the totals for every measure in Definition 3 are equivalent.

#### Writing the gain as a logarithmic derivative

Put $z=a(1-t)/t>0$. Distinct priors give distinct shifts. Let $P(z)=\prod_i(z+p_i)$ and $Q(z)=\prod_i(z+q_i)$. Using $P'/P=\sum_i 1/(z+p_i)$ and dividing $(p_i-a)^2$ by $p_i+z$ gives

<a id="eq-17"></a>

$$
G_t(p)=(1-t)\left(-1-dz+(z+a)^2\frac{P'(z)}{P(z)}\right). \tag{17}
$$

If the gains agree, $H=P-Q$ satisfies $H'Q-HQ'=0$ at all sample points. The two monic polynomials both have second coefficient one. Thus if $H\ne0$, its degree $m$ is at most $d-2$.

#### Counting positive zeros

For every $Q$ of degree greater than $m$ with nonnegative coefficients, this expression has at most $m$ distinct positive zeros. For constant $H$ use $Q'>0$. For $m>0$ set

<a id="eq-18"></a>

$$
W=Q\frac{H'}{Q'}-H,\qquad W'=\frac{Q}{(Q')^2}(H''Q'-H'Q''). \tag{18}
$$

With $m+1$ positive zeros, $W$ would have the same zeros. Rolle’s theorem gives at least $m$ distinct positive zeros of $W'$, contradicting the induction bound for $H',Q'$. Thus $d-1$ points force $P=Q$. The multiset of roots recovers the entire spectrum, including zeros.

Equal spectra give all totals by (3) and (10). Point masses recover the sampled gains. In dimension one the only spectrum is $(1)$, so no samples are needed.

**[Lean 4](verification/PROOFS.md#sec-5)**　[`gain_shift`](verification/formal/Unified/Sampling.lean#L34) · [`wr_zero`](verification/formal/Unified/Rolle.lean#L71) · [`enough_shifts`](verification/formal/Unified/Polynomial.lean#L94) · [`finite_test`](verification/formal/Unified/Sampling.lean#L55) · [`finite_test_bits`](verification/formal/Unified/Sampling.lean#L80) · [`universal_iff`](verification/formal/Unified/Master.lean#L31)

<a id="sec-5-1"></a>

### 5.1  Reconstruction in dimension three

Theorem 4 tests equality of spectra. Its proof also suggests a reconstruction of the polynomial coefficients. The dimension and trace fix the first two terms in

$$
P(z)=z^d+z^{d-1}+\sum_{j=2}^d e_j z^{d-j}.
$$

Each observed optimum gives $R=P'(z)/P(z)$ by (17). The equation $P'(z)-R P(z)=0$ is linear in the unknown coefficients. Data from a probability spectrum guarantee a solution. The difference $H$ of any two solutions has degree at most $d-2$ if nonzero and satisfies $H'P-HP'=0$ at all sample points. The positive-zero bound forces $H=0$.

#### Three eigenvalues from two rational readings

Let $d=3$ and use priors $1/3,2/3$ in that order. Suppose the observed gains are $4/105,1/24$. With $a=1/3$ we obtain

$$
(z_1,R_1)=\left(\frac23,\frac{107}{35}\right),\qquad (z_2,R_2)=\left(\frac16,\frac{13}{2}\right).
$$

Substituting $P(z)=z^3+z^2+e_2 z+e_3$ gives two equations of the form

<a id="eq-19"></a>

$$
(zR-1)e_2+R e_3=3z^2+2z-R(z^3+z^2). \tag{19}
$$

Solving gives $e_2=11/36$ and $e_3=1/36$. Factoring,

$$
P(z)=\left(z+\frac12\right)\left(z+\frac13\right)\left(z+\frac16\right).
$$

Thus the input has eigenvalues $(1/2,1/3,1/6)$. The eigenvectors remain undetermined.

#### Exact identification and statistical estimation

The count $d-1$ is sufficient for exact optimal values. An experiment must separately estimate each optimum. Nearby priors can yield ill-conditioned equations, and repeated roots can amplify reconstruction errors. This argument gives neither a stability bound nor a count of state preparations.

**[Lean 4](verification/PROOFS.md#sec-5-1)**　[`log_deriv`](verification/formal/Unified/Polynomial.lean#L58) · [`recover_shift`](verification/formal/Unified/Sampling.lean#L45) · [`poly_roots`](verification/formal/Unified/Polynomial.lean#L74) · [`finite_test`](verification/formal/Unified/Sampling.lean#L55)

<a id="sec-6"></a>

## 6  Finite entropy tests by mixing

Mix the test state with an independently prepared maximally mixed state. Write $\Delta_i=p_i-a$ and set

<a id="eq-20"></a>

$$
\rho_r=r\rho+(1-r)u,\qquad m_i(r)=a+r\Delta_i,\qquad B_p(r)=E(\rho_r). \tag{20}
$$

Since $u$ is scalar, the $m_i(r)$ are the eigenvalues of $\rho_r$. Preparing this mixture requires no knowledge of an eigenbasis of $\rho$.

> **Theorem 5. Mixture test.** Choose any $d-1$ distinct fractions $r\in(0,1]$. The entropy deficits of the two mixtures agree at every selected fraction if and only if the original states are isospectral. The same holds for equal-prior gains.

**Proof.** The function $B_p$ is continuous on the closed interval and differentiable for $0\le r<1$. Since $\sum_i\Delta_i=0$, we have $B_p(0)=B'_p(0)=0$. Differentiating termwise gives

$$
(\ln 2) B'_p(r)=\sum_i\Delta_i(\ln m_i(r)+1).
$$

<a id="eq-21"></a>

$$
(\ln 2) B''_p(r)=\sum_i\frac{\Delta_i^2}{m_i(r)},\qquad G_r(\rho)=r(1-r)(\ln 2)B''_p(r). \tag{21}
$$

Let $H=B_p-B_q$. Order the selected zeros and adjoin $H(0)=0$. Between consecutive zeros, Rolle’s theorem gives $d-1$ distinct interior zeros of $H'$. Adjoin $H'(0)=0$ and repeat to get $d-1$ distinct interior zeros of $H''$. The endpoint $1$ can occur only in the first step, which requires just continuity there. Now apply (21) and Theorem 4.

For prediction, substitute (20) into (5) to get

<a id="eq-22"></a>

$$
G_{1/2}(\rho_r)=\frac{r}{2-r}\,G_{r/2}(\rho). \tag{22}
$$

The factor is positive and the induced priors are distinct interior points. Theorem 4 proves the gain test. Both converses follow by permutation invariance.

**[Lean 4](verification/PROOFS.md#sec-6)**　[`slope_entropy`](verification/formal/Unified/Dilution.lean#L73) · [`gain_curvature`](verification/formal/Unified/Dilution.lean#L97) · [`rolle_anchored`](verification/formal/Unified/Dilution.lean#L12) · [`entropy_samples`](verification/formal/Unified/EntropySamples.lean#L11) · [`dilution`](verification/formal/Unified/Law.lean#L30) · [`mixed_tests`](verification/formal/Unified/Mixture.lean#L72)

<a id="sec-6-1"></a>

### 6.1  When the two conservation laws imply each other

Let $\Gamma$ be a family of histories, each mapping the real line to density matrices. For $\rho,\tau\in\Gamma$ require the pointwise mixture $s\mapsto r\rho(s)+(1-r)\tau(s)$ to lie in $\Gamma$ for every fixed $r\in[0,1]$. Assume also that some $\tau\in\Gamma$ attains $u$ at some time $s_0$.

> **Theorem 6. Family equivalence.** Under these hypotheses the following statements are equivalent. First, $G_{1/2}$ is constant along every history. Second, $E$ is constant along every history. Third, every history is isospectral. Constants may differ between histories.

#### Proof

Isospectrality implies both conservation laws. Conversely, let $T$ stand for either scalar. Each has $u$ as its unique zero. For the gain, use (3). For the deficit, every nonuniform spectrum has positive gain at every interior prior, making the integral in (14) strictly positive.

If $T$ is constant on every history, then $T(\tau(s))=T(\tau(s_0))=0$, so $\tau(s)=u$ for every $s$. For any $\rho\in\Gamma$ and any times $s_1,s_2$, mixture closure and family conservation therefore give

<a id="eq-23"></a>

$$
T(r\rho(s_1)+(1-r)u)=T(r\rho(s_2)+(1-r)u). \tag{23}
$$

For $d\ge 2$, take $r_j=j/(d-1)$ for $1\le j\le d-1$. Theorem 5 gives equal spectra for either choice of $T$. Dimension one is immediate.

#### The role of the quantifier

Differentiability is unnecessary. Conservation also applies to the mixed histories, supplying an entire set of tests in (23). For two arbitrary states, a single reading can miss a spectral change, as Section 10 shows.

**[Lean 4](verification/PROOFS.md#sec-6-1)**　[`sampling_grid`](verification/formal/Unified/Family.lean#L15) · [`white_prediction`](verification/formal/Unified/Family.lean#L46) · [`white_entropy`](verification/formal/Unified/Family.lean#L61) · [`white_path`](verification/formal/Unified/Family.lean#L69) · [`convex_family_equivalence`](verification/formal/Unified/Family.lean#L88)

<a id="sec-7"></a>

## 7  Conservation from preparation hypotheses

We now derive conservation from preparation and evolution hypotheses without assuming that either scalar is constant. We use the minimum spectral layer theorem of [\[2\]](#ref-2) and give the steps of its proof needed here.

#### Histories and the accessible state space

Let $\mathcal A$ be the set of accessible whole-system states and $\Gamma$ a family of differentiable histories on the entire real line. Every slice belongs to $\mathcal A$, and every accessible state occurs at time zero on some history. Histories are closed under pointwise mixtures with fixed probabilities. Whenever any two histories pass through the same whole state, even at different times, their instantaneous derivatives agree there.

#### Approximation of minimum overlap

Assume $\mathcal A$ contains a positive definite state. For every nonuniform full-rank $A\in\mathcal A$ and every $\varepsilon>0$, require some $W\in\mathcal A$ such that

<a id="eq-24"></a>

$$
\operatorname{Tr}(AW)\le\lambda_{\min}(A)+\varepsilon. \tag{24}
$$

For every density matrix $W$ the left side is at least the smallest eigenvalue. Thus (24) specifies the infimum and allows it to be unattained among accessible states.

> **Theorem 7. Unified conservation law.** Under these hypotheses every history is isospectral with all multiplicities. For every continuous unitary representation $U$ of a compact Hausdorff group, every fixed measure $\nu$ of Definition 3 and any two times,

<a id="eq-25"></a>

$$
C_\nu(\rho(s_1),U)=C_\nu(\rho(s_2),U). \tag{25}
$$

By Theorem 3 both equal-prior gain and entropy deficit are conserved. We assume neither accessibility of the maximally mixed state nor unitary dynamics. Sections 7.1–7.2 give the proof.

**[Lean 4](verification/PROOFS.md#sec-7)**　[`law_from_full_rank`](verification/formal/SymmetryOrderLaw/FullRank.lean#L69) · [`unified_law`](verification/formal/Unified/Bridge.lean#L89) · [`compact_conservation`](verification/formal/Unified/Compact.lean#L65) · [`master_conservation`](verification/formal/Unified/Master.lean#L64)

<a id="sec-7-1"></a>

### 7.1  From mixtures to the lowest spectral projection

#### A common linear evolution

On the real space of Hermitian matrices take $\langle A,B\rangle=\operatorname{Tr}(AB)$. Map each accessible state to its unique instantaneous derivative. This map preserves convex combinations. If accessible states satisfy $\sum_i c_i A_i=0$, taking traces yields $\sum_i c_i=0$. Separating and normalizing positive and negative coefficients gives two convex decompositions of the same state. The mixtures of derivatives agree, so the derivatives satisfy the original linear relation.

Derivatives are limits of difference quotients in the same finite-dimensional span. Hence a common real-linear operator $L$ satisfies $\dot\rho=L\rho$. Uniqueness of solutions gives the flow $e^{sL}A$. For every real $s$ it maps $\mathcal A$ into itself and by continuity preserves its compact convex closure $K_0$.

#### The minimum-norm point on the lowest face

Mixing in an arbitrarily small fraction of a positive definite accessible state gives full-rank approximants. By (24), compactness and continuity, for any $B\in K_0$ and any density matrix $Y$,

<a id="eq-26"></a>

$$
\exists W\in K_0,\qquad \langle B,W-Y\rangle\le0. \tag{26}
$$

Indeed take errors tending to zero and a convergent subsequence of witnesses. The uniform case is automatic. Fix $A\in K_0$, let $P$ be its lowest spectral projection and set $Y=P/\operatorname{Tr}P$. By (26) the face $F=\{X\in K_0:\langle A,X-Y\rangle=0\}$ is nonempty. Its elements are supported on $P$, so $\langle Y,X-Y\rangle=0$.

Minimize the norm on $F$ at $Z$. Apply (26) to $B=(1-e)A+eZ$, $0<e<1$. Since $\langle A,W_e-Y\rangle\ge0$, we get $\langle Z,W_e-Y\rangle\le0$. A subsequential limit as $e$ tends to zero lies in $F$. Call it $W$. Minimality gives $\langle Z,W-Z\rangle\ge0$, so $\|Z-Y\|^2=\langle Z,Z-Y\rangle\le0$. Thus $Y=Z\in K_0$.

**[Lean 4](verification/PROOFS.md#sec-7-1)**　[`HistoryData.generator`](verification/formal/SymmetryOrderLaw/Mixing.lean#L113) · [`minimum_layer`](verification/formal/SymmetryOrderLaw/Minimum.lean#L77) · [`pairs_from_minimum`](verification/formal/SymmetryOrderLaw/Recovery.lean#L106)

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
\operatorname{Tr}(P_\lambda(s_0)\dot\rho(s_0))=0\qquad\forall s_0,\lambda. \tag{28}
$$

#### Power traces and multiplicities

For every positive integer $k$, the product rule and cyclicity give

<a id="eq-29"></a>

$$
\frac{d}{ds}\operatorname{Tr}(\rho^k)=k\sum_\lambda\lambda^{k-1}\operatorname{Tr}(P_\lambda\dot\rho). \tag{29}
$$

All power traces are constant. Interpolating the indicator of each eigenvalue on the union of two spectra and taking traces recovers equal multiplicities. Conversely, isospectrality makes (29) zero, and interpolation at each time gives (28). Equation (10) completes Theorem 7.

**[Lean 4](verification/PROOFS.md#sec-7-2)**　[`all_layers`](verification/formal/SymmetryOrderLaw/Lowest.lean#L142) · [`drift_iff_spectrum`](verification/formal/SymmetryOrderLaw/Equivalence.lean#L91) · [`all_statistics`](verification/formal/SymmetryOrderLaw/Moments.lean#L45) · [`drift_iff_samples`](verification/formal/Unified/Law.lean#L79) · [`transfer_all`](verification/formal/Unified/Master.lean#L20)

<a id="sec-8"></a>

## 8  Finite tests for the scale family

Equation (2) of [\[1\]](#ref-1) also introduces a symmetry–order sum indexed by a nonnegative scale $c$. For a probability spectrum $p$, write

<a id="eq-30"></a>

$$
F_c(p)=\sum_{i=1}^d\frac{p_i^2}{1+c p_i^2},\qquad F_0(p)=\operatorname{Tr}(\rho^2). \tag{30}
$$

Theorem 7 implies conservation at each fixed scale under the preparation hypotheses. There is a finite converse.

> **Theorem 8. Scale test.** Fix any $d-1$ distinct positive scales. Two states are isospectral if and only if the purities and the values of $F_c$ at all chosen scales agree. This test is equivalent to the finite prior test of Theorem 4.

**Proof.** Set $P_2(z)=\prod_i(z+p_i^2)$ and define $Q_2$ similarly for $q$. Equal purities give equal second coefficients. For positive scales, elementary division gives

<a id="eq-31"></a>

$$
\frac{1}{p_i^2+c^{-1}}=c-c^2\frac{p_i^2}{1+c p_i^2}. \tag{31}
$$

Summation gives $P_2'(1/c)/P_2(1/c)=dc-c^2 F_c(p)$. The logarithmic derivatives therefore agree at $d-1$ distinct positive shifts. For these monic polynomials with nonnegative coefficients, the argument using (18) only needs the second coefficients to agree. Thus $P_2=Q_2$. The squared spectra coincide, and nonnegativity allows taking square roots. The converse follows from (30).

#### What each test measures

The prior test varies preparation probabilities and labels. The mixture test varies the input for a fixed scoring rule. The scale test varies a nonlinear spectral function and also measures purity. These exact tests establish the same spectral statement. Their units, normalizations and experimental costs may differ.

**[Lean 4](verification/PROOFS.md#sec-8)**　[`scale_resolvent`](verification/formal/Unified/Scales.lean#L9) · [`scale_test`](verification/formal/Unified/Scales.lean#L21) · [`scales_iff_priors`](verification/formal/Unified/Scales.lean#L62) · [`snapshot_iff`](verification/formal/Unified/Law.lean#L69)

<a id="sec-8-1"></a>

### 8.1  Recovering entropy from the scale curve

Write $F_c(u)=d a^2/(1+c a^2)$. The scale totals of [\[1\]](#ref-1) alone also recover the entropy deficit of [\[2\]](#ref-2) through an integral transform.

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

$$
\int_0^\infty \ln v\,[F_{v^2}(\rho)-F_{v^2}(u)]\,dv=-\frac{\pi}{2}(\ln 2)E(\rho).
$$

Now set $c=v^2$, so $(\ln c)\,dc/\sqrt c=4\ln v\,dv$. This gives (32).

#### Why the transform concerns totals

The weight changes sign at $c=1$. In the scale decomposition of [\[1\]](#ref-1), a nonlinear spectral transformation precedes group averaging. These operations need not commute, so that symmetry component cannot in general be replaced by $F_c(\sigma)$. The componentwise identification in Theorem 3 uses the prediction experiment.

**[Lean 4](verification/PROOFS.md#sec-8-1)**　[`logMoment_integrable`](verification/formal/Unified/ScaleIntegral.lean#L22) · [`logMoment_zero`](verification/formal/Unified/ScaleIntegral.lean#L46) · [`scale_atom_integral`](verification/formal/Unified/ScaleIntegral.lean#L55) · [`scale_entropy`](verification/formal/Unified/ScaleIntegral.lean#L96) · [`scale_transform`](verification/formal/Unified/ScaleIntegral.lean#L118) · [`scale_prior_identity`](verification/formal/Unified/ScaleIntegral.lean#L146)

<a id="sec-9"></a>

## 9  One input through a unital channel

Access to mixtures at every time is one way of deducing isospectrality from a scalar conservation law. If a unital channel of the same dimension connects two states, one scalar comparison on that pair suffices.

> **Theorem 10. Single-input criterion.** Let $\Phi$ be completely positive and trace preserving with $\Phi(I)=I$. Let $p,q$ be the spectra of $\rho,\Phi(\rho)$. For any fixed $0<t<1$,

<a id="eq-34"></a>

$$
G_t(q)=G_t(p)\ \Longleftrightarrow\ E(q)=E(p)\ \Longleftrightarrow\ q\sim p. \tag{34}
$$

Here $q\sim p$ means equality up to permutation.

**Proof.** Choose input and output eigenbases $v_j,w_i$ and Kraus operators $K_\alpha$ [\[9\]](#ref-9). Set $T_{ij}=\sum_\alpha|\langle w_i,K_\alpha v_j\rangle|^2$. Trace preservation and unitality make every column and row sum one, and $q=Tp$. This is a doubly stochastic mixing [\[7\]](#ref-7).

Put $m(x)=tx+(1-t)a$ and $g(x)=t(1-t)(x-a)^2/m(x)$. Direct differentiation gives $g'(y)=(1-t)(1-a^2/m(y)^2)$ and the exact remainder

<a id="eq-35"></a>

$$
g(x)-g(y)-g'(y)(x-y)=\frac{t(1-t)a^2(x-y)^2}{m(x)m(y)^2}. \tag{35}
$$

Set $x=p_j,y=q_i$, multiply by $T_{ij}$ and sum. The linear terms cancel row by row. Nonnegativity gives $G_t(p)\ge G_t(q)$. Equality forces $p_j=q_i$ whenever $T_{ij}>0$. Group rows and columns of each common value. Their cardinalities agree because all row and column sums are one, so multiplicities agree.

If the spectra differ, the drop is strict at every interior prior. Equation (14) then gives a strict drop in deficit. Equal spectra preserve both. One preserved input cannot certify a unitary channel. Complete dephasing, for example, fixes every diagonal state.

**[Lean 4](verification/PROOFS.md#sec-9)**　[`remainder`](verification/formal/Unified/Strict.lean#L20) · [`strict_gain`](verification/formal/Unified/Strict.lean#L33) · [`strict_bits`](verification/formal/Unified/Strict.lean#L59) · [`majorization_iff`](verification/formal/Unified/Strict.lean#L72) · [`unital_equivalence`](verification/formal/Unified/Channels.lean#L70)

<a id="sec-9-1"></a>

### 9.1  Three inputs for a single channel

Now require only complete positivity and trace preservation in the same dimension. Following equation (5) of [\[1\]](#ref-1), choose three inputs in a fixed basis, with $p$ a probability vector of distinct entries.

<a id="eq-36"></a>

$$
u,\qquad D=\operatorname{diag}(p),\qquad |+\rangle\langle+|,\quad |+\rangle=d^{-1/2}\sum_j|j\rangle. \tag{36}
$$

These inputs are related to the use of a nondegenerate state and a coherent state in gate characterization [\[8\]](#ref-8). We compare scalar readings before and after the channel, without specifying a target unitary.

> **Theorem 11. Three-input criterion.** Fix $0\le c\le4/3$. Each of the following tests, applied to all three inputs, is equivalent to the existence of one unitary $V$ such that $\Phi(X)=VXV^\dagger$ for every $X$. The tests are preservation of $E$, preservation of $G_{1/2}$ and preservation of $F_c$.

**Proof.** Preservation of $E$ or $G_{1/2}$ fixes $u$ by uniqueness of the zero. The channel is unital. Theorem 10 implies spectral preservation for both other states. Order the input and output eigenvalues of $D$ identically. Distinctness and equality in (35) force the doubly stochastic matrix to be the identity.

After rotating the output basis back to the input basis, every Kraus operator is diagonal. Purity of the superposition output makes all $K_\alpha|+\rangle$ collinear. Every entry of $|+\rangle$ is nonzero, so the diagonal matrices are proportional. Write $K_\alpha=b_\alpha H$. Trace preservation gives $(\sum_\alpha |b_\alpha|^2)H^\dagger H=I$. Normalize and undo the rotation to obtain unitary conjugation.

Sufficiency of the scale test is the three-state theorem of [\[1\]](#ref-1) on the stated interval. The converse follows because unitary conjugation preserves every spectral function. All three inputs must pass through the same channel.

**[Lean 4](verification/PROOFS.md#sec-9-1)**　[`entropy_white`](verification/formal/Unified/Channels.lean#L82) · [`entropy_criterion`](verification/formal/Unified/Probes.lean#L30) · [`criterion`](verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) · [`three_iff`](verification/formal/SymmetryOrder/Quantum/Exact.lean#L109) · [`three_tests`](verification/formal/Unified/Master.lean#L86)

<a id="sec-10"></a>

## 10  Two exact counterexamples in dimension three

#### Example 1. Equal deficits and unequal gains

Take $p=(1/6,1/6,2/3)$ and $q=(1/18,4/9,1/2)$. With denominator 18 the numerators are $(3,3,12)$ and $(1,8,9)$. The identity $3^6\cdot12^{12}=8^8\cdot9^9$ gives equal entropies. Substitution into (5) and (14) gives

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

*Figure 2. The vertical axis is $G_t/t$. Left, equal areas with unequal midpoint heights. Right, equal midpoint heights with unequal areas. Endpoints use the continuous extensions.*

These are comparisons of two states. They do not supply the family hypotheses of Theorem 6. In dimension two, Theorems 4 and 5 require only one setting each, with $r=1$ in the latter.

**[Lean 4](verification/PROOFS.md#sec-10)**　[`Examples.valid`](verification/formal/Unified/Examples.lean#L18) · [`Examples.same_bits_different_gain`](verification/formal/Unified/Examples.lean#L23) · [`Examples.same_gain_different_bits`](verification/formal/Unified/Examples.lean#L48)

<a id="sec-11"></a>

## 11  Formalization and verification

#### Mathematical objects and Lean declarations

The proofs use Lean 4.24.0 [\[10\]](#ref-10) and a pinned version of mathlib [\[11\]](#ref-11). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

Reference [\[1\]](#ref-1) supplies the original trial definitions, scales and three-input criterion. Reference [\[2\]](#ref-2) supplies spectral statistics, averaging identities and the minimum-layer theorem. The project includes 36 modules from the first source and 16 from the second. Twenty-five new proof modules connect the two developments, with one further module collecting the imports.

#### What was checked

The proofs cover arbitrary interior priors, restricted and residual optimization, compact averaging, both relative entropy integrals, finite sampling, family equivalence, unified conservation, the scale transform, the channel criteria and the two exact counterexamples. The proof index links sections to declarations.

The audit starts with an environment containing only external dependencies. It replays 78 modules across three project namespaces in the Lean kernel. Replay checked 1,550 distinct declarations and verified the presence of 173 named results, including 155 new public theorems and 18 upstream results. Transitive axiom dependencies are limited to propositional extensionality, classical choice and quotient soundness.

#### Scope of verification

Formal verification applies to the propositions stated in Lean. The expository examples in Sections 3.1 and 5.1, the figures and the literature discussion belong to the article. Whether a physical system satisfies the preparation assumptions requires separate evidence. The verification guide supplies versions, commands, principal signatures and the replay transcript.

**[Lean 4](verification/PROOFS.md#sec-11)**　[`all_formulas`](verification/formal/Unified/Information.lean#L105) · [`universal_iff`](verification/formal/Unified/Master.lean#L31) · [`convex_family_equivalence`](verification/formal/Unified/Family.lean#L88) · [`master_conservation`](verification/formal/Unified/Master.lean#L64) · [`three_tests`](verification/formal/Unified/Master.lean#L86)

<a id="sec-12"></a>

## 12  Discussion and conclusions

#### What is unified

With the maximally mixed reference and a common invariant score space, Definition 3 retains both components through one nonnegative prior measure. A point mass reads the optimal gain for a particular preparation protocol. Continuous weighting gives relative entropies in bits. The different normalizations preclude reading a single optimal gain directly as a bit count.

With an arbitrary second preparation, the individual spectra leave the relative eigenbasis unspecified. Identical pure states cannot be distinguished, whereas orthogonal pure states can be distinguished perfectly. Common unitary action still preserves the optimum in (2). The single-state equivalences here use the scalar reference $u$.

#### Levels of conservation

For arbitrary pairs of states, equality of the totals for every measure is equivalent to isospectrality. A single fixed measure can be insufficient. For a mixture-closed family reaching $u$, or for a pair connected by a unital channel, the extra structure makes the two scalar conservation statements equivalent. The preparation theorem derives isospectrality directly and hence all the conservation laws for totals.

Theorem 18 of [\[2\]](#ref-2) gives a separate analytic argument for a single complete trajectory of a constant linear generator. Theorem 6 uses mixtures of histories. The single-trajectory analytic argument is outside this formalization. Restricting to a common support changes the reference if the dimension is changed and can alter the prediction readings.

#### Conclusion

The common object identified by these tests is the whole finite-dimensional spectrum with its multiplicities. Symmetry and order may still be redistributed for a fixed group. Conservation of the sum alone establishes no law for subsystems, gravitational mass or spatial scale. The latter applications require the physical constraints and independent calibrations in [\[1\]](#ref-1).

**[Lean 4](verification/PROOFS.md#sec-12)**　[`pair_conservation`](verification/formal/Unified/Binary.lean#L97) · [`transfer_all`](verification/formal/Unified/Master.lean#L20) · [`mixed_tests`](verification/formal/Unified/Mixture.lean#L72) · [`master_conservation`](verification/formal/Unified/Master.lean#L64)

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
