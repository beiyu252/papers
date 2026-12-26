# A three-state test for symmetry–order conservation and a scale limit for gravitational mass

**Gravitational binding, conservation and formal proofs in Lean**

Preprint · Version 2.1 · 26 December 2026 · Not peer reviewed

### Abstract

We define symmetry information and order information as the squared norms of the invariant projection of a signal under group averaging and of its orthogonal remainder. We ask which evolutions preserve their sum and when its scale dependence determines an independently measurable quantity.

For a quantum channel between matrix algebras of the same finite dimension, consider $F_c(\rho)=\operatorname{Tr}[\rho^2(I+c\rho^2)^{-1}]$. For $0\le c\le4/3$, preservation on the maximally mixed state, a diagonal state with simple spectrum and an equal pure superposition in its eigenbasis certifies unitary conjugation. Qubit counterexamples exist at every larger parameter. We derive a diamond-norm bound and prove sharp square-root and endpoint qubit fourth-root error exponents.

On a specified branch of spherical Einstein clusters, let $D_t(s)$ be the total curvature signal at scale $s$, $q$ the derivative of areal radius with respect to proper distance and $\epsilon$ the matter energy density. The field equations, independent standards and local instruments give

$$
E_t=\int_{\Sigma_t}q\,\epsilon\,dV_h
=\frac{3}{2\sqrt2\,\pi^2G}\lim_{s\to\infty}sD_t(s).
$$

The identity allows positive infinity. Conservation at every scale makes the right-hand side independent of time, so the conserved energy includes gravitational binding. Finiteness is equivalent to boundedness of $sD_t(s)$ at large scales. A nonzero reading at one positive scale detects strict positivity. The tests extend to arbitrary sequences of scales tending to infinity, with a sharp error coefficient.

A noncompact positive-density solution, flat vacuum and a closed universe delimit finiteness, strict positivity and uniqueness of calibration. Under uniform dilation of a fixed spherical profile, finite mass limits at all times imply proportionality to size. With a common proper time, radial and tangential null inequalities on a regular end give opposite sign bounds and together force a zero limit. We report Lean kernel replay for the distinct quantum and gravitational models.

**Keywords**　symmetry–order conservation, group averaging, quantum channels, quasi-local mass, gravitational binding, formal verification

---

## 1　Questions and context

Rotation averaging removes directional dependence. Phase averaging erases coherence while preserving diagonal entries. Do the retained and discarded components have complementary intensities? Can a few input states certify conservation for a whole physical process? For spatial curvature, how much can the scale dependence of those intensities tell us about gravitational energy?

### 1.1　Terminology and related work

“Symmetry” denotes the structure retained by averaging over a chosen group. “Order” measures departure from that symmetry. The term carries no implication of decreasing thermodynamic entropy. Changing the group generally alters both components, whereas their sum depends only on the original signal. Purity, group averaging and asymmetry measures have a substantial literature [1–3]. We use “symmetry–order conservation” for a dynamical assertion under stated conditions. The decomposition alone contains no time information.

The use of a few states to characterize a quantum gate has precedents. Reich, Gualdi and Koch studied target gates [4]. Goerz, Reich and Koch used three inputs in dissipative control [5]. Mayer and Knill bounded process fidelity from state fidelities [6], and Wallman et al. used purity to characterize the unitarity of noise [7]. We retain the design with a nondegenerate mixed state, a coherent state and the maximally mixed state. We compare a single scalar before and after the map on each input without specifying a target gate. The questions concern the admissible parameter range and error exponents. These tests do not identify the implementing unitary.

General relativity distinguishes quasi-local mass, boundary energy and global quantities on closed universes [12–14]. We compare structural information with the Misner–Sharp mass in spherical symmetry. The calculation uses neither a canonical Hamiltonian, a net gravitational flux nor scattering of distant light.

### 1.2　Scope and conventions

In the quantum part, completely positive trace-preserving maps include noisy processes to be tested. In the geometric part we use signature $(-,+,+,+)$, set the speed of light to one and write $G$ for Newton's constant. The parameter $c$ always refers to detector response. A fixed space means that proper lengths in every spatial direction are fixed in common material coordinates. Local clock rates may vary with time.

An isolated whole includes the relevant matter and gravity, with no external drive or exchange of energy with an exterior. This includes a whole space without boundary. Finiteness of mass is deliberately left open.

Appendix D separates probe length, physical size and actual expansion. It tests two preparations for one observable and derives mass relations on moving slices.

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

**Uniqueness of the operator.** For $c\ge0$, assign the scalar $(1+cp^2)^{-1/2}$ to each eigenspace. This gives a positive solution $B$ of $B^2(I+cA^2)=I$. Any positive solution commutes with its square and takes the same positive square root on each spectral subspace. Thus $B$ is unique. Both $Y_c=AB$ and $A^{3/2}$ are independent of coordinates. See [compactness](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85), [uniqueness of the positive root](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116) and the [operator theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30).

**Strong continuity.** Represent a Hilbert–Schmidt operator $T$ by its square-summable columns $(Tb_j)_j$. Parseval's identity and interchange of two nonnegative sums show that adjoints, change of basis and unitary conjugation preserve the squared column norm. Strong continuity of $U_g$ makes every $U_gTU_g^\dagger b_j$ continuous. Finite-column approximation gives weak continuity in the column space. Strong continuity follows from

$$
\|V_gT-V_hT\|_2^2=2\|T\|_2^2-2\operatorname{Re}\langle V_gT,V_hT\rangle_2 .
$$

We can now integrate in the column space and apply the result to any vector. The [continuity proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78) and the [Haar theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) connect this construction to Eqs. (1) and (2). The result holds without a fixed finite-dimensional truncation.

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

For each $c>4/3$ a qubit channel and a choice of Eq. (5) satisfy the first condition but violate the second. Thus $[0,4/3]$ is the exact range valid uniformly over these designs. See the [Lean test](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) and the [proof in an arbitrary orthonormal basis](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72).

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

