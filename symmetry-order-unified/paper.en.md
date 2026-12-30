# A Unified Definition and Conservation Law for Symmetry–Order Information

**Binary prediction, relative entropy and the weakest conditions for mutual implication**

Preprint 1.2 · 31 December 2026 · Not peer reviewed

[PDF](paper.en.pdf) · [中文版](paper.md) · [Typst](paper.en.typ) · [Formal proofs and verification](verification/) · [Proof index](verification/PROOFS.md) · [Review tables](REVIEW.en.md)

<a id="sec-front"></a>

## Abstract

With a maximally mixed reference and fixed invariant scores, varying the prior of one binary experiment recovers symmetry and order for both definitions. The equal-prior gain $G$ is a point value. The entropy deficit $E$ is a weighted integral.

For optimal gain $G_t$ at prior $t$, including states with zero eigenvalues,

<a id="eq-u1"></a>

$$
\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt.
$$

For arbitrary history families, either conservation law implies the other exactly when $d\le2$. We give necessary and sufficient spectral tests in higher dimensions. Finite chains or two-time limits can replace convexity and an actual visit to the maximally mixed state. Retaining either hypothesis alone admits full-rank analytic counterexamples in both directions. A largest admissible pair relation exists with jumps. For continuous paths it ceases to exist in dimension three and above.

