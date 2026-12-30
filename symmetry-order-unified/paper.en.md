# A Unified Definition and Conservation Law for Symmetry–Order Information

**From binary prediction gain to quantum relative entropy**

Preprint 1.1 · 30 December 2026 · Not peer reviewed

[PDF](paper.en.pdf) · [中文版](paper.md) · [Typst](paper.en.typ) · [Formal proofs and verification](verification/) · [Proof index](verification/PROOFS.md) · [Review tables](REVIEW.en.md)

<a id="sec-front"></a>

## Abstract

We compare two measures of symmetry and order in a finite quantum system. One uses binary prediction against the maximally mixed reference. The other uses relative entropies before and after group averaging. With the same invariant scores, a family of binary experiments recovers both components of each definition.

Let $G_t$ be the optimal gain at preparation prior $t$. Evaluation at equal priors gives the predictive sum. Integration gives the entropy deficit in bits. The identity holds even for singular density matrices.

<a id="eq-u1"></a>

$$
\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt.
$$

In dimension $d$, exact gains at any $d-1$ distinct interior priors determine whether two spectra agree. So do entropies at $d-1$ distinct positive fractions of the input mixed with the maximally mixed state. On a convex family of histories visiting that state, conservation of either the equal-prior gain or the entropy deficit on every history is equivalent to isospectrality on each. Under separate preparation and evolution hypotheses, approximation of the minimum overlap implies conservation for every admissible prior measure.