Our diamond norm has no factor of $1/2$. It is the supremum of the induced trace norm over arbitrary finite ancillas [10]. The result takes bounds on the three errors as given. It does not include the statistical cost of estimating a spectral function from finitely many copies. The constants depend on dimension and spectral gap. For a small gap the bound may reduce to 2. See the [Lean error theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) and the [proof of Eq. (12)](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91).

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

The infinite superposition is still normalizable and has infinite mean excitation. Only measured energy differences enter. The ground state of this device supplies no absolute zero for the universe. See the [two-level example](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116) and the [unbounded excitation example](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114).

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

Write $D=D_S+D_O$. The [pointwise identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98) and its [integrated form](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27) allow direct accumulation of the squared response norm without storing both curves. If the spatial metric is fixed in material coordinates, so are $A,B$ and the proper volume element. Every finite reading and any finite $J_S+J_O$ are then constant. For divergent integrals we have equality only in the extended reals. The bounded encoding $H(v)=v/(1+v)$, $H(\infty)=1$ is exactly invertible, although finite precision near saturation makes tail sizes hard to resolve.

---

## 12　Metric and matter assumptions

Begin with data at one time. Let $G>0$, with zero cosmological constant, spherical symmetry and zero shift. Use radial proper distance $\xi$ and areal radius $r$ defined by sphere area $4\pi r^2$. Allow a positive lapse $N$ that varies in space and time.

$$
d\ell_4^2=-N(t,\xi)^2dt^2+d\xi^2+r(\xi)^2d\Omega^2 .
$$

**Inputs.** The proper radial coordinate runs over $[0,\infty)$. At the center $r(0)=0$ and $q(0)=1$, where $q=dr/d\xi$. Both functions are continuous. On the positive half-line require $r>0$, $q>0$ and $q^2>2/3$, with the local differentiability used below. The matter density satisfies $\epsilon\ge0$. The normal and radial field equations are $G_{nn}=8\pi G\epsilon$ and $G_{11}=0$. We assume no finite volume integral, asymptotic flatness or timelike Killing field.

Lean expresses $q$ as a continuously differentiable function of $x=r^3$ on $x>0$. Frame calculations also use local differentiability of $N$ and its radial logarithmic derivative. The slope bound and the mean value theorem make $r$ strictly increasing and unbounded. Continuity then gives every positive radius, allowing a global change of radial variable. See [coverage](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64) and [coordinate agreement](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62).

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

Both the [curvature](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92) and [Einstein tensor](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) calculations differentiate the metric coefficients. The [mass derivative](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74) follows from the component equations. At this point $m$ is a geometric quantity on a sphere. Section 13 establishes its relation to an independently calibrated reading.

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

Since $v^2<1/4$, the dominant energy condition holds. Nonnegative density is a matter assumption. Positivity of an information intensity gives no sign for the matter. See the [radial equation](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114), [transverse pressure](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51) and [energy condition](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102).

For fixed spatial geometry the right side of Eq. (22) is fixed. Normalize a continuous central clock by $N(t,0)=1$. The difference of $\log N$ at two times has zero spatial derivative and zero central value. The mean value theorem gives equality. The [central-clock proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156) is specific to this model. Energy recovery below does not require this normalization in advance.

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

Nonnegative addition remains valid even for infinite values. Subtract only once $E$ is finite. Gravity then contributes $-B_{\mathrm{bind}}$ relative to the proper matter sum. This is a global relation on the specified slices and requires no prescription for a local gravitational energy density in general spacetimes. See the [finite ball](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60) and [whole-space identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71).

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

The Lean proofs of the [phase rate](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69), [complete turn](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94) and [existence of a trajectory](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113) check the differential equation, accumulated angle and realizability separately. A final orientation measured only modulo $2\pi$ is outside this protocol.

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

The comparison uses independently prepared solutions. The preparation parameter $L$ carries no assumption of mass conservation along a time evolution. See the [construction of standards](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30), [inertial bounds](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97), [positive-mass calibration](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56), [zero point](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63) and [existence of an instrument](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159). This calibrates readings at finite positions. A rule for extending them to an entire space is still needed.

---

### 13.2　A global reading independent of the signal integral

At each $\xi>0$ allow either of two local instruments. One uses the instantaneous ratio of spin to orbital angular speed on a free circular orbit with the calibration of Section 13.1. Section 15.4 replaces rates by a complete turn. The other measures $k_T$ by the opposite-velocity tidal experiment of Eq. (30) and reads $r^3 k_T/(2G)$. The instruments agree wherever both apply. The tidal experiment is also defined in vacuum, including flat regions with $m=0$.

Let $\ell(\xi)$ denote a choice of readings along the radius. The choice between spin and tides can vary with position. We require compliance with the local experiment at every sufficiently large $\xi$. Write $\mathcal R_t(M)$ for the following assertion.

**Instrument limit.** For every admissible instrument and every admissible arrangement, $\ell(\xi)\to M$ for a real number $M$. On noncompact spherical spaces we adopt this common radial limit as the extension rule for the total reading.

The definition uses no $D$, matter volume integral or conservation in time. One must establish existence of arrangements to avoid a vacuous universal quantifier. The [existence theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45) supplies one at every positive distance. By [station equivalence](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73) and Eqs. (20), (23) and (30), every admissible reading equals the same $m(r(\xi))$. Consequently

$$
\mathcal R_t(M)\quad\Longleftrightarrow\quad
M\ge0\quad\land\quad E_t=M<\infty .
$$

Here $E_t$ is the extended nonnegative integral of Section 12.3. The [real reading theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) follows by uniqueness of limits. If $E_t=+\infty$, every arrangement diverges to positive infinity and none gives a real value.

### 13.3　Endpoint terms and measurement conditions

Let $\mathcal A$ be the action. Along a variation $z_\lambda$ add the endpoint difference $F(b(z_\lambda))-F(a(z_\lambda))$. If both endpoints are fixed in a neighborhood of $\lambda=0$, the added term is constant and

$$
\left.\frac{d}{d\lambda}\right|_0
[\mathcal A(z_\lambda)+F(b(z_\lambda))-F(a(z_\lambda))]
=\left.\frac{d}{d\lambda}\right|_0\mathcal A(z_\lambda).
$$

