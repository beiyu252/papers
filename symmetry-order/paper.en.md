# Symmetry–order conservation, gravitational mass and spatial scale

**Spatial rates, two rods and energy including gravity**

Preprint · Version 4.1 · 27 December 2026 · Not peer reviewed

### Abstract

Can one quantity measure symmetry and order? We use reductions in mean squared prediction loss relative to a zero predictor. A rod’s normal rate of strain selects a reflection. One experiment optimizes invariant readings. Another finds the signal predictable after a template is removed.

Write $x=R\,n(\log\ell)$ for the dimensionless rate and $I$ for the total gain of a two-arm experiment. On the full state space of a unital $C^*$ algebra a slice preserves this gain for all pairs relative to the full history exactly when it distinguishes distinct history states. The two parts are

$$
S_x=\frac{I}{1+x^2},\qquad O_x=\frac{x^2I}{1+x^2}.
$$

The criterion applies to quantum or classical readings in a common history algebra. Conservation transports a reference. Flat patches, separate mixing and weak-field orbits independently calibrate local mass. Take its total variation over specified nested surfaces. Fixed lengths in all directions and fixed associated observables imply conservation of this total. The argument assumes neither time-translation symmetry nor energy conservation.

Uniform rescaling gives $E_*=aH(\dot a^2)$ for a function fixed by the reference surfaces. A closed round universe gives $E=a(1+\dot a^2)/G$. In another closed solution shear yields an exact gap at equal metric and volume history. At round visits of a specified shape family, two preset rods recover the optimized total. Every single fixed rod has a positive worst-case error.

Lean proofs and an independent coordinate calculation identify the roles of slice access, apparatus and aggregation. Isolation alone does not supply these conditions or select a universal absolute energy.

**Keywords**　symmetry–order conservation, rates, quantum measurement, quasilocal mass, formal proof

---

## 1　Questions and context

Rotation averaging removes directional dependence. Phase averaging erases coherence while preserving diagonal entries. Do the retained and discarded components have complementary intensities? Can a few input states certify conservation for a whole physical process? For spatial curvature, how much can the scale dependence of those intensities tell us about gravitational energy?

### 1.1　Terminology and related work

“Symmetry” denotes the structure retained by averaging over a chosen group. “Order” measures departure from that symmetry. The term carries no implication of decreasing thermodynamic entropy. Changing the group generally alters both components, whereas their sum depends only on the original signal. Purity, group averaging and asymmetry measures have a substantial literature [1–3]. We use “symmetry–order conservation” for a dynamical assertion under stated conditions. The decomposition alone contains no time information.

The use of a few states to characterize a quantum gate has precedents. Reich, Gualdi and Koch studied target gates [4]. Goerz, Reich and Koch used three inputs in dissipative control [5]. Mayer and Knill bounded process fidelity from state fidelities [6], and Wallman et al. used purity to characterize the unitarity of noise [7]. We retain the design with a nondegenerate mixed state, a coherent state and the maximally mixed state. We compare a single scalar before and after the map on each input without specifying a target gate. The questions concern the admissible parameter range and error exponents. These tests do not identify the implementing unitary.

General relativity distinguishes quasi-local mass, boundary energy and global quantities on closed universes [12–14]. We compare structural information with the Misner–Sharp mass in spherical symmetry. The calculation uses neither a canonical Hamiltonian, a net gravitational flux nor scattering of distant light.

### 1.2　Scope and conventions

In the quantum part, completely positive trace-preserving maps include noisy processes to be tested. In the geometric part we use signature $(-,+,+,+)$, set the speed of light to one and write $G$ for Newton's constant. In Part I, $c$ is the detector response parameter. A fixed space means that proper lengths in every spatial direction are fixed in common material coordinates. Local clock rates may vary with time.

An isolated whole includes the relevant matter and gravity, with no external drive or exchange of energy with an exterior. This includes a whole space without boundary. Finiteness of mass is deliberately left open.

Sections 22–32 define the parts by prediction. Sections 33–55 add rates, history tests and gravitational totals. Appendix D distinguishes probe length, body size and expansion.

---

## 2　Orthogonal decomposition

Let $\mathcal H$ be a real or complex Hilbert space and let a compact group $\mathcal G$ act by a strongly continuous orthogonal or unitary representation $V_g$. Using normalized Haar measure, put

$$
P X=\int_{\mathcal G} V_gX\,dg,\qquad Q=I-P,\qquad
S(X)=\|PX\|^2,\quad O(X)=\|QX\|^2 .
$$

Left invariance gives $V_hPX=PX$, hence $P^2=P$. Invariance under inversion and $V_g^\dagger=V_{g^{-1}}$ give $P^\dagger=P$. Thus $P$ projects onto the fixed vectors. For a finite group the integral is an arithmetic mean.

**Theorem 1 (symmetry–order conservation).** The first identity holds for any orthogonal projection $P_t$ at each time. The second uses the group average above.

$$
S_t+O_t=\|X_t\|^2,\qquad
O(X)=\frac12\int_{\mathcal G}\|X-V_gX\|^2\,dg .
\tag{1}
$$

If $X_t=W_t X_0$ with $W_t$ a linear isometry, the sum is conserved exactly. Conversely, a linear map preserving this sum on every initial signal is an isometry. Neither statement requires $W_t$ to commute with $P$.

**Proof.** Orthogonality follows from $\langle X,P_t(I-P_t)X\rangle=0$. Expanding the squared distance and using $\langle X,PX\rangle=\|PX\|^2$ gives the second formula. Polarization gives the converse. The dynamical question is which maps satisfy the isometry condition. $\square$

### 2.1　Exchange between the components

Along a differentiable trajectory with fixed $P$, $\dot S=2\operatorname{Re}\langle PX,\dot X\rangle$. Isometric evolution gives $\dot O=-\dot S$. With a moving projection the sum identity remains valid and changes of the reference frame also enter the individual rates.

For a qubit use conjugation by $\{I,Z\}$ with $Z=\operatorname{diag}(1,-1)$. Take the density matrix of the pure state with amplitudes $(\cos\theta,\sin\theta)$ and the Hilbert–Schmidt norm. Direct computation gives

$$
S=1-\tfrac12\sin^2(2\theta),\qquad O=\tfrac12\sin^2(2\theta).
$$

From $\theta=0$ to $\pi/4$, half the intensity moves from diagonal to off-diagonal entries. Conservation permits structural change.

![Figure 1　Intensities under phase averaging. Each equals 1/2 at π/4. Their sum is 1 throughout.](figures/split.svg)

*Figure 1　Intensities under phase averaging. Each equals 1/2 at π/4. Their sum is 1 throughout.*

---

## 3　Quantum signals at different scales

Let $\rho$ be a positive trace-class operator with $\operatorname{Tr}\rho=1$. On the Hilbert–Schmidt space use $V_g X=U_gXU_g^\dagger$. Spectral calculus gives

$$
Y_c(\rho)=\rho(I+c\rho^2)^{-1/2},\qquad f_c(x)=\frac{x^2}{1+cx^2},\qquad c\ge0.
$$

Set $S_c=\|P Y_c\|_2^2$ and $O_c=\|(I-P)Y_c\|_2^2$, where the subscript 2 denotes the Hilbert–Schmidt norm. For the eigenvalues $p_j$ of $\rho$, Eq. (1) gives

$$
F_c=S_c+O_c=\sum_j f_c(p_j)\le\sum_j p_j^2\le1.
\tag{2}
$$

Any time-dependent unitary conjugation acts on $Y_c$ by the same conjugation. The total is therefore conserved at each $c$, with no requirement that the evolution form a time-translation group. At $c=0$ we recover purity. In finite dimension, centering the signal $\rho$ at $I/d$ changes this intensity to $\operatorname{Tr}\rho^2-1/d$ and gives the same conservation test.

### 3.1　A single eigenvalue at several scales

For dimensionless sensitivity $\sigma>0$ set $c=\sigma^4$ and $\Phi(v)=v^2/(1+v^2)$. For one eigenvalue $p$, the response $y=\Phi(\sigma^2p)$ obeys

$$
y(b\sigma)=\frac{b^4y(\sigma)}{1+(b^4-1)y(\sigma)},\qquad
\frac{dy}{d\ln\sigma}=4y(1-y).
\tag{3}
$$

Consequently $D(\sigma)=\sigma^{-3}\sum_j y_j=\sigma F_{\sigma^4}$. For $m_n=\sum_j y_j^n$ and $\Delta m_n=m_{n+1}-m_n$, termwise calculation yields

$$
\frac{d m_n}{d\ln\sigma}=4n(m_n-m_{n+1}),\qquad
(-1)^k\Delta^k m_n=\sum_j y_j^n(1-y_j)^k\ge0 .
$$

Here $n\ge1$ and $k\ge0$. On compact scale intervals each term and its first derivative are bounded by a constant times $p_j^2$. The nonlinear rule (3) applies to individual responses. Summation generally destroys that rule.

### 3.2　Integration over all scales

Nonnegativity permits interchanging summation and integration. For $p>0$ substitute $u=\sigma\sqrt p$ to obtain

$$
\int_0^\infty D(\sigma)\,\frac{d\sigma}{\sigma}
=\kappa\,\operatorname{Tr}\rho^{3/2},\qquad
\kappa=\int_0^\infty\frac{du}{1+u^4}=\frac{\pi}{2\sqrt2}.
\tag{4}
$$

The quantum integral is finite and at most $\kappa$. The three-input test below uses only one chosen scale and requires no prior spectral reconstruction.

---

### 3.3　From a trace in one basis to the Haar average

The Lean proofs of Eqs. (2) and (4) start with a bounded positive operator $A$ on an arbitrary complex Hilbert space and a Hilbert basis $(b_j)_{j\in J}$. The only normalization is $\sum_j\langle b_j,A b_j\rangle=1$. The index set $J$ may be uncountable. Sums are limits over finite subsets.

**Compactness and spectrum.** Positivity gives

$$
\|A b_j\|^2\le\|A\|\langle b_j,A b_j\rangle,\qquad
\sum_j\|A b_j\|^2\le\|A\|.
$$

Keeping finitely many columns yields a finite-rank operator. The omitted operator norm is at most the square root of the sum of squared norms of the remaining columns. Thus $A$ is compact. Restrict the operator to the orthogonal complement of a maximal orthonormal family of eigenvectors. A nonzero restriction would supply a further eigenvector by compactness, a contradiction. We may therefore take a complete eigenbasis. Expansion of the diagonal and rearrangement of nonnegative sums give $\sum_j p_j=1$. Only the nonzero eigenvalues need to be enumerated by natural numbers. The kernel may be nonseparable.

**Uniqueness of the operator.** For $c\ge0$, assign the scalar $(1+cp^2)^{-1/2}$ to each eigenspace. This gives a positive solution $B$ of $B^2(I+cA^2)=I$. Any positive solution commutes with its square and takes the same positive square root on each spectral subspace. Thus $B$ is unique. Both $Y_c=AB$ and $A^{3/2}$ are independent of coordinates. See [compactness](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85), [uniqueness of the positive root](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116) and the [operator theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30).

**Strong continuity.** Represent a Hilbert–Schmidt operator $T$ by its square-summable columns $(Tb_j)_j$. Parseval's identity and interchange of two nonnegative sums show that adjoints, change of basis and unitary conjugation preserve the squared column norm. Strong continuity of $U_g$ makes every $U_gTU_g^\dagger b_j$ continuous. Finite-column approximation gives weak continuity in the column space. Strong continuity follows from

$$
\|V_gT-V_hT\|_2^2=2\|T\|_2^2-2\operatorname{Re}\langle V_gT,V_hT\rangle_2 .
$$

We can now integrate in the column space and apply the result to any vector. The [continuity proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78) and the [Haar theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) connect this construction to Eqs. (1) and (2). The result holds without a fixed finite-dimensional truncation.

---

## 4　The three-state test and its sharp threshold

Let $d\ge2$ and let $\mathcal E:M_d(\mathbb C)\to M_d(\mathbb C)$ be completely positive and trace preserving. In any orthonormal basis $|i\rangle$, prepare

$$
u=I/d,\quad D=\operatorname{diag}(p_1,\ldots,p_d),\quad
P_+=|+\rangle\langle+|,\qquad |+\rangle=d^{-1/2}\sum_i|i\rangle .
\tag{5}
$$

Here $p_1>\cdots>p_d\ge0$, $\sum_i p_i=1$. One choice is $p_i=2(d+1-i)/[d(d+1)]$. The rank-one state $P_+$ is distinct from the group-averaging projection $P$ on operator space.

**Theorem 2 (sufficiency of three scalar tests).** Fix $0\le c\le4/3$. The following conditions are equivalent.

1. For each of the three inputs $X$ in Eq. (5), $F_c(\mathcal E(X))=F_c(X)$.
2. There is a unitary matrix $U$ such that for every $X$ we have $\mathcal E(X)=UXU^\dagger$.
3. For every $c'\ge0$ the channel preserves $F_{c'}$ on every density matrix.

For each $c>4/3$ a qubit channel and a choice of Eq. (5) satisfy the first condition but violate the second. Thus $[0,4/3]$ is the exact range valid uniformly over these designs. See the [Lean test](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) and the [proof in an arbitrary orthonormal basis](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72).

### 4.1　The scalar estimate behind majorization

For $x,y\ge0$ and $x+y\le1$, direct subtraction gives

$$
f_c'(x)-f_c'(y)=2(x-y)R_c(x,y),
$$

$$
R_c=\frac{1-2cxy-c^2xy(x^2+xy+y^2)}
{(1+cx^2)^2(1+cy^2)^2}.
\tag{6}
$$

Put $a=xy$ and $b=x+y$. Then $a\le1/4$ and $a(b^2-a)\le a(1-a)\le3/16$. The numerator is at least $(1+c/4)(1-3c/4)+2c(1/4-a)$. Also $1/4-a\ge(x-y)^2/4$ and $(1+cx^2)(1+cy^2)=1+cb^2-ca(2-ca)\le1+c$. In the stated range,

$$
R_c(x,y)\ge K_c+\frac{c(x-y)^2}{2(1+c)^2},
\qquad K_c=\frac{(1+c/4)(1-3c/4)}{(1+c)^2}.
\tag{7}
$$

The lower bound is positive for $x\ne y$ even at the endpoint. The constraint on the sum of the two eigenvalues is essential here. Convexity of $f_c$ on the entire unit interval would give a narrower sufficient range.

---

## 5　From majorization to unitary conjugation

For decreasing probability vectors $x,z$, write $x\succ z$ if $h_i=\sum_{j\le i}(x_j-z_j)\ge0$ and $h_d=0$. Write $F_c(x)=\sum_i f_c(x_i)$. Let $g_x$ be the smallest positive gap between adjacent entries of $x$, set to zero for a constant vector.

**Lemma 1 (quantitative majorization).** Put $\Delta_2=\|x\|_2^2-\|z\|_2^2$. If $x\succ z$ and $0\le c\le4/3$, then

$$
F_c(x)-F_c(z)\ge k_x\Delta_2,\qquad
k_x=K_c+\frac{c\,g_x^2}{8(1+c)^2}.
\tag{8}
$$

**Proof.** Write $w(t)=(1-t)x+tz$ and $\delta_i=w_i-w_{i+1}$. Integrating the derivative along this segment and summing by parts yields

$$
F_c(x)-F_c(z)=2\int_0^1\sum_{i<d}h_i\delta_i R_c(w_i,w_{i+1})\,dt .
$$

Insert Eq. (7). The constant term gives $K_c\Delta_2$. Using $\delta_i\ge(1-t)(x_i-x_{i+1})$ bounds the other term below by $c\sum_{i<d} h_i(x_i-x_{i+1})^3/[4(1+c)^2]$. Equation (8) follows from $2\sum h_i(x_i-x_{i+1})=\Delta_2+\|x-z\|_2^2$. Similarly $\Delta_2=\|x-z\|_2^2+2\sum h_i(z_i-z_{i+1})$. For $x\ne z$, $x$ cannot be constant, so $k_x>0$ and $\Delta_2>0$. This proves strict decrease. $\square$

### 5.1　Proof of the forward implication in Theorem 2

Every probability vector majorizes the uniform vector. The first test and Lemma 1 force $\mathcal E(u)=u$, hence the channel is unital. For a state $X$, take input and output eigenbases $|i\rangle$ and $|j'\rangle$. The matrix

$$
T_{ji}=\langle j'|\mathcal E(|i\rangle\langle i|)|j'\rangle
$$

is nonnegative with every row and column sum equal to one. The output spectrum $z=Tx$ thus satisfies $x\succ z$ [8]. Lemma 1 forces equality of the input and output spectra for both $D$ and $P_+$.

Order the input and output eigenvalues of $D$ alike. Because the $p_i$ are distinct, a convex combination equal to $p_1$ must place all weight on the first entry. Deleting rows and columns in turn gives $T=I$. Positivity forces each basis projector to map to the corresponding output projector. In an isometric dilation $V$ [9, 10] we then have $V|i\rangle=|i'\rangle\otimes|e_i\rangle$. Purity of the output of $P_+$ forces the unit vectors $e_i$ to be collinear. Absorbing their phases into $|i'\rangle$ gives a single unitary. The other implications follow from Eq. (2).

---

## 6　Counterexamples beyond the threshold

For a qubit put $P=P_+$ and $Q=I-P$. All the maps below are completely positive and trace preserving. Write $f=f_c$ and $x_\pm=1/2\pm z$. Clearing denominators gives

$$
f(x_+)+f(x_-)-2f(1/2)
=\frac{z^2(4-3c+4cz^2)}{2(1+c/4)(1+cx_+^2)(1+cx_-^2)},
\tag{9}
$$

$$
f(x)+f(1-x)-f(1)
=\frac{v[c(c+2)v-2]}{(1+c)(1+cx^2)[1+c(1-x)^2]},\qquad v=x(1-x).
\tag{10}
$$

### 6.1　Two mechanisms of failure

**For $4/3<c<2$.** Choose $z=\sqrt{(3c-4)/(4c)}\in(0,1/2)$ and $D=\operatorname{diag}(1/2+z,1/2-z)$. Measure two outcomes and prepare the corresponding states by

$$
\mathcal E(X)=\operatorname{Tr}(PX)P+\operatorname{Tr}(QX)\,[2zP+(1-2z)Q].
$$

The map fixes $P$ and sends both $u$ and $D$ to $(1/2+z)P+(1/2-z)Q$. This has the spectrum of $D$ and, by Eq. (9), the scalar reading of $u$. The channel moves $u$ and therefore cannot be unitary.

**For $c\ge2$.** Choose $x\in[1/2,1)$ with $x(1-x)=2/[c(c+2)]$. Let $\Delta$ dephase in the diagonal basis and take

$$
\mathcal E=(2x-1)\operatorname{id}+2(1-x)\Delta .
$$

This fixes $u$ and every diagonal $D$. It sends $P$ to a mixed state with spectrum $(x,1-x)$, passing the third test by Eq. (10). Together these constructions prove sharpness in Theorem 2.

### 6.2　Each input matters for this design

In any dimension, omitting $P_+$ allows complete dephasing in the basis of $D$. Omitting $D$ allows dephasing in a basis containing $|+\rangle$. If $u$ is omitted, measure $P_+,I-P_+$ and prepare $E_1=|1\rangle\langle1|$ or $(D-E_1/d)/(1-1/d)$ respectively. The latter is a density matrix since $p_1>1/d$. The channel fixes $D$, sends $P_+$ to a pure state and sends $u$ to $D$. These examples establish irredundancy for this choice of probes. Other designs remain possible.

![Figure 2　Reading difference in Eq. (9) against spectral displacement. The marked point is a nonzero root for c = 1.7.](figures/threshold.svg)

*Figure 2　Reading difference in Eq. (9) against spectral displacement. The marked point is a nonzero root for c = 1.7.*

---

## 7　Stability under errors in the readings

Let $\epsilon_X=|F_c(\mathcal E(X))-F_c(X)|$ for $X=u,D,P_+$ and let $g=\min_{i<d}(p_i-p_{i+1})$. Use $k_D,k_+$ for Eq. (8) applied to the spectra of $D$ and $P_+$ respectively, with $g_x=1$ in the second case. Put

$$
a_c=K_c+\frac{c[1-(1/2+1/d)^2]}{8(1+c)^2},\qquad
b_c=\frac{c}{2(d-1)(1+c)^2}.
$$

When $c=0$ omit the term involving $1/b_c$. When $a_c=0$ omit the term involving $1/a_c$. Define

$$
\eta=d\min\left\{\sqrt{\epsilon_u/a_c},\,(\epsilon_u/b_c)^{1/4}\right\},
\qquad
B_X=\frac{\epsilon_X+2\eta}{k_X}+\eta,\quad X=D,P_+ .
\tag{11}
$$

**Theorem 3 (deterministic error bound).** Fix the inputs in Eq. (5) and $0\le c\le4/3$. There exists a unitary matrix $U$ such that, with $\mathcal U(X)=UXU^\dagger$,

$$
\|\mathcal E-\mathcal U\|_\diamond
\le\min\left\{2,\ 6\left[\frac{d+1}{g^2} B_D+d B_{P_+}\right]\right\}.
\tag{12}
$$

Our diamond norm has no factor of $1/2$. It is the supremum of the induced trace norm over arbitrary finite ancillas [10]. The result takes bounds on the three errors as given. It does not include the statistical cost of estimating a spectral function from finitely many copies. The constants depend on dimension and spectral gap. For a small gap the bound may reduce to 2. See the [Lean error theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) and the [proof of Eq. (12)](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91).

### 7.1　Controlling the defect of unitality

Let $v$ be the spectrum of $\mathcal E(u)$ minus the uniform vector, and set $w_i(t)=1/d+tv_i$. Since $\sum v_i=0$,

$$
\epsilon_u=\frac2d\int_0^1t\sum_{i<j}(v_i-v_j)^2R_c(w_i,w_j)\,dt .
$$

For $0\le t\le1/2$, $w_i+w_j\le1/2+1/d$. The term $2c(1/4-w_i w_j)$ retained in the proof of Eq. (7) is therefore at least $c[1-(1/2+1/d)^2]/2$. Using $\sum_{i<j}(v_i-v_j)^2=d\|v\|_2^2$ gives $\epsilon_u\ge a_c\|v\|_2^2$. Integrating the squared-difference term in Eq. (7) also gives

$$
\epsilon_u\ge\frac{c\sum_{i<j}(v_i-v_j)^4}{4d(1+c)^2}
\ge b_c\|v\|_2^4 .
$$

The last step applies Cauchy–Schwarz to the $d(d-1)/2$ pairs. Thus $W=\mathcal E(I)-I$ satisfies $\|W\|_2\le\eta$.

---

## 8　From three errors to a channel distance

### 8.1　From spectral deviations to commutators

For $X=D,P_+$ form $T$ as in Section 5, with input and output spectra $x,y$. The matrix $T$ is column stochastic. Its vector $r$ of row sums minus one is the diagonal of $W$ in the output eigenbasis, so $\|r\|_2\le\eta$. Remove excess mass from rows whose sum exceeds one, then distribute it within each column to rows with a deficit. Total excess equals total demand. Redistribution in proportion to the deficits gives a doubly stochastic matrix $T'$. All changes within each row have the same sign. Hence

$$
z=T'x,\qquad |z_i-y_i|\le |r_i|,\qquad \|z-y\|_2\le\eta.
$$

Reordering $z$ preserves spectral functions and norms. Set $G_x(w)=F_c(w)-k_x\|w\|_2^2$. Since $0<k_x\le1$ and $0\le f_c'(w_i)\le2w_i$, $\|\nabla G_x\|_2\le2$ on the probability simplex. From $x\succ z^\downarrow$ and Eq. (8), $G_x(x)\ge G_x(z)$. Thus

$$
\operatorname{Tr}X^2-\operatorname{Tr}\mathcal E(X)^2
\le(\epsilon_X+2\eta)/k_X .
\tag{13}
$$

Choose a Kraus representation $\mathcal E(X)=\sum_a K_a X K_a^\dagger$ with $\sum_a K_a^\dagger K_a=I$ [11]. Put $C_{ab}=K_a^\dagger K_b$. Expand the commutators and cycle factors under the trace to obtain

$$
\frac12\sum_{a,b}\|[X,C_{ab}]\|_2^2
=\operatorname{Tr}[\mathcal E(X^2)\mathcal E(I)]-\operatorname{Tr}\mathcal E(X)^2\le B_X .
\tag{14}
$$

Indeed $\mathcal E(X^2)\ge0$ with trace at most one, so its correction from $W$ is at most $\eta$.

### 8.2　Two commutators bound the distance to scalar matrices

Write any matrix $C=L+N$ as a diagonal and an off-diagonal part. Put $\lambda=\operatorname{Tr}C/d$. Entrywise comparison gives $\|N\|_2\le\|[D,C]\|_2/g$, and

$$
\|[P_+,L]\|_2^2=\frac{2}{d}\|L-\lambda I\|_2^2,\qquad
\|[P_+,N]\|_2\le\|N\|_2 .
$$

The second inequality follows directly in an eigenbasis of $P_+$. The triangle inequality and $(s+t)^2\le2s^2+2t^2$ give

$$
\|C-\lambda I\|_2^2\le\frac{d+1}{g^2}\|[D,C]\|_2^2+d\|[P_+,C]\|_2^2 .
\tag{15}
$$

---

## 9　Sharp error exponents for qubit examples

### 9.1　Completion of the proof of Theorem 3

Put $\tau_{ab}=\operatorname{Tr}C_{ab}/d$. This is a Gram matrix of trace one. Denote the sum over $a,b$ of the left side of Eq. (15) by $L_*$. Since $\sum_{a,b}\|C_{ab}\|_2^2=\operatorname{Tr}\mathcal E(I)^2$,

$$
d(1-\lambda_{\max}(\tau))\le d(1-\operatorname{Tr}\tau^2)
= L_*-\|W\|_2^2\le L_* .
$$

Unitarily mix the $K_a$ so the first term corresponds to the largest eigenvalue of $\tau$. In the polar decomposition $K_1=U|K_1|$, extend the partial isometry to a unitary. Put $R=I-K_1^\dagger K_1$. Then $0\le R\le I$, $\operatorname{Tr}R\le L_*$ and $\|K_1-U\|_\infty\le\|R\|_\infty$, where $\infty$ denotes the operator norm.

For any ancilla and any input of trace norm one, the first term differs from unitary conjugation by at most $2\|K_1-U\|_\infty$ in trace norm. The other terms together contribute at most $\sum_{a>1}\|K_a\|_\infty^2\le\operatorname{Tr}R$. Thus the diamond distance is at most $3L_*$. Equations (14) and (15) give Eq. (12). $\square$

### 9.2　Optimality of the square and fourth roots

Take $d=2$, $D=\operatorname{diag}(3/4,1/4)$ and $P,Q$ as in Section 6. For $0<t<1$ set

$$
b=\frac{t}{2(1+\sqrt{1-t^2})},\quad T_b=\operatorname{diag}(1-b,b) .
$$

$$
\mathcal E_t(X)=(1-t)X+t[\operatorname{Tr}(PX)P+\operatorname{Tr}(QX)T_b].
$$

The channel fixes $P$. In $\mathcal E_t(D)$ the diagonal difference is $(1-2tb)/2$ and each off-diagonal entry is $t/4$. The identity $(1-2tb)^2+t^2=1$ preserves the spectrum of $D$. The spectrum of $\mathcal E_t(u)$ is $1/2\pm z_t$, with

$$
z_t=\frac t4\sqrt{1+(1-2b)^2},\qquad
\inf_U\|\mathcal E_t-\mathcal U\|_\diamond\ge2z_t\ge t/2 .
$$

Equation (9) gives the only nonzero error $\epsilon_u$. For $0\le c<4/3$ it has order $t^2$ and for $c=4/3$ it has order $t^4$. The square-root and fourth-root bounds in Eq. (12) are therefore sharp in these regimes. At the endpoint with $d>2$, $a_c>0$ still gives a square-root upper bound. We make no optimality claim in each such dimension.

![Figure 3　Channel distance lower bound and errors for the maximally mixed state. The left-hand log–log slopes tend to 1, 2 and 4.](figures/errors.svg)

*Figure 3　Channel distance lower bound and errors for the maximally mixed state. The left-hand log–log slopes tend to 1, 2 and 4.*

---

## 10　What is conserved and how energy is calibrated

### 10.1　Observables recovered from the readings

For $c=0$ the total information of two states $\rho,\tau$ and their equal mixture $m$ determines

$$
\operatorname{Tr}(\rho\tau)=
2F_0(m)-\tfrac12 F_0(\rho)-\tfrac12 F_0(\tau).
\tag{16}
$$

A channel preserving statistical mixtures and passing Theorem 2 preserves Eq. (16) under common evolution. Suppose also that $\tau$ is a fixed reference state and $A=aI+b\tau$ is an independently calibrated observable. Then $\operatorname{Tr}[\rho(t) A]$ is conserved. The same holds for real linear combinations of fixed references. The physical issue is which experiment selects the appropriate states, constants and units.

In dimension $d$, choose an orthonormal basis. Use the basis projectors and projectors onto equal superpositions of each pair with relative phase zero or $\pi/2$. Equation (16) recovers every matrix entry. These references must either travel with the system or be kept fixed by an independent procedure. If they rotate too, invariance of the relative overlap need not keep an external instrument's reading fixed.

### 10.2　Why total information alone cannot select energy

Consider a two-level device with measured excitation gap $E_1-E_0\ne0$. For every $c$, both energy eigenstates have $F_c=1/(1+c)$. With dephasing in the energy basis even their individual $S_c$ and $O_c$ values agree. The readings cannot distinguish their energies.

In infinite dimension consider pure states $\psi_N$ of one fixed-frequency mode. Give particle number $2^j$ probability $2^{-j}/(1-2^{-N})$ for $1\le j\le N$. All these states have identical $F_c$. The mean excitation number measured by a common absorber is

$$
\langle n\rangle_N=\frac{N}{1-2^{-N}}\longrightarrow\infty.
$$

The infinite superposition is still normalizable and has infinite mean excitation. Only measured energy differences enter. The ground state of this device supplies no absolute zero for the universe. See the [two-level example](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116) and the [unbounded excitation example](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114).

### 10.3　Limits of general reversible transport

A classical evolution $T_t$ that carries a record $X$ and sampling measure $\mu$ to $X\circ T_t^{-1}$ and $(T_t)_*\mu$ preserves the squared norm by change of variables. This describes transport of a record. For freshly measured curvature to agree, one must also establish the relevant geometry at each time.

---

## 11　Two structural readings from spatial curvature

On a three-dimensional spatial slice $(\Sigma,h)$, index sectional curvatures by the normals to their planes. For the resulting curvature operator $K$, raising one index gives

$$
K=\tfrac12 R_h I-\operatorname{Ric}_h,\quad A=\tfrac13\operatorname{tr} K=\tfrac16 R_h,\quad
B=\sqrt{\tfrac13\operatorname{tr}(K-AI)^2}.
\tag{17}
$$

Averaging uniformly over rotations of the local frame gives $AI$. In the squared norm $\operatorname{tr}(C^\dagger C)/3$, the scalar and traceless parts have norms $|A|$ and $B$. They can be determined from spatial geodesic deviation or the angle excess of small triangles.

### 11.1　Response, integrals and dimensions

Give $s>0$ units of length. For $a_S=|A|$ and $a_O=B$, put

$$
i_j(s,x)=\Phi(s^2a_j(x)),\qquad
D_j(s)=s^{-3}\int_\Sigma i_j(s,x)\,dV_h,\qquad j=S,O.
\tag{18}
$$

We first split the curvature and then saturate each amplitude. Set $g_s(v)=s^2v/\sqrt{1+s^4v^2}$. Applying Eq. (1) to the signal $g_s(A)I+g_s(B)(K-AI)/B$, with the second term zero at $B=0$, gives Eq. (18). No curvature trace is being used as a quantum probability. The models share a squared norm and a response function, with distinct dimensions and observables.

By Eq. (3), one scale determines all other scales of the same channel at a point. The substitution in Eq. (4) and Tonelli's theorem give

$$
J_j=\int_0^\infty D_j(s)\,\frac{ds}{s}
=\kappa\int_\Sigma a_j^{3/2}\,dV_h,\qquad
\int_0^\infty D_j(s)\,ds=\frac{\pi}{4}\int_\Sigma a_j\,dV_h .
\tag{19}
$$

The first integral is dimensionless, the second has units of length. Nonnegative integrals may take the value $+\infty$. Finiteness is checked separately whenever a real-valued conservation law is asserted.

### 11.2　Fixed space and conservation of the sum

Write $D=D_S+D_O$. The [pointwise identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98) and its [integrated form](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27) allow direct accumulation of the squared response norm without storing both curves. If the spatial metric is fixed in material coordinates, so are $A,B$ and the proper volume element. Every finite reading and any finite $J_S+J_O$ are then constant. For divergent integrals we have equality only in the extended reals. The bounded encoding $H(v)=v/(1+v)$, $H(\infty)=1$ is exactly invertible, although finite precision near saturation makes tail sizes hard to resolve.

---

## 12　Metric and matter assumptions

Begin with data at one time. Let $G>0$, with zero cosmological constant, spherical symmetry and zero shift. Use radial proper distance $\xi$ and areal radius $r$ defined by sphere area $4\pi r^2$. Allow a positive lapse $N$ that varies in space and time.

$$
d\ell_4^2=-N(t,\xi)^2dt^2+d\xi^2+r(\xi)^2d\Omega^2 .
$$

**Inputs.** The proper radial coordinate runs over $[0,\infty)$. At the center $r(0)=0$ and $q(0)=1$, where $q=dr/d\xi$. Both functions are continuous. On the positive half-line require $r>0$, $q>0$ and $q^2>2/3$, with the local differentiability used below. The matter density satisfies $\epsilon\ge0$. The normal and radial field equations are $G_{nn}=8\pi G\epsilon$ and $G_{11}=0$. We assume no finite volume integral, asymptotic flatness or timelike Killing field.

Lean expresses $q$ as a continuously differentiable function of $x=r^3$ on $x>0$. Frame calculations also use local differentiability of $N$ and its radial logarithmic derivative. The slope bound and the mean value theorem make $r$ strictly increasing and unbounded. Continuity then gives every positive radius, allowing a global change of radial variable. See [coverage](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64) and [coordinate agreement](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62).

### 12.1　Local curvature determines a mass profile

Within each chart the spatial coefficients are independent of chart time, so the extrinsic curvature vanishes. The torsion-free metric connection gives tangential and radial sectional curvatures $k_T=(1-q^2)/r^2$ and $k_R=-(dq/d\xi)/r$. The normal field equation and differentiation give

$$
8\pi G\epsilon=k_T+2k_R=3A,\qquad
m=\frac{r^3 k_T}{2G},\qquad \frac{dm}{d\xi}=4\pi r^2 q\epsilon .
\tag{20}
$$

This is the Misner–Sharp mass in this geometry [12, 13]. The derivative also follows from $m=r(1-q^2)/(2G)$. A prime will now denote differentiation with respect to $r$, so $m'=4\pi r^2\epsilon$. Substitution of the principal values $k_T,k_R,k_R$ into Eq. (17) yields

$$
A=\frac{2Gm'}{3r^2},\qquad
B=\sqrt2\,G\left\lvert\frac m{r^3}-\frac{m'}{3r^2}\right\rvert,\qquad
rk_T'=3(A-k_T).
\tag{21}
$$

Both the [curvature](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92) and [Einstein tensor](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) calculations differentiate the metric coefficients. The [mass derivative](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74) follows from the component equations. At this point $m$ is a geometric quantity on a sphere. Section 13 establishes its relation to an independently calibrated reading.

---

### 12.2　Einstein clusters and the lapse

An Einstein cluster consists of neutral particles on circular orbits with isotropically distributed orbital planes and both senses of motion [15, 16]. Radial pressure and macroscopic radial energy flux vanish. The center gives $m(0)=0$. From Eq. (20) and $\epsilon\ge0$, $m$ is nondecreasing. Put $u_r=Gm(r)/r$. Then $0\le u_r<1/6$ and $q_*=\sqrt{2/3}<q\le1$.

The radial field equation, free circular motion and tangential stress components imply the following relations. Here $v$ is the speed relative to a normal observer and $p_T$ is each tangential principal pressure.

$$
\partial_r\log N=\frac{u_r}{r(1-2u_r)},\quad
q^2=1-2u_r,\quad v^2=\frac{u_r}{1-2u_r},\quad
p_T=\frac12\epsilon v^2 .
\tag{22}
$$

Since $v^2<1/4$, the dominant energy condition holds. Nonnegative density is a matter assumption. Positivity of an information intensity gives no sign for the matter. See the [radial equation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114), [transverse pressure](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51) and [energy condition](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102).

For fixed spatial geometry the right side of Eq. (22) is fixed. Normalize a continuous central clock by $N(t,0)=1$. The difference of $\log N$ at two times has zero spatial derivative and zero central value. The mean value theorem gives equality. The [central-clock proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156) is specific to this model. Energy recovery below does not require this normalization in advance.

### 12.3　Where gravitational binding enters

After angular integration $dV_h=4\pi r^2dr/q$. In a ball of radius $R$ write $I_R$ for proper matter energy and $B_R$ for the nonnegative magnitude of the binding correction. The subscript distinguishes this integral from the anisotropy $B$.

$$
I_R=\int_{r\le R}\epsilon\,dV_h,\qquad
B_R=\int_{r\le R}(1-q)\epsilon\,dV_h,\qquad
m(R)=\int_{r\le R}q\epsilon\,dV_h .
$$

The last equality follows from Eq. (20). We have $m(R)+B_R=I_R$ and $m(R)\le I_R\le m(R)/q_*$. All three are finite on finite balls. Monotone convergence as $R\to\infty$ gives

$$
E+B_{\mathrm{bind}}=E_{\mathrm{prop}},\qquad
E\le E_{\mathrm{prop}}\le q_*^{-1}E,\qquad E=\lim_{R\to\infty}m(R).
$$

Nonnegative addition remains valid even for infinite values. Subtract only once $E$ is finite. Gravity then contributes $-B_{\mathrm{bind}}$ relative to the proper matter sum. This is a global relation on the specified slices and requires no prescription for a local gravitational energy density in general spacetimes. See the [finite ball](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60) and [whole-space identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71).

---

## 13　Mass from one revolution of a gyroscope

How can the geometric quantity of Section 12 be tested as a physical reading? Start without a curvature integral. In a local orthonormal frame use the normal $n$, radial vector $e_1$ and azimuthal vector $e_3$. At the equator let $\Gamma=(1-v^2)^{-1/2}$, $U=\Gamma(n+v e_3)$, $Z=\Gamma(v n+e_3)$ and $a_1=\partial_\xi\log N$. In proper time $\tau$ the orbital azimuth satisfies $\dot\varphi=\Gamma v/r$. The connection gives [17, 18]

$$
\nabla_U U=\Gamma^2(a_1-v^2q/r)e_1,\qquad
\frac{\langle Z,\nabla_U e_1\rangle}{d\varphi/d\tau}
=\Gamma(q-ra_1).
$$

On a forward free circular orbit $v>0$, the first expression vanishes, so $a_1=v^2q/r$. Put $\Omega=\langle Z,\nabla_U e_1\rangle$. Then $\Omega=\Gamma^2v(q/r-a_1)=vq/r$. In the comoving rest frame $\nabla_U e_1=\Omega Z$ and $\nabla_U Z=-\Omega e_1$.

**Definition of a record.** Start with a radial spin and $\varphi(0)=\beta(0)=0$. Track its unwrapped angle $\beta$ relative to the comoving frame, retaining whole turns. Require $\Sigma=\cos\beta\,e_1-\sin\beta\,Z$ to satisfy parallel transport $\nabla_U\Sigma=0$. The record contains neither a mass profile nor a prescribed spin rate. The two components give

$$
\sin\beta\,(\dot\beta-\Omega)=0,\qquad
\cos\beta\,(\dot\beta-\Omega)=0 .
$$

Multiply by the sine and cosine respectively and add. This gives $\dot\beta=\Omega$ even at zeros of either component. On a circular orbit with fixed connection, let $\varphi(\tau_*)=2\pi$. Then $\omega=\beta(\tau_*)/(2\pi)=\Omega/(\Gamma v/r)=q\sqrt{1-v^2}$. Equation (22) yields

$$
\omega^2=1-3Gm/r,\qquad
M_{\mathrm{spin}}(r)=\frac{r}{3G}(1-\omega^2)=m(r).
\tag{23}
$$

Equation (23) is an inversion. The next section asks why independent experiments require precisely this calibration. At $m=0$, the circular speed $v$ vanishes and a full-turn ratio is unavailable. Equation (30) supplies a tidal reading there.

The Lean proofs of the [phase rate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69), [complete turn](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94) and [existence of a trajectory](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113) check the differential equation, accumulated angle and realizability separately. A final orientation measured only modulo $2\pi$ is outside this protocol.

---

### 13.1　How standards fix the unit and zero

Write the unknown instrument rule as $F(r,w)$ with $w=\omega^2$. Its inputs come from sphere area and a full turn. Ordinary weak-field measurements fix $G$. A standard of compact matter support has $m(r)=M>0$ in its vacuum exterior. At this stage the geometric mass labels a prepared metric. Its relation to the instrument output remains to be proved. Impose three independently testable requirements.

1. **Exterior orbit independence.** All exterior vacuum orbits with $r>6GM$ give the same reading for a given standard. The instrument uses only $r,w$ and applies to all standards.
2. **Weak-field inertia.** Along the independently prepared dilute family below, the ratio of the exterior reading to the sum of local inertial energies tends to one.
3. **Continuity at flat data.** For fixed $r>0$, $F(r,w)$ is continuous at $w=1$.

**Uniqueness of the scale.** Given $M>0$ and two admissible radii, one can choose a smooth standard with outer edge inside both and compactness below $1/6$. Standards of equal mass give identical inputs in their common exterior. The first condition and Eq. (23) therefore give a function $g$ of $M$ alone with

$$
F(r,1-3GM/r)=g(M)\qquad(r>6GM).
$$

Now take $L>6GM$. Choose a smooth nondecreasing profile whose enclosed mass rises on $[L,2L]$ from zero to $M$. The maximum compactness is at most $GM/L$ and the maximum squared speed also tends to zero. Equation (20) gives

$$
M\le \int\epsilon\,dV_h=\int_0^M\frac{dm}{q}
\le\frac{M}{\sqrt{1-2GM/L}} .
$$

Fix $M$, let $L\to\infty$ and read at $r=3L$. The squeeze and the second condition give $g(M)=M$. Now fix $r$ and let $M\downarrow0$. The third condition gives $F(r,1)=0$. Hence on the physical domain $1/2<w\le1$ we uniquely obtain $F(r,w)=r(1-w)/(3G)$. This function also satisfies all three requirements.

The comparison uses independently prepared solutions. The preparation parameter $L$ carries no assumption of mass conservation along a time evolution. See the [construction of standards](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30), [inertial bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97), [positive-mass calibration](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56), [zero point](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63) and [existence of an instrument](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159). This calibrates readings at finite positions. A rule for extending them to an entire space is still needed.

---

### 13.2　A global reading independent of the signal integral

At each $\xi>0$ allow either of two local instruments. One uses the instantaneous ratio of spin to orbital angular speed on a free circular orbit with the calibration of Section 13.1. Section 15.4 replaces rates by a complete turn. The other measures $k_T$ by the opposite-velocity tidal experiment of Eq. (30) and reads $r^3 k_T/(2G)$. The instruments agree wherever both apply. The tidal experiment is also defined in vacuum, including flat regions with $m=0$.

Let $\ell(\xi)$ denote a choice of readings along the radius. The choice between spin and tides can vary with position. We require compliance with the local experiment at every sufficiently large $\xi$. Write $\mathcal R_t(M)$ for the following assertion.

**Instrument limit.** For every admissible instrument and every admissible arrangement, $\ell(\xi)\to M$ for a real number $M$. On noncompact spherical spaces we adopt this common radial limit as the extension rule for the total reading.

The definition uses no $D$, matter volume integral or conservation in time. One must establish existence of arrangements to avoid a vacuous universal quantifier. The [existence theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45) supplies one at every positive distance. By [station equivalence](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73) and Eqs. (20), (23) and (30), every admissible reading equals the same $m(r(\xi))$. Consequently

$$
\mathcal R_t(M)\quad\Longleftrightarrow\quad
M\ge0\quad\land\quad E_t=M<\infty .
$$

Here $E_t$ is the extended nonnegative integral of Section 12.3. The [real reading theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) follows by uniqueness of limits. If $E_t=+\infty$, every arrangement diverges to positive infinity and none gives a real value.

### 13.3　Endpoint terms and measurement conditions

Let $\mathcal A$ be the action. Along a variation $z_\lambda$ add the endpoint difference $F(b(z_\lambda))-F(a(z_\lambda))$. If both endpoints are fixed in a neighborhood of $\lambda=0$, the added term is constant and

$$
\left.\frac{d}{d\lambda}\right|_0
[\mathcal A(z_\lambda)+F(b(z_\lambda))-F(a(z_\lambda))]
=\left.\frac{d}{d\lambda}\right|_0\mathcal A(z_\lambda).
$$

The [variation lemma](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24) proves equivalence of having any given derivative on the two sides. For a fixed physical solution and fixed physical boundary conditions the local geometry, standards and readings are unchanged. This argument excludes changes of physical boundary conditions. The energy zero comes from the experimental calibration.

---

## 14　Recovering calibrated energy from the sum

In each chart of Section 12 set $M=\lim_{r\to\infty}m(r)\in[0,\infty]$. Monotonicity gives this limit. Section 13.2 has related it to local instruments. We now recover it from spatial curvature and volume. Define a weighted channel by

$$
D_S^q(s)=s^{-3}\int_\Sigma q\,i_S(s,x)\,dV_h .
$$

**Theorem 4 (recovery of mass from the sum).** For the clusters of Section 12 the following identities hold in the extended nonnegative reals. The spin expression uses its continuous zero extension in regions of zero mass.

$$
M=\lim_{r\to\infty}M_{\mathrm{spin}}(r)
=\frac{3}{2\pi^2G}\int_0^\infty D_S^q(s)\,ds
=\frac{3}{2\sqrt2\,\pi^2G}\lim_{s\to\infty}sD_O(s).
\tag{24}
$$

In the last limit $D_O$ may also be replaced by $D=D_S+D_O$. Explicitly, with $C_G=3/(2\sqrt2\,\pi^2G)$,

$$
\lim_{s\to\infty} C_G\,sD(s)=E=M .
$$

This formula uses only the unsplit intensity. Mass does not occur in the definition (18). The quantity $D$ is dimensionless and $sD$ has units of length. By Eq. (23), $G$ has units of length per mass. The recovery coefficient therefore supplies the correct energy units.

### 14.1　Testing the binding correction with the invariant part

Equations (19), (20), $A\ge0$ and interchange of nonnegative integrals give

$$
\int_0^\infty D_S^q(s)\,ds
=\frac{\pi}{4}\int_\Sigma q A\,dV_h
=\frac{2\pi^2G}{3}\int_0^\infty m'(r)\,dr .
$$

Removing $q$ gives the same coefficient times $E_{\mathrm{prop}}$. For a finite system the difference of the scale integrals thus gives that coefficient times the magnitude of the binding energy. This route uses a geometric weight. The total intensity limit below needs no such additional detector weight.

**Proof structure.** [Agreement of the four readings](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) combines the [station limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113), [weighted integral](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155) and [scale limits](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208). Sections 14.2 and 15.1 prove the finite and unbounded cases respectively. Everything to this point concerns a single time. No comparison of energies across times has been used.

---

### 14.2　The exact coefficient for finite mass

Use the volume coordinate $x=r^3$ as in Lean. Write $\mu(x)=m(x^{1/3})$, $p=d\mu/dx$, $k=\sqrt2 Gs^2$ and $W(x)=1/q$. Then $1\le W\le1/q_*$, $p\ge0$, $A=2Gp$ and $B=\sqrt2G|\mu/x-p|$. By Eq. (18),

$$
sD_O(s)=\frac{4\pi\sqrt2 G}{3}
\int_0^\infty W(x)\frac{\Phi(k(\mu(x)/x-p(x)))}{k}\,dx .
$$

Suppose $M<\infty$. Integration on finite intervals followed by limits at the endpoints gives $\int_0^\infty p\,dx=M$ by the central condition and monotonicity. Drop $p$ inside the response to form a reference kernel. Since $0\le\Phi\le1$ and $|\Phi'|\le1$, the absolute difference of integrands satisfies

$$
\frac{W(x)}k\left|\Phi(k(\mu/x-p))-\Phi(k\mu/x)\right|
\le q_*^{-1}\min\{1/k,p(x)\}.
$$

The right side tends to zero at every $x>0$ and is dominated by the integrable function $p/q_*$. The correction therefore integrates to a quantity tending to zero. This step uses the original coordinate and needs no pointwise monotonicity of density near infinity.

In the reference kernel substitute $x=kt$. At fixed $t>0$, $\mu(kt)\to M$. Finite mass implies $Gm/r\to0$, hence $W(kt)\to1$ by Eq. (22). The transformed integrand is bounded by $q_*^{-1}\Phi(M/t)$. Consequently

$$
\lim_{k\to\infty}\int_0^\infty W(kt)\Phi(\mu(kt)/t)\,dt
=\int_0^\infty\frac{M^2}{t^2+M^2}\,dt=\frac{\pi M}{2}.
$$

If $M=0$, the profile vanishes identically. Restoring the factor gives $\lim sD_O=2\sqrt2\pi^2 GM/3$. See the [vanishing correction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191), [kernel integral](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39) and [reference limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119).

### 14.3　Why measuring the sum suffices

For finite mass, $A\ge0$, $q\ge q_*$ and Section 14.1 imply that $A$ is integrable in proper volume. Pointwise, $s^{-2}\Phi(s^2 A)\to0$ with majorant $A/2$, so $sD_S(s)\to0$. This [vanishing invariant term](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164) gives the same large-scale coefficient for the total and the order term. If $M$ is unbounded, it will suffice to prove $sD_O(s)\to\infty$, since adding the nonnegative invariant term preserves this limit.

---

## 15　Unbounded mass, conservation and real values

### 15.1　An integral lower bound for the unbounded branch

Keep $x=r^3$, $k=\sqrt2 Gs^2$ and $\mu,p,W$. Suppose $\mu$ is unbounded. By $Gm/r<1/6$ for each fixed $k>0$ we have $k\mu(x)/x\to0$. For any target $n>0$ take $b_0=2(n+1)$ and $T=kb_0$. For sufficiently large $k$, $\mu(T)\ge b_0$, so $T\le k\mu(T)$. By continuity the set

$$
\{x\ge T:x\le k\mu(x)\}
$$

is nonempty, bounded and closed, so it has a largest member $R$ in the volume coordinate. For $x>R$ set $y=k(\mu(x)/x-p(x))$ and $a=R/x$. Then $y\le1$, $a\ge0$ and

$$
\Phi(y)\ge ay-\frac{a^2}{2}.
$$

For $y\le0$ the right side is nonpositive. For $0\le y\le1$ use $\Phi(y)\ge y^2/2$ and complete the square. This allows spikes in the density, since $y$ may change sign. Introduce the primitive

$$
H(x)=\frac{-Rk\mu(x)/x+R^2/(2x)}{k},\qquad
H'(x)=\frac{ay-a^2/2}{k}.
$$

Since $W\ge1$, for $x>R$ the order integrand of Section 14.2 dominates $H'(x)$. Integrate on $[R,b]$ and let $b\to\infty$. We have $H(b)\to0$, whereas $R\le k\mu(R)$ gives $H(R)\le-R/(2k)$. Therefore

$$
\int_0^\infty W(x)\frac{\Phi(k(\mu/x-p))}{k}\,dx
\ge\frac{R}{2k}\ge\frac{T}{2k}=n+1 .
$$

The last step only uses $R\ge T$. For any target $n$ the bound holds for all sufficiently large $k$. Hence $sD_O(s)\to+\infty$, completing the proof of Theorem 4.

**Formal detail.** Lean lets $T$ grow with $k$, avoiding an estimate of the precise last crossing. The [last crossing](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78) and [integral lower bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127) use finite intervals. The [divergence proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152) passes to a nonnegative extended integral. This avoids interpreting a default integral value for a nonintegrable real function as a physical reading.

---

### 15.2　Finiteness, nonzero readings and spatial distribution

From $q_*<q\le1$ and Theorem 4, without an exterior boundary condition,

$$
M<\infty\quad\Longleftrightarrow\quad
\int_0^\infty D_S(s)\,ds<\infty
\quad\Longleftrightarrow\quad D_O(s)=O(s^{-1})\quad(s\to\infty).
\tag{25}
$$

The total version of Eq. (24) adds the equivalent test $D(s)=O(s^{-1})$. Write $\mathcal B(D)$ for this tail condition. There exist $s_0>0$ and finite $b$ such that whenever $s\ge s_0$, $sD(s)\le b$. A finite limit is eventually bounded. Conversely, Section 15.1 implies divergence of the scaled reading whenever mass is unbounded. See the [finiteness tests](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70).

**Constraints across scales.** For $0<s\le t$, compare the pointwise responses in Eq. (3) first and integrate over both channels to get

$$
s^3 D(s)\le t^3 D(t),\qquad sD(t)\le tD(s).
$$

The first inequality uses monotonicity of $\Phi$ on the nonnegative axis. The second uses the decrease of $\Phi(v)/v^2=1/(1+v^2)$, checking $v=0$ separately. A zero at any one scale forces zeros at every positive scale. Since density is continuous and nonnegative away from the center, if $\epsilon>0$ somewhere then $A>0$ on an interval by Eq. (20). This gives a positive reading at every scale. Conversely, if $\epsilon=0$ everywhere, the center gives $m=0$, so Eq. (21) implies $A=B=0$. For any prescribed $s_*>0$,

$$
D(s_*)\ne0\ \Longleftrightarrow\ E>0\
\Longleftrightarrow\ \exists\,\xi>0,\ \epsilon(\xi)>0 .
$$

This tests the sign and allows infinity. Both the [scale constraints](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50) and [visibility test](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29) concern the sum.

**A volume test.** Set $V(b)=\operatorname{Vol}\{x:B(x)>b\}$ and $z=s^{-2}$. Layer integration gives

$$
\frac{z}{2}V(z)\le sD_O(s)=
\int_0^\infty\frac{2zt\,V(zt)}{(1+t^2)^2}\,dt .
$$

If $J_O<\infty$, then $b^{3/2}V(b)\le J_O/\kappa$ controls large thresholds. Boundedness of $bV(b)$ near zero now gives a global bound $bV(b)\le C$. Substitution on the right gives $C\pi/2$ as an upper bound. Use the left side for the converse. Thus under this hypothesis finiteness of energy is equivalent to $\limsup_{b\downarrow0}bV(b)<\infty$. See the [superlevel-set criterion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50).

---

### 15.3　How the conserved sum fixes gravitational energy

Let $T$ be any set of times with $t_0\in T$. Each $t$ supplies metric and matter data as in Section 12, with common $G$ and units. Each chart has zero extrinsic curvature. Comparing such charts does not construct a four-dimensional solution for an arbitrarily evolving spatial metric.

**Conservation corollary.** Suppose that for all $t\in T$ and $s>0$ we have $D_t(s)=D_{t_0}(s)$. Then all extended instrument limits coincide, $E_t=E_{t_0}$ and $E_{t_0}+B_{\mathrm{bind},t}=E_{\mathrm{prop},t}$. A unique real $M$ is reported at every time if and only if $\mathcal B(D_{t_0})$ holds. For any prescribed $s_*>0$, strict positivity of that real number is equivalent to the additional condition $D_{t_0}(s_*)\ne0$.

**Proof.** First obtain $\mathcal R_t$ from local experiments at one time and the scale limit from Theorem 4. We now use conservation across times for the first time,

$$
E_t=\lim_{s\to\infty}C_GsD_t(s)
=\lim_{s\to\infty}C_GsD_{t_0}(s)=E_{t_0}.
$$

The outer equalities are single-time results. The middle equality uses only the sum of the two curvature responses in common units. The components need not be conserved separately. No time derivative is exchanged with a limit at infinity. In fact agreement at all sufficiently large scales for each $t$ suffices. See the [proof for the unsplit squared norm](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68).

Section 15.2 equates the reference bound with $E_{t_0}<\infty$. Section 13.2 then forces the reported real value to equal this number and supplies at least one instrument arrangement. The nonzero test gives positivity. Section 12.3 ensures finiteness of both terms in the following identity at every time,

$$
M=E_{\mathrm{prop},t}-B_{\mathrm{bind},t}
=\int_{\Sigma_t}\epsilon_t\,dV_t
-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

The conserved real number includes the negative binding contribution. No separate conservation law for proper matter energy or binding was imposed. The [metric theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) gives both extended and real conclusions. The [finite balance identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66) justifies subtraction.

**How fixed space provides the premise.** In a common proper-distance coordinate fix $r_t^2=r_{t_0}^2$. Positive radii give $r_t=r_{t_0}$ and uniqueness of differentiation gives $q_t=q_{t_0}$. The spatial curvature and volume in Eqs. (17) and (18) are fixed, so $D_t=D_{t_0}$. The [static implication](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) stops here. It uses neither equality of energy nor stationarity of the lapse. For fixed space, Eq. (20) also fixes the enclosed mass directly. The scale argument identifies that same quantity from the observable sum and permits the weaker comparison of Section 15.5.

---

### 15.4　Testing conservation using complete turns alone

Section 15.3 allowed tidal instruments at each radius. Now fix the spatial metric and use only two recorded angles per revolution. For a calibrated $F$, record a turn at proper distance $\xi$ according to Section 13 and read

$$
\ell(\xi)=F\!\left(r(\xi),\left[\frac{\beta(\tau_*)}{2\pi}\right]^2\right).
$$

**Nonvacuity.** Write $\mathcal G(M)$ if at least one admissible instrument and a family of records completed at all sufficiently large distances exist, and every admissible instrument, sampling choice and record gives $\ell(\xi)\to M$. This definition contains no $m$, $\epsilon$, $D$ or gravitational energy formula.

At fixed $\xi$ the spatial metric gives common $r,q$ and the radial equation gives common $a_1$. Thus all connection coefficients required along the equatorial orbit agree at every sampling time. Each valid record reduces to the constant-coefficient problem of Section 13. Conversely, if $m(r)>0$, Eq. (22) gives $0<v^2<1/4$. Choose forward speed and the corresponding $\Gamma$, and put

$$
\varphi(\tau)=\Gamma v\tau/r,\qquad
\beta(\tau)=vq\tau/r,\qquad \tau_*=2\pi r/(\Gamma v).
$$

Substitution in the free-motion and transport equations gives a complete turn. Whenever $E>0$, monotonicity ensures such records at every sufficiently large radius. See [connection invariance](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34), [trajectory construction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68) and [existence of distant records](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45).

Thus for each $M>0$, $\mathcal G(M)\Longleftrightarrow\forall t,\ \mathcal R_t(M)$. The reverse direction uses the nonvacuity just proved. The forward direction uses uniqueness of the limit of actual records and Section 15.3. Hence

$$
(\exists!\,M>0,\ \mathcal G(M))
\ \Longleftrightarrow\ \mathcal B(D_{t_0})\ \land\ D_{t_0}(s_*)\ne0 .
$$

If the tail bound fails, records exist and all diverge. Flat vacuum has no forward free circular turn. Neither case reports a positive real number. See the [complete-turn theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90).

**Realization in coordinate time.** With real time and a continuous normalized central clock, Section 12.2 supplies a common $N(\xi)$. For any starting time $t_i$ take $t(\tau)=t_i+\Gamma\tau/N(\xi)$, which increases strictly. The [coordinate-time theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) verifies this realization separately.

---

### 15.5　Sparse scales and the optimal error coefficient

Comparison on the entire scale axis is unnecessary. Take any positive sequence $s_n\to\infty$ and write $X_t(n)=s_nD_t(s_n)$. No spacing condition is imposed. To compare $t$ with $t_0$, suppose that for all sufficiently large $n$

$$
X_t(n)\le X_{t_0}(n)+e_n,\qquad X_{t_0}(n)\le X_t(n)+e_n,
\qquad e_n\to\delta\ge0 .
$$

Here $e_n$ is nonnegative and $\delta$ finite. Different times may use different error sequences. The two inequalities make sense even for extended nonnegative readings.

**Sampling corollary.** If $\delta=0$, then $E_t=E_{t_0}$. The reference energy is finite exactly when $X_{t_0}(n)$ eventually has a finite upper bound. Given that bound, even for $\delta>0$ both energies have unique real instrument readings and

$$
|E_t-E_{t_0}|\le C_G\delta,\qquad C_G=\frac{3}{2\sqrt2\,\pi^2G}.
$$

**Proof.** Theorem 4 gives $C_G X_t(n)\to E_t$ along every such sequence. Since $C_G>0$, finite reference energy implies eventual boundedness of the reference sequence. Conversely, a finite upper bound passes to the limit and rules out positive infinity. Multiply the two comparisons by $C_G$ and pass to the limit separately,

$$
E_t\le E_{t_0}+C_G\delta,\qquad E_{t_0}\le E_t+C_G\delta .
$$

Vanishing error gives equality even when both limits are infinite. For a finite reference the first inequality guarantees finiteness of the other energy before any subtraction. Now let $\delta=0$ at every time. If the reference sequence is eventually bounded and one positive reference scale gives a nonzero reading, Section 15.2 gives a unique positive real value with the binding formula of Section 15.3.

**Converse and sharpness.** For two finite readings subtract the convergent real sequences and take absolute values to obtain

$$
\lim_{n\to\infty}|X_t(n)-X_{t_0}(n)|=\frac{|E_t-E_{t_0}|}{C_G}.
$$

Thus equal energies are equivalent to a vanishing scaled difference along one such sequence, and then along every such sequence. The Plummer metrics of Appendix A.1 with $a=16G$ and $a=32G$ report 1 and 2. Taking $e_n=|X_t(n)-X_{t_0}(n)|$ gives $e_n\to1/C_G$, so $C_G$ cannot be decreased. A finite prefix alone cannot test the limiting condition.

Lean checks [sampled conservation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98), [finiteness](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36), [stability](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78), the [error limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155) and the [equality case](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) separately.

---

## 16　How much decay follows from finite information?

Suppose $J=J_S+J_O<\infty$ and define

$$
T(R)=\kappa\int_{r\ge R}(|A|^{3/2}+B^{3/2})\,dV_h .
$$

Finiteness here is a test on the information reading. The next section gives an explicit solution passing it. Nonnegative integral tails give $T(R)\to0$. For $a\ge0$ and $s>0$, $s^{-3}\Phi(s^2a)\le a^{3/2}$, hence

$$
\sup_{s>0}s^{-3}\int_{r\ge R}(i_S+i_O)\,dV_h\le T(R)/\kappa\longrightarrow0 .
\tag{26}
$$

### 16.1　Bounding compactness by the information tail

Equation (21) implies $|k_T|\le |A|+\sqrt2\,B$. Hölder's inequality with conjugate exponents $3/2$ and $3$ gives

$$
|A|^{3/2}+B^{3/2}\ge\frac{|k_T|^{3/2}}{\sqrt{1+2\sqrt2}}.
$$

Use $k_T=2Gm/r^3$, $m(r)\ge m(R)$ outside the ball and $q\le1$. Radial integration yields

$$
T(R)\ge\frac{8\pi^2}{3\sqrt{1+2\sqrt2}}
\left(\frac{Gm(R)}{R}\right)^{3/2}.
\tag{27}
$$

Thus $m(R)=o(R)$. Compactness, orbital speed and precession per revolution tend to zero. This estimate cannot be improved to $m(R)=O(1)$ in general. Time conservation propagates finiteness of a known information integral. The initial value itself still needs to be checked. See the [uniform tail](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178), [compactness decay](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73) and [consequences across times](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75).

### 16.2　Changing the response function

Replace $\Phi$ by a measurable nonnegative $L$ satisfying $L(v)\le C\min(v^p,1)$ with $p>3/2$. For $0<\nu<2p$,

$$
\int_0^\infty s^{3-\nu}D_{j,L}(s)\,\frac{ds}{s}
=\frac12\left(\int_0^\infty L(v)v^{-1-\nu/2}\,dv\right)
\int_\Sigma a_j^{\nu/2}\,dV_h .
$$

Here $D_{j,L}$ uses $L$ in Eq. (18). Substitute $v=s^2a_j$ to obtain the formula. The logarithmic scale integral selects $\nu=3$ and the ordinary scale integral selects $\nu=2$. On a space of infinite volume these impose distinct integrability conditions. See the [Mellin integral proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103).

---

## 17　A noncompact example of positive density

**Proposition 5 (finite information and unbounded mass).** There is a spatially complete cluster with a regular center satisfying the dominant energy condition. Both logarithmic scale integrals are positive, finite and conserved, yet the limit in Eq. (24) is positive infinity.

Take $a>0$, $x=r/a$, $Z=x^2/(1+x^2)$, $L=1+\log(1+x^2)$ and $\lambda=1/16$. Set

$$
m(r)=\frac{\lambda a}{G}\,\frac{xZ}{L},\qquad
u_r=\lambda Z/L,\qquad \frac{rm'}m=3-2Z(1+1/L).
\tag{28}
$$

Since $L\ge1+Z$ and $0<Z<1$, we have $2Z(1+1/L)\le 2Z(1+1/(1+Z))<3$. Thus $m'>0$ and $u_r<1/6$. At the center the dimensionless mass is $x^3$ times a smooth function of $x^2$. Integrating Eq. (22) outward gives a positive lapse. Since $q$ has a positive lower bound and $q\le1$, the spatial metric in areal coordinates lies between the Euclidean metric and $q_*^{-2}$ times that metric. Comparison of piecewise smooth path lengths gives completeness of the intrinsic distance, including nonradial paths and the center. Pressures and flux satisfy Section 12.

As $rm'/m\to1$, Eq. (21) puts $A,B$ both of order $1/(r^2L)$. Each tail in Eq. (19) for the logarithmic integral is bounded by a constant times

$$
\int_X^\infty\frac{dx}{x(\log x)^{3/2}}=\frac{2}{\sqrt{\log X}},\qquad X>1.
$$

Yet $m(r)\sim r/[32G\log(r/a)]\to\infty$. Also $d\log N/dx=(\lambda/2)\,d\log L/dx+2u_r^2/[x(1-2u_r)]$, with integrable remainder. Thus $N\sim C L^{\lambda/2}$. No constant rescaling normalizes the lapse at infinity. $\square$

**One instrument on two metrics.** The integrand bound for Eq. (26) gives $\sup_{s>0}D(s)\le (J_S+J_O)/\kappa<\infty$. Nevertheless $sD(s)\to+\infty$. Compare this metric with the finite one in Appendix A.1. Any common calibrated gyroscope admits complete turns at all sufficiently large distances in both. All readings diverge here and tend to $a/(16G)$ there. See the [unbounded metric](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99), [spatial completeness](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39) and [paired experiments](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25).

![Figure 4　Mass and compactness in Eq. (28). The horizontal variable h is the base-ten logarithm of r/a. Mass grows while compactness tends to zero.](figures/tail.svg)

*Figure 4　Mass and compactness in Eq. (28). The horizontal variable h is the base-ten logarithm of r/a. Mass grows while compactness tends to zero.*

---

### 17.1　Finite mass need not give pointwise decay

In the preceding example local curvature decays and the logarithmic integrals are finite while the enclosed mass grows without bound. Conversely, can finite mass ensure pointwise decay? Keep $\lambda=1/16$ and $x=r/a$, and write $m=(\lambda a/G)f(x)$. Let $P$ be a smooth monotone step from 0 to 1 with transition on $(0,1)$ and $P'(1/2)=2$. Section 20.3 gives an explicit expression.

For $j\ge1$ take $R_j=16^{j+1}$, $d_j=2^{-j}$ and $h_j=d_j/R_j^2$. Add disjoint thin layers to an initial profile with transition on $(7,8)$,

$$
f(x)=P(x-7)+\sum_{j\ge1}d_j P((x-R_j)/h_j).
$$

The sum is locally finite, the mass vanishes near the center and $f\le2$. The limiting mass is $2\lambda a/G$ and $Gm/r<1/6$. At each layer midpoint $x_j=R_j+h_j/2$ we have $f'(x_j)=2R_j^2$. Since $x_j/R_j\to1$, Eq. (21) gives

$$
\lim_j a^2A(x_j)=\frac{4\lambda}3=\frac1{12},\qquad
\lim_j a^2B(x_j)=\frac{2\sqrt2\lambda}3=\frac{\sqrt2}{24}.
$$

Here $A(x_j)$ denotes the intensity at dimensionless radius $x_j$. In the gaps choose $y_j=9R_j$. Then $A(y_j)=0$ and $a^2 B(y_j)=O(y_j^{-3})$. Thus neither local intensity has a limit at infinity. See the [two subsequences](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67) and the [pointwise counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83).

### 17.2　Why integrated tails still vanish

On each layer $f'$ is bounded by a constant times $R_j^2$, so both $a^2A$ and $a^2B$ are uniformly bounded. Its proper volume is $O(a^3R_j^2 h_j)=O(a^3d_j)$. Since $\sum_j d_j=1$, the layers have finite total contributions to both logarithmic integrals. In the distant gaps the integrals are bounded by a constant times $\int_1^\infty x^{-5/2}\,dx$. Thus the [all-scale information is finite](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106).

This is consistent with Eq. (26), which integrates over the exterior before taking a supremum over detector scales. The total volume occupied by distant peaks can vanish while peak heights remain bounded away from zero. Section 14.2 uses integrability of the mass derivative, which is why the recovery formula still applies to this profile.

---

## 18　A closed universe without time-translation symmetry

Take $a>0$, $0\le\chi\le\pi$ and $0<\delta\le1/4$. Space is a compact three-sphere without boundary. The coordinate poles are regular. Consider

$$
d\ell_4^2=-N^2dt^2+a^2(d\chi^2+\sin^2\chi\,d\Omega^2),\qquad
N=1+\delta\tanh(t/a)\cos\chi.
\tag{29}
$$

The spatial metric is fixed in every direction. The global radial assumptions of Section 12 fail because $q$ vanishes at the equator and becomes negative in the southern hemisphere. In detail $r=a\sin\chi$, $q=\cos\chi$, $A=a^{-2}$ and $B=0$. Therefore

$$
D_S(s)=2\pi^2a^3s^{-3}\Phi(s^2/a^2),\quad
J_S=\pi^3/\sqrt2,\quad D_O(s)=J_O=0.
$$

Put $C_0=1/(8\pi Ga^2)$. On the spatial sphere $\nabla_i\nabla_jN=-(N-1)h_{ij}/a^2$. The field equations give $\epsilon=3C_0$, three equal pressures $p=C_0(-3+2/N)$ and zero energy flux. Since $3/4\le N\le5/4$, $|p|<\epsilon$. The four-dimensional scalar curvature satisfies

$$
R_4=\frac{12-6/N}{a^2},\qquad
(\partial_t R_4)_{t=0}=\frac{6\delta\cos\chi}{a^3}.
$$

At $t=0$ the spatial gradient vanishes everywhere. Where $\cos\chi\ne0$, every timelike vector differentiates $R_4$ to a nonzero value. A Killing vector must preserve scalar curvature. Thus no everywhere timelike Killing vector exists.

**A direct Killing-equation test.** For a $C^2$ solution write $F,L$ for the time and radial components at fixed angles. The $\chi\chi,t\chi,tt$ equations give

$$
L_\chi=0,\qquad a^2 L_t=N^2F_\chi,\qquad
NF_t+FN_t+LN_\chi=0.
$$

At $t=0$, $F_\chi$ is independent of $\chi$. Differentiate the second equation in $t$. The third gives $F_t=-(\delta/a)\cos\chi\,F$ on the initial slice. Interchanging mixed derivatives now makes $\cos\chi\,F_\chi+\sin\chi\,F$ independent of $\chi$ there. Differentiating once more in space gives $\cos\chi\,F=0$. The time component vanishes on an open part of the slice, precluding an everywhere timelike field.

The [necessary components](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68) follow from the full four-dimensional Killing equation without assuming a spherically symmetric candidate. See also the [direct obstruction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98), [global space](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30) and [metric component equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74).

---

### 18.1　Matter supported without an external drive

To test whether internal fields can support the geometry (29), let $Y$ take values in the unit three-sphere and put $X=g^{\mu\nu}\partial_\mu Y\cdot\partial_\nu Y$. Choose a constrained matter Lagrangian with multiplier $\Lambda$,

$$
\mathcal L=-3C_0+\tfrac12\Lambda(3-a^2X).
$$

Map each spatial point to the corresponding point on the unit sphere and make $Y$ independent of time. The pullback metric is $h_{ij}/a^2$, hence $X=3/a^2$ satisfies the multiplier equation. Set $\Lambda=2C_0/N$. Since $N\Lambda$ is spatially constant, the equation for $Y$ reduces to the harmonic map equation for the identity. Embed the unit sphere in Euclidean four-space. Then $\Delta_hY=-3Y/a^2$, whose tangential projection vanishes.

**Stress check.** Under variation of the inverse metric the volume factor varies by $-\tfrac12\sqrt{|g|}\,g_{\mu\nu}\delta g^{\mu\nu}$. On the constraint surface this gives

$$
T_{\mu\nu}=a^2\Lambda\,\partial_\mu Y\cdot\partial_\nu Y-3C_0 g_{\mu\nu}.
$$

Since $Y$ is time independent, $T(n,n)=3C_0$ and the mixed normal-spatial components vanish. Along each unit spatial direction the pressure is $\Lambda-3C_0=C_0(-3+2/N)$. This gives precisely the stresses needed in Section 18. The [internal field equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71) and the [stress variation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77) are checked separately.

### 18.2　Relation to global calibration

The constrained field and metric are consistent with each other. This tests logical compatibility. We claim neither perturbative stability nor a model of the actual matter content of the universe.

For the uniqueness question alone one may set $\delta=0$, so $N=1$. With the unconstrained Lagrangian $\mathcal L=-a^2 C_0 X$ the same map gives $\epsilon=3C_0$ and $p=-C_0$. The [constant-lapse variant](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67) retains the same spatial curvature and information curves. This separates two questions. Does fixed space force time-translation symmetry? Do the available instrument standards select a unique total on the universe?

---

## 19　Why calibration on a closed space is nonunique

Without exterior circular orbits one can use freely falling pairs to probe sectional curvature. Choose orthonormal tangent vectors $e_2,e_3$ and set $U_\pm=\Gamma(n\pm ve_2)$. Write $T(U)=R(e_3,U,e_3,U)$, taking relative acceleration to be minus curvature times separation. Bilinearity and zero extrinsic curvature give

$$
k_T=\frac1{v^2}\left(\frac{T(U_+)+T(U_-)}{2\Gamma^2}-T(n)\right).
\tag{30}
$$

The resulting $r^3k_T/(2G)$ agrees with Eq. (23) on the common domain. In the closed universe (29),

$$
m(\chi)=\frac{a}{2G}\sin^3\chi.
$$

It vanishes at both regular centers and peaks at the equator. For every nonnegative cluster in Section 12, $\sup m$ and total variation $\int |dm|$ along the radius both give $M$ of Eq. (24). Across the full three-sphere,

$$
\sup m=\frac a{2G},\qquad \int |dm|=\frac aG,\qquad
\lim_{s\to\infty}sD_O(s)=0 .
\tag{31}
$$

All convex combinations of the first two prescriptions agree on standards and yield an interval of strictly positive finite constants on this universe. For comparison, proper matter energy is $3\pi a/(4G)$. Selecting one operational quantity as the unique total requires an additional experiment or dynamical law.

### 19.1　Would the complete information curves suffice?

Put $V_*=\lim_{s\to\infty}s^3(D_S+D_O)$. Monotone convergence identifies it with the sum of the volumes where each channel is nonzero. Any nonempty cluster of Section 12 has $m>0$ at all sufficiently large radii, hence $k_T>0$ and at least one nonzero channel there. Thus $V_*=\infty$. Flat vacuum gives zero. Equation (29) gives $V_*=2\pi^2a^3$.

Only when $V_*<\infty$, add $\alpha V_*^{1/3}/G$ to the order-channel expression in Eq. (24). Every $\alpha>0$ agrees with all cluster instruments and the flat zero, yet gives a different positive finite value $\alpha(2\pi^2)^{1/3}a/G$ on the sphere. The [agreement theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26) and [nonuniqueness proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78) show that these requirements do not select $\alpha$.

![Figure 5　Enclosed mass, running maximum and cumulative variation from pole to pole. The curves separate beyond the equator. Ordinates are scaled by G/a.](figures/closed.svg)

*Figure 5　Enclosed mass, running maximum and cumulative variation from pole to pole. The curves separate beyond the equator. Ordinates are scaled by G/a.*

---

## 20　Limits on sign and spatial convergence

### 20.1　When the matter sign is unrestricted

Flat vacuum has $A=B=m=0$ and the continuous calibration of Section 13 gives zero. For a nonempty example in a larger stress model take $m=-\mu f(r)$ with $\mu>0$ and smooth nondecreasing $f$ vanishing near the center and equal to one outside a finite radius. Set $q^2=1-2Gm/r$ and use the first relation in Eq. (22) to determine $N$. The field equations give

$$
\epsilon=\frac{m'}{4\pi r^2},\qquad p_r=0,\qquad
p_T=\frac{\epsilon\,Gm}{2(r-2Gm)} .
$$

This is a smooth anisotropic stress solution with no radial energy flux. Both $J$ values are finite and constant, yet the exterior tidal calibration (30) gives $-\mu$. It violates the weak energy condition and cannot be realized by ordinary particles on circular orbits. Excluding it requires a matter restriction. See [flat vacuum](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45) and the [negative-mass stress solution](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135).

### 20.2　A translation-invariant noncompact system

Take the spacetime metric $-dt^2+dz^2+a^2d\Omega^2$, $z\in\mathbb R$. The principal sectional curvatures are $a^{-2},0,0$, giving $A=1/(3a^2)$ and $B=\sqrt2/(3a^2)$. The field equations give $\epsilon=C_0$, $p_z=-C_0$, $p_{\perp}=0$ with $C_0=1/(8\pi Ga^2)$. The angular identity map to the unit two-sphere with $\mathcal L=-a^2C_0 X/2$ realizes this stress. Space is complete and the dominant energy condition holds.

Both intensities are positive constants, so both curves in Eq. (18) are infinite at every positive scale. The [complete cylinder](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69) shows that fixed geometry alone does not imply spatial integrability of information.

Every intrinsic local scalar respecting translations is constant along $z$. More generally take a nonnegative translation-invariant measure on space. Split space into $[n,n+1)\times S^2$ for $n\in\mathbb Z$. Every slab has the same measure, so countable additivity forces a total of zero or infinity. Such a [measure](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119) cannot give a finite nonzero total for every fixed space. General nonlocal gravitational energy need not have this additivity.

**Scope of the examples.** Section 17 has no real instrument limit even with nonnegative matter, completeness, finite $J$ values and uniformly bounded readings. The negative example relaxes the matter sign. The cylinder tests countable additivity. Section 19 gives nonuniqueness on a compact space. Each example addresses its own hypotheses.

---

### 20.3　Procedures using successively larger finite regions

**Proposition 6.** Suppose a deterministic procedure uses physical data in a bounded region at each step and converges to the correct mass on every standard of Section 13. Some smooth cluster has two finite logarithmic information integrals but a subsequence of outputs tending to positive infinity. The region may depend on the input and step.

**Proof.** Write $m=(\lambda a/G)f$ with $\lambda=1/16$. Set $P(t)=0$ for $t\le0$ and $P(t)=1$ for $t\ge1$, using $[1+\exp(1/t-1/(1-t))]^{-1}$ in between. For $R_j=16^j$ and arbitrary $e_j\in\{0,1\}$ take

$$
f(x)=P(x-7)+\sum_{j\ge1}e_j P\left(\frac{\log(x/R_j)}{\log8}\right).
$$

Use $f=0$ near the center. Layers are disjoint, $f=O(1+\log x)$, $xf'$ is bounded and $Gm/r<1/6$. By Eq. (21) both intensities are eventually bounded by a constant times $(1+\log x)/x^3$, giving finite $J$ values. With a normalized central clock, outer changes do not affect interior data.

Choose the bits in stages. At stage $k$ append enough ones, temporarily filling the rest with zeros, to make the standard mass exceed $2k\lambda a/G$. By convergence a later step gives output above $k\lambda a/G$. Extend the frozen prefix to cover its entire observation region, retaining all the appended ones. Make future changes only farther out. The final solution preserves every selected reading and has infinite output limsup. $\square$

### 20.4　Locality and selection in Lean

On binary sequence space let $A_i(e)$ be the output at step $i$. Locality means that for each $e,i$ some finite ball suffices for equality of all data there to imply the same output. For these profiles a sufficiently long common prefix suffices. In fixed positive mass units set

$$
U_k=\{e:\exists\,i>k,\ A_i(e)>k\}.
$$

Locality makes $U_k$ open. Every finite prefix extends to a compact-source standard of mass greater than $k$. By correctness this extension belongs to $U_k$, so $U_k$ is dense. The Baire category theorem gives an element common to all $U_k$. Choosing successively later steps gives a subsequence tending to positive infinity. See [extension to a standard](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125), [diagonal selection](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73) and the [proof of Proposition 6](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87).

Both proofs realize smoothness, finite information and unbounded outputs on one solution. A procedure may be correct on compact sources while lacking a finite limit for some wider inputs. Section 15.5 uses an infinite sequence and gives no such universal guarantee.

---

## 21　Part I conclusions and scope of the tests

### 21.1　The dynamical content of conservation

There are two logical levels. The first equality in Eq. (1) holds for any orthogonal projection. The dynamical result requires a separate proof that the process preserves the norm of the signal. In the inverse direction Theorem 2 gives a response family and an exact parameter range for which preservation of each of three input totals certifies a unitary channel in equal dimensions. Equation (12) gives a finite-precision guarantee. No time-translation group is specified in advance.

Fixing the spatial metric fixes Eq. (18) scale by scale and allows Eq. (24) to establish strict conservation of finite mass. Constancy of every four-dimensional metric component is a stronger requirement that fails in Eq. (29).

### 21.2　Conservation, finiteness, sign and uniqueness

In Section 12 the energy unit comes from weak-field inertia. The sign depends on the matter and orbital conditions. Equation (25) gives necessary and sufficient tests for finiteness. Equation (28) allows unbounded mass even when both logarithmic information integrals are finite positive constants. Equation (31) exhibits different global assignments consistent with the same standards.

Thus temporal conservation of structural information alone cannot ensure a unique, finite, strictly positive total energy including gravity for every isolated system with fixed space. Any additional physical principle must specify what it measures on the noncompact positive-density example and how to distinguish extensions on a universe without boundary.

### 21.3　How to audit the implication

First define the quantities separately. Curvature response gives $D_t$, local orbital or tidal experiments define $\mathcal R_t$, and the matter and geometry integral gives $E_t$. Second establish agreement at one time. Weak-field standards calibrate the instruments and the field equations and scale limit link the independent readings. Third use conservation across times. Only here are $D_t$ and $D_{t_0}$ compared. Fourth test boundedness and a nonzero reading to obtain a unique positive real value.

The bound in Section 15.5 is no finite-sample confidence interval. It requires error control along an unbounded sequence of scales. Changing the matter model, dropping spherical symmetry or adopting another extension rule requires a new proof that the local calibration agrees with the scale limit. Conservation alone cannot supply that step.

Appendix D shows why proportionality across similar static clusters does not prescribe evolution. Expansion also involves speed, pressure and flux. A conserved sum alone supplies no universal energy–size law.

---

### 21.4　An alternative matrix proof of Theorem 2

Section 5 uses majorization and an isometric dilation. A second formal proof works directly with an arbitrary finite Kraus family. The maximally mixed test has already given unitality. Expand and sum with $Z_a=\mathcal E(X)K_a-K_aX$ to obtain

$$
\sum_a Z_a Z_a^\dagger=\mathcal E(XX^\dagger)-\mathcal E(X)\mathcal E(X)^\dagger .
\tag{32}
$$

For $X=D,P_+$, Eq. (8) gives identical spectra and in particular equal purities. Trace preservation makes the trace on the right zero. The trace on the left is a sum of nonnegative squares, so every $Z_a=0$. Taking adjoints for these two self-adjoint inputs and combining the relations gives commutation of each $K_a^\dagger K_b$ with both $D$ and $P_+$.

Commutation with the simple-spectrum $D$ forces a diagonal matrix. Commuting also with $P_+$, whose entries are all $1/d$, forces equal diagonal entries. Thus every $K_a^\dagger K_b$ is scalar. Choose a nonzero $K_a$. Then $K_a^\dagger K_a=\lambda I$ with $\lambda>0$, so division by $\sqrt\lambda$ gives a unitary. All $K_b$ are multiples of it and trace preservation gives the same unitary conjugation. See [Eq. (32)](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101), the [intertwining relations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124) and the [commutant proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158).

### 21.5　What the formal proofs establish

The quantum proofs begin with operator and Hilbert basis conditions or with finite complex matrices. For finite channels Lean starts with linearity, complete positivity and trace preservation. It applies the map to half of an unnormalized maximally entangled state, factors the positive matrix and [constructs a Kraus representation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63). The [dilation proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72) and [matrix proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751) give separate derivations. The stability proof includes the trace norm estimate with finite ancillas and the supremum over ancilla dimensions.

The gravitational inputs are the metric functions, regularity, matter restrictions and field equation components of Section 12. The formalization checks frame differentiation, coordinate changes, nonnegative integrals, limits, local measurement equations and counterexamples. The choice of physical model, empirical adequacy of the instrument rules and interpretation of the common radial limit as total energy require physical judgment and experiments.

Kernel checking establishes validity relative to each declaration's stated premises. A dependency audit can detect specified forbidden dependencies. Names and call graphs alone cannot establish equivalence of physical concepts. Appendices B and C give proof entry points and the replay record.

---

## 22　From spatial patterns to prediction experiments

Part I splits a structural signal by an orthogonal projection. Appendix D.8 identifies a difficulty. One direction of a compact space can lengthen without external exchange, increasing both spatial curvature readings. In the flat radiation model of D.10 both readings vanish throughout an evolution in which the gravitational mass of a sphere changes. Renormalizing curvature alone can miss information about motion.

### 22.1　Three separate questions

**Measurement.** An observer predicts which of two equally likely preparations was used, based on a real score. First restrict the observer to tests invariant under a chosen physical symmetry. Then measure how much predictable structure remains. Both optimal gains have the same unit of squared loss. The symmetry, the preparations and the full set of accessible observables specify the experiment.

**Conservation.** Isolation concerns exchange with the exterior. The proof also asks whether observations at two epochs can simulate one another. Reversible closed quantum dynamics and complete gravitational data with unique reversible Cauchy development meet corresponding conditions. Partial records require a separate test.

**Reconstruction.** Let $I$ collect arbitrarily many invariant labels and let $L$ be the current system size. A single-valued relation $E=F(I,L)$ exists exactly when any two events with equal inputs give equal target readings. This [factorization criterion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93) leaves the choice of energy experiment open. Section 30 tests the criterion within a single cosmological history.

### 22.2　Scope

We set the speed of light to one and retain Newton’s constant. Static means that proper lengths in every spatial direction remain fixed in the orthogonal spaces of a specified comoving congruence. Clock rates may vary in time and position. Each use of a total will specify the surface family, the limit at an end, or the summation rule covering a whole slice.

For instance, two light beams can have different spectra. A common change of coordinates preserves the spectral data. Recording only photon counts can give identical records for distinct spectra. The protocol must say whether previously distinguishable preparations can still be distinguished later.

---

## 23　One prediction gain for symmetry and order

The label $Z=\pm1$ has equal prior probabilities. Two normalized positive functionals $\omega_\pm$ describe the preparations. Use the real space of self-adjoint observables in quantum theory, or bounded measurable real functions in the classical case. The score $A$ estimates the label. Write $\mu=(\omega_++\omega_-)/2$ and define

$$
L(A)=\tfrac12(\omega_+(A)-\omega_-(A)),\quad
Q(A)=\mu(A^2),\quad J(A)=2L(A)-Q(A).
\tag{33}
$$

Always predicting zero incurs unit loss. The [mean squared loss](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L39) after a measurement is

$$
1-J(A)=\tfrac12\omega_+((1-A)^2)+\tfrac12\omega_-((1+A)^2)\ge0 .
$$

Thus $J$ is the reduction in loss. The expectations can be estimated on independent samples. For noncommuting observables, use separate copies to estimate the cross moment $B(C,A)=\mu(CA+AC)/2$, or polarize $Q(C+A)$.

Explicitly, $2B(C,A)=Q(C+A)-Q(C)-Q(A)$. The residual gain requires separate estimates of three second moments and a label mean. It does not assign simultaneous values to two noncommuting scores on the same run.

### 23.1　Two independent optimizations

Write $\mathcal A$ for the additive group of admissible scores. Choose physically relevant transformations and let $V$ be the subgroup of scores fixed by all of them. Symmetry information is the best gain using those scores. Order information tests the signal left after fitting a symmetric predictor. Define

$$
S_V=\sup_{C\in V}J(C),\quad
O_V=\inf_{C\in V}\sup_{A\in\mathcal A}
\{2[L(A)-B(C,A)]-Q(A)\}.
\tag{34}
$$

The outer fit selects a symmetric template. The inner test measures the remaining signal. This [residual experiment](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L70) requires no prior value of a total. Here “order” is structure missed by the symmetric templates. Directional arrangements or phase coherence may contribute to it. No general monotone relation with thermodynamic entropy is implied.

---

### 23.2　Decomposition and constraints across scales

**Theorem 7 (decomposition of optimal gain)**　Let $I=\sup_{A\in\mathcal A}J(A)$. For every additive subgroup $V$ we have $S_V+O_V=I$. Both terms are nonnegative and $0\le I\le1$. The symmetry being tested can change while the preparations stay fixed.

**Proof.** The zero score gives a lower bound and squared loss gives an upper bound. Expanding the cross moment yields

$$
2[L(A)-B(C,A)]-Q(A)+J(C)=J(C+A).
$$

For each $C$, translation is a bijection of the full score space. The inner optimum plus $J(C)$ therefore equals $I$. Taking the infimum over templates gives the [decomposition](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L113). The residual predictor can always choose zero, so its optimal gain is nonnegative. Each term was defined by a separate optimization, and neither optimum needs to be attained. The [bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L115) also hold for a quadratic form with null directions.

### 23.3　What finer resolution adds

Suppose a finer measurement enlarges the score class from $V$ to $W$. Restrict the inner search in Eq. (34) to $W$ and call the resulting gain $\Delta(V,W)$. The same translation argument gives

$$
S_W=S_V+\Delta(V,W),\quad
O_V=O_W+\Delta(V,W),\quad \Delta(V,W)\ge0 .
\tag{35}
$$

Thus $U\subseteq V\subseteq W$ implies $\Delta(U,W)=\Delta(U,V)+\Delta(V,W)$. This is a [constraint across scales](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L127) when experiments refine one another. The increments along any finite nested chain sum to at most one. The bound does not control how much spatial volume lies far away. Instruments at two arbitrary wavelengths need not be nested. Section 27 treats spatial integration separately.

Summing the nonnegative increments along $V_0\subseteq\cdots\subseteq V_n$ gives

$$
\sum_{j=1}^n\Delta(V_{j-1},V_j)
=S_{V_n}-S_{V_0}=O_{V_0}-O_{V_n}.
$$

This relation can be tested one step at a time. If both parts increase, check whether the preparations, the full score class or the unit of loss changed.

---

### 23.4　When the optima are orthogonal projections

On a real linear score space the bilinear form $B$ has quadratic form $Q$. For every real $t$ we have $1-2tL(A)+t^2Q(A)\ge0$. If the second moment vanishes, the linear term must vanish. Otherwise minimizing the quadratic gives $|L(A)|^2\le Q(A)$. The label functional thus descends to the quotient by null directions and extends continuously to its completion. Let $j$ map scores into this real Hilbert space.

Riesz representation gives a unique vector $d$ with $L(A)=\langle d,jA\rangle$. Assume $K=\overline{jV}$ is a closed linear subspace. Completing the square gives

$$
J(A)=\|d\|^2-\|d-jA\|^2,\quad
(S_V,O_V)=(\|P_Kd\|^2,\|P_{K^\perp}d\|^2).
\tag{36}
$$

Density in the full space yields $I=\|d\|^2$. On the symmetric class, orthogonality reduces the first optimization to approximation of a projection. Theorem 7 then gives the second value. The Lean [representation theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Projection.lean#L82) starts with a dense realization and a continuous linear functional. The preceding paragraph gives the boundedness argument for the quotient construction. The general optimization theorem needs neither of these data.

Indeed, when $jC\in K$,

$$
\|d-jC\|^2=\|P_{K^\perp}d\|^2+\|P_Kd-jC\|^2 .
$$

Since $jV$ is dense in $K$, the second term can be arbitrarily small. Even if no instrument realizes the projection directly, a sequence of admissible scores can approach the same supremum.

### 23.5　What the experiment calls symmetric

If the action preserves the average preparation and averaging projects onto the closure of the invariant scores, the projection in Eq. (36) agrees with the group average in Part I. Without an invariant average preparation, equal group weights need justification. Distances must use the second moments of the observations.

Identical preparations give zero optimal gains even if each has complex internal structure. Conversely, different patterns can be distinguished by a rotation invariant if their radial profiles differ. The two readings measure identifiable structure in the specified task. A null reading cannot diagnose the absence of matter.

---

## 24　Dynamics preserving the predictive gain

**Theorem 8 (processing and conservation)**　Write $P,Q$ for two experiments at earlier and later epochs and $q$ for a second moment. Suppose each later score $b$ has an earlier simulation $f(b)$ such that

$$
L_P(f(b))=L_Q(b),\qquad q_P(f(b))\le q_Q(b).
$$

Then $I_Q\le I_P$. If a simulation also exists in the opposite direction, any two symmetric score classes $V,W$ satisfy

$$
S_V(P)+O_V(P)=S_W(Q)+O_W(Q).
$$

**Proof.** By Eq. (33) a simulated score has at least the gain of the original. Taking a supremum gives the [processing inequality](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L136). Apply it in the opposite direction and use Theorem 7 to obtain [conservation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L145). The two simulations need not be inverse functions. The proof assumes no invariance of a structural norm.

### 24.1　When simulation is available in only one direction

For any candidate score the [loss decomposes exactly](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L152) as

$$
I_P-J_Q(b)=[I_P-J_P(f(b))]+[q_Q(b)-q_P(f(b))].
$$

The first term is the shortfall of the simulated score from the earlier optimum. The second is the extra second moment removed by simulation. Both are nonnegative. Conservation holds exactly when for every $\epsilon>0$ a single candidate makes both terms smaller than $\epsilon$. Necessity follows by approaching the later supremum. Conversely the sum can then be made arbitrarily small, so the later supremum is at least the earlier one. This [equality criterion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L45) covers measurements attaining the optimal value only in a limit.

An instrument retaining only a constant independent of the preparation erases the label signal. Coarse graining within an isolated system may have precisely this effect.

For example, changing the symmetry class while retaining the optimum can change the symmetry gain. Theorem 7 only requires

$$
S_W(Q)-S_V(P)=-[O_W(Q)-O_V(P)].
$$

Section 26 gives an experiment that exchanges the two components exactly.

---

### 24.2　Quantum observables and gravitational Cauchy data

**Quantum systems.** Let the pullback $\alpha$ from later to earlier observables be a unital star-algebra isomorphism. Evolve both states as $\omega_{\pm,t}=\omega_{\pm,0}\circ\alpha$. The identity $\alpha(A^2)=\alpha(A)^2$ transports the label mean and the second moment of a self-adjoint score. The inverse isomorphism supplies the reverse simulation, proving [conservation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L86). In particular $\alpha(A)=U^\dagger A U$ works for any unitary. Each pair of epochs can use a different operator. No group depending only on time differences is required. The proof imposes no dimension bound on the underlying Hilbert space and applies to algebras of bounded observables.

**Classical gravity.** Let $\mathcal H$ be a space of physical solutions modulo gauge equivalence, with two probability measures for the preparations. Complete data include the spatial metric, extrinsic curvature, matter data and all retained gravitational degrees of freedom. Suppose that at both epochs evaluation $e_t:\mathcal H\to X_t$ is a measurable equivalence. Pull any bounded measurable score back by $e_t$. The pushforward integration formula applies to the score and its square. The sums at both epochs therefore equal the same optimum on solution space.

For either preparation measure $\nu$ and any bounded measurable score $A$, the identity is

$$
\int_{X_t} A^k\,d(e_t)_*\nu
 =\int_{\mathcal H}(A\circ e_t)^k\,d\nu,\qquad k=1,2.
$$

Composition with the inverse realizes any score on solution space as a present score. Each direction supplies one of the inequalities in Theorem 8.

This [history-space theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L22) treats compact and noncompact slices alike. Probabilities are normalized over preparations, with no normalization of spatial volume. The interpretation requires an appropriate well-posed initial value problem and measurable structure. Maximal globally hyperbolic development in general relativity provides context [27]. Global well-posedness of the Einstein equations is outside the Lean proof.

**Joint experiments.** A bijection of classical records with a different unitary at each record gives the [same result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Joint.lean#L33) on an algebra of operator-valued functions. Both preparations may be correlated. This example specifies no general dynamics of quantum gravity.

---

### 24.3　Two events test the completeness of a record

If an entire solution is always available as a record, a change of equivalent coordinates on solution space preserves predictive power. For this result to be a physical statement about evolution, corresponding records must actually be accessible at the given epochs. Some spacetimes lack a global Cauchy surface. In a spacetime with a horizon, retaining only exterior observations can also change the task.

Take two possible early data sets $x,y$. Use their point distributions as the two preparations. For $x=y$ the label is unpredictable. For $x\ne y$, if scores can separate the two points, choose $A(x)=1,A(y)=-1$ to attain zero loss. Hence

$$
I(\delta_x,\delta_y)=\begin{cases}
0 & x=y,\\
1 & x\ne y.
\end{cases}
$$

For any record map $r$, this value is preserved for every pair precisely when $r$ is injective. A merger of two points exhibits unit loss. An injection preserves whether the points coincide. The [Lean proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L79) uses real functions on arbitrary sets. For general probability spaces, a set-theoretic injection need not have a measurable inverse.

The quantifier “every pair” matters. A recorder can merge events three and four while preserving events one and two. Testing three against four reveals the loss. Testing one against two misses it entirely. Success for one experiment cannot certify that all degrees of freedom were recorded.

### 24.4　Why a reference matters

A statistic of just one point invariant under every bijection is [constant](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L94), as seen by interchanging any two points. This quantifier ranges over all bijections. The realizable dynamics in a particular theory of gravity may form a much smaller class and allow other nontrivial invariants.

The preparations may be controlled initial states of one experiment, or an actual state and a theoretically selected reference. Different choices generally give different numbers. Postulating a uniform probability on an infinite space or a normalized identity density operator in infinite dimension may leave the proposed experiment undefined.

---

## 25　A maximally mixed reference

In finite dimension there is a reference fixed by every unitary. Put $\tau=1/d$ and use the density matrix $\rho$ and the maximally mixed state $\tau\mathbf 1$ as the two preparations. Write the total gain as $I_{\mathrm{tr}}(\rho)$. Only the first preparation needs to be varied. To test an unknown channel, use the same standard reference at its input and output.

If the eigenvalues of $\rho$ are $p_i$, then

$$
I_{\mathrm{tr}}(\rho)=\sum_i f_\tau(p_i),\qquad
f_\tau(x)=\frac{(x-\tau)^2}{2(x+\tau)} .
\tag{37}
$$

In an eigenbasis let $B_*$ have diagonal entries $(p_i-\tau)/(p_i+\tau)$ and zero off-diagonal entries. For every self-adjoint matrix $A$ the cross moment satisfies $B(B_*,A)=L(A)$. Consequently

$$
J(B_*)-J(A)=Q(A-B_*)\ge0 .
$$

The optimization covers all self-adjoint matrices. Allowing off-diagonal scores gives no improvement. Substituting the optimizer and rotating back gives the [spectral formula](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Spectrum.lean#L105). The two parts for any additive subgroup [sum](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L49) to (37).

Writing the cross moment in matrix entries explains why the off-diagonal terms drop out,

$$
B(B_*,A)
=\tfrac12\sum_i(p_i+\tau)\frac{p_i-\tau}{p_i+\tau}A_{ii}
=\tfrac12\sum_i(p_i-\tau)A_{ii}.
$$

The reference has full rank, so no alternative inverse is needed even when a preparation probability vanishes.

### 25.1　Relation to estimation theory

For two commuting preparations, replace the uniform weights by the probabilities of the second distribution and omit terms on which both vanish. The result is half the triangular discrimination. Quadratic loss, binary experiments and optimal observables have established theories [24–26]. We apply these tools to the allocation and conservation of gain across symmetry classes. The processing inequality for two transported preparations does not apply directly to the fixed-reference experiment unless the process also preserves the reference.

---

### 25.2　An exact test with three inputs

**Theorem 9 (three-state prediction test)**　Let input and output have the same finite dimension and let $\mathcal E$ be completely positive and trace preserving. Preservation of (37) separately on the three inputs in (5) is equivalent both to unitary conjugation and to preservation of (37) on all inputs.

**Proof.** The maximally mixed state has zero gain. All terms in (37) are nonnegative with strictly positive denominators. Zero output gain forces every eigenvalue to equal $\tau$. The channel fixes the maximally mixed state and linearity gives $\mathcal E(\mathbf 1)=\mathbf 1$.

For another input write $p$ for the decreasing input spectrum and $z$ for the decreasing output spectrum. Summing squared moduli of Kraus matrix entries over the channel index in the two eigenbases gives a doubly stochastic matrix. Thus $p\succ z$. Subtraction gives

$$
f_\tau(x)-f_\tau(y)-f_\tau'(y)(x-y)
=\frac{2\tau^2(x-y)^2}{(x+\tau)(y+\tau)^2}.
\tag{38}
$$

Since $f_\tau'(y)=1/2-2\tau^2/(y+\tau)^2$ increases with $y$, summation by parts gives $\sum_i f_\tau'(z_i)(p_i-z_i)\ge0$. If the gains agree, every term on the right of (38) vanishes, so [the spectra agree](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Rigidity.lean#L36).

To see the sign explicitly, set $h_j=\sum_{i=1}^j(p_i-z_i)$. Majorization gives $h_d=0$ and nonnegative remaining partial sums. Then

$$
\sum_i f_\tau'(z_i)(p_i-z_i)
=\sum_{j=1}^{d-1}h_j\left[f_\tau'(z_j)-f_\tau'(z_{j+1})\right].
$$

Each term on the right is nonnegative. Even with repeated output eigenvalues, the positive coefficient in (38) forces entrywise agreement.

All three inputs therefore retain their purity. The [purity test](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L262) of §5 yields one common unitary conjugation. Conversely, unitary conjugation preserves every spectrum, so (37) gives the claim. The [full proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) uses exact equality. The error bounds in §§7–9 concern a different statistic and cannot be transferred directly.

---

### 25.3　What is missing between two levels

In a two-level system of fixed size prepare the two basis states $\rho_0,\rho_1$. They have the same spectrum. Thus for any chosen symmetry subgroup, even with independently chosen observation classes,

$$
I_{\mathrm{tr}}(\rho_0)=I_{\mathrm{tr}}(\rho_1)=1/3 .
$$

Choose an independently specified energy observable $H=\operatorname{diag}(e_0,e_1)$ with $e_0\ne e_1$. The mean energies are $e_0,e_1$, respectively. A single-valued function reading only total gain and size would have to return two different values at one input.

The [obstruction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Levels.lean#L53) applies to any state label invariant under all unitary conjugations, including an array of arbitrarily many such labels. The swap matrix only establishes that the inputs lie in the same orbit. There is no claim that $H$ generates the swap or that the energy of a given isolated system changes with time. The relative orientation of state and energy observable is physical information absent from the spectrum of the state alone.

### 25.4　A noncommuting complex example

Take the density matrices

$$
P=\tfrac14\begin{pmatrix}3&1\\1&1\end{pmatrix},\qquad
Q_0=\tfrac15\begin{pmatrix}2&i\\-i&3\end{pmatrix}.
$$

Set $\mu=(P+Q_0)/2,\ \Delta=(P-Q_0)/2$. Solving $\mu A+A\mu=2\Delta$ gives

$$
A=\tfrac1{350}\begin{pmatrix}97&95-64i\\95+64i&-157\end{pmatrix}.
$$

The same [squared difference identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L11) yields optimal gain $81/350$. The symbolic program in Appendix C separately checks these specific matrices, the optimum and a simultaneous rotation.

One more trace checks optimality. The normal equation and cyclicity give

$$
\operatorname{Tr}(\mu A^2)=\operatorname{Tr}(\Delta A)=J(A).
$$

Thus the reading follows from the preparation matrices without assigning a simultaneous eigenbasis to two incompatible states.

---

## 26　Reading the two parts separately

Consider a repeatable experiment with four outcomes. Prepare an equiprobable label $z=\pm1$. The detector selects an arm $i=1,2$ uniformly, then gives a sign $y=\pm1$. The two contrasts $u_1=u,u_2=v$ have absolute values at most one. The conditional probabilities are

$$
p_z(i,y)=\tfrac14(1+zyu_i).
$$

The symmetry operation interchanges only the two signs in the second arm. An invariant predictor must therefore assign them the same value. Both outcomes in the first arm remain individually accessible.

![Figure 6　Four outcomes. Solid lines retain two separate scores. Dashed lines group the outcomes of the second arm into one class.](figures/analyzer.svg)

*Figure 6　Four outcomes. Solid lines retain two separate scores. Dashed lines group the outcomes of the second arm into one class.*

Assign values $a,b,c,d$ in order to the four outcomes. Completing the square gives

$$
J=\frac{u^2+v^2}{2}
-\frac{(a-u)^2+(b+u)^2+(c-v)^2+(d+v)^2}{4}.
$$

Without restriction all four squares can vanish simultaneously. Under $c=d$ the optimal common value is zero. Theorem 7 gives

$$
S=\frac{u^2}{2},\qquad O=\frac{v^2}{2},\qquad I=\frac{u^2+v^2}{2}.
\tag{39}
$$

These [readings](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L72) allow a test of conversion. Keep the scoring rule fixed and [exchange the arms](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L104) of both preparations. The two parts switch places and the total remains unchanged.

For $u=4/5,\ v=3/5$ the first readings are $(S,O)=(8/25,9/50)$. The exchanged readings are $(9/50,8/25)$. Both totals are $1/2$. Erasing the signs in both arms instead gives identical uniform arm distributions for both preparations and the total falls to zero.

---

### 26.1　From instrument inputs to dimensionless information

Given independently measured nonnegative dimensionless inputs $x,y$, set the detector to

$$
u=\sqrt{\frac{x}{1+x+y}},\qquad
v=\sqrt{\frac{y}{1+x+y}} .
$$

Denote the experiment by $\mathcal P(x,y)$ and its optimal total gain by $i(x,y)$. Both preparations give valid probabilities. By (39),

$$
i(x,y)=\frac{x+y}{2(1+x+y)}<\tfrac12,\qquad
\mathcal D(i)=\frac{2i}{1-2i},\qquad \mathcal D(i(x,y))=x+y .
\tag{40}
$$

Thus the [total alone](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L66) recovers the sum. If both parts are read, (39) also gives $x=2S/(1-2i)$ and $y=2O/(1-2i)$. To measure only the first input, set the contrast of the second arm to zero. Any record admitting two-way simulation with that experiment can then [recover](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L77) the input.

### 26.2　Remeasurement and storage

**Remeasurement.** At each epoch use the geometry to obtain current values $x_t,y_t$ and generate fresh samples. Whether the two experiments simulate each other must be checked against the dynamics. Monotonicity of a scale does not imply conservation. For the totals, equality is exactly equivalent to preservation of the sum of the two raw inputs.

**Storage.** After the first measurement, carry the record with material markers and independently measure their subsequent deformation. As long as storage admits two-way simulation, (40) retrieves the reference values. It cannot report a deformation that has yet to be measured.

The distinction determines how information conservation can be used. A different monotone scale could retain the same resolving power. Assigning energy units to the decoded value still requires independent dynamics or calibration.

Decoding can amplify errors. For two readings $i,j$ below one half, subtraction gives

$$
|\mathcal D(i)-\mathcal D(j)|=\frac{2|i-j|}{(1-2i)(1-2j)} .
$$

Close to saturation, a small difference between readings can represent a large input difference. Using finite precision near a spatial end requires control of the error in the recovered inputs.

---

## 27　From local conservation to gravitational energy

**Theorem 10 (cluster experiments)**　For each Einstein cluster data set of §12, label spheres by proper radial distance $\xi$ and write $r_t(\xi)$ for the area radius. Fix a common probe length $s>0$. Multiply both channels of (18) by $4\pi r_t^2/s^2$ and use them as the two inputs of (40). Write $I_{t,\xi,s}$ for the resulting gain. If this total agrees with its reference at every sphere and every probe length, so does the energy independently calibrated in §13.

**Proof.** Decode on each sphere before integrating. Equation (40) gives

$$
D_t(s)=\int_0^\infty\frac{\mathcal D(I_{t,\xi,s})}{s}\,d\xi,\qquad
E_t=\frac{3}{2\sqrt2\,\pi^2G}\lim_{s\to\infty}sD_t(s).
\tag{41}
$$

The first equality is an [identity of nonnegative integrals](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55), since $4\pi r_t^2d\xi$ is the shell volume. The second follows from Theorem 4. Calibration starts with local orbits, spin and the normal field equation, and the reading includes a binding correction. Pointwise conservation makes all $D_t(s)$ identical across epochs, so the limits agree. This [inference](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110) holds in the extended nonnegative reals.

To see the sign of the gravitational term, substitute $q=dr/d\xi$ and shell density $\epsilon$ in (20). In the finite case, shell integration gives

$$
E_t=\int q\,\epsilon\,dV_h
=\int\epsilon\,dV_h-\int(1-q)\epsilon\,dV_h .
$$

The last term is the binding correction. By $q^2>2/3$ and $q>0$ both terms are finite when the left side is finite. For unbounded energy use the additive identity of nonnegative integrals to avoid subtracting infinities.

### 27.1　When is spatial rigidity enough?

With common radial labels, fixed lengths in every direction give $r_t^2=r_0^2$. Away from the centre the radii are positive. The radius functions on neighbouring spheres, and their first and second derivatives, therefore agree. Both spatial sectional curvatures agree, so identity maps simulate the experiments both ways. Apply Theorem 8, then (41). The [full proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) does not require identical clock rates. Regularity at the centre, vanishing radial pressure and the matter hypotheses of §12 remain in force.

---

### 27.2　Finiteness, strict positivity and uniqueness

Theorem 10 first gives a common limit. There is a unique finite real report precisely when $sD_0(s)$ admits a common finite upper bound at sufficiently large scales. Given this condition, choose any one fixed $s_*>0$. Strict positivity is then equivalent to $D_0(s_*)\ne0$. These criteria can be checked independently on the original data, as in §15.

**Finite with binding.** For the Plummer profile of scale $a>0$, the instrument gives the unique report $a/(16G)$ at every epoch, with strictly positive binding. On the same [metric data](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29) the calibration in §13 and the predictive experiment satisfy

$$
E_{\mathrm{prop}}-B_{\mathrm{bind}}=a/(16G).
$$

**Bounded readings can still diverge.** The positive-density noncompact cluster in §17 satisfies $0\le I_{t,\xi,s}<1/2$. Even $D_t(s)$ has a finite bound uniform in all epochs and scales. Yet mass grows without bound with radius, so $sD_t(s)$ tends to infinity. This is a [direct counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) for the new definition. Compressing local quantities into a finite interval leaves the volume weight in place.

In the notation of (28),

$$
\frac{Gm(r)}{r}=\frac{\lambda Z}{L}\longrightarrow0,\qquad
\frac{Gm(r)}{a}=\frac{\lambda xZ}{L}\longrightarrow\infty .
$$

Mass relative to radius can fall while accumulated mass rises. Smallness of the first expression gives no uniform bound on the second.

**Zero and closed extensions.** Two zero inputs yield [zero](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L53) gain, consistent with the calibration of a flat empty region. On the closed geometry of §18, even recovery of all original local responses through (40) still [permits](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L59) the two different positive extensions of §19. Spaces without an outer end require a specified whole-slice rule.

Defining the experiment, proving invariance of its readings and establishing a unique finite positive energy calibration thus have distinct tests.

---

## 28　All directions and arbitrary surface shapes

Use comoving markers to identify spatial points and tangent vectors at different epochs. At each point a positive length standard $\ell>0$ and spatial metric $h$ specify the directional experiments

$$
\mathcal P_h(v,w)=\mathcal P\big(h(v,v)/\ell^2,h(w,w)/\ell^2\big).
$$

Write $I_h(v,w)$ for their total gain. Recover a squared length by repeating one direction, then polarize,

$$
q(v)=\frac{\ell^2}{2}\mathcal D(I_h(v,v)),\qquad
h(v,w)=\frac{q(v+w)-q(v)-q(w)}2 .
\tag{42}
$$

The first formula follows directly from (40). The second uses only symmetry and bilinearity of the metric. For any two positive definite metrics $h,k$ this gives the [equivalence](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L61)

$$
(\forall v,w,\ I_h(v,w)=I_k(v,w))\quad\Longleftrightarrow\quad h=k.
$$

This is precisely the condition of no expansion or contraction in any direction. Volume alone is insufficient. For instance, stretching three orthogonal edges by $2,1/2,1$ keeps the volume fixed and quadruples the squared length of the first edge.

In three dimensions take a basis $e_1,e_2,e_3$ and the three pairwise sums. The basis gives the three diagonal entries of the metric matrix. For each sum, subtract the two diagonal readings and halve the result to obtain the corresponding off-diagonal entry. These six settings test anisotropic changes at each point.

### 28.1　Meaning of the family of readings

Under this identification every single-valued [functional](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L77) of the complete spatial metric and fixed markers stays constant with this family of totals. An entire family is used, with variable directions at every point. A spatial integral of them can discard data needed for polarization.

For repeated fresh measurements this conservation is equivalent to spatial rigidity. It transmits known rigidity and cannot also serve as an independent dynamical proof of rigidity. For stored experiments recover the reference metric first. An independently measured linear deformation $B$ then gives the [deformed reading](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L85) $h(Bv,Bw)$.

---

### 28.2　Hawking mass of a fixed family of surfaces

Let smooth closed comoving surfaces admit regular orthogonal collars. In each collar place the surface at $z=0$ and write

$$
ds^2=-N^2dt^2+B^2dz^2+q_{AB}dy^A dy^B,\qquad N,B>0 .
$$

Relative to a fixed reference measure $d\mu$, write $J$ for the area density. For coordinate area it is $\sqrt{\det q}$. Use (42) to obtain the tangent Gram determinant and normal width. Choose future null normals equal to the unit time normal plus or minus the unit spatial normal. Their inner product is minus two. Set

$$
T=\frac{\partial_tJ}{NJ},\qquad H=\frac{\partial_zJ}{BJ},\qquad
\theta_\pm=T\pm H .
$$

Write $dA=Jd\mu,\ A=\int dA,\ R=\sqrt{A/(4\pi)}$. Use the spherical-topology normalization of Hawking mass [28],

$$
C=\int \theta_+\theta_-\,dA=\int(T^2-H^2)\,dA,\qquad
m_H=\frac{R}{2G}\left(1+\frac{C}{16\pi}\right).
\tag{43}
$$

If the directional totals are fixed throughout the collar, $J,B$ remain fixed, hence $T=0$ and $H$ is fixed. Even with clock rates depending on position and time this gives [conservation on every surface](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L114). A fixed aggregation function applied to the full family of masses therefore [stays constant](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35).

Without rigidity, write $R_t,C_t$ for the two geometric quantities. When $R_u>0$, [subtraction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L85) gives

$$
m_H(t)-\frac{R_t}{R_u}m_H(u)=
\frac{R_t}{32\pi G}(C_t-C_u).
$$

The ratio of area radii controls only one part. The other measures how the integral of the product of null expansions changes.

Suitable surfaces, markers and integrable area and curvature densities are required. Lean handles determinants, derivatives, real integrals and equalities for the supplied data. No general existence theorem for orthogonal collars in arbitrary spacetimes or for limits of arbitrary surface families is assumed.

---

### 28.3　Uniform dilation without spherical symmetry

**Theorem 11 (surface mass under dilation)**　In proper time let the metric dilate as $h_t=a_t^2h_0$. Subscript zero denotes the reference shape, $a_t>0$ and $v_t=da_t/dt$. For any surface satisfying the preceding conditions let $R_0$ denote its reference area radius and $t$ its Hawking mass at epoch $M_t$. Then

$$
M_t-\frac{a_t}{a_u}M_u
=\frac{a_t R_0^3}{2G}(v_t^2-v_u^2).
\tag{44}
$$

**Proof.** The transported directional experiments recover the reference shape. An independently measured dilation determines the current metric. The determinant and normal width give $J_t=a_t^2J_0$ and $B_t=a_tB_0$. Thus $T_t=2v_t/a_t,\ H_t=H_0/a_t$. Substitution in (43) gives

$$
M_t=\frac{a_tR_0}{2G}\left(
1-\frac{1}{16\pi}\int H_0^2\,dA_0+R_0^2v_t^2\right).
$$

The shape integral cancels between epochs, giving [(44)](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceMotion.lean#L60). No smallness expansion of that integral is involved.

In particular, using $A_0=4\pi R_0^2$ separates the contributions,

$$
\int T_t^2\,dA_t=16\pi R_0^2 v_t^2,\qquad
\int H_t^2\,dA_t=\int H_0^2\,dA_0.
$$

The first retains squared velocity. In the second the scaling of squared mean curvature exactly cancels the scaling of area.

### 28.4　An outer limit

Along one family of surfaces suppose $R_0\to\infty$ and $M_u$ has a finite limit. Then $M_t$ has a finite limit [if and only if](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L118) $v_t^2=v_u^2$. In that case the limits scale in proportion to the size. Otherwise the right-hand side grows without bound in magnitude as the cube of the radius. The criterion tests the second limit given the first. It does not guarantee the first. On finite surfaces the velocity term need not vanish.

---

### 28.5　Spheres under nonuniform deformation

Use a dimensionless material label $x$. Let $R_0(x),X_0(x)$ be the reference area radius and radial width. Record two experiments with inputs $(R_0,X_0)/\ell$ and $(R_0,2X_0)/\ell$. Suppose each record admits two-way simulation with its original experiment. Decode the two stored totals by (40) as $d_1,d_2$. Then

$$
R_0=\ell(2d_1-d_2),\qquad X_0=\ell(d_2-d_1).
$$

Recovering functions on a neighbourhood recovers their derivatives. The first setting alone cannot [distinguish](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Rods.lean#L70) length pairs $(1,2)$ and $(2,1)$.

Supply measured tangential and radial stretches $\lambda,\beta>0$ and a clock rate $N>0$. Set $R=\lambda R_0,\ X=\beta X_0$ and take $U=R_0\partial_t\lambda/N,\ Q=\partial_x(\lambda R_0)/X$. In spherical symmetry (43) gives $m=R(1+U^2-Q^2)/(2G)$. Subtract at the same marker,

$$
m_t-\frac{\lambda_t}{\lambda_u}m_u
=\frac{R_t}{2G}\left(U_t^2-U_u^2+Q_u^2-Q_t^2\right).
\tag{45}
$$

This [reconstruction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94) distinguishes velocity and radial gradients. If the limits $m_u\to M$ and $\lambda_t/\lambda_u\to b$ at the outer end are finite, then $m_t\to E$ precisely when the right-hand side tends to $E-bM$. This [criterion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L115) allows cancellation between the two corrections.

To make the required deformation data explicit, substitution gives

$$
Q=\frac{(\partial_x\lambda)(2d_1-d_2)
+\lambda(2\partial_xd_1-\partial_xd_2)}{\beta(d_2-d_1)} .
$$

This requires consistent labels and units in a neighbourhood and nonzero reference radial width. Two numbers on a single sphere cannot give the spatial derivatives.

When both stretches are identically one, the velocity term vanishes and the gradient is fixed. Each sphere reading and every fixed [whole-system function](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L140) of them then stay constant.

---

## 29　A closed system without an outer end

Take a positive twice continuously differentiable scale factor $a(t)$ and set $v=\dot a$ in comoving proper time. Consider spacetime on the entire three-sphere,

$$
ds^2=-dt^2+a^2(t)(d\chi^2+\sin^2\chi\,d\Omega^2),\qquad 0\le\chi\le\pi .
$$

A comoving sphere has area radius $R=a\sin\chi$, normal speed $v\sin\chi$ and unit radial derivative $\cos\chi$. The sphere mass used in (45) and the normal Einstein equation give

$$
m(t,\chi)=M(t)\sin^3\chi=\frac{4\pi}{3}R^3\rho,\qquad
M(t)=\frac{a(1+v^2)}{2G}.
\tag{46}
$$

Here $M$ is the equatorial mass and the [maximum mass](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L59) in this family of spheres. It contains both spatial curvature and motion. The effective volume $4\pi R^3/3$ differs from the proper volume of a curved hemisphere. A convention is needed for the whole space.

### 29.1　Weighting both hemispheres equally

Adding mass changes from each pole towards the equator gives the unsigned total variation on the whole slice,

$$
E_{\mathrm{var}}=\int_0^\pi|\partial_\chi m|\,d\chi=2M .
$$

Since $\partial_\chi m=3M\sin^2\chi\cos\chi$, the profile rises on the first half and falls on the second. Integration on the two intervals gives [this formula](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L64). The signed change returns from zero to zero, and its integral [vanishes](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L81).

If each monotone cap is assigned the peak less its polar value and the two caps are additive, the whole reading is [uniquely](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L73) twice the peak. Uniqueness depends on these two measurement rules. The closed geometry alone does not prescribe them.

For homogeneous matter we can also compare the proper matter energy $E_{\mathrm{mat}}=2\pi^2a^3\rho$. Equation (46) gives

$$
\frac{2}{3\pi}E_{\mathrm{mat}}=M,\qquad
\frac{4}{3\pi}E_{\mathrm{mat}}=E_{\mathrm{var}}.
$$

Thus even if all local observers agree on the density, the volume and orientation conventions for the whole-space reading still matter.

---

### 29.2　What collisionless particles say about scale

Consider homogeneous isotropic collisionless matter [29]. Represent the spectrum by finitely many momentum magnitudes and weights, with directions averaged isotropically. For one free particle let $\varepsilon>0$ be the energy in a comoving frame, $\boldsymbol p$ the spatial momentum and $m_*$ the rest mass. On a connected open time interval the mass shell and the time component of the geodesic equation give

$$
\varepsilon^2=m_*^2+|\boldsymbol p|^2,\qquad
\varepsilon\dot\varepsilon+\frac{v}{a}|\boldsymbol p|^2=0 .
$$

The coefficient in the second equation follows from the [connection](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L29) of the metric. The two terms in the product derivative cancel, giving

$$
\frac{d}{dt}\left[a^2(\varepsilon^2-m_*^2)\right]=0,\qquad
\varepsilon(t)=\sqrt{m_*^2+k^2/a_t^2},\quad k=a_r|\boldsymbol p_r|.
\tag{47}
$$

The reference epoch is $r$. This [redshift law](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L59) allows particle energies to change. It uses only the local free-motion equations and the positive-energy branch of the mass shell.

The vanishing derivative is explicitly

$$
2av(\varepsilon^2-m_*^2)+2a^2\varepsilon\dot\varepsilon
=2av|\boldsymbol p|^2-2av|\boldsymbol p|^2 .
$$

Evaluation at the reference epoch selects the nonnegative root in (47). Massive particles at rest are included, since the argument never divides by momentum.

### 29.3　Recording occupation numbers

Group particles by rest mass and reference momentum. Let $N_i(t)$ be the nonnegative total weight of group $i$. Use $\mathcal P(N_i(t),0)$ to measure its total gain $I_{i,t}$. If particles correspond bijectively between epochs and each particle retains its statistical weight, reindexing the finite sum gives the same inputs. The experiments are [equivalent](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KineticGas.lean#L54) and Theorem 8 applies.

This experiment records particle numbers or statistical weights. Trackability comes from the matter model. It does not specify the energy of the population, and it need not hold for sources with creation, annihilation or scattering between groups.

---

### 29.4　Predicting later gravitational mass from early data

**Theorem 12 (collisionless scaling bounds)**　Under §§29.2–29.3 suppose the normal Einstein equation holds at both epochs with source density $\rho_t=\sum_i N_i(t)\varepsilon_i(t)/(2\pi^2a_t^3)$. If $a_t\ge a_r$, then

$$
M_t=\frac{2}{3\pi}\sum_i\mathcal D(I_{i,r})
 \sqrt{m_i^2+\frac{k_i^2}{a_t^2}},\qquad
\frac{a_r}{a_t}M_r\le M_t\le M_r .
\tag{48}
$$

**Proof.** Conservation and (40) recover later weights from early total gains. Equation (47) gives the group energies. Substitution in (46) produces the coefficient from the effective ball volume divided by the volume of the whole space. Compare squares term by term for the bounds. The [full argument](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) uses the field constraint at two epochs and free motion between them.

Put $b=a_r/a_t$. The two single-particle bounds follow from

$$
\varepsilon_r^2-\varepsilon_t^2=(1-b^2)k^2/a_r^2,\qquad
\varepsilon_t^2-b^2\varepsilon_r^2=(1-b^2)m_*^2 .
$$

Both right sides are nonnegative. Take positive roots before summing with nonnegative weights. A mixed spectrum need not obey a single power law.

![Figure 7　Mass ratio versus scale ratio. Dust at rest and massless particles attain the upper and lower bounds. The intermediate curve has reference momentum equal to rest mass.](figures/kinetic.svg)

*Figure 7　Mass ratio versus scale ratio. Dust at rest and massless particles attain the upper and lower bounds. The intermediate curve has reference momentum equal to rest mass.*

Both bounds are [attainable](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L63). The whole-slice reading $E_{\mathrm{var}}$ satisfies the [same bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L86). Equal sizes give equal masses. This statement concerns two events satisfying the hypotheses. It does not assert that these particles alone can sustain an eternally static closed universe.

---

## 30　Two expansions to the same size in one universe

Section 29 used specific equations of collisionless matter. We now change the test within a single history of a closed universe. Allow an experimenter to choose any conserved information and then supply the complete intrinsic geometry of the current slice and the sign of expansion. Even these data can fail to recover the current gravitational mass.

### 30.1　An everywhere positive scale

In the metric of §29 choose a fixed length and its light travel time as units. Set

$$
a(t)=1+\frac{4\sin(2t)-\sin(3t)-\sin t}{128}.
\tag{49}
$$

Differentiation gives

$$
v(t)=\frac{8\cos(2t)-3\cos(3t)-\cos t}{128},\qquad
w(t)=\frac{-16\sin(2t)+9\sin(3t)+\sin t}{128}.
$$

Here $w=\ddot a$. Bounds on the sine function yield

$$
\frac{61}{64}\le a(t)\le\frac{67}{64},\qquad
|w(t)|\le\frac{13}{64}.
$$

The [uniform estimates](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L42) hold at all real times. Each spatial slice is a three-sphere with intrinsic distances equal to the unit great-circle distances multiplied by $a(t)$. It is [compact, complete and without boundary](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L24). The coordinate poles are regular. Completeness here refers to the intrinsic distance on a slice. No claim about four-dimensional geodesic completeness is needed.

The three frequencies in (49) have a simple purpose. At $t=0,\pi$ every sine vanishes. In the derivative the even-frequency term keeps its sign while both odd-frequency terms reverse signs. The even amplitude exceeds the sum of the two odd amplitudes, so the slopes differ and both are positive.

It remains to verify that internal matter can produce the geometric history. A prescribed scale curve alone would leave open the possibility of external control.

---

### 30.2　An internal scalar field and dominant energy

The orthonormal Einstein tensor gives vanishing energy flux. Its density and isotropic pressure are

$$
\rho=\frac{3(1+v^2)}{8\pi G a^2},\qquad
p=-\frac{1+v^2+2aw}{8\pi G a^2}.
\tag{50}
$$

Since $a|w|\le(67/64)(13/64)<1$, we obtain $|1+v^2+2aw|<3(1+v^2)$ and hence $\rho>|p|$. The strict dominant energy condition [holds everywhere](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L58).

Following scalar-field reconstruction [30], use the field argument $z$ to define two fixed functions

$$
K(z)=\rho(z)+p(z),\qquad V(z)=\frac{\rho(z)-p(z)}2 .
$$

Both functions are strictly positive. Take the scalar part of the matter Lagrangian density to be

$$
\mathcal L=-\tfrac12 K(\varphi)g^{ab}\partial_a\varphi\partial_b\varphi-V(\varphi).
$$

On the solution $\varphi=t$, density and pressure are $K/2+V$ and $K/2-V$, respectively. The field equation reduces to

$$
3vK/a+K'/2+V'=0 .
$$

Substituting (50) and differentiating cancels the acceleration terms and the remaining terms separately. This [direct check](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L80) uses no global energy conservation. Both coefficients depend only on the field value. The [coupled equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L113) hold in regular coordinates and extend to the poles by smoothness.

In fact $K'/2+V'=\rho'$ and

$$
\rho'=\frac{3v}{4\pi G a^3}\left[aw-(1+v^2)\right],\qquad
K=\frac{1+v^2-aw}{4\pi G a^2}.
$$

These expressions cancel directly, including at the turning points $v=0$.

The pressure work relation $\dot m=-4\pi pR^2\dot R$ [follows](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L75) from the metric and local field equations. It permits sphere mass to change without external exchange.

---

### 30.3　Two distinguishable mass readings

Choose $t=0$ and $t=\pi$. By (49),

$$
a(0)=a(\pi)=1,\qquad v(0)=1/32,\qquad v(\pi)=3/32 .
$$

Both epochs are expanding. All intrinsic distances and every spatial direction reading of §28 agree. Equation (46) gives

$$
M(0)=\frac{1025}{2048G},\quad
M(\pi)=\frac{1033}{2048G},\quad
M(\pi)-M(0)=\frac1{256G}.
\tag{51}
$$

![Figure 8　Scale and motion in one solution. Both marked events have unit scale. Subtracting the rest term in the lower plot magnifies the contribution from squared velocity.](figures/cycle.svg)

*Figure 8　Scale and motion in one solution. Both marked events have unit scale. Subtracting the rest term in the lower plot magnifies the contribution from squared velocity.*

Subtracting the rest contribution at the current size in (46) gives the ordinate of the lower panel,

$$
2048G M(t)-1024 a(t)=1024 a(t)v(t)^2 .
$$

At the marks it equals $1$ and $9$, respectively. Subtract and divide by $2048G$ to recover the mass gap in (51).

This [difference](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L43) can be [recovered](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L32) by the local observations of Appendix D.4, independently of distant scattering or a flux at infinity. For the rule covering both hemispheres, $E_{\mathrm{var}}(\pi)-E_{\mathrm{var}}(0)=1/(128G)$, also [strictly positive](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L104).

The curves use the analytic formulas. Equality of scale and the mass gap are proved with exact trigonometric values, independently of plotting resolution and numerical tolerance.

---

### 30.4　Redefining the invariant cannot separate these events

**Theorem 13 (failure within one history)**　Let $I$ be constant on a history, with values in any set. Let $L$ be any single-valued function of the present intrinsic geometry and sign of expansion. No function gives $M=F(I,L)$ at every epoch of (49). The same holds for $E_{\mathrm{var}}$.

**Proof.** Every quantity conserved along the history has equal values at the two epochs. By (51) the geometry and sign agree while the masses differ, violating the factorization criterion of §22. The [counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) also covers an array of arbitrarily many invariants. Whatever the estimator, at least one of the two absolute errors is at least

$$
\tfrac12|M(\pi)-M(0)|=1/(512G).
$$

Write $c$ for the common estimate. The triangle inequality gives

$$
|M(\pi)-M(0)|\le |M(\pi)-c|+|M(0)-c|
\le2\max_{t\in\{0,\pi\}}|M(t)-c| .
$$

The midpoint attains this [sharp lower bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L73). This also illustrates §24.3. For the full events the point-pair gain is one. Keeping only the stated data merges the events and the gain [falls to zero](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L35).

### 30.5　Which whole-slice rules are covered?

Put $f(\chi)=\sin^3\chi$. Suppose that at unit scale $H(1,cf)=cH(1,f)$ for every $c>0$, with $H(1,f)\ne0$. The rule $H(a,m)$ then gives different answers at the two events of (51). This [result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L100) requires homogeneity on just one ray.

Adding an independent measurement of $v^2$ immediately [recovers](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L114) mass by (46). The example leaves room for laws involving rates, equations of state, histories or different measurement conventions. Renaming or enlarging a list of invariants alone cannot restore the present state of motion.

---

## 31　Calibration choices at fixed spatial size

The preceding example involves motion. When every directional length is fixed, a separate question remains. If two local instruments agree on every available standard, must they also agree on systems outside the calibration class?

### 31.1　Spatial and tidal readings

Use a spherical orthonormal frame with the curvature convention of §12. Write $e_\theta,e_\phi$ for the angular unit vectors and $e_0$ for the unit time vector. Consider two combinations with dimensions of mass,

$$
m=\frac{r^3}{2G}\mathcal R_{\theta\phi\phi\theta},\qquad
m_{\mathrm{act}}=\frac{r^3}{G}\mathcal R_{\theta00\theta}.
$$

The first uses an angular section of spacetime curvature, the second an angular tidal acceleration. The radial Einstein equation gives

$$
m_{\mathrm{act}}-m=4\pi r^3p_r .
\tag{52}
$$

**Derivation.** The radial Einstein component in this frame is $2\mathcal R_{\theta00\theta}-\mathcal R_{\theta\phi\phi\theta}$. Multiply by $r^3/(2G)$ and use $G_{\hat r\hat r}=8\pi Gp_r$ to obtain the [pressure term](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L26).

Both readings thus pass all the [zero-radial-pressure standards](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L34) of §12. They use the metric, orthonormal frame and curvature directly. Adding an endpoint term to the action while keeping the bulk equations and physical solution fixed leaves both local numbers unchanged. Neither requires a canonical Hamiltonian, a net gravitational flux or distant light rays.

Specifically, on the zero-radial-pressure standards the two instruments satisfy at every radius

$$
m_{\mathrm{act}}=m=\frac{r}{2G}(1-q^2).
$$

Since $q$ comes from sphere radii and radial length, this connects the pressure test with the orbital calibration in §13. Agreement on the standards alone does not measure sensitivity to nonzero pressure.

Outside the zero-radial-pressure class, (52) specifies how to test their difference. Choosing a physical energy requires specifying pressure response and the whole-system aggregation rule.

---

### 31.2　Changing pressure in a rigid space

**Proposition 14 (two extensions of one calibration)**　There exists a closed system with fixed directional lengths and fixed totals for all spatial curvature prediction experiments. Two positive whole-slice readings can be constructed from the local quantities in (52). They agree on zero-radial-pressure standards. In this system one stays fixed and the other varies.

**Proof.** Take the solution of §18. Put $b=\delta\tanh(t/a)$, with clock rate $N=1+b\cos\chi$ and area radius $r=a\sin\chi$. Substitution of (29) in the two instruments gives

$$
m=\frac{a\sin^3\chi}{2G},\qquad
m_{\mathrm{act}}=-\frac{ab\cos\chi\sin^3\chi}{GN}.
$$

The expressions extend continuously by zero at the poles. Both are bounded since $N\ge3/4$. Using $\|f\|_\infty=\sup_{0\le\chi\le\pi}|f(\chi)|$ for aggregation, compare

$$
E_{\mathrm{ang}}=\|m\|_\infty,\qquad
E_{\mathrm{mix}}=\tfrac12(\|m\|_\infty+\|m_{\mathrm{act}}\|_\infty).
$$

The first rule gives $E_{\mathrm{ang}}=a/(2G)$. At $t=0$ the tidal reading vanishes everywhere, so $E_{\mathrm{mix}}=a/(4G)$. At $t=a$ the station $\chi=\pi/3$ already gives a nonzero tidal reading and the mixed value [strictly increases](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140). The spatial metric and angular experiments are unchanged.

In this example $p_r=(2/N-3)/(8\pi Ga^2)$. Substitution in (52) checks the relative sign and normalization of both readings. The pressure term changes with the lapse even though the area of each sphere remains fixed.

The mixed quantity tests the sufficiency of calibration. The proposition does not identify it as the physical total energy. If angular sphere mass alone is specified independently, spatial rigidity suffices for conservation. Agreement on zero-radial-pressure standards leaves that choice open.

---

## 32　Conclusions of Part II

### 32.1　Can both parts be measured in the same units?

Yes, once two preparations, a symmetry and the accessible scores are specified. Two optimizations in (34) measure the predictive gain of invariant observations and the residual gain. Their sum is independent of the symmetry class. Changing the class or refining the resolution reveals the transfer between the parts.

For complete experiments admitting two-way simulation, the total is strictly conserved. The proof covers quantum algebras, complete classical gravitational data and quantum systems with classical records. Extension to every physically isolated system still requires applicable state spaces, evolution and access to complete observations. No universal dynamics of quantum gravity is established here.

### 32.2　Does spatial rigidity give energy conservation?

For independently calibrated clusters, (41) transfers local information conservation to energy including the binding correction. For fixed comoving surfaces, (43) gives another proof without assuming time translation symmetry. Rigidity alone cannot ensure a finite outer limit or select a unique whole-slice rule in a closed universe. Section 31 shows that even common calibration standards leave room for different pressure responses.

### 32.3　What else is needed during motion?

With deformation rates and spatial gradients, (44) and (45) give the mass difference. With a collisionless spectrum, (48) uses conserved occupation experiments and current scale to give the mass and sharp bounds.

Equation (51) tests any conserved labels on one history. Given only present intrinsic geometry and direction of expansion, two observable masses remain indistinguishable from the supplied data. Specify the physical energy reading first, then test whether conserved information and scale suffice to recover it. This order avoids building the desired conservation law into the information definition.

---

## 33　Part III. Rates in the experiment

Section 30 gives a direct test. Two observers in the same closed universe see identical spatial metrics and carry the same conserved record. They obtain different gravitational masses. Both observations take place during expansion. The first missing datum is the derivative of spatial scale with respect to proper time.

### 33.1　Three experiments that can fail separately

**Preparation.** Record matter and geometry together. Calibrate the later detector with the total predictive gain of an earlier trial. If the slice loses distinguishable histories, turning the detector may not help. Section 35 gives a necessary and sufficient condition for conservation for all preparations.

**Local gravity.** Use the area radius $R=\sqrt{A/(4\pi)}$ of a smooth spatial two-surface as the unit of length. Measure strain along both normals at each point. Calibrate on curved patches in flat spacetime and on weak-field circular orbits. Sections 36–38 examine two resolutions.

**Aggregation.** Read the mass along nested surfaces exhausting space. Require each segment to have a nonnegative cost, additive under concatenation and sufficient to cover the absolute change in mass between its ends. Section 39 determines the least such cost on each sweep. Section 42 studies the price of changing the sweep.

### 33.2　Reconstruction and prediction

Can the current scale and both normal rates determine the mass? This is a calibration problem. Can an earlier preparation and a later scale predict the later rate? This is a dynamics problem. Section 40 answers both in a particle model. Section 41 shows that even the entire volume history is insufficient in another family of solutions.

We set $c=1$, take $G>0$ and use signature $(-,+,+,+)$. Static continues to mean that lengths in every spatial direction remain fixed.

---

## 34　Symmetry and order at a given rate

Retain the equal priors and quadratic loss of (33). Randomly select one of two arms with equal probability. Keep the pairing of labels and preparations in the signal arm. Independently resample labels in the control arm. The pooled second moment is the same in both arms, and the label correlation vanishes in the control arm. This gives [a two-arm gain](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L44).

$$
J_2(A,B)=\frac{2L(A)-Q(A)-Q(B)}{2},\quad I=\sup J_2=\frac12\sup J .
\tag{53}
$$

The dimensionless unit is reduction in mean squared error relative to predicting zero. The zero score and nonnegative risk imply $0\le I\le1/2$. The experiment requires repeated preparations or a theoretical state that supplies these statistics.

### 34.1　How a rate selects a symmetry

Let a local rod have length $\ell$. Express its rate along a unit normal $n$ as $x=R\,n(\log\ell)$, using an independently measured area radius $R$. For an angular rod on a sphere this gives $x=n(R)$. Use this rate as a common setting for the trial. Take the line and reflection

$$
V_x=\{(A,xA)\},\qquad \mathcal R_x=\frac{1}{1+x^2}\begin{pmatrix}1-x^2&2x\\2x&x^2-1\end{pmatrix}.
\tag{54}
$$

The transformation acts on pairs of scores and preserves pooled quadratic cost. By [the fixed-point calculation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reflection.lean#L40), $V_x$ consists exactly of the fixed scores. The symmetry is a reflection between experimental channels. It does not count spacetime isometries.

Write $C,D$ for score pairs. Obtain $L_2,Q_2,B_2$ from (53) and polarization. Define

$$
S_x=\sup_{C\in V_x}J_2(C),\quad O_x=\inf_{C\in V_x}\sup_D\{2L_2(D)-2B_2(C,D)-Q_2(D)\}.
\tag{55}
$$

One experiment restricts the predictor. The other optimizes the remaining signal after fitting that template. Neither definition uses gravitational mass.

---

### 34.2　Why the two optima add

**Theorem 15 (rate-dependent split).** Suppose scores admit real linear combinations. For every finite $x$ both gains are nonnegative and

$$
S_x=\frac{I}{1+x^2},\qquad O_x=\frac{x^2 I}{1+x^2},\qquad S_x+O_x=I .
\tag{56}
$$

**Proof.** At a fixed template $C$ the inner objective of (55) equals $J_2(C+D)-J_2(C)$. As $D$ ranges over all scores, the supremum is $I-J_2(C)$. Taking the infimum proves the sum. This step uses translation of the space of scores and works even when no maximizing score exists.

For the line with weights $(u,w)\ne(0,0)$, equation (53) becomes

$$
J_2(uA,wA)=uL(A)-\frac{u^2+w^2}{2}Q(A).
$$

For $u\ne0$ make the invertible substitution $A'=(u^2+w^2)A/u$. The right-hand side is $u^2 J(A')/[2(u^2+w^2)]$. At $u=0$ the zero template is optimal. Thus

$$
S(u,w)=\frac{u^2 I}{u^2+w^2},\qquad O(u,w)=S(-w,u).
$$

Set $(u,w)=(1,x)$ to conclude. This [orthogonal implementation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L127) provides a second way to measure order by optimizing directly in the perpendicular arm.

### 34.3　What belongs to the system

For identical preparations $I=0$ and all [readings vanish](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L96). Perfectly distinguishable preparations give $I=1/2$. The amount depends on the reference preparation. Merely rotating the template can redistribute gain without changing the system.

Report the labels, reference, available scores and rod with the data. Equation (56) solves the optimization at one event. Equality of $I$ at two events requires a further argument.

---

### 34.4　A second orientation recovers the sign

The value $S_x$ alone cannot distinguish contraction from expansion. Turn the line by forty-five degrees to $(1+x,x-1)$ and denote the new symmetric gain by $D_x$. The calculation leading to (56) gives

$$
2D_x-I=2xS_x,\qquad (2S_x-I)^2+(2D_x-I)^2=I^2 .
\tag{57}
$$

**Theorem 16 (circle test).** Fix $I>0$. A pair $(s,d)$ comes from a unique finite rate if and only if $s>0$ and the pair satisfies the circle equation in (57). Then

$$
x=\frac{2d-I}{2s},\qquad x^2=\frac{I}{s}-1 .
\tag{58}
$$

![Figure 9　How the readings move with signed rate. The open point on the right is a limit at infinite speed.](figures/rate.svg)

*Figure 9　How the readings move with signed rate. The open point on the right is a limit at infinite speed.*

**Proof.** Substitute the first inverse into the circle equation and cancel $4s$ to get $s(1+x^2)=I$. Both readings now agree. Necessity follows from (57). [The positive-reading condition](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L76) excludes the open point in the figure.

---

### 34.5　Constraints across detector scales

Fix geometry and preparation with $I>0$. Change the dimensionless gain $\lambda$ of the detector arm, replacing $x$ by $\lambda x$. At every nonzero gain (58) gives the same invariant

$$
\frac{I/S_{\lambda x}-1}{\lambda^2}=x^2,\qquad S_{\lambda x}\ge I/2\quad\Longleftrightarrow\quad |\lambda x|\le1 .
\tag{59}
$$

One positive reference suffices to compare any two settings. Failure near half gain calls for checking noise, drift of the reference and label randomization. This operation changes detector gain. A change in the size of a body can also alter curvature and its rates.

Under the conservation condition of Section 35, with $x$ differentiable in proper time, [the transfer rate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L64) is

$$
\dot O_x=-\dot S_x=\frac{2Ix\dot x}{(1+x^2)^2}.
\tag{60}
$$

The first derivative vanishes at zero speed even with nonzero acceleration. An instantaneously flat gain curve does not imply a static space.

### 34.6　Error intervals

Assume $I\in[l,j]$, $s\in[a,b]$, $l\ge0$ and $a>0$. Direct interval propagation gives [the interval](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L81) without a small-error expansion.

$$
\max(0,l/b-1)\le x^2\le j/a-1 .
$$

If also $d\in[u,v]$, take the smaller of $(2u-j)/(2a)$ and $(2u-j)/(2b)$ for a lower bound. For the upper bound replace the numerator by $2v-l$ and take the larger quotient. [The signed bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L88) remain valid across zero in the numerator. If the symmetric interval reaches zero, this argument gives no finite upper bound on speed.

---

## 35　Which slices preserve the sum?

The algebra of observables on physical histories may include relational measurements of matter and geometry. Two preparations specify means and costs on histories. At slice $t$ the score $B$ asks the question $j_t B$ of a history. The labels and the corresponding first and second moments refer to the same experiment.

$$
L_t(B)=L(j_t B),\qquad Q_t(B)=Q(j_t B).
$$

**Slice completeness condition.** For a complete isolated system at each epoch of comparison, scores on histories can be approximated arbitrarily well in pooled mean square by scores on that slice. The proposed condition is

$$
\forall A,\ \forall\epsilon>0,\quad\exists B,\qquad Q(A-j_t B)<\epsilon .
\tag{61}
$$

Section 44.1 derives this criterion from an independent physical hypothesis. Its motivation comes from the time-slice axiom of local quantum field theory [31]. It asks for density in the preparation seminorm. It requires no reconstruction of the entire spacetime and refers to no energy, symmetric gain or group action.

### 35.1　Proof without an optimal predictor

Write $J_*,J_t^*$ for the one-arm suprema on histories and on a slice, respectively. Restricting observations cannot increase the latter. The [parallelogram identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L54) for the quadratic cost gives

$$
J(B')+J(2A-B')=2J(A)-2Q(A-B'),\qquad B'=j_t B .
$$

Consequently,

$$
0\le J_*-J_t^*\le 2[J_*-J(A)]+2Q(A-j_tB).
\tag{62}
$$

First make the optimization error small, then use (61). This yields $I_t=J_*/2$. The sum agrees at any two epochs even with [different rates](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L80).

Approximation of a single score suffices. For each tolerance choose a nearly optimal history score, then approximate just that score on the slice. Conversely, two instruments missing the same signal can agree at every time. A comparison with the full history can reveal the common loss.

---

### 35.2　Weak preparations expose missing scores

To test whether (61) is too strong, fix a normalized positive state $\omega$. Only additivity, positivity on squares and unit expectation are required. Neither normality nor a trace is assumed. Take a self-adjoint score $H$ with $\omega(H)=0$ and write $q(X)=\omega(X^2)$. For amplitude $\eta\ne0$ prepare two new states

$$
\omega_\pm(Y)=\frac{\omega((1\pm\eta H)Y(1\pm\eta H))}{D_\eta},\qquad D_\eta=1+\eta^2 q(H).
\tag{63}
$$

Here $H$ specifies the preparation direction. At $Y=B^*B$ the numerator is an expectation of a square. Centering makes the denominators equal. Real homogeneity on self-adjoint elements follows from [positivity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Observables.lean#L64).

Use this pair in (33) and write the score as $2\eta X$. Expansion, retaining the order of factors, gives

$$
\frac{D_\eta J(2\eta X)}{4\eta^2}=q(H)-q(X-H)-\eta^2\omega(HX^2H).
\tag{64}
$$

The slice map $j$ is a unital real star-algebra homomorphism. Denote the two-arm sum on the slice for these states by $I_j(\eta)$. Form the loss observable

$$
\mathcal L_j(\eta)=q(H)-\frac{D_\eta I_j(\eta)}{2\eta^2}\ \longrightarrow\ \inf_{B}q(jB-H).
\tag{65}
$$

**Proof.** Scaling is bijective. By (64) the left side is the infimum of $q(jB-H)+\eta^2\omega(H(jB)^2H)$ over $B$. The extra term is nonnegative. Fix a score approaching the infimum of the first term, then send the amplitude to zero to obtain [the limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L27). No interchange of limits with infinite-dimensional optimization is required.

---

### 35.3　A necessary and sufficient criterion

**Theorem 17 (all-preparations criterion).** In the real star-algebra setting of (63), for a unital slice map $j$, the following conditions are equivalent.

**A.** For every pair of history states, the history and slice experiments have equal symmetry–order sums. Their rod rates can be chosen independently.

**B.** For every normalized positive state $\omega$ and every self-adjoint history score $A$,

$$
\inf_{B=B^*}\omega\big((jB-A)^2\big)=0 .
\tag{66}
$$

**C.** For every state and every centered direction the weak-preparation loss in (65) tends to zero.

**Proof.** B implies A. For a given pair apply B to [the pooled state](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L33) to obtain (61). Use (62) and Theorem 15.

A implies C. The history experiment may choose $X=H$. By (64) its loss lies between zero and $\eta^2\omega(H^4)$. A transfers the same [bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48) to the slice.

C implies B. Given $A$, take $H=A-\omega(A)1$. Equation (65) gives approximants to $H$. Add back the constant to approximate the original score, since $j1=1$. This step explains the role of constant scores. [This proves the equivalence.](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L82)

The quantifier covers all positive states of the chosen algebra. An observer inside a universe may have access to very few. For just one pair, (61) remains sufficient. Necessity depends on which preparations are accessible.

---

### 35.4　Isolation, reversibility and access

**Quantum systems.** When each slice algebra is realized by a star isomorphism onto the history algebra, (61) holds with zero error. Any two [unitary conjugations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L59) are examples. They need not generate a one-parameter group. Interactions, apparatus and quantum gravitational degrees of freedom can all be included if the theory supplies the relevant physical observables and states.

**Classical gravity.** In a sector with a well-posed Cauchy problem, use the spatial metric, extrinsic curvature and full matter data subject to the constraints. Identify gauge-equivalent descriptions. If histories and full Cauchy data are measurably equivalent over their common interval of existence, (61) is exact for bounded measurable scores.

The physical background is uniqueness of Cauchy development [27]. The measurable quotient and relational markings must still be checked. Lean proves [the implication given this equivalence](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L70). The space may be compact without boundary.

### 35.5　An erasure test

Use two distinct point histories as preparations. The full experiment can read the label exactly, so $I=1/2$. If the recorder merges the histories, the conditional data are identical and $I'=0$. This [counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L90) holds at every pair of rates.

This example tests coarse graining. It does not show that a closed universe must erase information. Conversely, lack of an exterior alone cannot establish (66). Proposition 37 gives a sufficient condition based on propagation.

---

## 36　From readings to gravitational mass

A dimensionless gain alone cannot supply an absolute energy scale. We propose an independent set of local tests. Fix a marked surface of area radius $R$ and denote its dimensionless null rates by $p,q$. For a round sphere use

$$
p=x+y,\qquad q=x-y,\qquad x=n(R),\quad y=s(R).
$$

Here $n$ is the future unit normal and $s$ the outward unit spatial normal. The null vectors $n\pm s$ have inner product $-2$. The response $F_R(p,q)$ has dimensions of mass and is averaged with physical area weights.

### 36.1　Independent mixing tests

Hold one null rate fixed and mix two values of the other. Require the response to the mixed input to equal the area-weighted responses of the two patches at the same radius. Apply this in both slots. Write $F=F_R$. For $0\le t\le1$,

$$
F((1-t)p+tp',q)=(1-t)F(p,q)+tF(p',q).
\tag{67}
$$

Add one normal-frame test $F(2p,q/2)=F(p,q)$ and the flat round-sphere zero $F(1,-1)=0$. These specifications concern repeatable inputs. They assign no total energy and impose no equality of outputs at different times.

**Derivation.** Equation (67) gives affinity on the unit interval. Express zero or one as a convex combination of an exterior point and the other endpoint to extend it to the real line. Applying this twice gives $a+bp+cq+dpq$. The frame test forces $b=c=0$, and the flat sphere gives $a=d$. Hence

$$
F(p,q)=a(R)(1+pq),\quad F(\lambda p,q/\lambda)=F(p,q)\qquad(\lambda>0).
\tag{68}
$$

---

### 36.2　Setting the scale by weak circular orbits

Use a separate family of standards to determine the coefficient in (68). In a static spherical calibrator take proper distance $l$ as radial coordinate and write $y=dR/dl>0$. Let $z$ be the squared speed of a local circular orbit and $\alpha$ the radial logarithmic gradient of the static clocks.

The radial geodesic equation and the Einstein equation at zero radial pressure give $\alpha=zy/R$ and $2\alpha y/R=(1-y^2)/R^2$, respectively. Eliminating $\alpha$ gives [the spatial reading](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L22).

$$
y(z)=\frac1{\sqrt{1+2z}} .
$$

Supply only the Newtonian slope. Local clocks, orbits and radii set the units through $G$. The measured system requires no time-translation symmetry, canonical Hamiltonian or flux at infinity.

$$
\lim_{z\downarrow0}\frac{F(y(z),-y(z))}{z}=\frac RG .
\tag{69}
$$

**Theorem 18 (local calibration).** Under (67), the frame test, the flat zero and (69), the unique response is

$$
F_R(p,q)=\frac R{2G}(1+pq).
\tag{70}
$$

**Proof.** By (68) the quotient in (69) is $2a(R)/(1+2z)$. The coefficient follows from [uniqueness of limits](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L57). Substitution verifies [existence](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L66).

### 36.3　Why mixing matters

Add $(R/G)\max(pq,0)^2$ to (70). This passes every frame test and agrees everywhere on $pq\le0$, yet doubles the response at $p=q=1$. Observations in the untrapped regime alone [cannot determine](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L75) the extension to trapped surfaces.

---

## 37　What area rates determine

Consider a closed two-surface carried by spatial markings. Use local orthogonal normal coordinates $(t,z)$ with clock and radial scale factors $N,B>0$. At $z=0$ write $dA=J\,d\mu$. Define

$$
T=N^{-1}\partial_t\log J,\quad H=B^{-1}\partial_z\log J,\qquad x=RT/2,\quad y=RH/2 .
\tag{71}
$$

Here $H$ denotes the trace of the spatial second fundamental form. The area is finite and nonzero, the area density positive and the weighted moments below integrable. On a sphere (71) recovers the two rates of Section 36.

### 37.1　Two later symmetric readings suffice

Let $i>0$ be the earlier sum. Transmit only $s=S_x,c=S_y$ at the later event. By (61) and Theorem 15 the later sum is still $i$. Combining (58) with (70) gives [the pointwise decoder](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L32).

$$
\widehat F_R=\frac R{2G}\left[1+i\left(\frac1s-\frac1c\right)\right]=\frac R{2G}(1+x^2-y^2).
\tag{72}
$$

Put $\langle f\rangle_A=A^{-1}\int f\,dA$ and $C=\int(T^2-H^2)\,dA$. The physical area average gives

$$
m_{\mathrm{H}}=\langle\widehat F_R\rangle_A=\frac R{2G}\left(1+\frac C{16\pi}\right).
\tag{73}
$$

The coefficient uses $R^2=A/(4\pi)$. This is [the Hawking mass](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L45) [28]. It reduces to the Misner–Sharp mass in spherical symmetry [12]. The decoder needs an earlier reference and independent geometric inputs. Information conservation does not set $G$.

On a standard sphere at rest in flat spacetime $x=0$ and $y=1$. The first channel retains the full reference and the second retains half. In (72) the spatial gradient cancels the constant term. This test explains the need for the outward rate.

---

### 37.2　Static and evolving area readings

**Theorem 19 (area channel).** Two observations may use different instrument realizations. If both satisfy (61) and the calibration tests of Section 36, then

$$
m_{{\mathrm{H}},t}-\frac{R_t}{R_r}m_{{\mathrm{H}},r}=\frac{R_t}{32\pi G}(C_t-C_r).
\tag{74}
$$

**Proof.** Use (72) to recover both averages and (73) to eliminate the constant term. The radius ratio accounts for rescaling. The right side measures the change in the weighted normal rates.

If every directional length in the marked collar is fixed, polarization recovers the whole spatial metric. The area density $J$ and normal width $B$ on both sides are then fixed. Thus $T=0$ and $H$ is constant in time. The lapse $N$ may depend on position and time.

The raw readings can now be compared directly. [The geometric condition](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L63) gives identical settings. [The conserved reference](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L94) gives identical symmetric gains at those settings. Thus the [raw averages](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L101) in (72) agree. Calibration identifies the mass only at the last step.

### 37.3　A test in flat vacuum

On a Euclidean slice let $\kappa_1,\kappa_2$ be the principal curvatures of a surface. For spherical topology, the Gauss equation and Gauss–Bonnet give [a correction to the mass](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L43)

$$
m_{\mathrm{H}}=-\frac{R}{32\pi G}\int(\kappa_1-\kappa_2)^2\,dA .
$$

Given the total curvature integral, the mass [is strictly negative](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L53) if the integral of the squared difference is positive. The trace alone leaves a shape term. The next experiment resolves two tangent directions and their cross term.

---

## 38　Calibration with resolved shear

Choose orthonormal tangent vectors $e_1,e_2$. For each normal, multiply the logarithmic rates of length by $R$, forming symmetric matrices $Y,Z$. The first matrix $Y$ uses the future normal and $Z$ uses the outward spatial normal. Measuring both basis directions and their normalized sum recovers the off-diagonal entry by polarization.

$$
Y=\begin{pmatrix}y_0+y_1&y_2\\y_2&y_0-y_1\end{pmatrix},\qquad \det Y=y_0^2-y_1^2-y_2^2 .
\tag{75}
$$

Use the same representation for $Z$. Section 37 retained only the half traces $y_0,z_0$. Define the null matrices $P=Y+Z,\ Q=Y-Z$ and dimensionless intrinsic Gaussian curvature $k=R^2 K_{\mathrm{int}}$. The latter is determined by the intrinsic surface geometry.

### 38.1　Independently falsifiable tests

Write the patch response as $\Phi(k,P,Q)$, suppressing $R$. Apply (67) separately to the matrix inputs, allow exchange of the two null directions and retain the single frame test. Require the response increment over zero rates to be independent of the intrinsic curvature setting. Thus

$$
\Phi(k,P,Q)-\Phi(k,0,0)=\Phi(1,P,Q)-\Phi(1,0,0).
\tag{76}
$$

Finally take a quadratic graph $h(\xi)=\xi^\top Z\xi/2$ in a static flat slice, using $R$ as length unit. Its slope vanishes at the vertex, and a choice of normal gives $k=\det Z$. Require zero response at all these vertices.

$$
\Phi(\det Z,Z,-Z)=0 .
\tag{77}
$$

Use (69) on isotropic inputs. These tests can be made at one epoch.

The mixing experiments require compatibility with independently randomized inputs. Joining two distinct surface patches usually changes both null directions and the intrinsic curvature. Such a procedure does not hold the remaining inputs fixed as required by the test.

---

### 38.2　Why the determinant appears

**Theorem 20 (directional calibration).** If the tests of Section 38.1 hold for arbitrary real symmetric inputs, the unique response satisfies

$$
\Phi(k,Y+Z,Y-Z)=\frac R{2G}\big(k+\det Y-\det Z\big).
\tag{78}
$$

**Proof.** Put $a(k)=\Phi(k,0,0)$ and call the common difference in (76) $B(P,Q)$. Restrict to any two lines through zero and eliminate the linear terms as in the argument for (68). Then $B(P,0)=B(0,Q)=0$. Separate affinity and exchange symmetry make $B$ symmetric bilinear.

Equation (77) implies $B(Z,Z)=a(\det Z)$. Taking $Z=0$ gives $a(0)=0$. Replacing $Z$ by $tZ$ yields

$$
a(t^2\det Z)=t^2a(\det Z).
$$

Theorem 18 fixes $a(1)=R/(2G)$ from round spheres and weak orbits. Let $D=\mathrm{diag}(1,-1)$ and write $E$ for the identity. Both $E\pm D$ are singular, so [the parallelogram identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L105) gives

$$
0=B(E+D,E+D)+B(E-D,E-D)=2a(1)+2a(-1).
$$

Thus $a(k)=kR/(2G)$ for either sign of curvature and at zero. Expanding $B(Y+Z,Y-Z)$ proves (78). Polarization gives the [full formula](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L142) for any inputs,

$$
\Phi(k,P,Q)=\frac R{2G}(k+p_0 q_0-p_1 q_1-p_2 q_2).
\tag{79}
$$

Direct substitution proves existence and [invariance](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L44) under tangent rotations and reflections and all positive normal boosts.

---

### 38.3　The gravitational component being measured

Write the spacetime sectional curvature as $\mathcal K=g(\mathrm{Riem}(e_1,e_2)e_2,e_1)$, positive on a round sphere in a positively curved spatial product. Use $T_{ab}=g(\nabla_{e_a}n,e_b)$ and $H_{ab}=g(\nabla_{e_a}s,e_b)$, so that $Y=RT,\ Z=RH$.

By metric compatibility the normal part of $\nabla_{e_a}e_b$ is $T_{ab}n-H_{ab}s$. Substitute this in the two iterated derivatives defining curvature. The tangential terms combine into intrinsic curvature. The remaining terms give [the component Gauss equation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L84).

$$
\mathcal K=K_{\mathrm{int}}+(T_{22}T_{11}-H_{22}H_{11})-(T_{12}^2-H_{12}^2).
$$

On a fixed surface (78) therefore measures

$$
m_{\mathrm{sec}}=\langle\Phi\rangle_A=\frac{R^3}{2G}\langle\mathcal K\rangle_A .
\tag{80}
$$

This averages a spacetime curvature over the surface. Even when the Ricci tensor vanishes in vacuum it can respond to Weyl curvature. A Schwarzschild sphere has tangential curvature $2GM/R^3$ and hence $m_{\mathrm{sec}}=M$. Flat ambient spacetime gives zero for every shape.

### 38.4　Comparison with existing masses

If both normal strains are isotropic and the mean intrinsic Gaussian curvature is $1/R^2$, (80) agrees with (73). Other surfaces require the shear terms in (75). The combination is related to the curvature and shear terms of the Hawking–Hayward construction [28, 32]. The normal-bundle twist term is absent here.

Equation (80) carries no general positivity guarantee. Other quasi-local energies use reference embeddings and observer choices [14, 33, 34]. Uniqueness here is relative to the stated inputs and calibration tests.

---

### 38.5　Six later symmetric gains

Use each component in (75) as a separate setting in (54). Let $s=(S_{y_0},S_{y_1},S_{y_2})$ and $c=(S_{z_0},S_{z_1},S_{z_2})$. Define

$$
d_i(s)=\left(\frac i{s_0}-1\right)-\left(\frac i{s_1}-1\right)-\left(\frac i{s_2}-1\right).
\tag{81}
$$

If the same earlier reference $i>0$ is transported by (61), equation (58) gives $d_i(s)=\det Y$. The same calculation applies to $c$. Therefore

$$
m_{\mathrm{sec}}=\frac R{2G}\big\langle k+d_i(s)-d_i(c)\big\rangle_A .
\tag{82}
$$

The instrument must couple to local strain to generate these six gains. Equation (82) specifies what the receiver needs to reconstruct mass. A single constant does not predict the six new inputs.

### 38.6　What the conserved reference adds

**Proposition 21 (sparse ambiguity).** At a common radius with $k=1$, six gains alone do not identify the patch mass. Consider [two experiments](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L34) in the triple notation.

$$
(i,Y,Z)=\big(1/4,(1,0,0),(0,0,0)\big),
$$

$$
(i',Y',Z')=\big(1/2,(\sqrt3,1,1),(1,1,1)\big).
$$

In both cases (56) gives $s=(1/8,1/4,1/4)$ and $c=(1/4,1/4,1/4)$. The responses in (78) differ by $R/(2G)$. Both references are realized by the four-outcome model of Section 26. An additional [uncoupled gain](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L50) can also determine the reference locally.

---

## 39　From local readings to a static system

Fix spatial markings and surfaces carried by the normal flow. Write the spatial metric on their collars as $h_t(z,x)$. Fixed coordinate values need not imply fixed lengths. For the same material or geometric marker $x$, collar position $z$ and every spatial direction $v$, the static hypothesis is

$$
h_t(z,x)(v,v)=h_r(z,x)(v,v)\quad\text{for all }t,r .
\tag{83}
$$

For normal evolution this excludes both expansion and shear. With a shift one must first pull back along the selected normals. Neither fixed volume nor coordinates preserving the coordinate volume element suffice.

### 39.1　Compare raw instruments first

Use (61) for the complete slice realizations and one early reference. By [transport of gain](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L36) and Theorem 15, for every real setting $b$,

$$
S_t(b)=i/(1+b^2)=S_r(b).
$$

By polarization (83) fixes all bilinear coefficients. The area measure, radius, intrinsic curvature and outward form follow from the same spatial collar and the same sampling prescription. Holding the current tangent rods fixed when differentiating gives

$$
Y_{ab}=\frac R{2N}\,\partial_t h_t(e_a,e_b)=0 .
$$

All six settings now agree at every patch. Equation (82) gives [equality of the raw reconstructions](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L78). Theorem 20, allowing separate calibrations at the two epochs, gives [conservation on each surface](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L84). The lapse need never be constant in time.

A clock field with a changing spatial pattern need not realize time translations of the spacetime. The comparison uses the spatial rods and adjacent patches after pullback. It needs no isometry identifying the four-dimensional metrics at different times.

---

### 39.2　Combining the layers

Use an ordered family of surfaces exhausting the region under study. Write $\sigma$ for a sweep, $u$ for its parameter and $m^\sigma_t(u)$ for its mass profile. A closed space can have two regular centers. Assign zero at a degenerate endpoint only when the limit is zero.

**Global calibration principle.** Each segment has a nonnegative cost. Costs add under concatenation, and each covers at least the absolute difference of endpoint masses. Retain the least cost meeting these tests. In particular, opposite changes on two hemispheres cannot cancel.

**Theorem 22 (least additive total).** On each closed interval the least cost is the total variation of the mass profile. On an unbounded sweep take the supremum over finite measurements.

$$
E_\sigma(t)=\sup_{u_0\le\cdots\le u_n}\sum_{j=1}^n |m^\sigma_t(u_j)-m^\sigma_t(u_{j-1})| .
\tag{84}
$$

**Proof.** Every feasible cost bounds every finite sum and thus the supremum. Conversely, inserting a prescribed join into a partition never decreases the sum. Combining partitions of the two parts gives the reverse inequality, proving additivity of (84). Two points give the endpoint condition.

This total is invariant under [reversal and monotone relabeling](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L89). Its range is $[0,\infty]$. An infinite value is not a finite physical energy. For a nonempty class $\mathcal A$ specified geometrically before observing the outcome, one may further define

$$
E_*(t)=\inf_{\sigma\in\mathcal A} E_\sigma(t).
\tag{85}
$$

Taking the infimum is an additional global choice. Different classes need not agree.

A signed endpoint difference would vanish between regular centers. Adding a nonzero nonnegative additive term respects the three constraints but loses minimality. This identifies the extra physical choice in the global prescription.

---

### 39.3　Static totals and a dynamic remainder

**Theorem 23 (conditional gravitational result).** Use one preparation pair satisfying (61), a positive reference, the tests of Section 38 and the rules (84)–(85) on a fixed sweep class. If (83) holds on each marked collar, then

$$
E_\sigma(t)=E_\sigma(r)\quad(\sigma\in\mathcal A),\qquad E_*(t)=E_*(r).
\tag{86}
$$

**Proof.** Section 39.1 fixes each surface value and hence each finite sum. Take the supremum and then the infimum. This [system theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53) needs no condition at infinity. One finite value implies the same finite value at every epoch.

### 39.4　When shape and speed enter

Write $\Xi_t=\langle k+\det Y-\det Z\rangle_{A,t}$, distinguishing this factor from the area-channel integral of (73). Suppress the sweep and leaf indices and put $\lambda=R_t/R_r$. Equation (82) gives on each leaf

$$
m_t=\frac{R_t \Xi_t}{2G},\quad\delta=m_t-m_r=(\lambda-1)m_r+\frac{R_t}{2G}(\Xi_t-\Xi_r).
\tag{87}
$$

Set the correction to zero at a regular zero cap. Substitution of the mass in (87) into (84) gives the exact evolving total. Write $D_\sigma=\mathrm{Var}_\sigma\delta$ and $D=\sup_\sigma D_\sigma$. The partition triangle inequality gives

$$
E_*(t)\le E_*(r)+D,\qquad E_*(r)\le E_*(t)+D .
\tag{88}
$$

Each individual sweep satisfies [the corresponding inequalities](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L111). These formulas avoid subtraction of infinities. Finite readings at individual leaves need not have a finite total.

---

### 39.5　Binding, noncompact ends and the zero point

The mass in Theorem 23 includes a geometric contribution. In the static spherical clusters of Section 27, let $R$ be area radius, $l$ proper radial distance and $y=dR/dl>0$. Both normal forms are shear free. The angular reading gives

$$
m(R)=\frac R{2G}(1-y^2),\qquad dV_h=4\pi R^2\,dl .
$$

Along the monotone sweep from a regular center, the constraint $dm/dR=4\pi R^2\epsilon$ makes the finite variation sums telescope. Taking the supremum gives [the one-end identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L48) and [the binding correction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L57).

$$
E_\sigma=\int y\epsilon\,dV_h,\qquad E_\sigma+\int(1-y)\epsilon\,dV_h=E_{\mathrm{prop}}.
\tag{89}
$$

On this branch $0<y\le1$. The additive form remains meaningful over extended nonnegative reals. The Plummer-type example in Section 27.2 gives $a/(16G)$ and a positive binding correction.

**Convergence in space.** The noncompact cluster in (28) also fits the new calibration. Local symmetric gains stay bounded and $Gm(R)/R\to0$. Yet $m(R)\to\infty$. Isotropy gives the same profile for the directional rule, so (84) [still diverges](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L74). A reference fixed in time cannot bound sums over arbitrarily many spatial shells.

**Positivity.** Every calibrated directional patch in flat vacuum reads zero even with a positive-contrast test record. Nonnegativity of the variation is a property of the aggregation rule. Strict positivity on a sweep requires a nonzero mass difference somewhere.

**Endpoint terms.** Keeping the metric, clocks, matter and protocol fixed, a pure endpoint addition to the action leaves every surface reading unchanged. It therefore leaves (84) unchanged. Different global rules can still combine the same readings differently.

---

## 40　Resolving the two expanding visits

Take a closed round geometry with proper time $t$, $a>0$ and $v=\dot a$. Use polar angle $\chi$ to mark nested spheres.

$$
ds^2=-dt^2+a^2(d\chi^2+\sin^2\chi\,d\Omega^2),\qquad R=a\sin\chi .
$$

The angular rates are $x=v\sin\chi,\ y=\cos\chi$. The normalized intrinsic curvature is one, and there is no shear. Both (70) and (78) give

$$
m(\chi)=M\sin^3\chi,\qquad M=\frac a{2G}(1+v^2),\qquad E_{\mathrm{round}}=2M .
\tag{90}
$$

The profile increases from the north pole to the equator, then falls to zero at the south pole. Equation (84) therefore [counts both hemispheres](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ClosedTotal.lean#L53). The signed difference of endpoint values vanishes.

On the equator the spatial normal rate vanishes. Transmit only $s=S_v$. Equation (58) gives

$$
E_{\mathrm{round}}=\frac{a i}{Gs},\qquad \frac{E_t}{E_r}=\frac{a_t}{a_r}\frac{s_r}{s_t}=\frac{a_t(1+v_t^2)}{a_r(1+v_r^2)} .
\tag{91}
$$

**Proposition 24 (the two events distinguished).** In the solution of Section 30 two visits to $a=1$ have speeds $1/32$ and $3/32$. The same positive reference gives

$$
\frac{s_0}{i}=\frac{1024}{1025},\quad\frac{s_\pi}{i}=\frac{1024}{1033},\quad E_\pi-E_0=\frac{1}{128G}.
\tag{92}
$$

The sum is unchanged and the symmetric gain strictly decreases. Equation (91) recovers the [mass gap](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Returned.lean#L65) in the original example. If the scale stays fixed throughout, the speed vanishes and $E_{\mathrm{round}}=a/G$ is constant.

The small effect in (92) can be checked with rational arithmetic. The squared speed difference is $(9-1)/1024$. Half enters the equatorial mass gap. Including both caps gives the full difference.

---

### 40.1　Prediction without the later speed

Equation (91) uses the current coupling of the instrument. The closed collisionless model of Section 29 permits a forecast. Use earlier observed weights $N_{j,r}$, rest masses $m_j$ and the labels $k_j$ obtained from the early physical momenta. Define

$$
F_r(b)=\frac{2}{3\pi}\sum_j N_{j,r}\sqrt{m_j^2+k_j^2/b^2}\qquad(b>0).
\tag{93}
$$

**Theorem 25 (from trajectories to gains).** Assume the free paths of Section 29, one-to-one tracking of labels with fixed statistical weights, the Einstein normal constraint at both events and (61) for the detector. For endpoints with $a_t\ge a_r$,

$$
s_t=\frac{a_t i}{2G F_r(a_t)},\qquad v_t^2=\frac{2G F_r(a_t)}{a_t}-1,\qquad E_t=2F_r(a_t).
\tag{94}
$$

**Proof.** The free equations in the radial frame give a zero derivative for $a^2(\varepsilon_j^2-m_j^2)$. This yields the particle energies in (93). Matched tracking makes the count sums equal. Neither step assumes that a particle keeps its energy.

The normal constraint and (48) give $M_t=F_r(a_t)$. Combining (90) and (91) proves (94). Put $\lambda=a_t/a_r$. Since $\lambda^{-1}M_r\le M_t\le M_r$ and $s_t\le i$,

$$
\lambda s_r\le s_t\le\lambda^2s_r,\qquad \lambda\le 1+v_r^2 .
\tag{95}
$$

[The full proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) computes the right sides from the early spectrum and the specified later scale. A sign measurement is still needed to identify the direction of motion.

---

### 40.2　Which scales admit a real speed?

Fix the earlier spectrum. Put $c=1+v_r^2$ and $\Delta(b)=2G F_r(b)-b$. The sign of this one-variable function determines whether the given scale admits a real speed.

**Theorem 26 (upper scale).** There is exactly one positive $b_*$ with $\Delta(b_*)=0$, and

$$
a_r\sqrt c\le b_*\le a_r c,\quad \exists v\in\mathbb R:\ b(1+v^2)=2GF_r(b)\quad\Longleftrightarrow\quad b\le b_* .
\tag{96}
$$

**Proof.** Every term of (93) is nonincreasing, so the reserve is continuous and strictly decreasing. The bounds in (48) give opposite weak signs at the endpoints. Continuity and strict monotonicity give the unique zero. When the reserve is nonnegative take $v=\sqrt{\Delta(b)/b}$. [This proves the criterion.](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Gate.lean#L70)

![Figure 10　Initial c = 4. Symmetric fractions for massless particles, an intermediate momentum and cold dust reach one at different scales.](figures/gate.svg)

*Figure 10　Initial c = 4. Symmetric fractions for massless particles, an intermediate momentum and cold dust reach one at different scales.*

The middle curve has initial momentum equal to rest mass. The speed vanishes at a root. The constraint tests admissible states. It does not guarantee that a solution reaches that scale or bounces there.

---

## 41　A volume rate still misses shear

Strengthen the input once more. Give the observer the entire instantaneous intrinsic metric, the overall scale and speed, even the full history of each local volume element relative to the observation epoch. We construct two events in one gravitating solution.

Take a synchronous spherical metric on $\mathbb R\times S^3$ with $0<\epsilon\le1/200$. Here $\epsilon$ denotes the amplitude.

$$
ds^2=-dt^2+X^2d\chi^2+R^2d\Omega^2,\qquad 0\le\chi\le\pi .
\tag{97}
$$

Set the reference length and time units to one. Let

$$
a=1+\epsilon\sin(2t),\quad f=\epsilon\sin t,\quad w=1+f\sin^2\chi,\quad X=a/w^2,\quad R=aw\sin\chi .
\tag{98}
$$

Since $a,w\ge1-\epsilon>0$, the radial coefficient stays positive and the area radius is positive in the interior. The key cancellation is exact in the local volume element.

$$
X R^2=a^3\sin^2\chi,\qquad dV(t+\pi)=dV(t).
\tag{99}
$$

The two times $0,\pi$ have identical intrinsic metrics and the same volume scale and speed $a=1,\ \dot a=2\epsilon>0$. Yet $\dot f$ reverses sign. Angular rods give

$$
U=\dot R=(\dot a w+a\dot f\sin^2\chi)\sin\chi,\quad Q=\frac{R_\chi}{X}=w^2(1+3f\sin^2\chi)\cos\chi .
\tag{100}
$$

At the equator these give $U=3\epsilon$ and $U=\epsilon$. Shear here means unequal radial and angular expansion in three dimensions. Within each orbit sphere the two tangent rates still agree.

---

### 41.1　The gap at identical volume histories

Equation (72) gives the mass profiles at the two events,

$$
m_\pm(\chi)=\frac{\sin^3\chi}{2G}\left[1+\epsilon^2(2\pm\sin^2\chi)^2\right].
\tag{101}
$$

The plus sign denotes time zero. Put $z=\sin\chi$. On $0\le z\le1$ the derivative of $2Gm_\pm$ is

$$
z^2\big[3+\epsilon^2(2\pm z^2)(6\pm7z^2)\big]\ge0 .
$$

Both profiles therefore increase to the equator and decrease to zero. For this spherical sweep (84) gives

$$
E_0=\frac{1+9\epsilon^2}{G},\qquad E_\pi=\frac{1+\epsilon^2}{G},\qquad E_0-E_\pi=\frac{8\epsilon^2}{G}.
\tag{102}
$$

![Figure 11　Coincident volume records and distinct masses. On the right the static term is removed and the result divided by squared amplitude.](figures/shear.svg)

*Figure 11　Coincident volume records and distinct masses. On the right the static term is removed and the result divided by squared amplitude.*

This holds for every admissible amplitude. To supplement the volume record, the two inputs in (100) suffice to [recover every sphere](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L79).

---

### 41.2　Computing the source from the metric

To test the geometry as a gravitating system, first compute the Einstein tensor, then construct a local model satisfying the matter equations. Use the orthonormal frame

$$
e_0=\partial_t,\quad e_1=X^{-1}\partial_\chi,\quad e_2=R^{-1}\partial_\theta,\quad e_3=(R\sin\theta)^{-1}\partial_\varphi.
$$

Put $\mathcal D=e_1$, $\alpha=\dot X/X$, $\beta=\dot R/R$ and $h=Q/R$, and write

$$
K=\frac{1-Q^2}{R^2},\quad L=-\frac{\mathcal D Q}{R},\quad u=\frac{\ddot X}X,\quad v=\frac{\ddot R}R.
$$

For example, $[e_0,e_1]=-\alpha e_1$ and $[e_1,e_2]=-he_2$. The brackets, zero torsion and metric compatibility uniquely determine [the connection](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Chart.lean#L87). Directional derivatives of the connection retain $\mathcal D\alpha,\mathcal D\beta$.

Denote the normalized stress by $\widehat T=8\pi G T$. Write $\rho,j,p,q$ for its $00,01,11,22$ components, with both frame indices lowered. Contraction of the curvature gives

$$
\rho=K+2L+2\alpha\beta+\beta^2,\qquad j=2[(\alpha-\beta)h-\mathcal D\beta],
\tag{103}
$$

$$
p=-K-\beta^2-2v,\qquad q=-L-\alpha\beta-u-v .
\tag{104}
$$

The azimuthal pressure equals $q$, and the other independent components vanish. In particular the tangential sectional curvature is $K+\beta^2$. Equation (80) thus yields the mass used in (101).

In general $j$ does not vanish. It is [an internal momentum component](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Components.lean#L93). Setting it to zero at the outset would exclude this example.

---

### 41.3　Poles and the dominant energy condition

Set $z=\sin^2\chi$, $b=fz$, $P(b)=(1+b)^2(1+3b)$ and $P_1(b)=5+7b+3b^2$. Use $P-1=bP_1$ to cancel the apparent polar denominator in $K$. Then

$$
K=\frac{P^2-fP_1(P+1)}{a^2w^2},\qquad L=\frac{w[P-2f(1-z)P']}{a^2}.
\tag{105}
$$

Also $j=-2\dot f\sin\chi\cos\chi(5+9b)/a$. Write $Z=\cos\chi$, so $dZ=-\sin\chi\,d\chi$. [The polar factorization](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Poles.lean#L43) shows that $X^2-a^2w^2$ and $p-q$ both contain the factor $z$, while $j$ contains $\sin\chi$.

The spatial metric is a smooth multiple of the unit round metric plus a smooth multiple of $dZ^2$. The same decomposition handles the anisotropic stress and flux. The remaining coefficients are smooth global functions with only nonzero powers of $a,w$ in denominators.

For (98) interval estimates give $17/20\le K,L\le23/20$, $|\alpha|,|\beta|\le1/40$ and $|u|,|v|\le1/25$. Substituting in (103) and (104) and bounding the flux separately gives

$$
\rho\ge5/2,\qquad |j|\le1/10,\qquad -5/4\le p,q\le-3/4 .
\tag{106}
$$

Normalize two nonzero future causal vectors to $(1,\mathbf x)$ and $(1,\mathbf y)$. The spatial bilinear term has magnitude at most $5/4$ and the combined flux terms at most $1/5$. The stress pairing is strictly positive, satisfying [the strict dominant energy test](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Material.lean#L51).

---

### 41.4　An explicit local matter model

Assigning an Einstein tensor leaves open which matter realizes it. Use four local field coordinates defining a map $\phi$ into an internal copy of $\mathbb R\times S^3$. The model is reconstructed for this particular family of solutions.

Prescribe the functions in (97)–(104) on the target, denoting its reference metric and normalized stress by $g_0,\widehat T_0$. Choose a target metric $M$ and a potential $V$ as

$$
M=\widehat T_0+2g_0,\qquad V=\frac{\rho-p-2q}{2}-2 .
\tag{107}
$$

By (106) the temporal coefficient is at least $1/2$ and the spatial ones at least $3/4$. The cross term obeys $2|jtx|\le(t^2+x^2)/10$. Thus $M$ is positive definite and $V>0$. Take the matter Lagrangian

$$
8\pi G\mathcal L_m=-\tfrac12g^{\mu\nu}M_{ab}(\phi)\partial_\mu\phi^a\partial_\nu\phi^b-V(\phi).
\tag{108}
$$

Evaluate at the identity map with $g=g_0$. Since $\tfrac12\mathrm{tr}_g M+V=2$, the variational stress is exactly $M-2g=\widehat T_0$. This [algebraic identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Divergence.lean#L58) holds in any frame.

The couplings depend on field values. In the variation keep the target functions fixed and vary the spacetime metric and fields independently. No external driver is present. The reconstruction makes no claim that this material occurs in nature or that its solution is stable.

---

### 41.5　Direct field-equation test

Lower the target index of the Euler equation of (108). At the identity map the trace of the connection difference minus the potential gradient takes the following form in spacetime covariant derivatives,

$$
\mathcal E_a=g^{bc}\big(\nabla_b M_{ca}+\nabla_c M_{ba}-\nabla_a M_{bc}\big)/2-\partial_a V .
$$

Substitution of (107) makes both angular components vanish. The remaining components are

$$
\mathcal E_0=-\dot\rho+\mathcal D j+2hj-\alpha(\rho+p)-2\beta(\rho+q),
\tag{109}
$$

$$
\mathcal E_1=-\dot j+\mathcal D p-2(\alpha+\beta)j+2h(p-q).
\tag{110}
$$

Differentiate (98)–(105) and use $[\partial_t,\mathcal D]=-\alpha\mathcal D$. Both right sides vanish identically. Lean differentiates the functions and checks [both cancellations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Equations.lean#L27) and [the lowered field equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60). An independent program recomputes them in coordinates. No vanishing stress divergence is supplied as an input.

### 41.6　An identifiability bound

**Theorem 27 (shear on one history).** For the spherical sweep of (97), any prediction $b_t$ based only on conserved tags, the current spatial metric, volume scale and its speed incurs at least the following error at one of the two observations.

$$
\max\{|b_0-E_0|,|b_\pi-E_\pi|\}\ge4\epsilon^2/G .
\tag{111}
$$

**Proof.** Equal inputs give equal predictions. Apply [the triangle inequality](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L65) to (102). By (99), adding the full volume history labeled by relative time still leaves the inputs equal.

---

## 42　Different sweeps on one round sky

Once all local calibrations are fixed, is (84) independent of the family of surfaces? On the same round slice as in Section 40, isotropy makes the spacetime sectional curvature of every spatial tangent plane $(1+v^2)/a^2$. Equation (80) gives

$$
m_{\mathrm{sec}}=M\left(\frac A{4\pi a^2}\right)^{3/2},\qquad M=\frac{a(1+v^2)}{2G}.
\tag{112}
$$

Only the area along the sweep remains to be studied. Write $\chi$ for polar distance in angular units and put $u=\cos\theta$. Use a sweep parameter $r\in[0,\pi]$. Replace the standard spheres by the radial graphs

$$
\chi(r,u)=r+\tfrac12\sin r\,\sin(\omega u).
\tag{113}
$$

Along each direction $\partial_r\chi\ge1/2$ and the endpoints remain $0,\pi$. Each ray is covered exactly once. Every regular leaf is a smooth embedded two-sphere. The function $u$ is the height on the unit two-sphere, smooth also at the poles.

### 42.1　Computing the area

At fixed $r$ put $s=\sin\chi$. Dividing the induced metric by $a^2$ gives diagonal entries $\chi_u^2+s^2/(1-u^2)$ and $s^2(1-u^2)$ with zero cross term. Thus [the area ratio](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Corrugation.lean#L48) is

$$
B_\omega(r)=\frac A{4\pi a^2}=\frac12\int_{-1}^1 s\sqrt{s^2+(1-u^2)\chi_u^2}\,du .
\tag{114}
$$

Without deformation $B_0(r)=\sin^2 r$. The two endpoint areas vanish at every frequency. For fixed frequency the integrand in (114) extends continuously to the boundary of the parameter rectangle.

---

### 42.2　Unbounded variation between the same poles

**Theorem 28 (dependence on the sweep).** On one round slice, (84) has no common finite bound over sweeps, even with spherical topology and fixed centers. For $\omega\ge64$,

$$
B_\omega(\pi/2)\ge\frac{\omega}{32},\qquad E_\omega\ge 2M\frac{\omega}{32}>E_0=2M .
\tag{115}
$$

**Proof.** At mid-sweep $s\ge1/2$. The integrand in (114) is at least $\omega\sqrt{1-u^2}|\cos(\omega u)|/4$ and hence at least $\omega(\cos^2(\omega u)-u^2)/4$. The integral of the parenthesis is

$$
\frac13+\frac{\sin(2\omega)}{2\omega}\ge\frac14 .
$$

Include the prefactor in (114). The partition consisting of the two endpoints and the middle leaf then gives [the lower bound on the total](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Width.lean#L66) by (112).

![Figure 12　Two sweeps in the same round space. Polar angle against height on the left and normalized area along each sweep on the right.](figures/sweep.svg)

*Figure 12　Two sweeps in the same round space. Polar angle against height on the left and normalized area along each sweep on the right.*

Changing the shapes of the leaves differs from relabeling a sweep. Finite individual surface readings do not ensure a finite supremum over all sweeps.

---

### 42.3　How much does minimization remove?

Consider sweeps by spheres starting and ending at zero area. Require that the class contain the round sweep and that every sweep contain at least one leaf of area at least $4\pi a^2$. This test uses only geometry.

**Proposition 29 (minimization for a sweep class).** Over a class passing the area test, the minimum total variation of (112) satisfies

$$
E_*=\frac{a(1+v^2)}G=\frac{a i}{G S_v}.
\tag{116}
$$

**Proof.** At the specified leaf the mass is at least $M$. The three-point partition bounds each variation below by $2M$. The round sweep attains it by (90). Finally apply (91). This is a [sufficient area criterion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L25).

Take the paths in (113) with $\omega=0$ and all $\omega\ge64$. Equation (115) directly verifies [the test for every sweep](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L46). The infimum in this class is finite and attained, while the supremum is infinite. Its [particle forecast](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) remains (94).

### 42.4　Limits of the example

The area test is not imposed on arbitrary spaces. Equation (116) neither establishes the required sweep class on every topology nor identifies sweep minimization with optimization over reference isometric embeddings [33].

Different paths can use different normal frames. Normal boosts leave the patch response invariant. Replacing the surface can change both the area and which sectional curvatures are sampled. These choices have different consequences.

---

## 43　Two experiments for quantum rates

Replacing an operator rate with its mean in (56) can discard fluctuations. Distinguish a rate acting within the same preparation from a multiplier supplied by an independent copy. Both experiments can conserve the sum while their components differ substantially.

### 43.1　A rate acting on the same score

Let $X$ act real-linearly on scores. At gain $\lambda$ constrain the control arm to the graph. One implementation for a self-adjoint rate $V$ uses [the Jordan product](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L34).

$$
W_\lambda=\{(A,\lambda XA)\},\qquad X A=(VA+AV)/2.
\tag{117}
$$

Apply the two optimizations of (55) with $W_\lambda$ as template set. A closed graph in a Hilbert realization is the fixed space of orthogonal reflection in it. For the general case, taking the suprema and infima over the original graph still gives the split.

**Theorem 30 (graph conservation).** Under the slice condition the sums agree for arbitrary choices of rate operators and gains. In particular, two [unitary transformations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L41) can use noncommuting rate operators.

**Proof.** The residual translation argument in Theorem 15 works for every additive subgroup. Equation (62) gives slice independence. Take a dense linear realization $j$ with $Q(A)=\|jA\|^2$ and $L(A)=\langle d,jA\rangle$, so $I=\|d\|^2/2$. Completing squares yields

$$
O_\lambda=\frac12\inf_A\left\{\|d-jA\|^2+\lambda^2\|j(XA)\|^2\right\}.
\tag{118}
$$

---

### 43.2　Which second moment is recovered?

Suppose a bounded operator $T$ satisfies $TjA=j(XA)$. This requires a well-defined action after quotienting out zero-cost scores. Write $M_T=\|Td\|^2/2$ and $q_T(\lambda)=O_\lambda/\lambda^2$.

**Theorem 31 (finite-resolution bound).** For $\lambda\ne0$,

$$
\frac{M_T}{1+\lambda^2\|T\|^2}\le q_T(\lambda)\le M_T,\qquad \lim_{\lambda\to0}q_T(\lambda)=M_T .
\tag{119}
$$

**Proof.** Approximate $d$ by the dense image in (118) for the upper bound. The triangle and two-term Cauchy inequalities give

$$
\lambda^2\|Td\|^2\le(1+\lambda^2\|T\|^2)\big(\|d-jA\|^2+\lambda^2\|j(XA)\|^2\big).
$$

Taking the infimum gives the lower bound. This moment weights the rate by the preparation contrast vector $d$.

### 43.3　Without a uniform operator norm

Suppose $d=jb$ and there is a vector $h$ satisfying $\langle jXb,jXA\rangle=\langle h,jA\rangle$ for all scores in the domain. Put $M=\|jXb\|^2/2$. A second pair of [finite-gain bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L35) is

$$
M-\lambda^2\|h\|^2/2\le q_X(\lambda)\le M .
\tag{120}
$$

Take $A=b$ for the upper bound. For the lower bound the right side of the next identity is a sum of nonnegative terms.

$$
\|d-jA\|^2+\lambda^2\|jXA\|^2-2\lambda^2M+\lambda^4\|h\|^2
$$

$$
=\|d-jA-\lambda^2h\|^2+\lambda^2\|jXb-jXA\|^2 .
$$

The [domain condition](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L25) need not hold for an arbitrary unbounded rate.

---

### 43.4　Surface response weighted by contrast

First keep the area radius classical. Extend the calibration of (70) by an independent test. Let the response to two Hilbert inputs be $F(0,0)+B(u,v)$ with $B$ symmetric bilinear. Match equal inputs to the scalar calibration,

$$
F(0,0)+B(w,w)=F(\|w\|/\|d\|,\|w\|/\|d\|).
$$

For $i=I>0$, [polarization](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Polarization.lean#L49) by sums and differences gives uniquely

$$
B(u,v)=\frac R{2G}\frac{\langle u,v\rangle}{\|d\|^2}.
$$

Let $T,W$ act in the temporal and spatial channels. Take $u=Td+Wd,\ v=Td-Wd$. The cross terms cancel, so

$$
m_d=\frac R{2G}\left(1+\frac{M_T-M_W}{i}\right)=\lim_{\lambda\to0}\widehat m_\lambda .
\tag{121}
$$

In $\widehat m_\lambda$ replace the two limiting moments by the observable statistics $q_T,q_W$ from (119). With $b=R\lambda^2/(2Gi)$, subtraction of the two pairs of bounds gives [the deterministic interval](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumSurface.lean#L43).

$$
\widehat m_\lambda-b\|W\|^2 q_W\le m_d\le\widehat m_\lambda+b\|T\|^2 q_T .
\tag{122}
$$

The interval covers bias due to finite gain. Sampling error requires separate analysis. A rate can annihilate a contrast in the cost space even when the rate has a substantial second moment in the original state.

---

### 43.5　An independent copy and a qubit blind spot

Use a separate rate sample $V$ and multiply only the control score by it. Put $m=\mathbb E(V^2)$. The quadratic cost admits the [factorization](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Independent.lean#L24)

$$
\mathbb E\, Q(VB)=mQ(B).
$$

In this experiment the signal-arm gain is unchanged. The control cost is equivalent to changing the gain to $\sqrt m\,\lambda$. Independent optimization of the two components gives

$$
S_\lambda=\frac I{1+\lambda^2m},\qquad O_\lambda=I-S_\lambda,\qquad m=\frac{i/S_\lambda-1}{\lambda^2}.
\tag{123}
$$

The last equality requires $\lambda\ne0$ and a transported $i=I>0$. Even when $V$ has zero mean this detector can register fluctuations.

**Proposition 32 (qubit counterexample).** Prepare the two eigenstates of Pauli $Z$ and use rate $X$. Since $XZ+ZX=0$, the same-sample graph contains the perfect template $(Z,0)$. Its residual gain vanishes. The independent copy instead measures $X^2=1$.

![Figure 13　Both sums are one half. At unit gain the two symmetric readings are one half and one quarter.](figures/spinrate.svg)

*Figure 13　Both sums are one half. At unit gain the two symmetric readings are one half and one quarter.*

The difference is verified with [explicit complex matrices](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Contrast.lean#L89).

---

### 43.6　Ordering when the radius fluctuates

Take a positive radius observable $B^*B$. Specify the filter $B$ itself in the calibration. Apply it before measuring rates. For a normalized state $\omega$ write

$$
b=\omega(B^*B)>0,\qquad m(V)=\frac{\omega((VB)^*(VB))}{b}\ge0 .
\tag{124}
$$

This second moment supplies the independent control cost. Prepare the quantum control separately from the signal to obtain the factorization used in (123). Independence is an experimental condition. Isolation alone does not give it.

**Theorem 33 (radius-first calibration).** Use the symmetric product for the mixed null term. For self-adjoint temporal and spatial rates $U,V$, calibration by (124) gives

$$
\frac b{2G}[1+m(U)-m(V)]=\frac{\omega(B^*(1+U^2-V^2)B)}{2G}.
\tag{125}
$$

**Proof.** Even when $UV\ne VU$, the mean of $(U+V)(U-V)$ and its reverse is $U^2-V^2$. Theorem 18 fixes the offset and coefficient. The two moments [are recovered exactly](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumProbe.lean#L67) from the symmetric gains on independent copies.

### 43.7　Order can affect the result

Take $\rho=(1+Z/2)/2$, $B=2+Z$ and $V=X$. The numerator of (124) is $7$. Reversing the order gives $\mathrm{tr}(\rho X B^2 X)=3$. [The two values](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ordering.lean#L32) differ by four. This observable consequence prevents any claim that conservation of the sum uniquely selects a quantum ordering.

---

### 43.8　Six operators and the static implication

Represent the two directional rates by self-adjoint triples $Y,Z$. Measure the dimensionless intrinsic curvature $\hat k$ separately. On the three basis axes of (79) use the symmetrized moments of (124) and take a linear expectation of the intrinsic term. No joint spectrum of the six entries is required.

$$
\mathcal Q(Y)=Y_0^2-Y_1^2-Y_2^2,\qquad \bar k=\omega(B^*\hat kB)/b .
$$

Write $s,c$ for the two triples of symmetric readings at the same nonzero gain. Decoding componentwise by (81) and (123) yields [the ordered moment formula](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102).

$$
m=\frac b{2G}\left[\bar k+\frac{d_i(s)-d_i(c)}{\lambda^2}\right]=\frac{\omega\big(B^*(\hat k+\mathcal Q(Y)-\mathcal Q(Z))B\big)}{2G}.
\tag{126}
$$

Denote the bracket by $\Xi$. This gives [the scale relation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93)

$$
m_t-\frac{b_t}{b_r}m_r=\frac{b_t}{2G}(\Xi_t-\Xi_r).
$$

**Theorem 34 (quantum static implication).** In a common history algebra let directional length observables separate spatial records. Use fixed functions of the record for the filter, intrinsic and spatial settings. The time branch depends on the record and its derivative and vanishes at zero derivative. If each length observable is fixed and the slice condition holds, (126) is constant at each location. Ordered variations and their infimum over a fixed class are constant too.

**Proof.** Separation fixes the record. Its derivative vanishes. Reference transport fixes all six [raw statistics](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56). Apply (126), then [aggregate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75).

Fixed mean lengths can hide changes in higher moments. Noncommuting filters also require an order. The theorem imposes rigidity on the observables themselves, which is stronger than constancy of selected macroscopic averages.

---

## 44　A physical starting point for conservation

Equation (61) is an approximation criterion. Theorem 17 relates it closely to a universal conservation claim. Can the argument start with a physical question involving no prediction, loss or energy? It suffices to ask which preparations a slice can distinguish.

### 44.1　Identifiability of history states

Use a history algebra $\mathfrak A$ including observables of interactions and gravity, a slice algebra $\mathfrak B$ and a unital star homomorphism $j$. The letters $X$ and $B$ range over their respective self-adjoint parts.

**Physical hypothesis.** On every complete slice of an isolated system, two history states indistinguishable by all bounded slice experiments are indistinguishable by all bounded history experiments. For states $p,q$, write

$$
[\,\forall B,\ p(jB)=q(jB)\,]\quad\Longrightarrow\quad[\,\forall X,\ p(X)=q(X)\,].
\tag{127}
$$

Complete data are thus required to determine the probability law of the history. Correlations count among the tests. Pointwise means alone generally do not suffice. The hypothesis imposes no common group of transformations between times.

**Theorem 35 (bounded algebras).** For a unital $C^*$ algebra with its full state space, (127) is equivalent to A, B and C in Theorem 17. Moreover, for every $X$ and $\delta>0$ there is a single $B$ satisfying

$$
p((X-jB)^2)<\delta\qquad\text{for every state }p.
\tag{128}
$$

In (66) the approximating score can depend on the state. Equation (128) reverses the quantifiers. We prove this [stronger conclusion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) below.

The history algebra must be specified independently. Defining histories to contain only slice-accessible data would make (127) impossible to falsify. One can include correlation measurements at separated times in the original list of experiments.

---

### 44.2　Bounded readings on spaces of arbitrary size

In the real vector space $V=\mathfrak A_{\mathrm{sa}}$, let $e$ denote the unit. Define a positive cone $C$. For every state $p$ and filter $Z$ require $p(Z^*XZ)\ge0$ for membership $X\in C$. Define a two-sided bound

$$
W(X,s)\quad\Longleftrightarrow\quad se+X\in C,\quad se-X\in C .
\tag{129}
$$

Each self-adjoint reading needs some finite bound. In a unital $C^*$ algebra use $s=\|X\|$. Continuous functional calculus expresses both $se\pm X$ as positive squares $Y^*Y$. Filtering preserves positivity. Lean [uses functional calculus directly](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L18).

Bounded functions can probe unbounded fields. Reconstructing an unbounded operator still needs spectral and domain information. Equation (129) places no finiteness condition on spatial volume, shell count or total energy.

If $s>0$ and (129) holds, filter by $se-X$ and $se+X$ respectively. Since $X$ commutes with its own polynomials, the sum of the two nonnegative readings gives

$$
0\le p\big((se-X)(se+X)(se-X)+(se+X)(se-X)(se+X)\big)
$$

$$
=2s\,[s^2-p(X^2)] .
$$

From $p((X-p(X)e)^2)\ge0$ we obtain [a uniform bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L17) and [the variance bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L57)

$$
p(X)^2\le p(X^2)\le s^2 .
\tag{130}
$$

The argument does not require a trace state and holds for noncommuting observables.

Quantifying over all filters makes the test stable under further filtering. The identity filter gives ordinary positivity of expectations. An experiment allowing only one prescribed filter need not support this cone extension argument.

---

### 44.3　One pair witnessing a failure of approximation

**Theorem 36 (minimax witness).** Suppose every self-adjoint reading admits a finite bound in (129). For fixed $X$ and $r>0$ the following three statements [are equivalent](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62).

$$
\forall B,\ \exists p:\quad p((X-jB)^2)\ge r^2 .
\tag{131}
$$

$$
\exists p,q:\quad p(jB)=q(jB)\ \ (\forall B),\qquad p(X)-q(X)=2r .
\tag{132}
$$

$$
\exists m,\ \forall B:\quad m((X-jB)^2)\ge r^2 .
\tag{133}
$$

**Proof.** Assume (131). Set $U=j(\mathfrak B_{\mathrm{sa}})$. For $u\in U$, (130) implies that $W(X-u,s)$ requires $s\ge r$. Otherwise enlarging the bound to a positive number below $r$ still contradicts (131).

In $V\times V$ write $D=(e,e)$ and $J(y)=(y,-y)$. Enlarge $C\times C$ to the cone

$$
K=C\times C+\{J(u)+t[J(X)+rD]:u\in U,\ t\in\mathbb R\}.
\tag{134}
$$

If $cD\in K$, use the negative of the subspace vector to write $(c+tr)e\pm(tX-u)\in C$. Addition gives $c+tr\ge0$. If $c<0$, necessarily $t>0$. Dividing by $t$ gives $W(X-u/t,r+c/t)$, contradicting the previous paragraph.

Thus $cD\mapsto c$ is positive on the diagonal line. Boundedness puts every pair in $K$ after a sufficiently large common shift. The Riesz positive extension theorem [35] gives a positive linear functional $f$ with $f(D)=1$.

The enlarged cone may contain entire lines. Every positive functional must vanish along them. These equalities will split one functional into two normalized states that agree on the slice.

---

### 44.4　From positive extension to an observable loss

The subspace in (134) contains the negatives of its vectors, so $f$ vanishes on it. Set

$$
p(y)=2f(0,y),\quad q(y)=2f(y,0),\qquad p(X)-q(X)=2r .
\tag{135}
$$

Both states are normalized since $e\in U$. Positivity and projection to the self-adjoint part let them [extend to the algebra](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PairStates.lean#L20). They agree on $U$, proving (132).

Put $m=(p+q)/2$ and $Y=X-jB$. By (130) and the two-square inequality,

$$
m(Y^2)\ge\frac{p(Y)^2+q(Y)^2}{2}\ge\frac{(p(Y)-q(Y))^2}{4}=r^2 .
$$

This gives (133), which implies (131) immediately and completes the proof of Theorem 36.

**Proof of Theorem 35.** If (128) fails, set $r=\sqrt\delta$. Equation (131) produces a pair violating (127). Conversely, if (127) fails, order the states to obtain a positive gap. Equation (133) contradicts (66). Apply Theorem 17.

**A measurable witness.** Assume $W(X,L)$ with $L>0$. The pair in (132) has zero label signal on the slice. In the full experiment use the score $rX/L^2$. Equations (53) and (130) give

$$
I_{\mathrm{history}}\ge\frac{r^2}{2L^2},\qquad I_{\mathrm{slice}}=0 .
\tag{136}
$$

This [lower bound on loss](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visible.lean#L58) holds for arbitrary choices of the two rates.

**Sharpness.** Take two outcomes with readings $L,-L$. Each preparation is concentrated on one outcome. Only constants are accessible on the slice. Then $r=L$, the full gain is $1/2$ and (136) is attained.

---

### 44.5　Checking identifiability from local evolution

Equation (127) contains none of the quantities whose conservation is at issue. Theorem 35 shows that in these algebras it is as strong as the universal claim. It therefore needs an independent dynamical justification.

**Proposition 37 (staged propagation).** Consider history observables $X_{n,i}$. The stage index $n=0,1,\ldots$ can enumerate both past and future relative to a slice. Every initial observable comes from the slice. For each output at the next stage suppose finitely many inputs and a fixed function suffice, for all states, to give

$$
p(X_{n+1,i})=F_{n,i}\big(p(X_{n,k_1}),\ldots,p(X_{n,k_m})\big).
\tag{137}
$$

Suppose further that each history reading $X$ is recovered in expectation by one sequence independent of the state,

$$
\lim_{j\to\infty}p(X_{n_j,i_j})=p(X)\qquad\text{for every state }p .
\tag{138}
$$

Then (127) holds. In the setting of Theorem 35, conservation for all preparations follows.

**Proof.** The states agree initially. Equation (137) [propagates](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L38) their agreement by induction. Uniqueness of the limit in (138) gives [identifiability](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L52). Apply Theorem 35.

The updates can change at every stage. Inputs may include correlations of arbitrary order. The criterion applies to models with local propagation or a convergent truncation scheme. Closing an approximate system on finitely many moments need not give (138).

If only a subset of states is available, the witnesses of Theorem 36 may be inaccessible. One can instead test (61) for each pair.

In finite dimensions a self-adjoint matrix basis turns each prescribed unitary step into a linear update of expectations, including joint observables. The matrix may change from step to step, and inverse steps can propagate backwards.

---

### 44.6　From history states to totals including gravity

**Theorem 38 (starting from identifiability).** Suppose physical histories are described by a unital $C^*$ algebra and its states. Assume (127) on every comparison slice. Choose two history states $p,q$ that differ on a self-adjoint reading. At arbitrary times and rate settings,

$$
S_{x,t}+O_{x,t}=S_{y,u}+O_{y,u}=i>0 .
\tag{139}
$$

With the local calibration and scan rules of Sections 38–39, the classical geometry obeys the static and moving conclusions of (86)–(88) as applicable. With the independent geometry copy, positive filter weights and nonzero detector gain of Sections 43.6–43.8, the quantum readings obey (126) and the two conclusions following it.

**Proof.** Theorems 35 and 15 give equality in (139). Take a separating score $X$ with a positive bound $L$. Use the trial score of the first part of (136) with $r$ equal to half the expectation gap. This gives strictly positive [gain](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Anchor.lean#L23). Identical states give zero.

For classical geometry the two calibrations need only pass the same independent tests. Equation (128) applies in the pooled state, and (139) supplies the denominator for inversion. Theorem 23 gives [the static result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46) and [the dynamic bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56).

The quantum branch keeps the filter order. Invert the independent-copy moments with the same reference and apply Theorem 34 for [the static total](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75) and [the moving correction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L87).

The label preparations supply a positive reference. It ensures neither strictly positive mass nor a finite global total.

**Logical check.** Changing the gravitational calibration or the rule for combining segments can leave (139) fixed while changing energy. The inference uses identifiability, geometry and calibration jointly.

---

## 45　A scale law at fixed shape

Section 41 shows how a volume rate can miss shear. We now give an exact law when the shape is preserved. The reference space may have nonuniform sectional curvature and the leaves need not be round.

### 45.1　From rod rates to two geometric coefficients

Fix spatial labels and normal proper time $\tau$. Give the reference metric $h_0$ length units and take the scale factor $a$ to be dimensionless. The physical radius of Section 40 is now the reference radius times $a$.

$$
h_\tau=a(\tau)^2h_0,\quad a>0,\quad v=\frac{da}{d\tau},\quad R=aR_0,\quad R\,\partial_\tau\log(a\ell_0)=R_0v .
\tag{140}
$$

On a fixed leaf the normalized area measure is unchanged. Gaussian curvature is divided by $a^2$ and the outward shape operator by $a$, keeping the dimensionless $k,Z$ fixed. Each tangential rod in (140) has the same [temporal rate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L22), giving $Y=R_0 v\,\mathbf 1$.

With $\langle\cdot\rangle_0$ denoting the reference area average, (82) gives two time-independent coefficients

$$
A=\frac{R_0}{2G}\langle k-\det Z\rangle_0,\qquad B=\frac{R_0^3}{2G},\qquad m=a(A+v^2 B).
\tag{141}
$$

Here $A,B$ vary over the leaves. The first term contains the reference geometry. The second comes from the rate. Equation (141) can be [measured independently](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L73) using the earlier reference and six current symmetric gains.

This kinematic condition restricts the deformation. A prescribed $a(\tau)$ and matter model need not jointly solve the gravitational equations.

---

### 45.2　Scaling with a fluctuating radius

Keep the order of Section 43.6. To avoid confusion with the coefficients in (141), write $F$ for the reference filter and $L=F^*F$ for the radius operator. Hold the intrinsic operator and spatial triple fixed. Extend the measurement rule of (140) by

$$
F_a=\sqrt a\,F,\quad F_a^*F_a=aL,\qquad Y=(vL,0,0),\quad \mathcal Q(Y)=v^2L^2 .
\tag{142}
$$

This specifies the scaling experiment. Scaling of the mean radius alone cannot guarantee (142). Assume the same independent geometry state $\omega$ satisfies $\omega(L)>0$. Then $b_a=a\,\omega(L)$, and (126) yields

$$
A=\frac{\omega(F^*(\hat k-\mathcal Q(Z))F)}{2G},\qquad B=\frac{\omega((LF)^*(LF))}{2G}\ge0 .
\tag{143}
$$

**Derivation.** Pull one square-root factor out of each side of the expectation. Linearity and (142) give

$$
\omega(F_a^*(\hat k+\mathcal Q(Y)-\mathcal Q(Z))F_a)
$$

$$
=a\left[\omega(F^*(\hat k-\mathcal Q(Z))F)+v^2\omega(F^*L^2F)\right].
$$

Thus $m=a(A+v^2B)$ once again. The calculation never moves $F$ past $L$ or a directional observable. The six independent-copy gains of (123) [recover this value](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledQuantum.lean#L88).

Taking a scalar filter $F=\sqrt{R_0}\,\mathbf 1$ and area averaging as the state gives (141). In general $B$ can differ from $\omega(L)^3/(2G)$.

Reversing the filter order replaces $LF$ in (143) by $FL$. Two experiments can have the same powers of the scale factor yet predict different coefficients.

---

### 45.3　One scaling law for both experiments

Fix a family of comoving sweeps. Use zero coefficients at regular zero ends. Denote the two profiles in (141) or (143) by $A_\sigma,B_\sigma$. For real $q$ define

$$
H_\sigma(q)=\mathrm{Var}_\sigma(A_\sigma+qB_\sigma),\qquad H(q)=\inf_\sigma H_\sigma(q).
\tag{144}
$$

**Theorem 39 (homothetic scaling).** Under the preparation and calibration conditions of Theorem 38, use the geometry in (140) or (142) as appropriate. Then

$$
E_\sigma(\tau)=a(\tau)H_\sigma(v^2),\qquad E_*(\tau)=a(\tau)H(v^2).
\tag{145}
$$

**Proof.** For every finite partition, first express the calibrated masses in terms of six gains. Equation (141) or (143) factors the constant $a>0$ out of each absolute value. Take the supremum, then the infimum. [Classical](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) and [quantum](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) proofs both derive the reference from identifiability.

At equal absolute speeds $a_rE_*(t)=a_tE_*(r)$, even between expansion and contraction. With every direction fixed, $v=0$ and $a$ is constant. Equation (145) then gives static conservation.

Combine two inputs on a fixed sweep. The triangle inequality shows that $H_\sigma$ [is convex](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L46). An infimum need not preserve convexity. With $D=\sup_\sigma\mathrm{Var}_\sigma B_\sigma$ we still have [two-sided control](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L59)

$$
H(p)\le H(q)+|p-q|D,\qquad H(q)\le H(p)+|p-q|D .
\tag{146}
$$

These inequalities hold in the extended nonnegative reals with zero times infinity defined as zero.

![Figure 14　Example following (147). Left, three normalized profiles. Right, interpolating endpoint totals (dashed) misses the true variation.](figures/profiles.svg)

*Figure 14　Example following (147). Left, three normalized profiles. Right, interpolating endpoint totals (dashed) misses the true variation.*

---

### 45.4　Predicting a third observation from two earlier ones

The function $H$ in (145) depends on the whole space. Two totals generally do not determine it. Keeping the labeled profiles instead gives a direct test at a third event.

**Proposition 40 (two calibrations).** Measure the complete profiles $m_1,m_2$ on the same templates. Suppose the scales $a_j$ and $q_j=v_j^2$ are known, with $q_1\ne q_2$. Given the third scale and squared speed,

$$
m_3=\frac{a_3}{q_2-q_1}\left[(q_2-q_3)\frac{m_1}{a_1}+(q_3-q_1)\frac{m_2}{a_2}\right].
\tag{147}
$$

**Proof.** Each surface satisfies $m_j/a_j=A+q_jB$. Substitute the first two values in (147). The normalized weights sum to one and their weighted squared speed equals $q_3$. Apply the original variation and selection rules to this predicted profile for the third [global result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ReadScale.lean#L55).

The forecast does not use the third symmetric gains or require all three masses as inputs. Fresh gains and the same reference give an independent check. A disagreement indicates a failure of at least one condition, such as changed leaf labels or additional shear.

**Two limits.** Use (147) before taking absolute values and suprema. Small $|q_2-q_1|$ can amplify experimental error in interpolation or extrapolation. The formula does not predict speed from initial data. For that, dynamical inputs such as those of Section 40.1 are still needed.

For example take squared speeds zero and one with three-point coefficients $A=(0,-1,2)$ and $B=(0,2,1)$. The normalized variations are four and three. At squared speed one half, interpolation gives $(0,0,5/2)$ with variation $5/2$. Averaging the two variations gives $7/2$. This example tests only the profile algebra.

---

### 45.5　At most one exceptional squared speed on an unbounded end

Fix a sweep and suppress its index. Take any two distinct real numbers $p,q$. No finiteness of the total is assumed.

**Theorem 41 (two finite visits).** On a single sweep in (144),

$$
H_\sigma(p),H_\sigma(q)<\infty\quad\Longleftrightarrow\quad\mathrm{Var}\,A,\mathrm{Var}\,B<\infty .
\tag{148}
$$

**Proof.** For a real constant $c$ the partition definition gives [homogeneity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L21) and [the triangle inequality](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L98)

$$
\mathrm{Var}(cf)=|c|\,\mathrm{Var}(f),\qquad \mathrm{Var}(f+g)\le\mathrm{Var}(f)+\mathrm{Var}(g).
$$

Given two finite values, subtract the normalized profiles. This gives finite variation of $(p-q)B$. Since $p\ne q$, the profile $B$ has finite variation. Subtraction then gives the same for $A$. The converse is immediate and gives finiteness at every finite input.

If the reference areal radius is unbounded on the sweep, $B$ in (141) is unbounded. Comparing with one fixed point shows that [its total variation is infinite](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L32). Hence

$$
E_\sigma(t),E_\sigma(u)<\infty\quad\Longrightarrow\quad v_t^2=v_u^2 .
\tag{149}
$$

Both scale factors must be strictly positive. One squared speed might cancel two unbounded terms. Existence of such a value is not guaranteed. Finiteness along different sweeps cannot replace finiteness along the same one in (149).

Convergence at spatial infinity carries extra geometric information that transport of a single reference cannot supply.

**Example.** For reference curvature minus one, use spheres of radius $r=\sinh\chi$. The temporal rate is $rv$ and the squared outward rate is $1+r^2$. Thus $m=a(v^2-1)r^3/(2G)$. At $v^2=1$ the two terms cancel everywhere. Otherwise the truncated variation grows cubically.

---

## 46　Continuous volume sweeps in round space

The area test of Section 42.3 can follow from continuous change in enclosed volume. We give a direct argument sharp at half volume, without requiring the full spherical isoperimetric inequality [36].

### 46.1　An area bound from random geodesics

On the round three-sphere of radius $a$, a smooth region occupies volume fraction $z$ and has boundary area $A$. Draw $P,Q$ independently from normalized volume. Their distance is $a\theta$. The polar volume element gives angle density $2\sin^2\theta/\pi$.

At a given angle the initial tangent is uniform on the unit two-sphere. At each fixed fraction of the shortest arc the position and tangent remain jointly uniform. Orthogonal rotations act transitively on ordered orthonormal two-frames and commute with great-circle transport. Antipodal pairs form a null set.

The mean angle and the mean absolute projection of a unit tangent on a fixed direction are respectively

$$
\frac2\pi\int_0^\pi\theta\sin^2\theta\,d\theta=\frac\pi2,\qquad \frac12\int_{-1}^1|u|\,du=\frac12 .
\tag{150}
$$

For smooth $f$, bound the endpoint difference by integrating the absolute directional derivative over the shortest arc. Average over positions and directions at fixed angle, then apply (150) with volume $V=2\pi^2a^3$ to get

$$
\mathbb E|f(P)-f(Q)|\le\frac{\pi a}{4V}\int|\nabla f|\,dV .
\tag{151}
$$

Smoothness and compactness justify exchanging the integrals.

---

### 46.2　From a boundary to the minimum sweep total

Use signed distance $s$ positive inside, in a tube around the smooth compact boundary. Choose a smooth nondecreasing $\eta$ equal to zero for $s\le-1$ and one for $s\ge1$. For large $n$, take $f_n=\eta(ns)$ and extend constantly on either side.

The endpoints hit the boundary with probability zero. Dominated convergence gives the limit $2z(1-z)$ on the left of (151). The gradient is supported in a tube of width $2/n$. Substitute $u=ns$ and use continuity of parallel surface area at zero [37] to obtain

$$
\int|\nabla f_n|\,dV=\int_{-1}^1\eta'(u)A(u/n)\,du\longrightarrow A .
$$

Here $A(s)$ is the area at signed distance. Substitution in (151) gives

$$
\frac A{4\pi a^2}\ge 4z(1-z).
\tag{152}
$$

**Theorem 42 (selection on a round sky).** Consider sweeps with zero endpoint areas, enclosed volume fraction continuous from zero to one and interior leaves bounding smooth regions. If the class includes a round sweep, then

$$
E_*=\frac{a(1+\dot a^2)}{G}.
\tag{153}
$$

**Proof.** The intermediate value theorem gives a leaf enclosing half the volume. Equation (152) forces its normalized area to be at least one. Apply Proposition 29.

Lean verifies [the angular constant](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L23), [the directional mean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L36) and [the area implication and minimization](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79). The next section specifies the geometric data used for the path estimate and limits.

---

### 46.3　Checking the random arc estimate

Measure lengths in units of the sphere radius and write $b=A/(4\pi a^2)$. Let $P_0,Q_0$ be the region indicators at the random endpoints. Their values are zero or one, so

$$
|Q_0-P_0|=P_0+Q_0-2P_0Q_0 .
$$

Both means equal $z$. Independence gives product mean $z^2$. We can therefore [integrate this identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/EndpointLaw.lean#L35). Write $t\in[0,1]$ for the parameter along each arc and $F_n(t)$ for the smooth approximating reading.

Let $A_0(s)$ be normalized parallel area. Let $\nu$ have probability density $\eta'$ and let $r_n$ denote tube widths tending to zero. At every fixed arc parameter, rotation invariance and change of variables give

$$
g_n=\int A_0(r_n u)\,d\nu(u),\qquad \mathbb E|\partial_t F_n(t)|=\frac{\pi}{2}\,\frac12\,\frac2\pi\, g_n.
\tag{154}
$$

The factors are the mean angle, mean absolute projection and ratio of area to volume normalizations. Given this factorization, apply the fundamental theorem of calculus on almost every arc, then [interchange the integrals](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L50) to obtain

$$
\mathbb E|F_n(1)-F_n(0)|\le g_n/2.
$$

Bounded convergence gives the limit $2z(1-z)$ on the left. Area is bounded in a fixed small tube and continuous at zero. Thus $g_n\to b$. This proves (152).

Lean obtains [the area bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80) from endpoint moments, arc derivatives, integrability, (154) and the local convergence data. The spherical rotation measure, tubular coordinates and geometric changes of variables are justified in the text.

The test functions for each fixed tube width are differentiable along almost every arc. Their absolute derivatives are integrable along the arcs and jointly integrable. Endpoint differences are bounded by one. Interchanging the integrals for each width does not require a uniform derivative bound across all widths.

---

## 47　Can an optimized sweep eliminate the shear example?

Theorem 27 fixes a latitude sweep. One could ask whether choosing the least expensive sweep afresh at each visit would make the readings coincide. We now compare the two infima.

Use the same closed solution and spatial markings as in (97)–(108). The class includes the latitude sweep. Each sweep has zero area at both ends. The volume fraction across its smooth interior boundaries varies continuously from zero to one. Both visits have the intrinsic metric of the unit round three-sphere.

**Theorem 43 (shear after optimization).** With the calibration in (80), (84) and (85), every such class satisfies

$$
1+\tfrac54\epsilon^2\le GE_*(0)\le 1+9\epsilon^2,\qquad GE_*(\pi)=1+\epsilon^2.
\tag{155}
$$

Even the entire relative volume history at every point, combined with a conserved tag, the current spatial metric, volume scale and rate, fails to determine both totals. Every forecast $\widehat E$ on those inputs satisfies

$$
\max\{|E_*(0)-\widehat E(0)|,|E_*(\pi)-\widehat E(\pi)|\}\ge\frac{\epsilon^2}{8G}.
\tag{156}
$$

**Proof strategy.** Section 46 forces every sweep through a sufficiently large separator. At the second visit all sectional curvatures have a strong enough lower bound. At the first, some directions have low curvature. A pointwise minimum loses too much. We compress the same surface slightly and use the area estimate again.

The comparison changes only an auxiliary geometry. It needs no third physical visit or minimizing path.

---

### 47.1　The two visits on an arbitrary tangent plane

Use polar height $x=\cos\chi$ on the unit three-sphere. Choose orthonormal surface tangents $e_1,e_2$ and spatial unit normal $\nu$. Put $u=e_1(x)$, $v=e_2(x)$ and $n=\nu(x)$. Resolve the polar unit vector of the ambient four-space along the position and these three directions. Then

$$
x^2+u^2+v^2+n^2=1 .
$$

Use $k=1,-1$ for $t=0,\pi$ respectively. This sign only labels the visits. Differentiating (98) gives angular rate $\beta=\epsilon p$ and radial rate $\alpha=\epsilon[p-3k(1-x^2)]$, where $p=2+k(1-x^2)$.

Since $dx=-\sin\chi\,d\chi$, the spatial rate tensor and its tangential determinant are

$$
T=\epsilon(p h-3k\,dx\otimes dx),\qquad \det T_\parallel=\epsilon^2p\,[p-3k(u^2+v^2)].
\tag{157}
$$

Here $h$ is the unit round metric. Write $\eta=\epsilon^2$. The Gauss equation adds the determinant in (157) to spatial sectional curvature one. With $\mathcal K_\pm=1+\eta D_\pm$ we get

$$
D_+=(3-x^2)(2x^2+3n^2),\qquad D_-=(1+x^2)(1+x^2+3u^2+3v^2).
\tag{158}
$$

Consequently we have [the bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L49)

$$
D_+\ge4x^2+6n^2,\qquad D_-\ge1 .
\tag{159}
$$

On the equator the first quantity can vanish for a tangent plane containing the polar direction. The minimum curvature alone cannot prove (155).

The radial eigenvalue is the logarithmic derivative of the radial length coefficient. Both transverse eigenvalues are the logarithmic derivative of the angular radius. Multiplying the radial projector by their difference gives the second term of (157). This expression stays smooth at both poles, where no preferred radial direction exists.

---

### 47.2　Controlling area and volume by polar compression

In the ambient Euclidean four-space let $L$ multiply only the polar coordinate by $\sqrt{1-d}$. At a unit position vector $P$ set

$$
d=\tfrac{13}{5}\eta,\quad H=|LP|^2=1-dx^2,\quad \Psi(P)=\frac{LP}{\sqrt H}.
\tag{160}
$$

Since $0<\epsilon\le 1/200$, we have $0<d<1/1000$. Applying the inverse linear map and normalizing gives an inverse, hence a diffeomorphism of the whole sphere.

**Area and volume elements.** For a tangent vector $e_i$ let $a_i=e_i(x)$. Project $Le_i$ perpendicular to $LP$ and divide by $\sqrt H$. In any orthonormal frame $\langle LP,Le_i\rangle=-d\,x a_i$ gives

$$
\langle d\Psi(e_i),d\Psi(e_j)\rangle=\frac{\delta_{ij}}H-\frac{d\,a_i a_j}{H^2}.
\tag{161}
$$

Use two tangent vectors for surface area and three for volume. The positive square roots of the two Gram determinants give the factors. The unit-vector identity preceding (157) reduces them to

$$
J=\frac{\sqrt{1-d+dn^2}}{H^{3/2}},\qquad W=\frac{\sqrt{1-d}}{H^2}\ge1-d.
\tag{162}
$$

The volume bound follows from $0<H\le1$ and $\sqrt{1-d}\ge1-d$. Lean checks both determinant expansions and [the volume bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L62).

For two tangents the matrix is a multiple of the identity with a rank-one correction. Its determinant is $H^{-3}[H-d(u^2+v^2)]$. Including the normal gives the three-dimensional determinant $H^{-4}[H-d(u^2+v^2+n^2)]$. These are precisely the squares of (162).

---

### 47.3　Pointwise comparison of curvature with area change

Set $z=d\,x^2$, so $0\le z\le1/1000$. The following elementary inequalities leave room for a strict comparison

$$
(1-z)^{-3/2}\le 1+\frac{20}{13}z,\qquad \sqrt{1-d+dn^2}\le1-\frac d2(1-n^2).
\tag{163}
$$

**Verification.** Square the first inequality and clear the positive denominator. With $(1-z)^3\ge1-3z$ we obtain

$$
\left(1+\frac{20}{13}z\right)^2(1-z)^3\ge\left(1+\frac{40}{13}z\right)(1-3z)
$$

$$
=1+\frac{z(1-120z)}{13}\ge1.
$$

The second bound is the tangent to the square root at one. Its right side is at most one. Substitution into (162) yields

$$
J\le1-\tfrac{13}{10}\eta+\tfrac{13}{10}\eta n^2+4\eta x^2.
$$

The compression in (160) matches the height term in (159) and leaves a margin in the normal term. Thus at every point

$$
\mathcal K_+\ge J+\tfrac{13}{10}\eta,\qquad\mathcal K_-\ge1+\eta .
\tag{164}
$$

One and the same map reduces the area factor where curvature is low at the first visit. To integrate the comparison we still need to control the volume of the deformed region.

Two competing conditions explain the coefficient. Too little compression would leave a constant term below the second visit’s curvature increment. Too much would make the positive height term too large for (159). The rational value meets both conditions and leaves room for the volume error in Section 47.4.

---

### 47.4　From a separator to the energy gap

On any sweep the intermediate value theorem gives a half-volume surface $\Sigma$. Write $b$ for its normalized area, $b'$ for the normalized area after compression, and $z'$ for the transformed volume fraction. The map is bijective. Apply (162) to each side to get

$$
z'\ge(1-d)/2,\qquad 1-z'\ge(1-d)/2.
$$

Apply (152) to the surface and its image. This gives [two lower bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L81)

$$
b\ge1,\qquad b'\ge4z'(1-z')=1-(2z'-1)^2\ge1-d^2 .
\tag{165}
$$

Integrate with $d\mu=dA/(4\pi)$. Since $b'=\int J\,d\mu$ and $d^2\le\eta/20$, equation (164) gives

$$
\int\mathcal K_+\,d\mu\ge b'+\tfrac{13}{10}\eta b\ge1+\tfrac54\eta,\quad \int\mathcal K_-\,d\mu\ge1+\eta .
\tag{166}
$$

Equation (80) gives $2Gm_\pm=\sqrt b\int\mathcal K_\pm\,d\mu$. A partition at the start, this surface and the end makes the total at least twice the mass here. This holds for every sweep and passes to the infimum.

The latitude sweep gives the upper bounds in (102). The second equals the lower bound. This proves (155). Since the specified inputs agree by (98)–(99), the triangle inequality gives (156), [proving Theorem 43](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72).

![Figure 15　Bounds for the first infimum and exact value for the second. The enlarged view shows the guaranteed gap.](figures/minimized.svg)

*Figure 15　Bounds for the first infimum and exact value for the second. The enlarged view shows the guaranteed gap.*

---

### 47.5　Observing the gap through symmetric gains

**Theorem 44 (measurement test).** Use identifiable histories and distinguishable label preparations as in Theorem 38. Transport the same positive reference $i$ to both visits. The spatial sectional curvature at both visits is known to be one. Three temporal gains per patch then reconstruct both totals in (155) under (80) and (84)–(85).

**Proof.** Use the curvature radius of the reference space as the unit of length. On a nondegenerate surface adjust the gain by the reciprocal area radius. Write $A,B,C$ for the two diagonal entries and cross term of the rate tensor on the tangent plane. As in (81), measure

$$
s=\big(S_{(A+B)/2},S_{(A-B)/2},S_C\big),\qquad 1+d_i(s)=1+AB-C^2 .
\tag{167}
$$

The right side is the spacetime sectional curvature from (157). Use the integrals of (166) to recover mass. Set degenerate ends to zero. The reconstructed profiles agree pointwise with the geometric ones. Taking variation and then infima gives

$$
E_*^{\mathrm{obs}}(\pi)=\frac{1+\epsilon^2}{G},\qquad E_*^{\mathrm{obs}}(0)-E_*^{\mathrm{obs}}(\pi)\ge\frac{\epsilon^2}{4G}.
\tag{168}
$$

[The proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) derives the reference from (127) and retains the geometry of Theorem 43. Equation (156) excludes a forecast from volume data alone. Equation (168) uses additional directional readings.

When the spatial sectional curvature is unknown, the intrinsic and outward readings in (82) are still required.

The first infimum is known here only through bounds. Reconstruction means that the required readings over the stated class give the same infimum. This neither produces an optimal sweep nor proves that finitely many stations suffice for exact evaluation.

---

## 48　An exact total from volume change and shear

Section 47 separates two infima but bounds the first only within an interval. We now vary volume speed and shear independently and compute the infima on a family of round slices. The two directional readings needed at the end can be taken at the same point.

### 48.1　Different motions at an identical shape

Use the synchronous coordinates of (97). Allow separate smooth functions $a(t)>0$ and $f(t)$ for scale and shape. Write

$$
W=1+f\sin^2\chi>0,\qquad X=a/W^2,\qquad R=aW\sin\chi .
\tag{169}
$$

At a visit with $f=0$, space is a round three-sphere of radius $\rho=a$. Put $V=\dot a$ and $\Sigma=\rho\dot f$, with dots for normal proper time. The volume determines the first term since $XR^2=a^3\sin^2\chi$. Logarithmic derivatives of radial and angular lengths give

$$
\rho\alpha=V-2\Sigma\sin^2\chi,\qquad
\rho\beta=V+\Sigma\sin^2\chi .
\tag{170}
$$

The two [directional responses](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L49) agree at the poles. Averaging over the three principal directions gives $V$. Cancellation of the second term in the volume is exact to all orders.

Set $V=\tau v$ and $\Sigma=\tau k s$ with $\tau,k\in\{-1,1\}$. We work on

$$
0\le 2s\le v\le 1/100 .
$$

Reversing time orientation changes both signed rates together. The sign $k$ records their relative orientation. Either branch can be used when $s=0$. The range covers both closed examples. Its maximal extent remains open.

---

### 48.2　Mass of an arbitrary cut

On the unit reference sphere put $x=\cos\chi$ and $z=x^2$. Resolve the polar unit vector into components $n$ along the surface normal and $u_1,u_2$ along two orthonormal surface tangents. Thus $z+n^2+u_1^2+u_2^2=1$. Areas below refer to the unit sphere.

Write $P_k=v+ks(1-z)$. By (170) the tangential rate matrix multiplied by $\rho$ is $\tau(P_k\mathbf 1-3ks\,uu^\top)$ with $u=(u_1,u_2)^\top$. Take its [determinant](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L63) and use the Gauss equation. Spacetime sectional curvature multiplied by radius squared is

$$
F_k=1+P_k\big[P_k-3ks(1-z-n^2)\big].
\tag{171}
$$

The sign $\tau$ drops out on squaring. For a reference surface of area $4\pi b$ the physical area radius is $\rho\sqrt b$. Substituting (171) into (80) with $d\mu=dA/(4\pi)$ gives

$$
m_k=\frac{\rho}{2G}\sqrt b\int F_k\,d\mu .
\tag{172}
$$

Here $b$ is the normalized area. The total measure of $d\mu$ is also $b$. Replacing this integral by an average would lose two powers of radius.

We use three geometric conditions. Each sweep starts and ends at zero area. Interior cuts are smooth embedded closed separators. Enclosed volume fraction varies continuously from zero to one. A sweep may double back. Equation (84) takes total variation along it and (85) takes the infimum over a prescribed nonempty class.

The class may contain only sweeps available to certain observers or include all sweeps satisfying the conditions. Specify a common class before comparing events. Changing the admissible class in response to the measurements would mix a change of prescription with the change of the total.

---

### 48.3　The choice between two axes

**Theorem 45 (two speeds on a round slice).** Assume the rates in Section 48.1, calibration (172) and the geometric conditions in Section 48.2. Define

$$
L_+=1+v^2-\tfrac23 vs-\tfrac{16}{15}s^2,\qquad
L_-=1+(v-s)^2 .
\tag{173}
$$

Then $GE_{*,k}/\rho\ge L_k$. Equality on the positive branch holds if the class contains a latitude sweep about an axis perpendicular to the original polar axis. Equality on the negative branch holds for a class containing the original latitude sweep. With both families present,

$$
E_{*,+}=\frac{\rho}{G}L_+,\qquad E_{*,-}=\frac{\rho}{G}L_- .
\tag{174}
$$

This [result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65) exhibits sweeps attaining the infimum. Uniqueness of the minimizer is unnecessary. When $s=0$, both expressions reduce to (153). When $s>0$,

$$
L_+-L_-=\tfrac43vs-\tfrac{31}{15}s^2\ge\tfrac35s^2 .
$$

This [effect of the relative sign](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRates.lean#L67) leaves a binary choice if only the magnitudes of the two rates are given.

**Proof plan.** First bound (172) from below on every surface dividing volume equally. This requires control of area, curvature and the volume bias of an auxiliary map. Then exhibit two perpendicular sweeps attaining the respective bounds. Section 51 gives a measurement procedure that avoids scanning every surface.

---

## 49　Sharp bounds at half volume

### 49.1　Weighting pairs of endpoints

Normalize spatial volume to a probability measure $\nu$. Denote the sides of the cut by $\phi$, equal to $1$ inside and $-1$ outside. We use a half-volume cut, so $\int\phi\,d\nu=0$. Let $P,Q$ be independent uniform points with angular separation $\theta$. For every integer $j\ge0$, give the whole shortest arc the same weight

$$
W_j=1-(P\cdot Q)^{2j}=1-\cos^{2j}\theta .
\tag{175}
$$

Since $0\le W_j\le1$, the smooth cutoffs, dominated convergence and exchange of integrals in Section 46 still apply. At fixed angular distance, rotation invariance makes the point at each fixed fraction of the arc uniform. Conditional on that point, the direction is uniform on the unit two-sphere. Its mean absolute projection is still $1/2$. Replacing $Q$ by $-Q$ preserves the distribution and weight but changes the angle to $\pi-\theta$. Thus

$$
\mathbb E[W_j\theta]=\tfrac\pi2\,\mathbb E W_j .
$$

Integrate a smooth approximation of the inside indicator along the arc. This length moment multiplies the directional bound. The normalized gradient integral in the tube still tends to $2b/\pi$. The [weighted endpoint inequality](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeightedArc.lean#L68) follows,

$$
\mathbb E\!\left[W_j\left|\frac{\phi(P)-\phi(Q)}2\right|\right]
\le\frac b2\,\mathbb E W_j .
\tag{176}
$$

The weight is constant along each arc. Reweighting the endpoint pairs leaves the spatial metric unchanged.

---

### 49.2　What excess area controls

**Theorem 46 (height moments of a separator).** Consider a smooth half-volume separator with normalized area $b$. Choose any polar axis and let $z$ be squared height along it. Then

$$
\left|\int\phi\,z^j\,d\nu\right|\le\sqrt{b-1}\qquad(j=0,1,\ldots).
\tag{177}
$$

**Proof.** Equation (152) gives $b\ge1$. The absolute value in (176) is $(1-\phi(P)\phi(Q))/2$ by the sign convention. The endpoints are independent and the sign has zero mean. Expand and rearrange to get

$$
\mathbb E[\phi(P)\phi(Q)(P\cdot Q)^{2j}]
\le (b-1)\mathbb E W_j\le b-1 .
\tag{178}
$$

Use the polar direction as first coordinate. Expanding the power of the dot product gives the left side as

$$
\sum_{i_1,\ldots,i_{2j}=1}^4
\left(\int\phi(P)P_{i_1}\cdots P_{i_{2j}}\,d\nu(P)\right)^2 .
$$

Every term is nonnegative. Keeping only the term with all indices equal to one gives (177). For $j=0$ its left side vanishes. The shape of the separator is unrestricted.

Lean establishes the [independent product expansion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarMoment.lean#L52) by induction on the exponent. The [height moment bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Deficit.lean#L81) also uses (176). Rotation averages for each weight enter as geometric inputs. At exactly the equatorial area all these even moments agree on both sides for every polar axis.

---

### 49.3　Matching a height map to curvature

We treat the positive branch first. Separate the normal component in (171) and write

$$
A=1+(v+s)(v-2s),\qquad C=vs+4s^2,\qquad D=2s^2 ,
$$

$$
F_+=A+Cz-Dz^2+3sP_+ n^2,\qquad
L=L_+=A+C/3-D/5 .
\tag{179}
$$

On tangent planes with $n=0$ we want the first part to be exactly a constant times the surface Jacobian. Change the height at fixed longitude using

$$
p=\frac{C/3-D/5}{L},\qquad q=\frac{D}{5L},\qquad h=p-qz ,
$$

$$
y(x)=x[1-(1-z)h],\qquad
a_1(z)=1-p+3(p+q)z-5qz^2 .
\tag{180}
$$

Here $a_1$ denotes the derivative of the auxiliary map. [Differentiation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L29) gives $dy/dx=a_1(z)$ and $La_1=A+Cz-Dz^2$. Conversely, integrating this derivative with the endpoint conditions gives (180). The construction uses no fit to the total energy of a candidate sweep.

From $2s\le v$ we have $A\ge1$ and $2D\le C\le3vs$. The rate bounds in Section 48.1 give

$$
1\le L\le2,\qquad 0\le q\le p\le1/1000,\qquad Lp\le vs .
$$

The map is odd, fixes both poles and has [positive derivative](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L60) throughout. Every latitude has exactly one image and one preimage.

---

### 49.4　Factors for area and volume

Write a point on the unit sphere as $(x,\mathbf w)$ with $|\mathbf w|^2=1-z$. Put

$$
B=1+2zh-z(1-z)h^2,\qquad
\Psi(x,\mathbf w)=(y(x),\sqrt B\,\mathbf w).
\tag{181}
$$

Since $1-y^2=(1-z)B$, the image lies on the sphere. The bounds in (180) give $1/2\le a_1\le2$ and $1\le B\le5/4$. At each pole the tangent derivative is a positive scalar multiple of the identity. The map is a smooth diffeomorphism everywhere.

Write the reference metric as $dx^2/(1-x^2)+(1-x^2)d\Omega^2$. The pullback metric has relative eigenvalues $a_1^2/B,B,B$. Set

$$
H=h-2zq-zh^2,\qquad T=H(B+a_1).
$$

The identity $B-a_1=(1-z)H$ writes the pullback as $B g-(T/B)\,dx\otimes dx$ with no polar denominator. Its [Gram determinants](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L32) on a tangent pair and a full frame give the area and volume factors

$$
J_2^2=a_1^2+Tn^2,\qquad J_3=a_1\sqrt B .
\tag{182}
$$

Indeed the first determinant equals $B^2-T(u_1^2+u_2^2)$. Substitute the frame identity just before (171) to obtain the result. Both factors are positive.

On a latitude the squared normal projection takes its largest possible value at that height. The area factor is the product of the two angular stretches. When the polar gradient lies in the tangent plane, the normal projection vanishes and the area factor is the derivative of the height map. Both extremes check the determinant independently.

---

### 49.5　Pointwise comparison

**Lemma.** On every tangent plane,

$$
F_+\ge1,\qquad F_+\ge L J_2,\qquad F_-\ge L_- .
\tag{183}
$$

**Proof.** For the positive branch, $Cz-Dz^2\ge0$, $A\ge1$ and the normal term is nonnegative. This gives the first inequality. The third follows directly from (171). On the negative branch $P_-\ge v-s\ge0$ and the other factor in brackets is at least $P_-$.

For the middle inequality set $g_1=3sP_+$. From $H\le p$, $B+a_1\le6a_1$ and $Lp\le vs$ we get

$$
LT\le Lp(B+a_1)\le6a_1vs\le2a_1g_1 .
$$

This [coefficient bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L58) lets the extra curvature compensate for an increase of area as the normal turns. Substituting (179) and (182) gives

$$
F_+^2-L^2J_2^2
=L(2a_1g_1-LT)n^2+g_1^2 n^4\ge0 .
\tag{184}
$$

Both quantities being compared are nonnegative. Taking square roots gives the [second inequality](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76).

Equality in (184) holds at $n=0$. A great two-sphere whose ambient three-plane contains the original polar axis has this property everywhere. It is the middle cut of the rotated sweep.

Applying an area bound to the image still requires care. A surface dividing the original volume equally can have an image with unequal volumes.

---

### 49.6　The square root in the volume factor

Put $d=\sqrt{b-1}$. We need the signed mean $\int\phi J_3\,d\nu$. Equation (177) handles every integer power. The remaining square root in $J_3$ can be treated by a bounded recursion.

Set $U=4(\sqrt B-1)$. By (181), $0\le U\le1$. Expand $2(B-1)$ and use the defining identity of the square root to obtain

$$
U=c_1z+c_2z^2+c_3z^3+c_4z^4-U^2/8 ,
\tag{185}
$$

$$
c_1=4p-2p^2,\quad c_2=-4q+2p^2+4pq,
$$

$$
c_3=-4pq-2q^2,\qquad c_4=2q^2 .
$$

The coefficient bounds in (180) give $\sum_{i=1}^4 |c_i|\le1/4$ with room to spare. Define

$$
M_{jl}=\int\phi z^jU^l\,d\nu,\qquad
M=\sup_{j,l\ge0}|M_{jl}|\le1 .
$$

Equation (177) gives $|M_{j0}|\le d$. Multiply (185) by $\phi z^jU^l$ and integrate for the [recursion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L38)

$$
M_{j,l+1}=\sum_{i=1}^4 c_i M_{j+i,l}-M_{j,l+2}/8 .
\tag{186}
$$

The absolute value on the right is at most $3M/8$. Hence $M\le\max(d,3M/8)$ and $M\le d$. This [uniform estimate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L58) requires neither exchange of an infinite series with an integral nor closure at finite order.

---

### 49.7　Volume bias and area compensation

Let the image enclose volume fraction $w'$ with area $4\pi b'$. Change of variables and (182) give

$$
\delta=2w'-1=\int\phi J_3\,d\nu,\qquad b'=\int J_2\,d\mu .
\tag{187}
$$

Substitute $J_3=a_1(1+U/4)$. Since $M_{00}=0$,

$$
\delta=3(p+q)M_{10}-5qM_{20}+\tfrac14(1-p)M_{01}
$$

$$
\qquad+\tfrac34(p+q)M_{11}-\tfrac54 qM_{21} .
$$

The sum of the five absolute coefficients is less than $1/2$. Use the [mixed moment estimate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeTilt.lean#L73) in Section 49.6 and apply (152) to the image region. Then

$$
|\delta|\le\tfrac12\sqrt{b-1},\qquad
b'\ge1-\delta^2\ge1-(b-1)/4 .
\tag{188}
$$

This [bias bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52) vanishes at $b=1$. The coarser estimate (165) missed this property.

**Geometric inputs.** Uniform rotations at fixed angle give the directional moment used in (176). The area and volume changes of variables use the smooth bijection $\Psi$. Lean takes the weighted directional averages, smooth cutoff and tubular data, and corresponding image data as inputs. It proves the integral inequalities and recursion. The article supplies the construction of these coordinates and measures on continuous manifolds.

---

### 49.8　A bound simultaneous over all sweeps

**Theorem 47 (separator bound).** Under the hypotheses of Theorem 45 every half-volume separator satisfies

$$
\sqrt b\int F_k\,d\mu\ge L_k .
\tag{189}
$$

**Proof.** For the negative branch this follows from (183) and $b\ge1$. For the positive branch put $I=\int F_+\,d\mu$. By (183) and (187),

$$
I\ge b,\qquad I\ge Lb'.
$$

If $b\ge2$, use $L\le2$. Otherwise $1\le b\le2$. Write $r=\sqrt b$, so $r(r+1)\le4$. Substitution into (188) yields

$$
r b'-1\ge (r-1)\big[1-r(r+1)/4\big]\ge0 .
\tag{190}
$$

Thus $\sqrt b I\ge L$, completing the [separator proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74). The area radius in (172) is essential. It compensates for the possible volume bias of the image.

Along every sweep the enclosed fraction varies continuously from zero to one. The intermediate value theorem supplies a half-volume cut. A partition with the two endpoints and this cut gives at least twice its positive mass in (84). Hence

$$
E_{\sigma,k}\ge\frac{\rho}{G}L_k .
\tag{191}
$$

Taking the infimum over all sweeps gives the [lower bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CrossSections.lean#L63) in Theorem 45. No calculation on a named competitor or assumption that the infimum is attained enters this step.

---

## 50　Two sweeps attaining the bounds

### 50.1　Average after rotating the axis

Consider the positive branch. Take a unit vector $E$ perpendicular to the original polar axis. With $E$ as new axis, a point of each latitude has the form

$$
P=\cos\theta\,E+rQ,\qquad r=\sin\theta,\qquad
Q\in S^2\subset E^\perp .
$$

Let $y$ denote the component of $Q$ along the original polar axis. Its area distribution is uniform on $[-1,1]$ because a band on a unit two-sphere has area equal to its height difference times $2\pi$. The unit surface normal $-\sin\theta\,E+\cos\theta\,Q$ gives

$$
z=r^2y^2,\quad n^2=(1-r^2)y^2,\quad
\langle y^2\rangle=1/3,\quad \langle y^4\rangle=1/5 .
\tag{192}
$$

Substitution into (171) before averaging gives

$$
F_+=A+s[3v+3s-(2v-s)r^2]y^2-s^2r^2(3-r^2)y^4 .
$$

Using the two moments yields the [rotated average](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rotated.lean#L59)

$$
\overline F_+(r)=1+v^2-s^2-\left(\tfrac23vs+\tfrac4{15}s^2\right)r^2+\tfrac15s^2r^4 .
\tag{193}
$$

On the middle cut at $r=1$, (193) equals $L_+$. This great two-sphere contains the original poles. It has the same area as the equator but a different orientation relative to the shear.

---

### 50.2　From the middle mass to the entire curve

For the negative branch keep the original axis. The two tangential rods have the same angular rate at any latitude. Thus

$$
\overline F_-(r)=1+(v-sr^2)^2 .
\tag{194}
$$

Both families have $b=r^2$, so (172) gives $m_k=\rho r^3\overline F_k(r)/(2G)$. The middle mass alone cannot give the total variation of the curve. We must rule out extra cost from reversals.

Equations (193) and (194) have the form $A_0-D_0r^2+C_0r^4$ with $A_0\ge1$, $0\le D_0\le1/10$ and $C_0\ge0$. Consequently

$$
\frac{d}{dr}\left(r^3\overline F_k(r)\right)
=r^2(3A_0-5D_0r^2+7C_0r^4)\ge0
\tag{195}
$$

on $0\le r\le1$. As $\theta$ runs from zero to $\pi$, the radius first increases and then decreases. Both endpoint masses vanish. Total variation is exactly twice the middle mass.

The [costs of these sweeps](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47) and (191) give the two equalities in (174). **This proves Theorem 45.**

With only the original latitude sweep, the positive value changes to $\rho[1+(v+s)^2]/G$ by direct differentiation of that mass. Specifying the admissible class has physical content. Optimization can use (193) only when the class permits the rotated axis.

---

### 50.3　An exact gap in one universe

**Theorem 48 (optimized gap for the original example).** In the single matter and gravity solution of Section 41, under the sweep conditions in Section 48.2, $GE_*(0)\ge1+8\epsilon^2/5$. If the class contains latitude sweeps for both axes, then

$$
GE_*(0)=1+\tfrac85\epsilon^2,\qquad
GE_*(\pi)=1+\epsilon^2,\qquad
E_*(0)-E_*(\pi)=\frac{3\epsilon^2}{5G}.
\tag{196}
$$

**Proof.** Both visits have $\rho=1$, $v=2\epsilon$ and $s=\epsilon$, with opposite relative signs. Equation (171) reduces to (158), so the surface masses are the same as in Section 47. Substitution into (173) and (174) yields the [exact gap](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68). If the class is only known to contain the original latitude sweep, use the [stronger lower bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L50) and the upper bound in (102) for the first value.

The fixed-sweep difference, the general lower bound and the attained optimized difference now have separate meanings. The vertical axis subtracts the static contribution common to the visits.

![Figure 16　Normalized mass increments for the two axes. The heavy curves attain the respective minima at the two visits.](figures/axes.svg)

*Figure 16　Normalized mass increments for the two axes. The heavy curves attain the respective minima at the two visits.*

The parallel symbol denotes the original axis and the perpendicular symbol the rotated one. The horizontal coordinate is the latitude’s area radius on the unit three-sphere. The thin curve at right follows by reversing shear in (193).

---

### 50.4　Ambiguity with the entire volume history

Retain the forecast inputs in Theorem 43. Even if they include the entire relative volume history at each point, (99) keeps the inputs identical. The forecast must give a common number $e$ on both visits. By (196),

$$
\min_{e\in\mathbb R}\max\{|E_*(0)-e|,|E_*(\pi)-e|\}
=\frac{3\epsilon^2}{10G}.
\tag{197}
$$

The triangle inequality gives the lower bound. The midpoint attains it, as verified in the [two-event minimax result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74). A predictor may be designed for this known pair of possible events. Performance in other universes is a separate question.

At $\epsilon=1/200$ and $G=1$ the four quantities are

| Comparison | Value |
| --- | --- |
| Fixed polar sweep difference, (102) | $1/5000$ |
| Earlier lower bound on the gap, (155) | $1/160000$ |
| Exact difference with both axes, (196) | $3/200000$ |
| Least worst error for the pair, (197) | $3/400000$ |

**Scope.** The lower bound permits arbitrary additional smooth separators in the sweep class. Once both axes are admitted, adding further admissible sweeps cannot lower (196). Cutting the surfaces open, changing coverage or cancelling signed endpoint differences changes the global prescription.

---

## 51　Measuring the optimized total with two rods

### 51.1　A rod insensitive to shear

Let $r$ be the squared radial projection of the rod’s unit direction, so $0\le r\le1$. Here $r$ labels orientation only. With the notation of Section 48, multiply the relative rate by the curvature radius. Equation (170) gives

$$
x_r=\rho[r\alpha+(1-r)\beta]=V+\lambda\Sigma,\qquad
\lambda=(1-3r)\sin^2\chi .
\tag{198}
$$

The [orientation bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L28) gives $-2\le\lambda\le1$. Conversely every such value is realized on the equator by $r=(1-\lambda)/3$. A fixed direction can be any preassigned oblique direction.

Use a single location on the equator. Set $r=1/3$ on the first rod and $r=0$ on the second. Then

$$
x_{1/3}=V,\qquad x_0=V+\Sigma .
\tag{199}
$$

The first [response](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L33) equals the mean of the three principal rates. It requires no simultaneous volume measurement elsewhere. The second rod is angular. Since $2s\le v$, the two magnitudes are

$$
v=|V|,\qquad p=|V+\Sigma|=v+ks .
\tag{200}
$$

From here on $p$ denotes the magnitude for the second rod. The coefficient in (180) is no longer used. The two magnitudes preserve the relative sign. Reversing both signs leaves (171) unchanged.

The radius agrees with Section 34. At the equator the symmetry sphere has area radius equal to the curvature radius. The same common radius sets the units for single rods at other locations.

---

### 51.2　From an early reference to two later measurements

**Theorem 49 (two-rod inversion).** Use the history-state condition and distinguishable preparations of Theorem 38. At a round slice of Section 48 allow sweeps about both axes. The inputs are an early symmetry–order sum $i$, the current radius $\rho$ and later symmetric gains $S_1,S_2$ at the two settings of (199). With calibrated $G$ put

$$
v=\sqrt{i/S_1-1},\qquad p=\sqrt{i/S_2-1}.
\tag{201}
$$

For $p\ge v$ set

$$
D(v,p)=1+v^2-\tfrac23 v(p-v)-\tfrac{16}{15}(p-v)^2 .
\tag{202}
$$

For $p\le v$ set $D(v,p)=1+p^2$. Both agree at equality. Then

$$
E_*=\frac{\rho}{G}D(v,p)>0 .
\tag{203}
$$

**Proof.** Theorem 38 gives a common positive reference at every setting. By (56), (201) recovers the two quantities in (200). If $s>0$, comparing them determines the relative sign. Substitute $s=|p-v|$ in (174) for the two branches. The [complete implication](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) covers expansion, contraction and zero rates.

The instrument receives no later total energy, shear sign or minimizing axis. A local reading determines a global quantity here because (169) and the round visit already restrict the entire spatial rate field. Beyond this family a local measurement need not be representative.

---

### 51.3　Response to the second reading

Fix the radius and a positive $v$. Write $z=p/v$. Equation (202) gives

$$
\frac{D-1}{v^2}=
\begin{cases}
z^2,&1/2\le z\le1,\\
(9+22z-16z^2)/15,&1\le z\le3/2.
\end{cases}
\tag{204}
$$

At $1$ the slope tends to $2$ from the left and to $-2/3$ from the right. The total peaks at zero shear. Reversing the shear also switches the axis attaining the minimum.

![Figure 17　Response at fixed volume rate. The endpoints represent the two visits in Theorem 48.](figures/transfer.svg)

*Figure 17　Response at fixed volume rate. The endpoints represent the two visits in Theorem 48.*

In Section 50.4, for example, the first setting gives $S_1/i=10000/10001$ on both visits. The second gives $S_2/i=40000/40009$ and $40000/40001$ in turn. Substitution in (201) gives $z=3/2$ and $z=1/2$. The vertical separation is $3/20$. Multiplication by $v^2=1/10000$ gives the exact difference in the table.

---

## 52　Stability of the inversion

**Theorem 50 (best coefficient for squared rates).** Take two pairs $(v,p)$ and $(u,q)$ in the region defined by $0\le v\le1/100$ and $v/2\le p\le3v/2$. Put $e=\max\{|v^2-u^2|,|p^2-q^2|\}$. Then

$$
|D(v,p)-D(u,q)|\le \tfrac{41}{18}e .
\tag{205}
$$

The smallest coefficient valid throughout this region is $41/18$. The readings may cross the corner in Figure 17. We compare $GE_*/\rho$, so for a common calibration and radius one multiplies by $\rho/G$ to recover the energy error.

**Proof.** First let $p\ge v$ and $q\ge u$. If $v+u=0$, both points are the origin. Otherwise set $y=(p+q)/(v+u)$, so $1\le y\le3/2$. Expanding (202) gives the [secant identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Secant.lean#L20)

$$
D(v,p)-D(u,q)=
\frac{9+11y}{15}(v^2-u^2)+
\frac{11/y-16}{15}(p^2-q^2).
\tag{206}
$$

For the product difference use $2(vp-uq)=(p+q)(v-u)+(v+u)(p-q)$. The two absolute coefficients are bounded by $17/10$ and $26/45$, respectively. Their sum gives (205).

If $p\le v$ and $q\le u$, the absolute difference is exactly $|p^2-q^2|$ and the coefficient $1$ suffices.

---

### 52.1　Crossing the corner and proving optimality

When $p\ge v$ and $q\le u$, join the points in **squared coordinates**. The difference of the coordinates is affine along the segment, with opposite weak signs at its ends. Thus there are $0\le t\le1$ and $m\ge0$ satisfying

$$
m^2=(1-t)v^2+tu^2=(1-t)p^2+tq^2 .
\tag{207}
$$

The first expression gives $m\le1/100$. Splitting at the [intersection](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L21) $(m,m)$ gives squared-coordinate errors exactly $te$ and $(1-t)e$. Apply the previous estimates on the two pieces and use the triangle inequality. Interchanging the endpoints handles the other order and completes the [global bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L64). In rate coordinates the two maximum errors need not add up to the original one.

For example (207) gives $m^2-v^2=t(u^2-v^2)$ and the same coefficient for the other coordinate. The common factor is nonnegative and can be taken outside the maximum of the two absolute differences.

To show that the coefficient cannot be reduced take $b=1/300$ and $0<d\le b/5$. Move inward from the boundary point $(v,p)=(2b,3b)$ to $(u,q)=(2b+3d,3b-2d)$. Both points fall in the first case. Substitution gives

$$
e=12bd+9d^2,\qquad
D(u,q)-D(v,p)=\tfrac{41}{18}e-\tfrac{169}{6}d^2 .
\tag{208}
$$

As $d$ decreases to zero, $d^2/e$ tends to zero. This proves [optimality](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35) over all input pairs in the specified region. A particular history may realize only a curve within it.

---

### 52.2　Comparing instrument readings directly

Equation (201) involves square roots. Near a reading of $i$, a small change can produce a relatively large change in the recovered speed. The total can still be controlled directly in normalized gains.

Write $g(x)=1/(1+x^2)$ for the symmetric gain divided by the early symmetry–order sum. Define $\delta=\max\{|g(v)-g(u)|,|g(p)-g(q)|\}$. In the region of Theorem 50,

$$
|D(v,p)-D(u,q)|
\le \frac{41}{18}\frac{1001}{1000}\,\delta .
\tag{209}
$$

**Derivation.** Each squared rate is at most $9/40000$. For any two such rates $x,y$,

$$
|x^2-y^2|=(1+x^2)(1+y^2)|g(x)-g(y)| .
$$

Since $(1+9/40000)^2<1001/1000$, (205) gives the [gain bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77). This rounded coefficient is convenient. We make no optimality claim for it.

**Use.** Suppose two physical fits agree with the observations to within $\eta$ on each normalized gain. Then $\delta\le2\eta$ between fits. Equation (209) bounds the possible separation of their totals. Even a central reading outside the allowed region permits this comparison if physical fits exist within the error bands.

The estimate omits systematic errors in the radius, gravitational unit and reference preparation. It offers no guarantee for a misspecified spatial deformation.

---

## 53　Can one fixed rod replace two?

Section 50 rules out a pure volume record, but an oblique rod also responds to shear. Can one choose an optimal direction in advance and infer the total uniquely from its signal? Fix the following observation protocol.

Preselect $\chi,r$ in (198), fixing $\lambda\in[-2,1]$. Give the estimator the full signed rate $x_r$, both intrinsic profile functions and any tag $C$ constant on the whole history. Allow an arbitrary function

$$
\widehat E(t)=F\big(C,X(t,\cdot),R(t,\cdot),x_r(t)\big).
\tag{210}
$$

The tag can include every conserved quantity, the experimental design and even the candidate history. Inputs omit the visit time, readings in other directions and past records that change between visits. Given $x_r$ and the normalization rule, one can compute both gains for that direction. Granting the signed rate therefore strengthens the observer.

Evaluate the largest absolute error at four visits,

$$
\mathcal R_\lambda(F)=
\max_{j=0,1,2,3}
\left| E_*(j\pi)-\widehat E(j\pi)\right|.
\tag{211}
$$

**Order of quantifiers.** For each preselected direction we construct one admissible history depending only on the direction and amplitude. The estimator may then be tailored to this history. The four events being compared lie in the same history. Changing direction may change the construction.

The extreme cases help interpret the protocol. A radial rod at the equator is most sensitive to shear. Moving away from the equator weakens that sensitivity. Even a designer free to choose both location and orientation receives only one signed linear combination.

---

### 53.1　Constructing four visits

Use (169) with $0<\epsilon\le1/1000$. To reproduce the two sheared readings at two shear-free visits, put

$$
\begin{aligned}
J(t)&=\tfrac12[\cos t-\cos(t/2)+\sin(t/2)],\\
M(t)&=\tfrac12[1+\cos(t/2)+\sin(t/2)] .
\end{aligned}
\tag{212}
$$

Choose the scale and deformation as

$$
\begin{aligned}
a(t)&=1+\epsilon\sin(2t)[1+\lambda J(t)/2],\\
f(t)&=\epsilon\sin t\,M(t).
\end{aligned}
\tag{213}
$$

Both functions have period $4\pi$. At the four visits $\sin t=\sin(2t)=0$, so $a=1$ and $f=0$. The same intrinsic geometry recurs. Differentiation leaves just $V=\epsilon(2+\lambda J)$ and $\Sigma=\epsilon\cos t\,M$.

| $t$ | $J$ | $M$ | $V/\epsilon$ | $\Sigma/\epsilon$ |
| --- | --- | --- | --- | --- |
| $0$ | $0$ | $1$ | $2$ | $1$ |
| $\pi$ | $0$ | $1$ | $2$ | $-1$ |
| $2\pi$ | $1$ | $0$ | $2+\lambda$ | $0$ |
| $3\pi$ | $-1$ | $0$ | $2-\lambda$ | $0$ |

All rows satisfy $2|\Sigma|\le V\le1/100$. At $\lambda=-2$ both rates in the third row vanish. The [four evaluations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visits.lean#L34) include this endpoint. Periodicity belongs to this particular solution. The derivation uses no continuous time translation symmetry.

---

### 53.2　Field equations between visits

Matching four visits alone would allow arbitrary splicing. Check (213) at all real times. Write $B=1+\lambda J/2$. Bounding sines and cosines by one and differentiating twice gives componentwise estimates

$$
\begin{aligned}
(|B|,|\dot B|,|\ddot B|)&\le(5/2,1,3/4),\\
(|M|,|\dot M|,|\ddot M|)&\le(3/2,1/2,1/4).
\end{aligned}
\tag{214}
$$

For example $|\ddot a|\le\epsilon(4\cdot5/2+4+3/4)$ and $|\ddot f|\le\epsilon(3/2+1+1/4)$. The amplitude restriction gives [uniform bounds](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/UniformBands.lean#L38)

$$
\begin{aligned}
(|a-1|,|\dot a|,|\ddot a|)&\le(1/200,1/100,1/50),\\
\max\{|f|,|\dot f|,|\ddot f|\}&\le1/200 .
\end{aligned}
\tag{215}
$$

The component calculations, pole cancellations and stress estimates of Sections 41.2–41.5 need only the derivative relations and these bounds. For each fixed direction and amplitude, specify the matter target functions once by (107) and (108), then vary independently. The identity field and the metric from (213) satisfy the Einstein and matter Euler equations and the strict dominant energy condition.

The [component check](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71) spans the history. All four visits use one matter model. Examples for different directions can have different couplings. Existence for a prescribed standard matter model remains open.

A common period only guarantees equal readings one full period apart. It leaves open what happens to the chosen total within a period, where the next section compares four events.

---

### 53.3　Identical signals, different totals

Write $y=x_r/\epsilon$ and subtract the static contribution from the optimized total,

$$
h=\frac{GE_*-1}{\epsilon^2}.
\tag{216}
$$

Insert the four rows of Section 53.1 in (198) and Theorem 45. With both axes available the [optimized results](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40) are as follows.

| $t$ | $y$ | $h$ |
| --- | --- | --- |
| $0$ | $2+\lambda$ | $8/5$ |
| $\pi$ | $2-\lambda$ | $1$ |
| $2\pi$ | $2+\lambda$ | $(2+\lambda)^2$ |
| $3\pi$ | $2-\lambda$ | $(2-\lambda)^2$ |

Rows 1 and 3 have the [same signal](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L60), as do rows 2 and 4. All rows have $X=1$ and $R=\sin\chi$. Even the full spatial shape together with one directional rate leaves at least one pair of visits indistinguishable with unequal totals.

![Figure 18　Four visits at the optimal orientation. Each vertical midpoint gives the best estimate for that reading.](figures/visits.svg)

*Figure 18　Four visits at the optimal orientation. Each vertical midpoint gives the best estimate for that reading.*

---

### 53.4　An error bound for every orientation

**Theorem 51 (best one-rod guarantee).** In the protocol of Section 53, fix $G>0$, $0<\epsilon\le1/1000$ and a sweep class satisfying both attainment conditions of Theorem 45. For each $\lambda\in[-2,1]$ take the history (213). Every tag and estimator satisfy

$$
\mathcal R_\lambda(F)\ge\frac{4329}{3200}\frac{\epsilon^2}{G}.
\tag{217}
$$

The coefficient is optimal for this family of four-visit tests.

**Proof.** Equal inputs in each pair force equal estimates. The larger error on a pair is at least half the distance between the true values. From the table the two normalized differences, later minus earlier, are

$$
d_1=(2+\lambda)^2-\tfrac85,\qquad
d_2=(2-\lambda)^2-1 .
\tag{218}
$$

For $\lambda\ge3/40$ the first is at least $(83/40)^2-8/5=4329/1600$. For $\lambda\le3/40$ the second is at least $(77/40)^2-1=4329/1600$. One difference may be negative. Only the one attaining the bound is used. Multiplying it by $\epsilon^2/(2G)$ gives (217).

The [joint proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) connects the field equations, energy condition, identical inputs and strictly positive error bound on the same solution. A conserved information total appended to the rod still leaves the missing direction unresolved.

---

### 53.5　Attaining the bound

Choose $\lambda=3/40$, realized by $r=37/120$ on the equator. The signals $83\epsilon/40$ and $77\epsilon/40$ differ. Define a function of the raw rate alone that returns the arithmetic mean of the two true values at each signal and any value elsewhere. By (218) the two distances agree, so all four errors equal the right side of (217). With this [attainment construction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55),

$$
\min_{-2\le\lambda\le1}\ \min_F\mathcal R_\lambda(F)
=\frac{4329}{3200}\frac{\epsilon^2}{G}.
\tag{219}
$$

Moving away from this value makes at least one inequality in the proof strict. The optimal orientation coefficient can be realized at different locations and directions. In particular, at $\lambda=0$ all four signals coincide and one cannot return distinct midpoints for the pairs. Equation (217) still applies.

**Comparison with two rods.** Two preset directions achieve zero error on every admissible round visit of this model. Each single fixed direction fails on at least one history. Thus two settings are necessary and sufficient for this instantaneous, local protocol with separate directional measurements.

This count places no limit on arbitrary encodings. An instrument that combines several directional readings into one real number already uses extra inputs. A spatial survey, a record of a rod’s history or a rotation based on another reading is also outside Theorem 51.

---

## 54　How to test the relation

Equation (203) offers a cross-check. Specify the sweeps, reference rods and preparations. Infer the mass (80) from geometry and local curvature readings. At the specified round visits measure the profile variations for the two axes and take the smaller one. Separately predict the total from the early symmetry–order sum and two later gains. Neither route takes the target total as an input.

**Three distinct tests.** First, look for two history states agreeing on every test at one slice but distinguishable elsewhere. Such a pair violates the identifiability condition of Theorem 35. Second, use rods elsewhere to test the directional and spatial dependence in (170). A mismatch invalidates reconstruction of the rate field from two readings. Third, within the verified range propagate reading errors by (209) and compare with direct curvature measurements. An experiment must also budget for calibration and geometric errors.

**Machine checks.** Lean checks the state criterion, rate readout, explicit component equations, moment estimates, sweep bounds, attaining curves and error proofs. Interpreting abstract surface data as smooth embeddings, applying spherical isoperimetry and the area formula, and realizing preparations, clocks and gravitational calibration still rely on the geometric and physical arguments in the text.

**Scope.** Away from round visits, or with a different shape family or total, (203) needs a new derivation. Section 53 rules out a particular single reading. It leaves theories using an entire directional field open. Quantum geometries lacking common slices and comparable rods would require a separate definition of the inputs.

---

## 55　Conclusions and empirical scope

**Can one quantity measure both symmetry and order?** Equation (55) uses gains in mean square prediction. A measured rate sets the reflection axis. A restriction of the template measures symmetry. A residual experiment measures order. Equations (57) and (59) test the dependence on detector gain for a given preparation and choice of readings.

**Does isolation suffice?** On the full state space of a unital $C^*$ algebra, Theorem 35 equates conservation relative to histories for all preparations with identifiability. Proposition 37 supplies a separate propagation test. A pair of distinct histories indistinguishable on a slice incurs the loss in (136). Isolation alone does not rule out such a pair.

**Why is static energy constant?** Theorem 38 links four steps. Conservation transports a positive reference. Rigidity fixes the settings. A gravitational calibration supplies masses. A rule for combining them gives the total. With complete geometry there is a direct curvature proof. Proposition 21 isolates the role of the reference with partial data.

**What determines a moving total?** Under uniform rescaling, (145) separates scale and rate and (147) predicts a third profile. A round universe gives (153). General geometries also need curvature, shear and sweep data by Theorems 27 and 28. Theorem 41 limits cancellations on noncompact slices. Theorems 45–51 give exact optima for a family of round visits. A volume history misses shear. Two rods recover the total. One fixed rod incurs irreducible error on the four-visit test.

The proofs assume neither time-translation symmetry nor conservation of energy. They do not establish these conditions for every theory of quantum gravity or a unique, finite and strictly positive absolute energy for every isolated system.

---

## Appendix A　Numerical checks and analytic limits

### A.1　Finite cluster

Take $x=r/a$, $\lambda=1/16$, $M=\lambda a/G$ and $m(r)=M x^3/(1+x^2)^{3/2}$. This profile extends from the center to infinity with $m(r)\to M$. Substitution into Eq. (21) gives

$$
a^2 A=\frac{2\lambda}{(1+x^2)^{5/2}},\qquad
a^2 B=\frac{\sqrt2\lambda x^2}{(1+x^2)^{5/2}} .
$$

Let $C=3/(2\sqrt2\pi^2G)$. At finite $s$ estimate mass by $CsD_O(s)$ and $Cs[D_S(s)+D_O(s)]$. Values are in units of the model's $M$. The calculation integrates Eq. (18) directly without inserting its limiting mass from Eq. (24).

| Scale ratio s/a | Order estimate / M | Total estimate / M |
| ---------: | -----------------: | -----------------: |
| 100 | 0.9889922350 | 1.0459589281 |
| 10 000 | 1.0003102151 | 1.0018326247 |
| 100 000 000 | 1.0000007518 | 1.0000017112 |

With $x=\tan\theta$, independent integration using Eq. (20) gives

$$
\frac{1}{M}\int\epsilon\,dV_h
=\int_0^{\pi/2}\frac{3\sin^2\theta\cos\theta}{\sqrt{1-2\lambda\sin^2\theta\cos\theta}}\,d\theta
\simeq1.0189862447 .
$$

At the largest tested scale the total estimate differs by about 1.71 parts per million. Omitting $q$ and summing proper matter energy gives about 1.90% more. A finite-scale estimate may approach its limit from either side.

### A.2　Integrated readings for the positive-density example

For Eq. (28), calculation from Eq. (19) gives $J_S\simeq0.1071254303$ and $J_O\simeq0.1726790658$. In the tail $x>e$ first substitute $t=\log x$, then use $u=t^{-1/2}$ and $u=t^{-1/4}$ in separate evaluations. Each maps the infinite tail to the unit interval, avoiding misleading truncation of slow decay.

The working precision is 42 decimal digits. Two piecewise Gaussian quadrature grids in log radius for the finite cluster agree to absolute differences below $10^{-18}$ at the tested scales. The two tail transformations agree below $10^{-24}$. These are consistency checks. Sections 14–17 establish convergence and divergence analytically.

### A.3　Quantum error constants

Substitute $z_t$ of Section 9.2 in Eq. (9). Since $z_t^2/t^2\to1/8$, the quadratic coefficient vanishes only at the critical value. At parameter $c$, denote the absolute reading error by $\epsilon_u(c,t)$. Then

$$
\lim_{t\downarrow0}\frac{\epsilon_u(1,t)}{t^2}=\frac4{125},\qquad
\lim_{t\downarrow0}\frac{\epsilon_u(4/3,t)}{t^4}=\frac9{512}.
$$

The program takes limits of rationalized expressions to avoid inferring orders from subtraction of nearly equal floating-point numbers.

---

## Appendix B　Guide to the Lean proofs

Names below are clickable declaration suffixes. Each points to a line in the proof revision [21]. Full names begin with `SymmetryOrder.`. The [complete index](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/PROOFS.en.md) includes all numbered equations, auxiliary results and counterexamples.

| Section | Claim to inspect | Lean declaration |
| --- | --- | --- |
| 2–3 | Projection and quantum signal | [Density.HS.haar_signal](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) |
| 4–6 | Three-state test | [Kraus.theorem2](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) |
| 7–9 | Diamond-norm bound | [Kraus.theorem3](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) |
| 11–12 | Metric to Einstein tensor | [MetricChart.einstein_eq](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) |
| 13.1 | Instrument calibration | [Apparatus.measured](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151) |
| 13.2 | Real instrument limit | [EinsteinInput.station_value](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) |
| 14–15.1 | Agreement of four readings | [Data.theorem4](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) |
| 15.3 | Fixed space implies the law | [EinsteinInput.static_law](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) |
| 15.3 | Gravitational energy | [EinsteinInput.gravitational_energy](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) |
| 15.4 | Complete turns alone | [EinsteinInput.gyroscope_energy](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) |
| 15.4 | Coordinate time | [EinsteinInput.timed_limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) |
| 15.5 | Sparse-scale law | [EinsteinInput.sampled_energy](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98) |
| 15.5 | Sharp coefficient | [EinsteinInput.sampled_sharp](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) |
| 17, A.1 | Finite and divergent readings | [Radial.spin_examples](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) |
| 18–19 | Closed universe | [World.full_counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) |
| 20 | Three obstructions | [Radial.energy_obstructions](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) |
| 20.3 | Finite-region procedure | [Stream.finite_observer](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87) |

### B.1　Dependencies in the gravitational proof

Read the static implication before the metric theorem. The former takes fixed spatial geometry only as far as invariance of the signal. The latter starts with that invariance and uses separate scale limits at each time to prove energy equality. Its [20 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L422) include metric differentiation, field equations, instruments, the lower bound for divergent integrals and the finite binding correction.

The complete-turn theorem has [18 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L368), with records defined from differential equations for spin components. The sampling theorem has [13 paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L339) and uses single-time limits directly. It does not call the metric theorem for exact conservation at every scale. See Appendix C for commands.

The audit fails if `conserved` depends directly or indirectly on `energy`, `reports` or `tailBound`. This guards against specific ways of assuming the conclusion. Physical interpretation still requires separate scrutiny.

---

### B.2　Conservation and uniqueness of limits in Lean

These extracts and the proof overleaf use the original module contexts in [21]. The first block defines conservation and translates the metric sum into radial data. Here `S` is a family of metrics. The predicate `conserved` mentions neither energy nor a tail bound.

```lean
open Real Operational
variable {G : ℝ} {T : Type*} (S : T → EinsteinInput G) (t₀ : T)

def conserved : Prop :=
  ∀ t s, 0 < s → (S t).sum s = (S t₀).sum s

theorem law (h : conserved S t₀) :
    conservationLaw (fun t => (S t).data) t₀ := by
  intro t s hs
  simpa only [sum_eq] using h t s hs
```

For fixed space the following proof transfers equality of the angular coefficients to the signal. This supplies one route to the premise used on the next page.

```lean
theorem static_law (fixed : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    conserved S t₀ := by
  have h : fixedSpace (fun t => (S t).data) t₀ := by
    intro t x hx
    rw [(S t).r_eq hx,(S t₀).r_eq hx]
    exact fixed _ _ hx
  intro t s hs
  rw [sum_eq,sum_eq]
  exact law_of_fixed _ _ h t s hs
```

In the radial layer, `D` denotes a data family and `signalNorm` integrates the squared norm of the unsplit response. The relation `=ᶠ[atTop]` means equality at all sufficiently large scales. The two applications of `signal_recovery` meet in uniqueness of limits.

```lean
theorem from_signal (h : ∀ t, (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm) :
    (∀ t, (D t).energy = (D t₀).energy ∧
      (D t₀).energy + (D t).correction = (D t).inertia) ∧
    ∃! M : ℝ≥0∞, ∀ t, (D t).assigned M := by
  have he (t : T) : (D t).energy = (D t₀).energy := by
    apply tendsto_nhds_unique_of_eventuallyEq (D t).signal_recovery (D t₀).signal_recovery
    filter_upwards [h t] with s hs
    rw [estimate,estimate,hs]
  exact ⟨fun t => ⟨he t,he t ▸ (D t).balance⟩,
    (D t₀).energy,fun t => ((D t).assigned_iff _).mpr (he t).symm,
      fun _ h' => ((D t₀).assigned_iff _).mp (h' t₀)⟩
```

The local result `he` is obtained from the limits. The final three lines transport the energy balance and use `assigned_iff` to prove uniqueness in the extended reals. The extracts retain their respective namespace contexts. Reproduction compiles the complete modules.

---

### B.3　Metric theorem in Lean, with its complete proof

These are lines 58–93 of `GravitationalEnergy.lean`, with variables as on the preceding page. The premise `h` is symmetry–order conservation. The type `EinsteinInput` carries the metric, matter and field equation assumptions.

```lean
theorem gravitational_energy (h : conserved S t₀) :
    (∀ t, (S t).energy = (S t₀).energy ∧
      (S t₀).energy + (S t).binding = (S t).inertia ∧
      Tendsto (estimate G (S t).sum) atTop (𝓝 (S t₀).energy)) ∧
    (∀ t, (∃ P : Apparatus G, ∃ l : ℝ → ℝ, ∀ x > 0, (S t).station P x (l x)) ∧
      ∀ (P : Apparatus G) (l : ℝ → ℝ), (∀ᶠ x in atTop, (S t).station P x (l x)) →
        Tendsto (fun x => ENNReal.ofReal (l x)) atTop (𝓝 (S t₀).energy)) ∧
    ((∃! M : ℝ, ∀ t, (S t).reports M) ↔ Cluster.tailBound (S t₀).sum) ∧
    (∀ s > 0, (∃! M : ℝ, 0 < M ∧ ∀ t, (S t).reports M) ↔
      Cluster.tailBound (S t₀).sum ∧ (S t₀).sum s ≠ 0) ∧
    (∀ s > 0, (S t₀).sum s ≠ 0 ↔ ∃ x > 0, 0 < (S t₀).ρ x) ∧
    ∀ (t : T) (M : ℝ), (S t).reports M →
      0 ≤ M ∧ (S t).energy = ENNReal.ofReal M ∧
      (∀ s > 0, (S t).sum s ≠ ∞) ∧ (S t).inertia ≠ ∞ ∧ (S t).binding ≠ ∞ ∧
      M = (S t).inertia.toReal - (S t).binding.toReal ∧
      Tendsto (fun s => (3/(2*√2*π^2*G))*(s*((S t).sum s).toReal)) atTop (𝓝 M) := by
  obtain ⟨he,_,hf,hp,hn,hb⟩ := conservation_theorem _ _ (law S t₀ h)
  have e (t : T) : (S t).energy = (S t₀).energy := by
    rw [energy_eq,energy_eq,he t]
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · intro t
    refine ⟨e t,?_⟩
    rw [← e t,energy_eq,binding_eq,inertia_eq,sum_eq]
    exact ⟨(S t).data.balance,(S t).data.theorem4.2.2.2.1⟩
  · intro t
    rw [← e t]
    exact observation _
  · simpa only [reports_iff,sum_eq] using hf
  · intro s hs
    simpa only [reports_iff,sum_eq] using hp s hs
  · intro s hs
    rw [sum_eq,hn s hs]
    exact exists_congr fun x => and_congr_right fun hx => by rw [(S t₀).density_eq hx]
  intro t M hm
  simpa only [energy_eq,inertia_eq,binding_eq,sum_eq] using
    hb t M (((S t).reports_iff M).mp hm)
```

The six conclusions concern conservation and binding, existence and convergence of stations, a unique real report, its positive version, the matter test and finite subtraction with recovery. The `obtain` line invokes radial conservation. The remaining steps transfer the results back to the original metric coordinates by the proved changes of variables.

**Reading the conversions.** `ENNReal.ofReal` embeds nonnegative real measurements in the extended nonnegative reals. The final conjunct includes `inertia ≠ ∞` and `binding ≠ ∞` before the physical subtraction with `toReal`. Applying `toReal` directly to infinity gives a conventional zero, which would not establish zero physical energy.

---

### B.4　From predictive experiments to static energy

Lines 76–98 of PredictionEnergy.lean distinguish two-way simulation from equality of total gains, derive the latter from the former and then obtain the integral conservation condition of §15.

```lean
def sameTrials := ∀ t s x, 0 < s → 0 < x →
  ((S t).analyzer s x).comparable ((S t₀).analyzer s x)

def sameTotals := ∀ t s x, 0 < s → 0 < x →
  (S t).experiment s x = (S t₀).experiment s x

theorem fixed_trials (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTrials S t₀ := by
  intro t s x _ hx
  rw [analyzer,analyzer,powerAt,powerAt,powerAt,powerAt,h t x hx,
    (S t).same_planes (S t₀) (h t) hx]
  exact Trial.identical _

theorem predict (h : sameTrials S t₀) : sameTotals S t₀ := by
  intro t s x hs hx
  exact Trial.match_sum (h t s x hs hx) fixed fixed

theorem sum_of_information (h : sameTotals S t₀) : conserved S t₀ := by
  intro t s hs
  rw [← (S t).accumulate hs,← (S t₀).accumulate hs]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  rw [h t s x hs hx]
```

Lines 124–127 add spatial rigidity to the data class of §12.

```lean
theorem fixed_prediction (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTotals S t₀ ∧ conclusion S t₀ := by
  have hp := predict S t₀ (fixed_trials S t₀ h)
  exact ⟨hp,information_energy S t₀ hp⟩
```

The [information-to-energy theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110) uses B.3 and changes the estimator. It also gives the finiteness and positivity criteria. The [22 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L188) include both optimizations in (34), decoding, pointwise integration and the gravitational conclusion with binding.

---

### B.5　Particle scaling and the single-history test

Lines 43–59 of GasFromTracks.lean give the premises and proof of Theorem 12. FreeAt contains the mass shell and geodesic equation. The normal constraint uses actual particle energies as sources.

```lean
theorem particles_to_gravity (hg : 0 < G)
    (ho : IsOpen J) (hc : IsPreconnected J)
    (hf : ∀ i z, z ∈ J → FreeAt a (E i) (b.m i) z) (hr : r ∈ J) (ht : t ∈ J)
    (hk : ∀ i, b.k i = a r * √(momentumSq (hf i r hr).p))
    (h₀ : b.normal a E G r) (h₁ : b.normal a E G t)
    {α β : ι → Type*} [∀ i, Fintype (α i)] [∀ i, Fintype (β i)]
    (e : ∀ i, α i ≃ β i) (u : ∀ i, α i → ℝ) (v : ∀ i, β i → ℝ)
    (h : ∀ i x, u i x = v i (e i x)) (hu : ∀ i, b.count r i = ∑ x, u i x)
    (hv : ∀ i, b.count t i = ∑ x, v i x)
    (ha : a r ≤ a t) :
    let M := fun z => (metric a).mass G z (π/2)
    b.invariant r t ∧ M t = b.forecast r (a t) ∧
    a r/a t * M r ≤ M t ∧ M t ≤ M r ∧ (a r = a t → M r = M t) :=
  b.scale_law hg
    (b.source_from_tracks ho hc hf hr hr hk h₀)
    (b.source_from_tracks ho hc hf hr ht hk h₁)
    (b.tracking e u v h hu hv) ha
```

The two calls to [source_from_tracks](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L30) use (47) at the two epochs. The last line derives two-way simulation from weight-preserving bijections. There are [21 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L270).

### B.6　Scope of the conserved-label test

The [25 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L301) of the [counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) cover the scalar field equation, dominant energy, spatial distances, measured sphere mass, total variation and failure of general reconstruction. The label type is unrestricted. The only hypothesis on its value is constancy along one history. Geometry and the field equations determine the mass gap.

Lean checks statements given their definitions and hypotheses. Physical access to the inputs in one experiment still calls for the separate arguments in §§24, 26 and 29.

---

### B.7　Both directions of the universal criterion

In [Scope.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L72), `law` compares the slice and history totals for every pair of preparations. The predicate `complete` is density in (66). The two equivalences below compare conditions A and B, then A and C in Theorem 17.

```lean
theorem iff_all : law j ↔ ∀ p : State A, complete p j := by
  constructor
  · intro a p
    exact (criterion p j).mpr fun _ h => vanishing p j a h
  intro a p q x y
  have h := (pair p q j).mp (a _)
  dsimp only
  rw [Experiment.panel,Experiment.panel,Experiment.I,Experiment.I,
    (realization p q j).full (quadratic p q) h]

theorem iff_weak : law j ↔ ∀ p : State A, ∀ H : selfAdjoint A, ∀ h : meanZero p H,
    Tendsto (loss p h j) (𝓝[≠] 0) (𝓝 0) := by
  rw [iff_all]
  exact forall_congr' fun p => criterion p j
```

The first equivalence has [15 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L804) including centering, positivity of the weak states, loss bounds and pooling. For the converse, read [criterion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L59) and [vanishing](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48). The definition of `complete` contains no equality of totals.

### B.8　Inputs to mass calibration

Under the tests `h` of Section 38, [Directions.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L136) yields (78). Here `A` and `B` give dimensionless directional rates along the two normals.

```lean
theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith
```

The [mixed increment](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L94) and [zero-rate intercept](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L122) are fixed separately. Neither a slice state nor a comparison of times enters this step.

---

### B.9　From slice completeness to global conservation

In [Bridge.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53), `full` is (61), `hp` requires a positive reference and `cal` requires independent calibration. The family `C` marks collars. An empty slot denotes a regular zero end. The functions `total` and `low` implement (84) and (85).

```lean
variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {ι W : Type*} [LinearOrder ι] (C : W → ι → Option (Rods X V))
    (S : Set ι) (F : W → ι → ℝ → Rule) {r z G : ℝ}
    (hp : 0 < reference (detector p q j r) z)
    (cal : ∀ w i a, C w i = some a → ∀ t, Tests G (a.screen t).R (F w i t))

include full
theorem all_times (r t x y : ℝ) :
    reference (detector p q j r) x = reference (detector p q j t) y :=
  (transport p q j full r t).across x y

include hp cal

theorem whole (loc : ∀ w i a, C w i = some a → a.Local)
    (fixed : ∀ w i a, C w i = some a → a.room.fixed) (t u : ℝ) :
    let E := fun t => low (actual C F t) S
    (∀ t x, reference (detector p q j r) z = reference (detector p q j t) x) ∧
    (∀ w, total (actual C F t w) S = total (actual C F u w) S) ∧ E t = E u := by
  exact ⟨fun t x => all_times p q j full r t z x,
    (Directions.constant C S F (transport p q j full r) hp cal loc fixed t u).2⟩

theorem moving (t u : ℝ) :
    let E := fun t => low (actual C F t) S
    let b := ⨆ w, total (delta C F G t u w) S
    E t = low (profile C G t) S ∧ E t ≤ E u + b ∧ E u ≤ E t + b :=
  relation C S F (transport p q j full r) hp cal t u
```

The [28 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L892) for `whole` connect gains at different times through local readings to the static result. The [11 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L922) for `moving` retain the change bounds without the static condition. The collar compatibility and fixed geometry conditions are explicit in the types.

---

### B.10　Different inputs for prediction and its obstruction

The [track forecast](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) has [20 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L964) using collisionless transport. The [shear example](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Solution.lean#L52) below has [24 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L993). The tag type `Z` is arbitrary. Its only condition `hc` is constancy on one history.

```lean
theorem sky :
    IsManifold (𝓡 3) ω Radial.Round.Sky ∧ (𝓡 3).boundary Radial.Round.Sky = ∅ ∧
    CompactSpace Radial.Round.Sky :=
  ⟨(Radial.Round.closed_space one_pos).1,(Radial.Round.closed_space one_pos).2.1,
    by infer_instance⟩

variable {G ε : ℝ} (hg : 0 < G) (h : small ε)

include hg h in
theorem counterexample {Z : Type*} {tag : ℝ → Z} (hc : ∀ t u, tag t = tag u) :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 →
      ein ε t x θ = source ε t x ∧
      R ε t x^3/(2*G)*curvature ε t x θ pol azi azi pol = mass G ε t x) ∧
    (∀ t x, Warp.strict (density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x)) ∧
    X ε 0 = X ε π ∧ R ε 0 = R ε π ∧
    (∀ t x, X ε (t+π) x*R ε (t+π) x^2 = X ε t x*R ε t x^2) ∧
    scale ε 0 = scale ε π ∧ speed ε 0 = speed ε π ∧ 0 < speed ε π ∧
    U ε 0 (π/2) = 3*ε ∧ U ε π (π/2) = ε ∧
    mass G ε 0 (π/2) - mass G ε π (π/2) = 4*ε^2/G ∧
    finiteValue G ε 0 - finiteValue G ε π = 8*ε^2/G ∧
    (¬ ∃ F : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → ℝ, ∀ t,
      finiteValue G ε t = F (tag t) (X ε t) (R ε t) (scale ε t) (speed ε t)) := by
  obtain ⟨a,b,c,d,e,f,_,p,q⟩ := events ε
  refine ⟨?_,fun t x => (regular_source h t x).1,e,f,fun t x => (all_volumes h t x).2,
    a.trans b.symm,c.trans d.symm,by linarith [h.1],p,q,
    (readings hg h).2.2,gap hg h,no_rule hg h hc⟩
  intro t x θ hx hs
  have w := solution h t x θ hx hs
  exact ⟨w.1,w.2.2 G⟩
```

The result `sky` concerns the underlying space. Component equations hold in regular charts. Pole factors and [matter equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60) have separate checks. Section 41 gives the geometric argument for smooth gluing.

---

### B.11　Static quantum geometry readings

[QuantumHistory.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) connects two experiments. The link `L` carries the label reference. The condition `pos` requires positive filter weights on an independent geometry copy. The condition `fix` is the operator hypothesis of Section 43.8. Check preparation, filtering and directional rates separately.

```lean
variable (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z) (hl : l ≠ 0)
    (pos : ∀ w i g, C₀ w i = some g → ∀ t, 0 < weight p (g.patch t).filter)

include L hp hl pos

theorem conservation (fix : ∀ w i g, C₀ w i = some g → g.fixed)
    (S : Set ι) (t u : ℝ) (G : ℝ) :
    profile p C₀ G t = profile p C₀ G u ∧
    low (profile p C₀ G t) S = low (profile p C₀ G u) S := by
  have e : profile p C₀ G t = profile p C₀ G u := by
    funext w i
    unfold profile
    cases he : C₀ w i with
    | none => rfl
    | some g =>
      dsimp only
      have a (v : ℝ) := reconstruction p (L v) hp hl (g.patch v) (pos w i g he v) (tests G _)
      rw [← (a t).2,← (a u).2,← (a t).1,← (a u).1,same_data p g (fix w i g he) L t u l]
  rw [e]
  exact ⟨rfl,rfl⟩
```

Among the [14 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1082), [reconstruction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102) expresses the ordered expectation in six gains. The result [same_data](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56) compares the readings at two times using the fixed geometry. The last two lines pass surface equality to the scan total.

### B.12　Limits of the verification

The [change law](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93) omits `fix`. These results do not construct quantum states for arbitrary gravitational systems or infer static operators from a static classical metric. Both extensions require an independent physical theory.

---

### B.13　From identifiable histories to all preparations

In [Identify.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Identify.lean#L30), `determines` means that agreement on a slice implies agreement on histories. The hypothesis `bounded` supplies the order bounds (129). A contradiction gives uniform approximation. Evaluation at a single state then gives approximation for that state.

```lean
theorem uniform (h : bounded A) (unique : determines j) (x : selfAdjoint A)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ b : selfAdjoint B, ∀ p : State A, Test.noise p (Test.lift j b - x) < δ := by
  by_contra! hn
  have hp := Real.sqrt_pos.2 hδ
  have ho : obstruction j x (Real.sqrt δ) := by
    simpa only [obstruction,Real.sq_sqrt hδ.le] using hn
  obtain ⟨p,q,agree,gap⟩ := (minimax j x _ h hp).1.mp ho
  linarith [unique p q agree x]

theorem complete (h : bounded A) (unique : determines j) (p : State A) :
    Test.complete p j := by
  intro x δ hδ
  obtain ⟨b,hb⟩ := uniform j h unique x hδ
  exact ⟨b,hb p⟩

theorem equivalent (h : bounded A) : Test.law j ↔ determines j :=
  ⟨necessary j,fun u => (Test.iff_all j).mpr (complete j h u)⟩
```

The [minimax result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62) has [12 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1107) for the witness states. The [equivalence for all states](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) has [10 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1129) including the order bounds and converse. A restricted set of physical states needs a separate argument.

---

### B.14　Obtaining a positive reference and static energy

In [Physical.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46), `unique` is identifiability and `sep` distinguishes the two label preparations. The result `anchor` deduces a positive reference. The hypothesis `cal` contains only the local tests.

```lean
variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    (C : W → ι → Option (Rods X V)) (S : Set ι) (F : W → ι → ℝ → Rule)
    {G : ℝ} (cal : ∀ w i a, C w i = some a → ∀ t, Tests G (a.screen t).R (F w i t))

include r z cal

theorem stationary (loc : ∀ w i a, C w i = some a → a.Local)
    (fixed : ∀ w i a, C w i = some a → a.room.fixed) (t u : ℝ) :
    let E := fun v => low (actual C F v) S
    Test.law (j t) ∧ 0 < reference (detector p q j r) z ∧
    (∀ v x, reference (detector p q j r) z = reference (detector p q j v) x) ∧
    (∀ w, total (actual C F t w) S = total (actual C F u w) S) ∧ E t = E u := by
  have hp := anchor p q j unique sep r z
  exact ⟨(cstar_iff (j t)).2 (unique t),hp,
    whole p q j (fun s => complete (j s) cstar (unique s) _) C S F hp cal loc fixed t u⟩
```

The [23 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1155) cover the state criterion, the inversion denominator, a common reference across time and conservation for each sweep and for the total. Geometric compatibility `loc` and fixed lengths `fixed` remain hypotheses. There is no energy equality among the inputs.

The same file proves the [moving relation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56) without `fixed`. Its [quantum branch](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75) needs a way to compare filters and operators on the geometry copy at different times.

---

### B.15　From a past reference to scale and squared speed

[TwoScales.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) uses a reference at `r` and symmetric readings at `t`. Here `a` is the scale factor and `v` its proper time derivative. The conclusion `law` gives both parts of (145).

```lean
variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (unique : ∀ t, Tomography.determines (j t)) (sep : Tomography.distinguish p q)
    (r z t G : ℝ) {a : ℝ} (ha : 0 < a) (v : ℝ)
    {ι W : Type*} [LinearOrder ι]

include po so unique sep ha

theorem spatial {X : Type*} [MeasurableSpace X] (C : W → ι → Option (Template X))
    (S : Set ι) :
    let i := reference (detector p q j r) z
    let g := (detector p q j t).even
    law C S (fun b => (b.screen ha v).measured G i g)
      (fun b => b.rest G) (fun b => b.inertia G) a v := by
  have hp := Tomography.anchor p q j unique sep r z
  have L := transport p q j (fun s => Tomography.complete (j s) Tomography.cstar
    (unique s) _) r t
  apply combine _ _ _ _ _ ha
  intro w n b _
  obtain ⟨h,k⟩ := b.read ha v G L hp (tests G (a*b.R))
  exact h.trans k
```

The classical branch has [14 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1217) and the [quantum branch](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) has [15 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1233). The [minimum on a round space](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79) has [7 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1259). Section 46 identifies the inputs to the area estimate.

---

### B.16　The optimized counterexample

The [10 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1274) for the [area estimate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80) cover independent endpoints, arc derivatives, order of integration and the tube limit. They enter the [10 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1293) in [HalfLeaf.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L95). Here `f` supplies geometric data and `e` bounds the amplitude.

```lean
theorem integrated (half : s.volume = 1/2) :
    1 + 5/4*ε^2 ≤ s.moment ε 1 ∧ 1 + ε^2 ≤ s.moment ε (-1) := by
  obtain ⟨t,u⟩ := images e f half
  obtain ⟨x,y⟩ := comparison_average f e
  constructor
  · nlinarith [(small_d e).2.2,mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
  · nlinarith [mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
```

The [bounds for the total](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AllSweeps.lean#L92) have [12 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1305) including latitude sweeps. The [20 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1319) for the [single-history example](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72) reach the gravitational solution, volume history and prediction error.

### B.17　From identifiability to the observed gap

The [19 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1341) in [Minimized.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) recover the gap using the reference and three directional gains.

```lean
theorem gap_from_gains (hg : 0 < G) (e : small ε) :
    let i := reference (detector p q j r) z
    let F := S.received i (detector p q j 0).even G 1
    let H := S.received i (detector p q j π).even G (-1)
    0 < i ∧ (∀ t u, i = reference (detector p q j t) u) ∧
      H = ENNReal.ofReal ((1+ε^2)/G) ∧ F ≠ ⊤ ∧ H < F ∧
      ε^2/(4*G) ≤ F.toReal - H.toReal := by
  dsimp only
  rw [S.recovered p q j unique sep r z, S.recovered p q j unique sep r z]
  exact ⟨Tomography.anchor p q j unique sep r z,
    fun t u => Tomography.all_gains p q j unique r t z u,
    (S.bounds hg e).2.2,S.separated hg e⟩
```

The lower bound in Theorem 43 uses no conservation of gains. Theorem 44 uses the conserved reference to recover mass from partial later readings.

---

### B.18　Two rates and the exact gap in one history

The [separator estimate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74) has [12 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1398) including moments, volume bias and area compensation. The [two axes](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65) have [14 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1432). Here `d` supplies both sweeps and `c` supplies the required geometry at bisections for every sweep in the class.

```lean
theorem two_speed {ρ G : ℝ} (hr : 0 < ρ) (hg : 0 < G) (c : S.smooth w) :
    S.E w (ρ/(2*G)) 1 = ENNReal.ofReal (ρ/G*(1+w.v^2-2/3*w.v*w.s-16/15*w.s^2)) ∧
    S.E w (ρ/(2*G)) (-1) = ENNReal.ofReal (ρ/G*(1+(w.v-w.s)^2)) := by
  obtain ⟨a,b⟩ := exact_pair d w (by positivity : 0 < ρ/(2*G)) c
  rw [a,b,w.exact_form.1,Rates.reverse]
  constructor <;> congr 1 <;> ring
```

For the original periodic solution the [specific gap](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68) has [9 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1448) including agreement of the two surface mass formulas.

```lean
theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring
```

The [two-point error with full volume history](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74) has [5 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1459). Geometry determines the gap before equality of inputs restricts prediction.

**Reading the proof.** The first two values cover equal and opposite signs of the shear and volume rates. The second excerpt sets the radius to one and inserts the rates of Section 41. The extended nonnegative reals allow infinite variation on individual sweeps. The conversion to real numbers for subtraction takes place only after finiteness of the two optima has been established.

---

### B.19　The two-rod proof

[TwoRods.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) has [16 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1477) to identifiability, reference, rods and optimization. The function `report` uses the radius, gravitational unit, early reference and two symmetric gains.

```lean
theorem physical (ha : 0 < scale p t) (hf : f p t = 0)
    (ht : τ^2 = 1) (hv : speed p t = τ*w.v)
    (hk : k = 1 ∨ k = -1) (hs : anisotropy p t = τ*(k*w.s)) (r z : ℝ) :
    let i := reference (detector m n j r) z
    let s := (detector m n j t).even
    let E := report (scale p t) G i (s (probe p t (π/2) (1/3))) (s (probe p t (π/2) 0))
    0 < i ∧ (∀ u x, i = reference (detector m n j u) x) ∧
    0 < E ∧ event S p G t = ENNReal.ofReal E ∧ value S p G t = E := by
  have hp := Tomography.anchor m n j unique sep r z
  have l := transport m n j (fun u => Tomography.complete (j u) Tomography.cstar
    (unique u) _) r t
  have decode (x : ℝ) (hx : 0 ≤ x) :
      √(squared (reference (detector m n j r) z) ((detector m n j t).even (τ*x))) = x := by
    rw [(l.decode hp _).2.2,mul_pow,ht,one_mul,Real.sqrt_sq hx]
  have eq : event S p G t = S.E w (scale p t/(2*G)) k := by
    unfold event
    rw [reversed p w ht hv hs]
    rfl
  have e := Family.two_speed d w ha hg c
  rw [← w.exact_form.1] at e
  obtain ⟨a,b⟩ := two_rods p ha hf
  refine ⟨hp,fun u x => Tomography.all_gains m n j unique r u z x,?_⟩
  have pos : 0 < w.target := by linarith [w.sizes.1]
  have rev : 0 < w.reverse := by unfold Rates.reverse; positivity
  dsimp only [value,report]
  rw [a,b,hv,hs,← mul_add,decode _ w.speeds.1,eq]
  rcases hk with h|h
  · rw [h,one_mul,decode _ (add_nonneg w.speeds.1 w.nonneg),(branches w).1,e.1,
      ENNReal.toReal_ofReal (by positivity)]
    exact ⟨by positivity,rfl,rfl⟩
  · rw [h,neg_one_mul,← sub_eq_add_neg,decode _ (by linarith [w.ordered,w.nonneg] :
      0 ≤ w.v-w.s),(branches w).2,e.2]
    change 0 < scale p t/G*w.reverse ∧ _ ∧
      (ENNReal.ofReal (scale p t/G*w.reverse)).toReal = _
    exact ⟨by positivity,rfl,ENNReal.toReal_ofReal (by positivity)⟩
```

---

### B.20　Stability of two-rod inversion

[Optimality in squared coordinates](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35) has [8 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1544). A coefficient works for all admissible input pairs exactly when it is at least $41/18$. The [boundary perturbation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L17) proves necessity. The [mixed estimate](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L50) covers a crossing of the corner for sufficiency.

The [normalized bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77) has [7 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1554). Here `band` specifies the region and `ratio` is the normalized gain introduced before (209). Each gain is first converted to squared rates, to which the optimal estimate applies.

```lean
theorem normalized {v p u q : ℝ} (h : band v p) (k : band u q) :
    |inferred v p-inferred u q| ≤
      (41/18)*(1001/1000)*max |ratio v-ratio u| |ratio p-ratio q| := by
  have s := box h
  have t := box k
  rw [mul_assoc]
  apply (stable h k).trans
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  exact max_le ((invert (by linarith [s.2.1] : v^2 ≤ 9/40000)
    (by linarith [t.2.1] : u^2 ≤ 9/40000)).trans
    (mul_le_mul_of_nonneg_left (le_max_left _ _) (by norm_num)))
    ((invert s.2.2 t.2.2).trans (mul_le_mul_of_nonneg_left (le_max_right _ _) (by norm_num)))
```

This compares two feasible real input pairs. Translating instrument noise, uncertainty in the positive reference and radius errors to intervals requires additional experimental data.

When both rates vanish, the branch label identifying a minimizing axis is ambiguous but the two mass readings agree. Stability controls error in the total. It imposes no requirement that noisy measurements identify which axis attains the minimum.

---

### B.21　A joint obstruction

The [four-visit field equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71) have [11 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1495). Both histories satisfy the same derivative and range conditions. These are established before readings and masses are computed on each history.

The [one-rod error bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) has [15 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1519). Here `w` fixes the orientation coefficient and amplitude, `hl` links the actual position and orientation to that coefficient, and `hc` makes the tag constant on this history. The estimator `F` is arbitrary.

```lean
theorem obstruction :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 → ein w t x θ = source w t x) ∧
    (∀ t x θ, 0 < sin x → euler w t x θ = 0) ∧
    (∀ t x, Warp.strict (density w t x) (j w t x) (firstP w t x) (secondP w t x)) ∧
    0 < w.threshold G ∧ w.threshold G ≤ w.worst S G (w.guess tag F x r) := by
  obtain ⟨f,g,h⟩ := w.fields
  have e := w.positive
  exact ⟨f,g,h,by unfold threshold; positivity,w.one_probe S tag F d c hg hl hc⟩
```

The [attainment result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55) has [6 checked paths](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1536) and does not use the lower bound. It returns the midpoint of a pair of energies at each of two distinct readings. The audit also checks that the two arguments are separate.

The code blocks reproduce the linked sources line by line. Their modules give the surrounding variables, spaces and function definitions.

For a direct check, read the equal-input proof before the mass table. The first uses the direction projection and intrinsic metric. Only the second uses the separator estimate. They meet at the error comparison.

---

## Appendix C　Verification results and reproduction

### C.1　Replay record

[Proof revision e9792573447c](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder.lean) uses Lean 4.24.0 and pinned Mathlib. Independent checks use Python 3.12.16, SymPy 1.14.0 and mpmath 1.3.0 [19–21]. The table summarizes the [run log](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RESULTS.txt).

| Check | Result |
| --- | --- |
| Build and replay | 332 modules, 7,818 declarations, 5,559 theorem constants |
| Transitive axioms | Only `propext`, `Classical.choice`, `Quot.sound` |
| Proof dependencies | 133 roots, 1,152 paths, 120 dependency separation checks |
| Paper index | 637 entries, 219 numbered equations, 1,322 distinct proof citations |
| Algebra and numerics | 30 groups, 181 exact scalar residuals, 56 assertions, 21 numerical comparisons |
| Five supplements | 11 groups, 90 exact residuals, 9 groups, 80 exact residuals, 13 groups, 86 exact residuals, 32 groups, 194 exact residuals, 27 groups, 130 exact residuals |

Replay imports only external dependencies. Counts include generated helpers. One theorem identical to an upstream entry was replayed under a fresh name. Local axioms, incomplete proofs and unsafe or partial definitions fail the audit. Dependency exclusions check specified names. Physical hypotheses still need review.

The [first](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/REVIEW.txt) and [second](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/MOVING.txt) supplements check Appendix D. The [third](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PREDICTION.txt) checks prediction, surface mass and the scalar counterexample. The [fourth](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RATE.txt) checks rates, curvature and matter equations. The [fifth](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/SHARP.txt) checks the two rates and four visits. [48 external applications](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/Applications.lean) use the built library. [63 regression tests](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/TESTS.txt) include damaged formulas, proof extracts, links and declarations that should fail.

### C.2　Reproduction

With Git, elan and Python 3.10 or later, run the following in `symmetry-order/verification`. The first run downloads pinned dependencies.

```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace all
```

The last line prints all paths. Replace `all` by `Rate.whole` for Theorem 23 alone. Look for `AUDIT OK` and `Lean: passed.`.

---

## Appendix D　Measurable structure and physical size

### D.1　One observable for both terms

Take a finite-dimensional density matrix with $c=0$. Prepare two independent copies of $\rho$ at the same time. The swap $W$ takes $v\otimes w$ to $w\otimes v$. It is a self-adjoint involution with outcomes $+1$ and $-1$. Expanding in a product basis gives [22]

$$
\operatorname{Tr}[W(A\otimes B)]=\sum_{i,j}A_{ji}B_{ij}=\operatorname{Tr}(AB).
$$

Fix an implementable finite-group unitary representation $U_g$ with average $P$. First measure swap directly. In a second protocol sample $g$ uniformly on every trial, rotate only the second copy, and measure swap again. The expectations are

$$
w_0=\operatorname{Tr}\rho^2,\qquad
w_G=\frac{1}{|G|}\sum_{g\in G}
\operatorname{Tr}[W(\rho\otimes U_g\rho U_g^\dagger)] .
$$

Here $G$ denotes a group only in this discussion. Since $P$ is a Hilbert–Schmidt orthogonal projection, $w_G=\operatorname{Tr}[\rho\,P(\rho)]=\operatorname{Tr}[(P\rho)^2]$. Thus $S=w_G$ and $O=w_0-w_G$. Subtracting expectations avoids preparing an indefinite residual as a state. See the [observable](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30), [trace identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38) and [two protocols](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67).

Closed unitary evolution preserves purity while allowing conversion between components. Order here quantifies deviation from the chosen symmetry. A link to crystallinity or thermodynamic order would require separate evidence. Dividing both terms by their sum makes the normalized sum one and removes the dynamical test.

For example, average identity and phase flip on a qubit. A diagonal pure state gives $(S,O)=(1,0)$. A balanced pure superposition twirls to the maximally mixed state and gives $(1/2,1/2)$. Both components change at fixed total. Specifying the group is part of the experiment.

**Reconstruction.** For readings $I$ and a target $E$ on a state space, equality of readings implies equality of energies for every pair exactly when some function $F$ on attained readings satisfies $E=F\circ I$. Choose one representative at each reading. Equality on each fiber makes its energy independent of that choice. The converse follows by substitution. Distinct levels in Section 10.2 show that purity fails this [test](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93). Physical trajectories may obey additional dynamical constraints.

---

### D.2　Probe length and physical size

Keep the units and Newton's constant $G$ fixed. In the clusters of Section 12 the probe length is $s$. Independently measure a characteristic size $L$, such as the length parameter of a mass profile. Put $C_G=3/(2\sqrt2\,\pi^2G)$ and $F(u)=D(Lu)$. Changing variables in Eq. (24) gives

$$
\frac{E}{L}=C_G\lim_{u\to\infty}uF(u).
$$

**Test for two preparations.** Suppose both $E_1,E_0$ are finite instrument readings. On any sequence $u_n\to\infty$, subtract the two limits to get

$$
\lim_{n\to\infty}u_n[F_1(u_n)-F_0(u_n)]
=\frac{1}{C_G}\left(\frac{E_1}{L_1}-\frac{E_0}{L_0}\right).
$$

Thus vanishing of the left side is necessary and sufficient for energy to scale with size between the two preparations. Their profiles can differ at small scales. See the [extended limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31) and the [proportionality test](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92).

If the absolute discrepancy on the left is eventually bounded by $\delta$, the energies per unit length differ by at most $C_G\delta$. The raw difference tending to zero says little. Curves with different finite energies both tend to zero. The comparison must include relative probe length.

If $D_1(\lambda s)=D_0(s)$ for all sufficiently large $s$ with $\lambda>0$, a real report for the reference preparation alone suffices to obtain

$$
E_1=\lambda E_0 .
$$

Evaluate the same limit with a rescaled argument. If the tails also agree at the same physical probe lengths and $0<E_0<\infty$, then $\lambda=1$. See the [scaling identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48), [instrument reading](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58) and [rigidity result](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64).

For a common dimensionless cluster profile, the spatial metric scales by $\lambda^2$, the volume element by $\lambda^3$ and curvature intensities by $\lambda^{-2}$. In Eqs. (18)–(19) both curves dilate horizontally while each logarithmic integral stays fixed. The energy $E=a/(16G)$ in Appendix A.1 doubles with $a$. This [comparison](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114) does not specify the evolution of one expanding object. That requires a calculation with a moving metric.

---

### D.3　Curvature and expansion on moving slices

Consider a separate family of spherical metrics. Take positive time functions $N,X,Y$ and a profile $f=f(x)>0$ with the required two derivatives on a regular chart. Set the cosmological constant to zero. The areal radius is $R=Yf$.

$$
d\ell_4^2=-N^2dt^2+X^2dx^2+R^2d\Omega^2,\qquad
\dot{F}=N^{-1}\partial_t F,\quad F'=X^{-1}\partial_x F .
$$

A dot denotes the comoving proper-time derivative and a prime the proper radial derivative. Define the longitudinal and angular expansion rates $H_\parallel=\dot X/X$, $H=\dot Y/Y$ and put $h=R'/R$. Tangential and radial sectional curvatures on a spatial slice are

$$
K_t=\frac{1-(R')^2}{R^2},\qquad K_r=-\frac{R''}{R}.
$$

Divide the four coordinate vectors by $N,X,R,R\sin\theta$. The brackets, zero torsion and metric compatibility fix the connection. The spacetime sectional terms on the two types of spatial planes are $K_t+H^2$ and $K_r+H_\parallel H$. Intrinsic measurements alone can therefore lose dynamical information.

In this orthonormal frame set $\alpha=\ddot X/X$ and $\beta=\ddot Y/Y$. Contraction gives the following covariant components. The other independent entries vanish.

$$
\begin{aligned}
G_{00}&=K_t+2K_r+2H_\parallel H+H^2,\\
G_{01}&=2(H_\parallel-H)h,\\
G_{11}&=-K_t-H^2-2\beta,\\
G_{22}&=G_{33}=-K_r-H_\parallel H-\alpha-\beta .
\end{aligned}
$$

For example, in the time component the Ricci term contributes $-\alpha-2\beta$. Half the scalar curvature restores $\alpha+2\beta$. The remaining intrinsic and expansion terms together determine density. This cancellation checks the signature in the contraction.

The proof proceeds from [normalization](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93), [connection uniqueness](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129) and [differentiation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214) to the [sectional terms](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102) and [field tensor](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238). It assumes no time translation symmetry and recomputes the geometry with a moving spatial metric.

---

### D.4　Recovering a sphere mass from local responses

Write $U=\dot R=HR$ and $Q=R'$. Use the Misner–Sharp mass in spherical symmetry [12, 13] as a reference. Substituting the squared gradient of areal radius gives

$$
m=\frac{R}{2G}(1+U^2-Q^2)
=\frac{R^3}{2G}(K_t+H^2).
$$

This geometric quantity belongs to a specified sphere. Its definition is insensitive to action endpoint terms. The expansion term vanishes on fixed space. In motion, even known intrinsic curvature must be supplemented by the magnitude of angular expansion. See the [two derivatives](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33) and [mass decomposition](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50).

Use the local responses $w_S,w_O$ in Eq. (18) before spatial integration. Put $\bar K=(K_t+2K_r)/3$. At a fixed positive probe length $s$, inverting $\phi(z)=z^2/(1+z^2)$ gives

$$
b_s(w)=\frac{1}{s^2}\sqrt{\frac{w}{1-w}},\qquad
b_s(w_S)=|\bar K|,\quad b_s(w_O)=\frac{\sqrt2}{3}|K_t-K_r|.
$$

The last term is the root mean square deviation of the three principal values. Supply the signs $\sigma$ and $\tau$ of $\bar K$ and $K_t-K_r$, taking positive signs at zero. Solving the two linear combinations gives

$$
K_t=\sigma b_s(w_S)+\sqrt2\,\tau b_s(w_O).
$$

Substitution recovers $m$ on this sphere. See the [inverse response](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31), [tangential curvature](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49) and [local recovery theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80). The two components, signs and motion data provide more information than their spatially integrated sum.

At finite intensity the response is strictly below one. Near saturation the inverse can amplify measurement errors. Section 15.5 bounds discrepancies in the tail of an integrated curve and supplies no noise bound for this local inverse.

**Loss of sign.** In common curvature units consider $(K_t,K_r)=(5,2)$ or $(1,4)$. Both have mean $3$ and spread $\sqrt2$. Each channel agrees at every probe length, yet the tangential curvatures differ. This [pointwise counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64) makes no claim of two global solutions satisfying all of Section 12.

---

### D.5　When sphere balance extends to a total

Choose the outward radial frame vector. Put $p=T_{11}$ and $j=T_{01}$, so outward energy flux density is $-j$. At fixed comoving $x$ we have $\dot U=\beta R$ and $\dot Q=(H-H_\parallel)Q$. Differentiate the geometric mass in D.4, then substitute two Einstein equations to obtain

$$
\dot m=\frac{R^2}{2G}(-U G_{11}+Q G_{01})
=4\pi R^2(-pU+jQ).
$$

For $j=0$ this gives $dm=-p\,4\pi R^2dR$. The factor $4\pi R^2dR$ is generally different from a change of proper volume on a curved slice. See the [geometric derivative](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86), [flux term](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99) and [pressure work](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109).

**Radial end test.** Specify an end on which the total is defined by the sphere-mass limit as $x\to\infty$. At each sufficiently large $x$, assume regularity and the stated equations between the two times, and time integrability of the following integrand. Integration on a finite sphere gives

$$
W_x=\int_{t_0}^{t_1}4\pi R^2 N(-pU+jQ)\,dt
=m(t_1,x)-m(t_0,x).
$$

Given a finite initial limit $m(t_0,x)\to E_0$, for every real $E_1$ we have

$$
m(t_1,x)\to E_1\quad\Longleftrightarrow\quad W_x\to E_1-E_0 .
$$

In particular, conservation is equivalent to $W_x\to0$. The proof adds and subtracts limits. It never interchanges time differentiation with a limit at infinity. The readings in D.4 satisfy the same [equivalence](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88).

Retain the signs of both contributions. A zero limit permits cancellation of pressure work against flux. Even when flux across a comoving surface vanishes, the pressure work must be checked. The fixed spheres of Section 12 satisfy a stronger geometric restriction.

If $R\to\infty$ and $m\to E$ is finite, D.4 further requires $K_t=-H^2+2GE/R^3+o(R^{-3})$. Finiteness implies this asymptotic form. Conservation of the sum alone does not supply the [necessary limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121). A closed three-sphere has no such end.

---

### D.6　An exact test for dilation of one system

In D.3 take proper time, $N=1$, $X=Y=a(t)>0$, with a fixed profile $f$ and $f(x)\to\infty$. Here $x,f$ are dimensionless and $a$ has units of length. Write $f_x$ for the coordinate derivative. D.4 gives

$$
m(t,x)=\frac{a f}{2G}\left[1+\dot a^2 f^2-f_x^2\right].
$$

**Dilation test.** Subscripts denote evaluation at two times. Assume the initial sphere-mass limit $E_0$ is real. For every real $E_1$ the following [equivalence](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58) holds.

$$
\lim_{x\to\infty}m(t_1,x)=E_1
\ \Longleftrightarrow\
\left(\dot a_1^2=\dot a_0^2\ \land\ E_1=\frac{a_1}{a_0}E_0\right).
$$

**Proof.** Subtract the expressions at two times on one finite comoving sphere to obtain the exact difference

$$
m(t_1,x)-\frac{a_1}{a_0}m(t_0,x)
=\frac{a_1 f^3}{2G}(\dot a_1^2-\dot a_0^2).
$$

If both limits are finite, the parenthesis on the right must vanish. Conversely, when it vanishes, sphere masses are already proportional at every radius and one may take the limit. See the [finite-sphere identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47) and [profile limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34).

The initial finite limit also constrains the profile. Rearranging the initial sphere-mass identity yields

$$
\frac{f_x^2-1}{f^2}
=\dot a_0^2-\frac{2Gm(t_0,x)}{a_0 f^3}\ \longrightarrow\ \dot a_0^2 .
$$

At a second time with finite limit the same left side cannot tend to a different constant.

If all limits are finite on an interval, both $E/a$ and $\dot a^2$ are constant. Zero mass is allowed. The argument never divides by mass or presumes a final limit.

A constant rescaling of the spatial metric leaves the logarithmic integrals in Eq. (19) invariant. The speed test also uses the moving mass formula and a finite initial limit. Equality of logarithmic integrals alone specifies neither the speed nor the extension rule at infinity.

---

### D.7　Two sign bounds on a finite end mass

Use D.6 with $G>0$ and $f(x)\to\infty$. In an open neighbourhood of $t_*$ assume $a>0$ and a finite sphere-mass limit at each time. At $t_*$ impose the second-order regularity of D.3 sufficiently far out. In the orthonormal frame put

$$
\mathcal N_r=G_{00}+G_{11},\qquad
\mathcal N_\theta=G_{00}+G_{22}.
$$

The mixed time-space components vanish. By the Einstein equations these sums are the radial and tangential null contractions of the stress tensor multiplied by $8\pi G$. Each null energy condition requires a nonnegative contraction.

**Sign theorem.** Write $E_*=E(t_*)$. Each condition below is needed only at time $t_*$ for sufficiently large $x$.

$$
\mathcal N_r\ge0\ \Longrightarrow\ E_*\le0,\qquad
\mathcal N_\theta\ge0\ \Longrightarrow\ E_*\ge0 .
$$

Together they give $E_*=0$ and zero end mass on all slices of this profile with finite limits. The scale may still vary.

**Step 1. Acceleration.** By D.6, $\dot a^2$ is constant near the observation time. If $\dot a_*\ne0$, differentiation gives $\ddot a_*=0$. If $\dot a_*=0$, the speed vanishes throughout the neighbourhood, again giving $\ddot a_*=0$. This includes the static case. See the [two speed cases](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179).

**Step 2. Radial derivative.** Evaluate all quantities at $t_*$. Finiteness gives

$$
f_x^2=1+\dot a^2 f^2-\frac{2Gm}{af},
\qquad \frac{2Gm}{af}\longrightarrow0 .
$$

Hence $f_x^2>1/2$ on a tail. Since $f\to\infty$, for each point on this tail there is a later point with larger value. The mean value theorem gives $f_x>0$ somewhere between them. The derivative is continuous and has no zero on the tail, so $f_x>0$ throughout it. See the [orientation proof](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142).

The first step compares nearby times. The second uses only a single mass limit and spatial regularity. Neither assumes a mass sign or an outward orientation of the profile.

---

### D.7.1　The ratio and product of mass and radius

**Step 3. Null directions.** At $t_*$ write

$$
R=af,\qquad A=\dot a^2 f-f_{xx},\qquad
B=1+\dot a^2 f^2-f_x^2 .
$$

Here $A,B$ are local abbreviations. Set $\ddot a=0$ in the tensor of D.3. Its [radial](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78) and [tangential](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214) contractions give

$$
\mathcal N_r=\frac{2A}{a^2 f},\qquad
\mathcal N_\theta=\frac{fA+B}{a^2 f^2}.
$$

Since $m=RB/(2G)$ and $B_x=2f_x A$, differentiation with two different radius weights gives

$$
\partial_x(m/R)=\frac{a^2 f f_x}{2G}\mathcal N_r,\qquad
\partial_x(mR)=\frac{a^4 f^3 f_x}{G}\mathcal N_\theta .
$$

Both coefficients are strictly positive on a tail. See the derivatives of the [ratio](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95) and the [product](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231).

**Step 4. Limits.** If $\mathcal N_r\ge0$, then $m/R$ is nondecreasing on a tail. Since $m$ has a finite limit and $R\to\infty$, the ratio tends to zero. It must therefore be nonpositive on that tail, giving $E_*\le0$. This proves the [radial bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200).

If $\mathcal N_\theta\ge0$, then $mR$ is nondecreasing on a tail. Fix a point $x_0$ there. We have

$$
m(x)\ge\frac{m(x_0)R(x_0)}{R(x)}\longrightarrow0
\qquad (x\to\infty).
$$

Thus $E_*\ge0$. See the [tangential bound](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251). Combine both bounds, then apply D.6 to any time with positive scale and a finite mass limit. The [result across times](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287) is

$$
E(t)=\frac{a(t)}{a(t_*)}E_*=0 .
$$

The radial condition alone excludes a positive finite limit even for constant scale. Static clusters in Section 12 allow a radially varying clock rate. Here we use a common proper time, a fixed profile and an unbounded end. A closed slice has no such end.

---

### D.7.2　Three mass signs at the same expansion speed

Take $a(t)=t>0$, $b\in\mathbb R$ and $y=e^{-x}$. On a spherical exterior use

$$
f(x)=e^x-y/4+b y^2,\qquad
f_x=e^x+y/4-2b y^2,\qquad f_{xx}=f+3b y^2 .
$$

The [first](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27) and [second derivatives](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34) give an exterior with $f,f_x>0$ and $f\to\infty$. See [unbounded growth](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42) and [regularity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46).

**Determine the mass.** Substitute into D.6 and collect powers of $y$ to obtain

$$
m=\frac{t}{2G}(1-y^2/4+b y^3)(6b+b y^2/2-3b^2 y^3),
\qquad E(t)=\frac{3bt}{G}.
$$

Every $b$ gives a finite limit. See the [finite-sphere identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51) and the [limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63).

**Test the two conditions.** Substitution into the contractions in D.7.1 gives

$$
\mathcal N_r=\frac{-6b y^2}{t^2 f},\qquad
\mathcal N_\theta=\frac{b y(3+5y^2/4-6b y^3)}{t^2 f^2}.
$$

The parenthesis tends to $3$. On a tail the radial condition is equivalent to $b\le0$ and the tangential one to $b\ge0$. See the [contractions](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72), [sign tests](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92) and [family theorem](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113).

| Parameter | Radial test | Tangential test | End mass |
| --- | --- | --- | --- |
| $b>0$ | Negative | Positive | Positive, increasing |
| $b=0$ | Zero | Zero | Identically zero |
| $b<0$ | Positive | Negative | Negative, decreasing |

The middle row can be checked pointwise. At $b=0$ the mass and the Einstein tensor vanish at every regular sphere, with $\dot a=1$. See the [vacuum example](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125).

Finiteness and both null conditions are compatible, and zero end mass allows a varying scale. These examples specify only an exterior. They require no regular centre and assign no total energy to a closed universe.

---

### D.8　Both terms can grow on a compact isolated space

Take spatial topology $S^1\times S^2$ with $z$ of period $2\pi$. For $t,b>0$ let

$$
d\ell_4^2=-dt^2+t^2dz^2+b^2d\Omega^2 .
$$

Space is compact without boundary. The change $T=t\cosh z$, $Z=t\sinh z$ exhibits local flatness in the first two dimensions. Periodic identification in $z$ acts by an isometry. Only the circle expands. See [compactness](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40) and the [local metric identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50).

Substituting $N=1,X=t,Y=b,f=1$ in D.3 gives the mixed Einstein tensor $b^{-2}\operatorname{diag}(-1,-1,0,0)$. As in Section 20.2, $\epsilon=1/(8\pi Gb^2)$, longitudinal pressure is $-\epsilon$, and transverse pressure and flux vanish. The dominant energy condition holds. Each symmetry sphere has mass $b/(2G)$. A single sphere does not encompass all positions along the circle. See the [metric calculation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49).

Set $A=1/(3b^2)$ and $B=\sqrt2/(3b^2)$. The spatial volume is $V=8\pi^2tb^2$. Integration over one period gives

$$
D_S(s)=\frac{V}{s^3}\phi(s^2 A),\qquad
D_O(s)=\frac{V}{s^3}\phi(s^2 B).
$$

For a nonnegative homogeneous intensity $p$ the logarithmic integral equals $\kappa Vp^{3/2}$ with $\kappa=\pi/(2\sqrt2)$. Thus

$$
J_S+J_O=\frac{8\pi^2\kappa(1+2^{3/4})}{3\sqrt3}\frac{t}{b}.
$$

At fixed $b$, both kernels are time independent and strictly positive at positive scales. Equal proper lengths contribute equally. The circumference grows in proportion to $t$. Dividing by volume would change the quantity and its mass calibration in Section 15.

Both terms increase strictly at every fixed positive scale, as do their logarithmic integrals. All are finite at finite positive times. See the [period integral](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97), [exact coefficient](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81) and [strict inequalities](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146). This rules out universal conservation for the proposed curvature definition.

---

### D.9　The same slice can support different energy laws

Use conformal time $\eta$ in a closed universe. Write $v=da/d\eta$, $w=dv/d\eta$. Set $N=X=Y=a(\eta)$ and $f(\chi)=\sin\chi$. The round three-sphere gives

$$
D_S(s;a)=\frac{2\pi^2a^3s}{a^4+s^4},\qquad D_O=0,\qquad J_S+J_O=\frac{\pi^3}{\sqrt2}.
$$

At fixed $s$, the sums for $a=s$ and $a=2s$ are $\pi^2$ and $16\pi^2/17$. See the [local projections](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89), [log integrals](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25) and [fixed-probe test](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40).

All the field equations of D.3 reduce to the following pair [23].

$$
3(v^2+a^2)=8\pi G\epsilon a^4,\qquad
v^2-2aw-a^2=8\pi Gp a^4 .
$$

Fix maximum radius $L$. Put $E_{\mathrm{mat}}=2\pi^2a^3\epsilon$ and $E_L=3\pi L/(4G)$. Differentiation and substitution verify the two solutions

$$
\begin{aligned}
p=0:\quad &a=L(1-\cos\eta)/2,\quad E_{\mathrm{mat}}=E_L ,\\
p=\epsilon/3:\quad &a=L\sin\eta,\quad E_{\mathrm{mat}}=E_L\,L/a .
\end{aligned}
$$

The densities satisfy $8\pi G\epsilon=3L/a^3$ and $8\pi G\epsilon=3L^2/a^4$, respectively. Both panels use the same unit of length.

![Figure 19　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.](figures/size.svg)

*Figure 19　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.*

Both solutions obey $dE_{\mathrm{mat}}=-p\,d(2\pi^2a^3)$. Pressure work accounts for the difference. See the [metric equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122), [dust](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70), [radiation](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90) and [work identity](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116).

---

### D.10　Equal readings and conservation along a trajectory

**Degeneracy on closed slices.** Fix a comoving sphere $\chi$. D.4 and the first field equation of D.9 give

$$
R=a\sin\chi,\qquad
m=\frac{R}{2G}\left(1+\frac{v^2\sin^2\chi-a^2\cos^2\chi}{a^2}\right)
=\frac{4\pi}{3}\epsilon R^3 .
$$

Take $\eta=\pi/2$ for dust and $\eta=\pi/6$ for radiation. Both solutions are expanding at radius $a=L/2$. Their full spatial curves agree pointwise. Radiation has twice the matter energy and twice the sphere mass at $\chi=\pi/2$. By D.1 even radius and both curves together fail to determine either quantity across these solutions. See the [mass formula](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136), [metric comparison](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24) and [reconstruction obstruction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177).

**One trajectory.** Consider a noncompact spatially flat radiation solution. In fixed length units take $N=X=Y=\eta>0$ and $f(x)=x$. D.3 yields

$$
8\pi G\epsilon=3/\eta^4,\quad p=\epsilon/3,\qquad
K_t=K_r=0,\qquad m(\eta,x)=\frac{x^3}{2G\eta}.
$$

At every time and every positive probe length both components and their logarithmic integrals vanish. Yet the sphere mass at any $x>0$ decreases strictly in time and diverges as $x\to\infty$. See the [field equations](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70) and [trajectory counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110). A conserved spatial signal guarantees neither a constant sphere mass nor a finite total on the end.

The tests answer different questions. In D.8 a compact space fails conservation of the readings. D.9 compares states and tests uniqueness of reconstruction. Here one noncompact trajectory preserves the readings despite pressure work. This last example does not exhibit a finite global mass that changes in time.

**Conclusion.** Section 15 recovers gravitational energy in static clusters under independent calibration. D.2 tests size proportionality between preparations. D.5–D.7 give mass balance and sign bounds for specified evolving models. Neither the matter integral nor mass on one sphere automatically defines a unique total energy of a closed universe.

---

## References　Quantum information and matrices

\[1\] Č. Brukner and A. Zeilinger. Operationally invariant information in quantum measurements. [Physical Review Letters 83, 3354–3357 (1999)](https://doi.org/10.1103/PhysRevLett.83.3354).

\[2\] S. D. Bartlett, T. Rudolph and R. W. Spekkens. Reference frames, superselection rules, and quantum information. [Reviews of Modern Physics 79, 555–609 (2007)](https://doi.org/10.1103/RevModPhys.79.555).

\[3\] I. Marvian and R. W. Spekkens. Extending Noether’s theorem by quantifying the asymmetry of quantum states. [Nature Communications 5, 3821 (2014)](https://doi.org/10.1038/ncomms4821).

\[4\] D. M. Reich, G. Gualdi and C. P. Koch. Minimum number of input states required for quantum gate characterization. [Physical Review A 88, 042309 (2013)](https://doi.org/10.1103/PhysRevA.88.042309).

\[5\] M. H. Goerz, D. M. Reich and C. P. Koch. Optimal control theory for a unitary operation under dissipative evolution. [New Journal of Physics 16, 055012 (2014)](https://doi.org/10.1088/1367-2630/16/5/055012).

\[6\] K. Mayer and E. Knill. Quantum process fidelity bounds from sets of input states. [Physical Review A 98, 052326 (2018)](https://doi.org/10.1103/PhysRevA.98.052326).

\[7\] J. Wallman, C. Granade, R. Harper and S. T. Flammia. Estimating the coherence of noise. [New Journal of Physics 17, 113020 (2015)](https://doi.org/10.1088/1367-2630/17/11/113020).

\[8\] R. Bhatia. [Matrix Analysis](https://doi.org/10.1007/978-1-4612-0653-8). Graduate Texts in Mathematics 169. Springer, 1997. Chapter II.

\[9\] W. F. Stinespring. Positive functions on $C^*$-algebras. [Proceedings of the American Mathematical Society 6, 211–216 (1955)](https://doi.org/10.1090/S0002-9939-1955-0069403-4).

\[10\] J. Watrous. [The Theory of Quantum Information](https://doi.org/10.1017/9781316848142). Cambridge University Press, 2018. Chapters 2 and 3.

\[11\] M.-D. Choi. Completely positive linear maps on complex matrices. [Linear Algebra and its Applications 10, 285–290 (1975)](https://doi.org/10.1016/0024-3795%2875%2990075-0).

---

## References　Gravitation and computation

\[12\] C. W. Misner and D. H. Sharp. Relativistic equations for adiabatic, spherically symmetric gravitational collapse. [Physical Review 136, B571–B576 (1964)](https://doi.org/10.1103/PhysRev.136.B571).

\[13\] S. A. Hayward. Gravitational energy in spherical symmetry. [Physical Review D 53, 1938–1949 (1996)](https://doi.org/10.1103/PhysRevD.53.1938).

\[14\] L. B. Szabados. Quasi-local energy-momentum and angular momentum in general relativity. [Living Reviews in Relativity 12, 4 (2009)](https://doi.org/10.12942/lrr-2009-4).

\[15\] A. Einstein. On a stationary system with spherical symmetry consisting of many gravitating masses. [Annals of Mathematics 40, 922–936 (1939)](https://doi.org/10.2307/1968902).

\[16\] K. Lake. Galactic halos are Einstein clusters of WIMPs. [arXiv:gr-qc/0607057 (2006)](https://arxiv.org/abs/gr-qc/0607057).

\[17\] T. Rothman, G. F. R. Ellis and J. Murugan. Holonomy in the Schwarzschild-Droste geometry. [Classical and Quantum Gravity 18, 1217–1233 (2001)](https://doi.org/10.1088/0264-9381/18/7/306).

\[18\] C. W. F. Everitt et al. Gravity Probe B: Final results of a space experiment to test general relativity. [Physical Review Letters 106, 221101 (2011)](https://doi.org/10.1103/PhysRevLett.106.221101).

### Software and libraries

\[19\] L. de Moura and S. Ullrich. The Lean 4 theorem prover and programming language. [Automated Deduction – CADE 28, 625–635 (2021)](https://doi.org/10.1007/978-3-030-79876-5_37). Replay used [Lean 4.24.0](https://github.com/leanprover/lean4/releases/tag/v4.24.0) and [Mathlib 4.24.0](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7).

\[20\] A. Meurer et al. SymPy: Symbolic computing in Python. [PeerJ Computer Science 3, e103 (2017)](https://doi.org/10.7717/peerj-cs.103). Symbolic checks used [SymPy 1.14.0](https://pypi.org/project/sympy/1.14.0/). Numerical integration used [mpmath 1.3.0](https://pypi.org/project/mpmath/1.3.0/).

\[21\] Lean proofs accompanying this article. [Archived sources and kernel replay driver](https://github.com/beiyu252/papers/tree/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal), revision e9792573447c, 27 December 2026.

### Further reading for Appendix D

\[22\] A. K. Ekert, C. Moura Alves, D. K. L. Oi, M. Horodecki, P. Horodecki and L. C. Kwek. Direct estimations of linear and nonlinear functionals of a quantum state. [Physical Review Letters 88, 217901 (2002)](https://doi.org/10.1103/PhysRevLett.88.217901).

\[23\] S. M. Carroll. Lecture notes on general relativity. [arXiv:gr-qc/9712019 (1997)](https://arxiv.org/abs/gr-qc/9712019), §8.

---

## References　Prediction and gravitational dynamics

### Binary experiments and quantum estimation

\[24\] M. D. Reid and R. C. Williamson. Information, divergence and risk for binary experiments. [Journal of Machine Learning Research 12, 731–817 (2011)](https://jmlr.org/papers/v12/reid11a.html).

\[25\] S. D. Personick. Application of quantum estimation theory to analog communication over quantum channels. [IEEE Transactions on Information Theory 17, 240–246 (1971)](https://doi.org/10.1109/TIT.1971.1054643).

\[26\] S. L. Braunstein and C. M. Caves. Statistical distance and the geometry of quantum states. [Physical Review Letters 72, 3439–3443 (1994)](https://doi.org/10.1103/PhysRevLett.72.3439).

### Cauchy data, surface mass and cosmological models

\[27\] Y. Choquet-Bruhat and R. Geroch. Global aspects of the Cauchy problem in general relativity. [Communications in Mathematical Physics 14, 329–335 (1969)](https://doi.org/10.1007/BF01645389).

\[28\] S. W. Hawking. Gravitational radiation in an expanding universe. [Journal of Mathematical Physics 9, 598–604 (1968)](https://doi.org/10.1063/1.1664615).

\[29\] H. Andréasson. The Einstein–Vlasov system/kinetic theory. [Living Reviews in Relativity 14, 4 (2011)](https://doi.org/10.12942/lrr-2011-4).

\[30\] G. F. R. Ellis and M. S. Madsen. Exact scalar field cosmologies. [Classical and Quantum Gravity 8, 667–676 (1991)](https://doi.org/10.1088/0264-9381/8/4/012).

---

## References　Slice conditions and surface masses

### The time-slice condition in local algebra

\[31\] R. Brunetti, K. Fredenhagen and R. Verch. The generally covariant locality principle – A new paradigm for local quantum field theory. [Communications in Mathematical Physics 237, 31–68 (2003)](https://doi.org/10.1007/s00220-003-0815-7).

Equation (66) tests mean-square approximation for each state of a specified history algebra. The time-slice axiom of [31] concerns algebra maps induced by causal embeddings. Section 35 discusses the relationship and the difference in quantifiers.

### Choices of gravitational surface quantities

\[32\] S. A. Hayward. Quasilocal gravitational energy. [Physical Review D 49, 831–839 (1994)](https://doi.org/10.1103/PhysRevD.49.831).

\[33\] M.-T. Wang and S.-T. Yau. Quasilocal mass in general relativity. [Physical Review Letters 102, 021101 (2009)](https://doi.org/10.1103/PhysRevLett.102.021101).

\[34\] R. J. Epp. Angular momentum and an invariant quasilocal energy in general relativity. [Physical Review D 62, 124018 (2000)](https://doi.org/10.1103/PhysRevD.62.124018).

Sections 37–38 compare (73) and (80) with [28] and [32]. References [33] and [34] consider other reference geometries and calibrations. Equation (84) separately prescribes how to aggregate readings from multiple surfaces.

---

## References　Extension and surface estimates

### From order bounds to states

\[35\] J. B. Conway. *A Course in Functional Analysis*. 2nd ed. [Graduate Texts in Mathematics 96, Springer (1990)](https://doi.org/10.1007/978-1-4757-4383-8).

Reference [35] gives background on extending linear functionals and on operator algebras. Equation (134) in Section 44 specifies the cone in a product space. The Lean proof of Theorem 36 leads to the [positive extension step](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Margin.lean#L88).

### From volume to area

\[36\] R. Osserman. The isoperimetric inequality. [Bulletin of the American Mathematical Society 84, 1182–1238 (1978)](https://doi.org/10.1090/S0002-9904-1978-14553-4).

\[37\] J. M. Lee. *Introduction to Smooth Manifolds*. 2nd ed. [Graduate Texts in Mathematics 218, Springer (2013)](https://doi.org/10.1007/978-1-4419-9982-5).

Section 46 needs only an area bound sharp at half volume. Reference [36] surveys isoperimetric problems. The tubular neighborhood theorem in [37] supports the use of signed distance coordinates near a smooth boundary. The text computes the constant from random geodesics.