The sharp uniform cost is $d-1$ fixed fractions of one type. For a fixed nonisospectral family each reading has at most $d-2$ exceptional fractions. On continuous histories joint conservation forces isospectrality exactly for $d\le3$. We formalize these results in Lean 4.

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
- [14  Formalization and verification](#sec-14)
- [15  Discussion and conclusions](#sec-15)
- [References](#sec-refs)

#### Conventions

Physical time is $s$. The prior $t$ is the probability of preparing $\rho$. The mixing fraction $r$ specifies how much of $\rho$ is retained in a test input. These variables are independent. We fix the physical dimension $d\ge 1$, write $a=1/d$ and $u=aI$, and count eigenvalues with all multiplicities, including zeros.

We use natural logarithms for $\ln$. The von Neumann entropy and ordinary quantum relative entropy $D_2$ are in bits. The subscript 2 indicates the logarithm base only. The group has probability measure $\mu$. The measure on priors is $\nu$.

#### Reading guide

See Theorem 3 for definitions and Theorems 6–7 for preparation and evolution. Start with §11 for implications, §12 for sampling and §13 for joint conservation and continuity. Footer links lead to Lean. D1–D7 and T1–T27 check the statements.

<a id="sec-1"></a>

## 1  Problem, background and main results

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#### Two starting points

Sections 23–25 of [\[1\]](#ref-1) define symmetry and order by restricted prediction and a residual experiment. The single-state version uses $u$ as a reference. Section 1 of [\[2\]](#ref-2) uses $D_2(\sigma\Vert u)$ and $D_2(\rho\Vert\sigma)$ for a compact-group average $\sigma$. We match the two components by restricting the scores in [\[1\]](#ref-1) to the invariant space of that same action. Section 8 treats the separate nonlinear scale construction in Section 3 of [\[1\]](#ref-1).

Quantum estimation under quadratic loss goes back to Personick [\[3\]](#ref-3). Risk and divergence in binary experiments have a general theory [\[4\]](#ref-4). Integral relations between relative entropy and chi-squared divergence appear in [\[5\]](#ref-5). The entropy increase under twirling is the relative entropy of asymmetry [\[6\]](#ref-6). These results provide the background for our integral representation.

#### Three questions

How can one experiment recover both pairs of components? Sections 2–4 give the conversion. What forces isospectrality? Sections 5–10 treat finite measurements, preparations, scales, channels and counterexamples. What suffices for each implication? Section 11 distinguishes three quantifiers and gives exact tests and weaker preparation hypotheses. Sections 12–13 determine optimal setting counts and the joint threshold, then return to continuous paths.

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

Only this orbit is required to be physical. Positivity of the flow on arbitrary inputs is not assumed. For the reverse direction, the entropy rigidity argument of [\[2\]](#ref-2), §17, Theorem 18 gives isospectrality and hence constant $G$. Its analytic continuation step is outside the Lean proofs here.

**[Lean 4](verification/PROOFS.md#sec-11-10)**　[`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Orbit.shifted`](verification/formal/Unified/Orbit.lean#L28) · [`Orbit.state`](verification/formal/Unified/Orbit.lean#L55) · [`Orbit.resolvent`](verification/formal/Unified/Orbit.lean#L74) · [`Orbit.autonomous`](verification/formal/Unified/Autonomous.lean#L52) · [`exact_failure`](verification/formal/Unified/Autonomous.lean#L66)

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

## 14  Formalization and verification

#### Mathematical objects and Lean declarations

The proofs use Lean 4.24.0 [\[10\]](#ref-10) and a pinned version of mathlib [\[11\]](#ref-11). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

The project preserves 36 source modules from [\[1\]](#ref-1) and 16 from [\[2\]](#ref-2). It adds 87 proof modules and a top-level import. The mathlib revision matches both originals.

#### What was checked

Paper.lean and PaperExtension.lean check D1–D7 and T1–T27 in order. The bilingual audit links every displayed equation, key intermediate arguments and hypotheses to their declarations. It checks parameter ranges, quantifier order and equality conditions.

Starting with only external dependencies, the kernel replays 2,422 declarations from 140 project modules. The audit also checks 583 distinct theorems, 518 in the unified theory and 65 from the two original works. The only transitive axioms are propositional extensionality, classical choice and quotient soundness.

#### Scope of verification

The kernel checks formal statements and proofs. Their correspondence to the prose is audited separately. The external analytic continuation argument cited in §11.10, figure rendering and numerical markers, finite-precision inference and physical realizability remain outside the kernel checks.

[Review tables](REVIEW.en.md) · [Rebuild guide](verification/README.md) · [Statements](verification/SIGNATURES.txt) · [Kernel replay](verification/REPLAY.txt)

**[Lean 4](verification/PROOFS.md#sec-14)**　[`Paper.D1`](verification/formal/Unified/Paper.lean#L28) · [`Paper.D7`](verification/formal/Unified/PaperExtension.lean#L93) · [`Paper.T1`](verification/formal/Unified/Paper.lean#L55) · [`Paper.T12`](verification/formal/Unified/PaperExtension.lean#L24) · [`Paper.T19`](verification/formal/Unified/PaperExtension.lean#L97) · [`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134) · [`Paper.T27`](verification/formal/Unified/PaperExtension.lean#L146)

<a id="sec-15"></a>

## 15  Discussion and conclusions

#### What is unified

With the maximally mixed reference and a common invariant score space, Definition 3 keeps both components. The weight $b\delta_b$ gives predictive gain at prior $b$, and $dt/\ln2$ gives relative entropy in bits. A single optimal gain uses a different normalization from a bit count.

With a free second preparation, the individual spectra leave the relative eigenbasis unspecified. At equal priors two preparations of $|0\rangle$ give zero total gain. The pair $|0\rangle,|1\rangle$ gives one, with both inputs still pure. A common unitary preserves the optimum of (2).

#### Levels of conservation

Use (45), (46) or (47) for a fixed family, its subfamilies or all histories obeying a pair constraint. For continuous paths use (88). No largest relation then exists from dimension three on. Theorems 15 and 16 supply operational conditions for equivalence with isospectrality without requiring exact mixing and an actual visit. Theorem 7 derives conservation directly from its own dynamical and preparation hypotheses.

For a family yet to be chosen, Theorem 20 gives the worst-case cost of a fixed single-type protocol. For a given family, Theorem 21 identifies the exceptional-set bound. Assuming both original readings constant changes the question. In three dimensions the answer then depends on continuity.

#### Conclusion

The common object identified by these tests is the whole finite-dimensional spectrum with its multiplicities. Symmetry and order may still be redistributed for a fixed group. Conservation of the sum alone establishes no law for subsystems, gravitational mass or spatial scale. The latter applications require the physical constraints and independent calibrations in [\[1\]](#ref-1).

**[Lean 4](verification/PROOFS.md#sec-15)**　[`identical_total`](verification/formal/Unified/Contrast.lean#L10) · [`orthogonal_total`](verification/formal/Unified/Contrast.lean#L23) · [`pair_conservation`](verification/formal/Unified/Binary.lean#L97) · [`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`Paper.T20`](verification/formal/Unified/PaperExtension.lean#L105) · [`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134) · [`Paper.T27`](verification/formal/Unified/PaperExtension.lean#L146)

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