The [variation lemma](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24) proves equivalence of having any given derivative on the two sides. For a fixed physical solution and fixed physical boundary conditions the local geometry, standards and readings are unchanged. This argument excludes changes of physical boundary conditions. The energy zero comes from the experimental calibration.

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

**Proof structure.** [Agreement of the four readings](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) combines the [station limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113), [weighted integral](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155) and [scale limits](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208). Sections 14.2 and 15.1 prove the finite and unbounded cases respectively. Everything to this point concerns a single time. No comparison of energies across times has been used.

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

If $M=0$, the profile vanishes identically. Restoring the factor gives $\lim sD_O=2\sqrt2\pi^2 GM/3$. See the [vanishing correction](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191), [kernel integral](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39) and [reference limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119).

### 14.3　Why measuring the sum suffices

For finite mass, $A\ge0$, $q\ge q_*$ and Section 14.1 imply that $A$ is integrable in proper volume. Pointwise, $s^{-2}\Phi(s^2 A)\to0$ with majorant $A/2$, so $sD_S(s)\to0$. This [vanishing invariant term](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164) gives the same large-scale coefficient for the total and the order term. If $M$ is unbounded, it will suffice to prove $sD_O(s)\to\infty$, since adding the nonnegative invariant term preserves this limit.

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

**Formal detail.** Lean lets $T$ grow with $k$, avoiding an estimate of the precise last crossing. The [last crossing](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78) and [integral lower bound](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127) use finite intervals. The [divergence proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152) passes to a nonnegative extended integral. This avoids interpreting a default integral value for a nonintegrable real function as a physical reading.

---

### 15.2　Finiteness, nonzero readings and spatial distribution

From $q_*<q\le1$ and Theorem 4, without an exterior boundary condition,

$$
M<\infty\quad\Longleftrightarrow\quad
\int_0^\infty D_S(s)\,ds<\infty
\quad\Longleftrightarrow\quad D_O(s)=O(s^{-1})\quad(s\to\infty).
\tag{25}
$$

The total version of Eq. (24) adds the equivalent test $D(s)=O(s^{-1})$. Write $\mathcal B(D)$ for this tail condition. There exist $s_0>0$ and finite $b$ such that whenever $s\ge s_0$, $sD(s)\le b$. A finite limit is eventually bounded. Conversely, Section 15.1 implies divergence of the scaled reading whenever mass is unbounded. See the [finiteness tests](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70).

**Constraints across scales.** For $0<s\le t$, compare the pointwise responses in Eq. (3) first and integrate over both channels to get

$$
s^3 D(s)\le t^3 D(t),\qquad sD(t)\le tD(s).
$$

The first inequality uses monotonicity of $\Phi$ on the nonnegative axis. The second uses the decrease of $\Phi(v)/v^2=1/(1+v^2)$, checking $v=0$ separately. A zero at any one scale forces zeros at every positive scale. Since density is continuous and nonnegative away from the center, if $\epsilon>0$ somewhere then $A>0$ on an interval by Eq. (20). This gives a positive reading at every scale. Conversely, if $\epsilon=0$ everywhere, the center gives $m=0$, so Eq. (21) implies $A=B=0$. For any prescribed $s_*>0$,

$$
D(s_*)\ne0\ \Longleftrightarrow\ E>0\
\Longleftrightarrow\ \exists\,\xi>0,\ \epsilon(\xi)>0 .
$$

This tests the sign and allows infinity. Both the [scale constraints](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50) and [visibility test](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29) concern the sum.

**A volume test.** Set $V(b)=\operatorname{Vol}\{x:B(x)>b\}$ and $z=s^{-2}$. Layer integration gives

$$
\frac{z}{2}V(z)\le sD_O(s)=
\int_0^\infty\frac{2zt\,V(zt)}{(1+t^2)^2}\,dt .
$$

If $J_O<\infty$, then $b^{3/2}V(b)\le J_O/\kappa$ controls large thresholds. Boundedness of $bV(b)$ near zero now gives a global bound $bV(b)\le C$. Substitution on the right gives $C\pi/2$ as an upper bound. Use the left side for the converse. Thus under this hypothesis finiteness of energy is equivalent to $\limsup_{b\downarrow0}bV(b)<\infty$. See the [superlevel-set criterion](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50).

---

### 15.3　How the conserved sum fixes gravitational energy

Let $T$ be any set of times with $t_0\in T$. Each $t$ supplies metric and matter data as in Section 12, with common $G$ and units. Each chart has zero extrinsic curvature. Comparing such charts does not construct a four-dimensional solution for an arbitrarily evolving spatial metric.

**Conservation corollary.** Suppose that for all $t\in T$ and $s>0$ we have $D_t(s)=D_{t_0}(s)$. Then all extended instrument limits coincide, $E_t=E_{t_0}$ and $E_{t_0}+B_{\mathrm{bind},t}=E_{\mathrm{prop},t}$. A unique real $M$ is reported at every time if and only if $\mathcal B(D_{t_0})$ holds. For any prescribed $s_*>0$, strict positivity of that real number is equivalent to the additional condition $D_{t_0}(s_*)\ne0$.

**Proof.** First obtain $\mathcal R_t$ from local experiments at one time and the scale limit from Theorem 4. We now use conservation across times for the first time,

$$
E_t=\lim_{s\to\infty}C_GsD_t(s)
=\lim_{s\to\infty}C_GsD_{t_0}(s)=E_{t_0}.
$$

The outer equalities are single-time results. The middle equality uses only the sum of the two curvature responses in common units. The components need not be conserved separately. No time derivative is exchanged with a limit at infinity. In fact agreement at all sufficiently large scales for each $t$ suffices. See the [proof for the unsplit squared norm](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68).

Section 15.2 equates the reference bound with $E_{t_0}<\infty$. Section 13.2 then forces the reported real value to equal this number and supplies at least one instrument arrangement. The nonzero test gives positivity. Section 12.3 ensures finiteness of both terms in the following identity at every time,

$$
M=E_{\mathrm{prop},t}-B_{\mathrm{bind},t}
=\int_{\Sigma_t}\epsilon_t\,dV_t
-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