Lean 4 proofs cover the main theorems, channel tests, reconstruction and three-dimensional counterexamples.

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
  - [6.1  When the two laws imply each other](#sec-6-1)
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

Physical time is $s$. The prior $t$ is the probability of preparing $\rho$. The mixing fraction $r$ specifies how much of $\rho$ is retained in a test input. These variables are independent. We fix the physical dimension $d\ge 1$, write $a=1/d$ and $u=aI$, and count eigenvalues with all multiplicities, including zeros.

We use natural logarithms for $\ln$. The von Neumann entropy and ordinary quantum relative entropy $D_2$ are in bits. The subscript 2 indicates the logarithm base only. The group has probability measure $\mu$. The measure on priors is $\nu$.

#### Reading guide

For the components see Theorem 3. Compare states with Theorems 4, 5, 8 and 10, and histories with Theorem 6. Theorem 7 uses preparation hypotheses. Lean links D1–D3 and T1–T11 follow the definitions and theorems.

<a id="sec-1"></a>

## 1  Problem, background and main results

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#### Two starting points

Sections 23–25 of [\[1\]](#ref-1) define symmetry and order by restricted prediction and a residual experiment. The single-state version uses $u$ as a reference. Section 1 of [\[2\]](#ref-2) uses $D_2(\sigma\Vert u)$ and $D_2(\rho\Vert\sigma)$ for a compact-group average $\sigma$. We match the two components by restricting the scores in [\[1\]](#ref-1) to the invariant space of that same action. Section 8 treats the separate nonlinear scale construction in Section 3 of [\[1\]](#ref-1).

Quantum estimation under quadratic loss goes back to Personick [\[3\]](#ref-3). Risk and divergence in binary experiments have a general theory [\[4\]](#ref-4). Integral relations between relative entropy and chi-squared divergence appear in [\[5\]](#ref-5). The entropy increase under twirling is the relative entropy of asymmetry [\[6\]](#ref-6). These results provide the background for our integral representation.

#### Three questions

Can one experiment recover the two components separately? Sections 2–4 construct the two optimizations and their prior integrals. Which finite data determine the spectrum? Sections 5–6 use resolvents and two applications of Rolle’s theorem, distinguishing two snapshots from a family of histories. What forces conservation? Section 7 treats physical preparations. Sections 8–10 cover scales, channels and counterexamples.

The object throughout is a whole density matrix of fixed dimension. Observing a subsystem, changing the dimension or allowing an arbitrary second preparation requires specifying the reference and the available scores anew.

**[Lean 4](verification/PROOFS.md#sec-1)**　[`first_paper`](verification/formal/Unified/Bridge.lean#L58) · [`prediction_case`](verification/formal/Unified/Information.lean#L42) · [`compact_relative`](verification/formal/Unified/RelativeEntropy.lean#L122) · [`conservation_from_overlap`](verification/formal/Unified/MinimumOverlap.lean#L84)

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

**[Lean 4](verification/PROOFS.md#sec-3-1)**　[`rotation_coordinates`](verification/formal/Unified/Qubit.lean#L181) · [`Qubit.average`](verification/formal/Unified/Qubit.lean#L61) · [`rotation_gain`](verification/formal/Unified/Qubit.lean#L196) · [`rotation_entropy`](verification/formal/Unified/Qubit.lean#L215) · [`distinct_crossings`](verification/formal/Unified/Qubit.lean#L167)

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

No differentiability is needed. Conservation must cover the mixed histories. Clause (iv) quantifies over all measures. An arbitrary fixed measure need not suffice, since the zero measure gives zero on every input. Section 10 treats isolated pairs.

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

## 11  Formalization and verification

#### Mathematical objects and Lean declarations

The proofs use Lean 4.24.0 [\[10\]](#ref-10) and a pinned version of mathlib [\[11\]](#ref-11). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

The project includes 36 modules from [\[1\]](#ref-1) and 16 from [\[2\]](#ref-2) unchanged, plus 38 proof modules for this paper and one import module. Spectral witnesses and real trace pairings connect the preparation and score model in [\[1\]](#ref-1) to the spectral statistics and minimum-layer argument in [\[2\]](#ref-2).

#### What was checked

Paper.lean restates the definitions and main theorems as D1–D3 and T1–T11 and derives them from the library. The review tables map every display to its sources. New proofs cover the gap and uniqueness in (4), support and relative entropy for singular inputs, unique linear reconstruction, the minimum-overlap condition and the analytic results behind both figures.

Starting with only external dependencies, the Lean kernel replayed 1,742 distinct declarations from 91 project modules. The audit also checked 315 distinct names as theorems, 250 in the unified theory and 65 from the source papers. Transitive axioms are limited to propositional extensionality, classical choice and quotient soundness.

#### Scope of verification

The kernel checks the Lean propositions and proofs. Matching the text to those propositions is a separate review. Rendering, historical claims, statistical feasibility under noise and the physical truth of preparation hypotheses lie outside the proofs. The verification guide gives versions, commands, signatures and the replay record.

[Review tables](REVIEW.en.md) · [Rebuild guide](verification/README.md) · [Statements](verification/SIGNATURES.txt) · [Kernel replay](verification/REPLAY.txt)

**[Lean 4](verification/PROOFS.md#sec-11)**　[`Paper.D1`](verification/formal/Unified/Paper.lean#L28) · [`Paper.T1`](verification/formal/Unified/Paper.lean#L55) · [`Paper.T3`](verification/formal/Unified/Paper.lean#L96) · [`Paper.T6`](verification/formal/Unified/Paper.lean#L147) · [`Paper.T7`](verification/formal/Unified/Paper.lean#L159) · [`Paper.T11`](verification/formal/Unified/Paper.lean#L224)

<a id="sec-12"></a>

## 12  Discussion and conclusions

#### What is unified

With the maximally mixed reference and a common invariant score space, Definition 3 keeps both components. The weight $b\delta_b$ gives predictive gain at prior $b$, and $dt/\ln2$ gives relative entropy in bits. A single optimal gain uses a different normalization from a bit count.

With a free second preparation, the individual spectra leave the relative eigenbasis unspecified. At equal priors two preparations of $|0\rangle$ give zero total gain. The pair $|0\rangle,|1\rangle$ gives one, with both inputs still pure. A common unitary preserves the optimum of (2).

#### Levels of conservation

For arbitrary pairs of states, equality of the totals for every measure is equivalent to isospectrality. A single fixed measure can be insufficient. For a mixture-closed family reaching $u$, or for a pair connected by a unital channel, the extra structure makes the two scalar conservation statements equivalent. The preparation theorem derives isospectrality directly and hence all the conservation laws for totals.

Theorem 18 of [\[2\]](#ref-2) gives a separate analytic argument for a single complete trajectory of a constant linear generator. Theorem 6 uses mixtures of histories. The single-trajectory analytic argument is outside this formalization. Restricting to a common support changes the reference if the dimension is changed and can alter the prediction readings.

#### Conclusion

The common object identified by these tests is the whole finite-dimensional spectrum with its multiplicities. Symmetry and order may still be redistributed for a fixed group. Conservation of the sum alone establishes no law for subsystems, gravitational mass or spatial scale. The latter applications require the physical constraints and independent calibrations in [\[1\]](#ref-1).

**[Lean 4](verification/PROOFS.md#sec-12)**　[`identical_total`](verification/formal/Unified/Contrast.lean#L10) · [`orthogonal_total`](verification/formal/Unified/Contrast.lean#L23) · [`pair_conservation`](verification/formal/Unified/Binary.lean#L97) · [`universal_iff`](verification/formal/Unified/Master.lean#L31) · [`family_total_iff`](verification/formal/Unified/Correspondence.lean#L74) · [`drift_iff_every_total`](verification/formal/Unified/Correspondence.lean#L98)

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