The conserved real number includes the negative binding contribution. No separate conservation law for proper matter energy or binding was imposed. The [metric theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) gives both extended and real conclusions. The [finite balance identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66) justifies subtraction.

**How fixed space provides the premise.** In a common proper-distance coordinate fix $r_t^2=r_{t_0}^2$. Positive radii give $r_t=r_{t_0}$ and uniqueness of differentiation gives $q_t=q_{t_0}$. The spatial curvature and volume in Eqs. (17) and (18) are fixed, so $D_t=D_{t_0}$. The [static implication](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) stops here. It uses neither equality of energy nor stationarity of the lapse. For fixed space, Eq. (20) also fixes the enclosed mass directly. The scale argument identifies that same quantity from the observable sum and permits the weaker comparison of Section 15.5.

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

Substitution in the free-motion and transport equations gives a complete turn. Whenever $E>0$, monotonicity ensures such records at every sufficiently large radius. See [connection invariance](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34), [trajectory construction](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68) and [existence of distant records](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45).

Thus for each $M>0$, $\mathcal G(M)\Longleftrightarrow\forall t,\ \mathcal R_t(M)$. The reverse direction uses the nonvacuity just proved. The forward direction uses uniqueness of the limit of actual records and Section 15.3. Hence

$$
(\exists!\,M>0,\ \mathcal G(M))
\ \Longleftrightarrow\ \mathcal B(D_{t_0})\ \land\ D_{t_0}(s_*)\ne0 .
$$

If the tail bound fails, records exist and all diverge. Flat vacuum has no forward free circular turn. Neither case reports a positive real number. See the [complete-turn theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90).

**Realization in coordinate time.** With real time and a continuous normalized central clock, Section 12.2 supplies a common $N(\xi)$. For any starting time $t_i$ take $t(\tau)=t_i+\Gamma\tau/N(\xi)$, which increases strictly. The [coordinate-time theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) verifies this realization separately.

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

Lean checks [sampled conservation](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98), [finiteness](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36), [stability](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78), the [error limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155) and the [equality case](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) separately.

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

Thus $m(R)=o(R)$. Compactness, orbital speed and precession per revolution tend to zero. This estimate cannot be improved to $m(R)=O(1)$ in general. Time conservation propagates finiteness of a known information integral. The initial value itself still needs to be checked. See the [uniform tail](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178), [compactness decay](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73) and [consequences across times](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75).

### 16.2　Changing the response function

Replace $\Phi$ by a measurable nonnegative $L$ satisfying $L(v)\le C\min(v^p,1)$ with $p>3/2$. For $0<\nu<2p$,

$$
\int_0^\infty s^{3-\nu}D_{j,L}(s)\,\frac{ds}{s}
=\frac12\left(\int_0^\infty L(v)v^{-1-\nu/2}\,dv\right)
\int_\Sigma a_j^{\nu/2}\,dV_h .
$$

Here $D_{j,L}$ uses $L$ in Eq. (18). Substitute $v=s^2a_j$ to obtain the formula. The logarithmic scale integral selects $\nu=3$ and the ordinary scale integral selects $\nu=2$. On a space of infinite volume these impose distinct integrability conditions. See the [Mellin integral proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103).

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

**One instrument on two metrics.** The integrand bound for Eq. (26) gives $\sup_{s>0}D(s)\le (J_S+J_O)/\kappa<\infty$. Nevertheless $sD(s)\to+\infty$. Compare this metric with the finite one in Appendix A.1. Any common calibrated gyroscope admits complete turns at all sufficiently large distances in both. All readings diverge here and tend to $a/(16G)$ there. See the [unbounded metric](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99), [spatial completeness](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39) and [paired experiments](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25).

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

Here $A(x_j)$ denotes the intensity at dimensionless radius $x_j$. In the gaps choose $y_j=9R_j$. Then $A(y_j)=0$ and $a^2 B(y_j)=O(y_j^{-3})$. Thus neither local intensity has a limit at infinity. See the [two subsequences](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67) and the [pointwise counterexample](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83).

### 17.2　Why integrated tails still vanish

On each layer $f'$ is bounded by a constant times $R_j^2$, so both $a^2A$ and $a^2B$ are uniformly bounded. Its proper volume is $O(a^3R_j^2 h_j)=O(a^3d_j)$. Since $\sum_j d_j=1$, the layers have finite total contributions to both logarithmic integrals. In the distant gaps the integrals are bounded by a constant times $\int_1^\infty x^{-5/2}\,dx$. Thus the [all-scale information is finite](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106).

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

The [necessary components](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68) follow from the full four-dimensional Killing equation without assuming a spherically symmetric candidate. See also the [direct obstruction](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98), [global space](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30) and [metric component equations](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74).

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

Since $Y$ is time independent, $T(n,n)=3C_0$ and the mixed normal-spatial components vanish. Along each unit spatial direction the pressure is $\Lambda-3C_0=C_0(-3+2/N)$. This gives precisely the stresses needed in Section 18. The [internal field equations](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71) and the [stress variation](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77) are checked separately.

### 18.2　Relation to global calibration

The constrained field and metric are consistent with each other. This tests logical compatibility. We claim neither perturbative stability nor a model of the actual matter content of the universe.

For the uniqueness question alone one may set $\delta=0$, so $N=1$. With the unconstrained Lagrangian $\mathcal L=-a^2 C_0 X$ the same map gives $\epsilon=3C_0$ and $p=-C_0$. The [constant-lapse variant](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67) retains the same spatial curvature and information curves. This separates two questions. Does fixed space force time-translation symmetry? Do the available instrument standards select a unique total on the universe?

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

Only when $V_*<\infty$, add $\alpha V_*^{1/3}/G$ to the order-channel expression in Eq. (24). Every $\alpha>0$ agrees with all cluster instruments and the flat zero, yet gives a different positive finite value $\alpha(2\pi^2)^{1/3}a/G$ on the sphere. The [agreement theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26) and [nonuniqueness proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78) show that these requirements do not select $\alpha$.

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

This is a smooth anisotropic stress solution with no radial energy flux. Both $J$ values are finite and constant, yet the exterior tidal calibration (30) gives $-\mu$. It violates the weak energy condition and cannot be realized by ordinary particles on circular orbits. Excluding it requires a matter restriction. See [flat vacuum](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45) and the [negative-mass stress solution](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135).

### 20.2　A translation-invariant noncompact system

Take the spacetime metric $-dt^2+dz^2+a^2d\Omega^2$, $z\in\mathbb R$. The principal sectional curvatures are $a^{-2},0,0$, giving $A=1/(3a^2)$ and $B=\sqrt2/(3a^2)$. The field equations give $\epsilon=C_0$, $p_z=-C_0$, $p_{\perp}=0$ with $C_0=1/(8\pi Ga^2)$. The angular identity map to the unit two-sphere with $\mathcal L=-a^2C_0 X/2$ realizes this stress. Space is complete and the dominant energy condition holds.

Both intensities are positive constants, so both curves in Eq. (18) are infinite at every positive scale. The [complete cylinder](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69) shows that fixed geometry alone does not imply spatial integrability of information.

Every intrinsic local scalar respecting translations is constant along $z$. More generally take a nonnegative translation-invariant measure on space. Split space into $[n,n+1)\times S^2$ for $n\in\mathbb Z$. Every slab has the same measure, so countable additivity forces a total of zero or infinity. Such a [measure](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119) cannot give a finite nonzero total for every fixed space. General nonlocal gravitational energy need not have this additivity.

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

Locality makes $U_k$ open. Every finite prefix extends to a compact-source standard of mass greater than $k$. By correctness this extension belongs to $U_k$, so $U_k$ is dense. The Baire category theorem gives an element common to all $U_k$. Choosing successively later steps gives a subsequence tending to positive infinity. See [extension to a standard](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125), [diagonal selection](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73) and the [proof of Proposition 6](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87).

Both proofs realize smoothness, finite information and unbounded outputs on one solution. A procedure may be correct on compact sources while lacking a finite limit for some wider inputs. Section 15.5 uses an infinite sequence and gives no such universal guarantee.

---

## 21　Conclusions and scope of the tests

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

Commutation with the simple-spectrum $D$ forces a diagonal matrix. Commuting also with $P_+$, whose entries are all $1/d$, forces equal diagonal entries. Thus every $K_a^\dagger K_b$ is scalar. Choose a nonzero $K_a$. Then $K_a^\dagger K_a=\lambda I$ with $\lambda>0$, so division by $\sqrt\lambda$ gives a unitary. All $K_b$ are multiples of it and trace preservation gives the same unitary conjugation. See [Eq. (32)](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101), the [intertwining relations](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124) and the [commutant proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158).

### 21.5　What the formal proofs establish

The quantum proofs begin with operator and Hilbert basis conditions or with finite complex matrices. For finite channels Lean starts with linearity, complete positivity and trace preservation. It applies the map to half of an unnormalized maximally entangled state, factors the positive matrix and [constructs a Kraus representation](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63). The [dilation proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72) and [matrix proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751) give separate derivations. The stability proof includes the trace norm estimate with finite ancillas and the supremum over ancilla dimensions.

The gravitational inputs are the metric functions, regularity, matter restrictions and field equation components of Section 12. The formalization checks frame differentiation, coordinate changes, nonnegative integrals, limits, local measurement equations and counterexamples. The choice of physical model, empirical adequacy of the instrument rules and interpretation of the common radial limit as total energy require physical judgment and experiments.

Kernel checking establishes validity relative to each declaration's stated premises. A dependency audit can detect specified forbidden dependencies. Names and call graphs alone cannot establish equivalence of physical concepts. Appendices B and C give proof entry points and the replay record.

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
| 2–3 | Projection and quantum signal | [Density.HS.haar_signal](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) |
| 4–6 | Three-state test | [Kraus.theorem2](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) |
| 7–9 | Diamond-norm bound | [Kraus.theorem3](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) |
| 11–12 | Metric to Einstein tensor | [MetricChart.einstein_eq](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) |
| 13.1 | Instrument calibration | [Apparatus.measured](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151) |
| 13.2 | Real instrument limit | [EinsteinInput.station_value](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) |
| 14–15.1 | Agreement of four readings | [Data.theorem4](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) |
| 15.3 | Fixed space implies the law | [EinsteinInput.static_law](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) |
| 15.3 | Gravitational energy | [EinsteinInput.gravitational_energy](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) |
| 15.4 | Complete turns alone | [EinsteinInput.gyroscope_energy](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) |
| 15.4 | Coordinate time | [EinsteinInput.timed_limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) |
| 15.5 | Sparse-scale law | [EinsteinInput.sampled_energy](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98) |
| 15.5 | Sharp coefficient | [EinsteinInput.sampled_sharp](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) |
| 17, A.1 | Finite and divergent readings | [Radial.spin_examples](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) |
| 18–19 | Closed universe | [World.full_counterexample](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) |
| 20 | Three obstructions | [Radial.energy_obstructions](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) |
| 20.3 | Finite-region procedure | [Stream.finite_observer](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87) |

### B.1　Dependencies in the gravitational proof

Read the static implication before the metric theorem. The former takes fixed spatial geometry only as far as invariance of the signal. The latter starts with that invariance and uses separate scale limits at each time to prove energy equality. Its [20 checked paths](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L136) include metric differentiation, field equations, instruments, the lower bound for divergent integrals and the finite binding correction.

The complete-turn theorem has [18 checked paths](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L82), with records defined from differential equations for spin components. The sampling theorem has [13 paths](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L53) and uses single-time limits directly. It does not call the metric theorem for exact conservation at every scale. See Appendix C for commands.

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

## Appendix C　Verification results and reproduction

### C.1　Replay record

The proof revision is [f26c67e8dea9](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder.lean). We used Lean 4.24.0, pinned Mathlib, Python 3.12.16, SymPy 1.14.0 and mpmath 1.3.0 [19–21]. The table summarizes the [run log](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/RESULTS.txt).

| Check | Result |
| --- | --- |
| Build and kernel replay | 177 modules, 4,545 declarations, 3,474 theorem constants |
| Transitive axioms | Only `propext`, `Classical.choice`, `Quot.sound` |
| Proof dependencies | 41 roots, 332 paths, 38 dependency separation checks |
| Paper index | 173 entries, 32 numbered equations, 562 distinct proof citations |
| Algebra and numerics | 30 groups, 181 exact scalar residuals, 56 assertions, 21 numerical comparisons |
| Appendix D checks | 11 groups, 90 exact residuals and 9 groups, 80 exact residuals |

Replay imports only external dependencies. Totals include generated helper theorems. One theorem identical to an upstream entry was replayed under a fresh name. Local axioms, incomplete proofs and unsafe or partial definitions fail the audit.

Checks cover cited modules, names and lines, numbering, formulas, proof links, nine printed values in Appendix A and four Lean extracts in B. They cannot certify translation quality. The [original questions](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/REVIEW.txt) and [moving metrics](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/MOVING.txt) have separate symbolic checks. Limits require proofs.

[Nine external applications](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/Applications.lean) test static binding and positivity, sparse sampling, divergence, similar preparations, closed slices, end conservation, dilation speeds and examples with zero and positive mass. All 30 [regression tests](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/TESTS.txt) passed, including altered formulas, links and values and rejection of added axioms, unfinished proofs and unsafe definitions.

### C.2　Reproduction

Install Git, elan and Python 3.10 or later. Run the following commands in `symmetry-order/verification`. The first run downloads the pinned dependencies.

```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace
```

The last command traces the metric theorem. Append `Radial.EinsteinInput.gyroscope_energy` or `Radial.EinsteinInput.sampled_energy` to `--trace` for the complete-turn or sparse-scale proof. Look for `AUDIT OK` and `Lean: passed.` in a full run. Running `verify.py` alone does not invoke Lean.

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

Here $G$ denotes a group only in this discussion. Since $P$ is a Hilbert–Schmidt orthogonal projection, $w_G=\operatorname{Tr}[\rho\,P(\rho)]=\operatorname{Tr}[(P\rho)^2]$. Thus $S=w_G$ and $O=w_0-w_G$. Subtracting expectations avoids preparing an indefinite residual as a state. See the [observable](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30), [trace identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38) and [two protocols](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67).

Closed unitary evolution preserves purity while allowing conversion between components. Order here quantifies deviation from the chosen symmetry. A link to crystallinity or thermodynamic order would require separate evidence. Dividing both terms by their sum makes the normalized sum one and removes the dynamical test.

For example, average identity and phase flip on a qubit. A diagonal pure state gives $(S,O)=(1,0)$. A balanced pure superposition twirls to the maximally mixed state and gives $(1/2,1/2)$. Both components change at fixed total. Specifying the group is part of the experiment.

**Reconstruction.** For readings $I$ and a target $E$ on a state space, equality of readings implies equality of energies for every pair exactly when some function $F$ on attained readings satisfies $E=F\circ I$. Choose one representative at each reading. Equality on each fiber makes its energy independent of that choice. The converse follows by substitution. Distinct levels in Section 10.2 show that purity fails this [test](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93). Physical trajectories may obey additional dynamical constraints.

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

Thus vanishing of the left side is necessary and sufficient for energy to scale with size between the two preparations. Their profiles can differ at small scales. See the [extended limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31) and the [proportionality test](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92).

If the absolute discrepancy on the left is eventually bounded by $\delta$, the energies per unit length differ by at most $C_G\delta$. The raw difference tending to zero says little. Curves with different finite energies both tend to zero. The comparison must include relative probe length.

If $D_1(\lambda s)=D_0(s)$ for all sufficiently large $s$ with $\lambda>0$, a real report for the reference preparation alone suffices to obtain

$$
E_1=\lambda E_0 .
$$

Evaluate the same limit with a rescaled argument. If the tails also agree at the same physical probe lengths and $0<E_0<\infty$, then $\lambda=1$. See the [scaling identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48), [instrument reading](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58) and [rigidity result](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64).

For a common dimensionless cluster profile, the spatial metric scales by $\lambda^2$, the volume element by $\lambda^3$ and curvature intensities by $\lambda^{-2}$. In Eqs. (18)–(19) both curves dilate horizontally while each logarithmic integral stays fixed. The energy $E=a/(16G)$ in Appendix A.1 doubles with $a$. This [comparison](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114) does not specify the evolution of one expanding object. That requires a calculation with a moving metric.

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

The proof proceeds from [normalization](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93), [connection uniqueness](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129) and [differentiation](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214) to the [sectional terms](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102) and [field tensor](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238). It assumes no time translation symmetry and recomputes the geometry with a moving spatial metric.

---

### D.4　Recovering a sphere mass from local responses

Write $U=\dot R=HR$ and $Q=R'$. Use the Misner–Sharp mass in spherical symmetry [12, 13] as a reference. Substituting the squared gradient of areal radius gives

$$
m=\frac{R}{2G}(1+U^2-Q^2)
=\frac{R^3}{2G}(K_t+H^2).
$$

This geometric quantity belongs to a specified sphere. Its definition is insensitive to action endpoint terms. The expansion term vanishes on fixed space. In motion, even known intrinsic curvature must be supplemented by the magnitude of angular expansion. See the [two derivatives](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33) and [mass decomposition](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50).

Use the local responses $w_S,w_O$ in Eq. (18) before spatial integration. Put $\bar K=(K_t+2K_r)/3$. At a fixed positive probe length $s$, inverting $\phi(z)=z^2/(1+z^2)$ gives

$$
b_s(w)=\frac{1}{s^2}\sqrt{\frac{w}{1-w}},\qquad
b_s(w_S)=|\bar K|,\quad b_s(w_O)=\frac{\sqrt2}{3}|K_t-K_r|.
$$

The last term is the root mean square deviation of the three principal values. Supply the signs $\sigma$ and $\tau$ of $\bar K$ and $K_t-K_r$, taking positive signs at zero. Solving the two linear combinations gives

$$
K_t=\sigma b_s(w_S)+\sqrt2\,\tau b_s(w_O).
$$

Substitution recovers $m$ on this sphere. See the [inverse response](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31), [tangential curvature](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49) and [local recovery theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80). The two components, signs and motion data provide more information than their spatially integrated sum.

At finite intensity the response is strictly below one. Near saturation the inverse can amplify measurement errors. Section 15.5 bounds discrepancies in the tail of an integrated curve and supplies no noise bound for this local inverse.

**Loss of sign.** In common curvature units consider $(K_t,K_r)=(5,2)$ or $(1,4)$. Both have mean $3$ and spread $\sqrt2$. Each channel agrees at every probe length, yet the tangential curvatures differ. This [pointwise counterexample](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64) makes no claim of two global solutions satisfying all of Section 12.

---

### D.5　When sphere balance extends to a total

Choose the outward radial frame vector. Put $p=T_{11}$ and $j=T_{01}$, so outward energy flux density is $-j$. At fixed comoving $x$ we have $\dot U=\beta R$ and $\dot Q=(H-H_\parallel)Q$. Differentiate the geometric mass in D.4, then substitute two Einstein equations to obtain

$$
\dot m=\frac{R^2}{2G}(-U G_{11}+Q G_{01})
=4\pi R^2(-pU+jQ).
$$

For $j=0$ this gives $dm=-p\,4\pi R^2dR$. The factor $4\pi R^2dR$ is generally different from a change of proper volume on a curved slice. See the [geometric derivative](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86), [flux term](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99) and [pressure work](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109).

**Radial end test.** Specify an end on which the total is defined by the sphere-mass limit as $x\to\infty$. At each sufficiently large $x$, assume regularity and the stated equations between the two times, and time integrability of the following integrand. Integration on a finite sphere gives

$$
W_x=\int_{t_0}^{t_1}4\pi R^2 N(-pU+jQ)\,dt
=m(t_1,x)-m(t_0,x).
$$

Given a finite initial limit $m(t_0,x)\to E_0$, for every real $E_1$ we have

$$
m(t_1,x)\to E_1\quad\Longleftrightarrow\quad W_x\to E_1-E_0 .
$$

In particular, conservation is equivalent to $W_x\to0$. The proof adds and subtracts limits. It never interchanges time differentiation with a limit at infinity. The readings in D.4 satisfy the same [equivalence](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88).

Retain the signs of both contributions. A zero limit permits cancellation of pressure work against flux. Even when flux across a comoving surface vanishes, the pressure work must be checked. The fixed spheres of Section 12 satisfy a stronger geometric restriction.

If $R\to\infty$ and $m\to E$ is finite, D.4 further requires $K_t=-H^2+2GE/R^3+o(R^{-3})$. Finiteness implies this asymptotic form. Conservation of the sum alone does not supply the [necessary limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121). A closed three-sphere has no such end.

---

### D.6　An exact test for dilation of one system

In D.3 take proper time, $N=1$, $X=Y=a(t)>0$, with a fixed profile $f$ and $f(x)\to\infty$. Here $x,f$ are dimensionless and $a$ has units of length. Write $f_x$ for the coordinate derivative. D.4 gives

$$
m(t,x)=\frac{a f}{2G}\left[1+\dot a^2 f^2-f_x^2\right].
$$

**Dilation test.** Subscripts denote evaluation at two times. Assume the initial sphere-mass limit $E_0$ is real. For every real $E_1$ the following [equivalence](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58) holds.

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

If both limits are finite, the parenthesis on the right must vanish. Conversely, when it vanishes, sphere masses are already proportional at every radius and one may take the limit. See the [finite-sphere identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47) and [profile limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34).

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

**Step 1. Acceleration.** By D.6, $\dot a^2$ is constant near the observation time. If $\dot a_*\ne0$, differentiation gives $\ddot a_*=0$. If $\dot a_*=0$, the speed vanishes throughout the neighbourhood, again giving $\ddot a_*=0$. This includes the static case. See the [two speed cases](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179).

**Step 2. Radial derivative.** Evaluate all quantities at $t_*$. Finiteness gives

$$
f_x^2=1+\dot a^2 f^2-\frac{2Gm}{af},
\qquad \frac{2Gm}{af}\longrightarrow0 .
$$

Hence $f_x^2>1/2$ on a tail. Since $f\to\infty$, for each point on this tail there is a later point with larger value. The mean value theorem gives $f_x>0$ somewhere between them. The derivative is continuous and has no zero on the tail, so $f_x>0$ throughout it. See the [orientation proof](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142).

The first step compares nearby times. The second uses only a single mass limit and spatial regularity. Neither assumes a mass sign or an outward orientation of the profile.

---

### D.7.1　The ratio and product of mass and radius

**Step 3. Null directions.** At $t_*$ write

$$
R=af,\qquad A=\dot a^2 f-f_{xx},\qquad
B=1+\dot a^2 f^2-f_x^2 .
$$

Here $A,B$ are local abbreviations. Set $\ddot a=0$ in the tensor of D.3. Its [radial](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78) and [tangential](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214) contractions give

$$
\mathcal N_r=\frac{2A}{a^2 f},\qquad
\mathcal N_\theta=\frac{fA+B}{a^2 f^2}.
$$

Since $m=RB/(2G)$ and $B_x=2f_x A$, differentiation with two different radius weights gives

$$
\partial_x(m/R)=\frac{a^2 f f_x}{2G}\mathcal N_r,\qquad
\partial_x(mR)=\frac{a^4 f^3 f_x}{G}\mathcal N_\theta .
$$

Both coefficients are strictly positive on a tail. See the derivatives of the [ratio](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95) and the [product](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231).

**Step 4. Limits.** If $\mathcal N_r\ge0$, then $m/R$ is nondecreasing on a tail. Since $m$ has a finite limit and $R\to\infty$, the ratio tends to zero. It must therefore be nonpositive on that tail, giving $E_*\le0$. This proves the [radial bound](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200).

If $\mathcal N_\theta\ge0$, then $mR$ is nondecreasing on a tail. Fix a point $x_0$ there. We have

$$
m(x)\ge\frac{m(x_0)R(x_0)}{R(x)}\longrightarrow0
\qquad (x\to\infty).
$$

Thus $E_*\ge0$. See the [tangential bound](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251). Combine both bounds, then apply D.6 to any time with positive scale and a finite mass limit. The [result across times](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287) is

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

The [first](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27) and [second derivatives](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34) give an exterior with $f,f_x>0$ and $f\to\infty$. See [unbounded growth](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42) and [regularity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46).

**Determine the mass.** Substitute into D.6 and collect powers of $y$ to obtain

$$
m=\frac{t}{2G}(1-y^2/4+b y^3)(6b+b y^2/2-3b^2 y^3),
\qquad E(t)=\frac{3bt}{G}.
$$

Every $b$ gives a finite limit. See the [finite-sphere identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51) and the [limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63).

**Test the two conditions.** Substitution into the contractions in D.7.1 gives

$$
\mathcal N_r=\frac{-6b y^2}{t^2 f},\qquad
\mathcal N_\theta=\frac{b y(3+5y^2/4-6b y^3)}{t^2 f^2}.
$$

The parenthesis tends to $3$. On a tail the radial condition is equivalent to $b\le0$ and the tangential one to $b\ge0$. See the [contractions](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72), [sign tests](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92) and [family theorem](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113).

| Parameter | Radial test | Tangential test | End mass |
| --- | --- | --- | --- |
| $b>0$ | Negative | Positive | Positive, increasing |
| $b=0$ | Zero | Zero | Identically zero |
| $b<0$ | Positive | Negative | Negative, decreasing |

The middle row can be checked pointwise. At $b=0$ the mass and the Einstein tensor vanish at every regular sphere, with $\dot a=1$. See the [vacuum example](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125).

Finiteness and both null conditions are compatible, and zero end mass allows a varying scale. These examples specify only an exterior. They require no regular centre and assign no total energy to a closed universe.

---

### D.8　Both terms can grow on a compact isolated space

Take spatial topology $S^1\times S^2$ with $z$ of period $2\pi$. For $t,b>0$ let

$$
d\ell_4^2=-dt^2+t^2dz^2+b^2d\Omega^2 .
$$

Space is compact without boundary. The change $T=t\cosh z$, $Z=t\sinh z$ exhibits local flatness in the first two dimensions. Periodic identification in $z$ acts by an isometry. Only the circle expands. See [compactness](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40) and the [local metric identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50).

Substituting $N=1,X=t,Y=b,f=1$ in D.3 gives the mixed Einstein tensor $b^{-2}\operatorname{diag}(-1,-1,0,0)$. As in Section 20.2, $\epsilon=1/(8\pi Gb^2)$, longitudinal pressure is $-\epsilon$, and transverse pressure and flux vanish. The dominant energy condition holds. Each symmetry sphere has mass $b/(2G)$. A single sphere does not encompass all positions along the circle. See the [metric calculation](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49).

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

Both terms increase strictly at every fixed positive scale, as do their logarithmic integrals. All are finite at finite positive times. See the [period integral](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97), [exact coefficient](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81) and [strict inequalities](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146). This rules out universal conservation for the proposed curvature definition.

---

### D.9　The same slice can support different energy laws

Use conformal time $\eta$ in a closed universe. Write $v=da/d\eta$, $w=dv/d\eta$. Set $N=X=Y=a(\eta)$ and $f(\chi)=\sin\chi$. The round three-sphere gives

$$
D_S(s;a)=\frac{2\pi^2a^3s}{a^4+s^4},\qquad D_O=0,\qquad J_S+J_O=\frac{\pi^3}{\sqrt2}.
$$

At fixed $s$, the sums for $a=s$ and $a=2s$ are $\pi^2$ and $16\pi^2/17$. See the [local projections](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89), [log integrals](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25) and [fixed-probe test](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40).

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

![Figure 6　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.](figures/size.svg)

*Figure 6　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.*

Both solutions obey $dE_{\mathrm{mat}}=-p\,d(2\pi^2a^3)$. Pressure work accounts for the difference. See the [metric equations](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122), [dust](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70), [radiation](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90) and [work identity](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116).

---

### D.10　Equal readings and conservation along a trajectory

**Degeneracy on closed slices.** Fix a comoving sphere $\chi$. D.4 and the first field equation of D.9 give

$$
R=a\sin\chi,\qquad
m=\frac{R}{2G}\left(1+\frac{v^2\sin^2\chi-a^2\cos^2\chi}{a^2}\right)
=\frac{4\pi}{3}\epsilon R^3 .
$$

Take $\eta=\pi/2$ for dust and $\eta=\pi/6$ for radiation. Both solutions are expanding at radius $a=L/2$. Their full spatial curves agree pointwise. Radiation has twice the matter energy and twice the sphere mass at $\chi=\pi/2$. By D.1 even radius and both curves together fail to determine either quantity across these solutions. See the [mass formula](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136), [metric comparison](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24) and [reconstruction obstruction](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177).

**One trajectory.** Consider a noncompact spatially flat radiation solution. In fixed length units take $N=X=Y=\eta>0$ and $f(x)=x$. D.3 yields

$$
8\pi G\epsilon=3/\eta^4,\quad p=\epsilon/3,\qquad
K_t=K_r=0,\qquad m(\eta,x)=\frac{x^3}{2G\eta}.
$$

At every time and every positive probe length both components and their logarithmic integrals vanish. Yet the sphere mass at any $x>0$ decreases strictly in time and diverges as $x\to\infty$. See the [field equations](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70) and [trajectory counterexample](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110). A conserved spatial signal guarantees neither a constant sphere mass nor a finite total on the end.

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

\[21\] Lean proofs accompanying this article. [Archived sources and kernel replay driver](https://github.com/beiyu252/papers/tree/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal), revision f26c67e8dea9, 26 December 2026.

### Further reading for Appendix D

\[22\] A. K. Ekert, C. Moura Alves, D. K. L. Oi, M. Horodecki, P. Horodecki and L. C. Kwek. Direct estimations of linear and nonlinear functionals of a quantum state. [Physical Review Letters 88, 217901 (2002)](https://doi.org/10.1103/PhysRevLett.88.217901).

\[23\] S. M. Carroll. Lecture notes on general relativity. [arXiv:gr-qc/9712019 (1997)](https://arxiv.org/abs/gr-qc/9712019), §8.
