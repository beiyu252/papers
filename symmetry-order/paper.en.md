# Symmetry–order conservation, gravitational mass and spatial scale

**Nonlinear directional measurements and physical isolation**

Preprint · Version 5.2 · 28 December 2026 · Not peer reviewed

### Abstract

For a pair of preparations we measure symmetry gain $S$ and residual order gain $O$ by reductions in squared prediction loss. Combine the rate tensor $H$ with the spatial curvature matrix $C$. In common units the six-axis experiment at zero added bias gives, for $B=C+\operatorname{cof}H$,

$$
S=\frac I{1+D},\quad O=\frac{ID}{1+D},\quad
D=(\operatorname{tr}B)^2+\tfrac65\|\operatorname{dev}B\|_F^2 .
$$

The sum $I$ is conserved between slices that recover history preparations. We derive conditions from multiscale response and quantum output tests. In a closed universe two smooth histories share their entire past. Boundary closure alone is insufficient.

An independent balance experiment calibrates a volume reading. All volume-preserving scans on a slice agree. Fixed lengths in every direction imply conservation of the finite total. In dynamics, products of principal rates enter alongside curvature. We assume neither time translation symmetry nor energy conservation.

For spherical bodies with a regular centre and vacuum exterior, field equations and local signs give finite gravitational mass. Gain conservation permits recovery from a stored sum, one current symmetry reading and an areal radius. On a round three-sphere even the best positive additive fit to all cap masses has worst relative error about 40.41%. Gain conservation alone selects no universal physical energy.

**Keywords**　symmetry and order　histories　shear　quantum measurement　quasi-local mass

---

## 1　Questions and context

Rotation averaging removes directional dependence. Phase averaging erases coherence while preserving diagonal entries. Do the retained and discarded components have complementary intensities? Can a few input states certify conservation for a whole physical process? For spatial curvature, how much can the scale dependence of those intensities tell us about gravitational energy?

### 1.1　Terminology and related work

“Symmetry” denotes the structure retained by averaging over a chosen group. “Order” measures departure from that symmetry. The term carries no implication of decreasing thermodynamic entropy. Changing the group generally alters both components, whereas their sum depends only on the original signal. Purity, group averaging and asymmetry measures have a substantial literature [1–3]. We use “symmetry–order conservation” for a dynamical assertion under stated conditions. The decomposition alone contains no time information.

The use of a few states to characterize a quantum gate has precedents. Reich, Gualdi and Koch studied target gates [4]. Goerz, Reich and Koch used three inputs in dissipative control [5]. Mayer and Knill bounded process fidelity from state fidelities [6], and Wallman et al. used purity to characterize the unitarity of noise [7]. We retain the design with a nondegenerate mixed state, a coherent state and the maximally mixed state. We compare a single scalar before and after the map on each input without specifying a target gate. The questions concern the admissible parameter range and error exponents. These tests do not identify the implementing unitary.

General relativity distinguishes quasi-local mass, boundary energy and global quantities on closed universes [12–14]. We compare structural information with the Misner–Sharp mass in spherical symmetry. The calculation uses neither a canonical Hamiltonian, a net gravitational flux nor scattering of distant light.

### 1.2　Scope and conventions

In Part I, completely positive trace-preserving maps include noisy processes to be tested. In the geometric part we use signature $(-,+,+,+)$, set the speed of light to one and write $G$ for Newton's constant. In Part I, $c$ is the detector response parameter. A fixed space means that proper lengths in every spatial direction are fixed in common material coordinates. Local clock rates may vary with time.

An isolated whole includes the relevant matter and gravity, with no external inputs or interactions across the system boundary. This includes a whole space without boundary. Finiteness of mass is deliberately left open.

Sections 22–32 define the parts by prediction. Sections 33–54 add spatial rates. Sections 55–73 derive history identification from internal coupling and use directions and shear to measure gravitational totals. Appendix D distinguishes probe length, body size and expansion. Appendix E tests complete time records and precision in triaxial vacuum. Appendix F tests isolation, scanning and mass calibration using cofactors of the rate tensor.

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

**Uniqueness of the operator.** For $c\ge0$, assign the scalar $(1+cp^2)^{-1/2}$ to each eigenspace. This gives a positive solution $B$ of $B^2(I+cA^2)=I$. Any positive solution commutes with its square and takes the same positive square root on each spectral subspace. Thus $B$ is unique. Both $Y_c=AB$ and $A^{3/2}$ are independent of coordinates. See [compactness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85), [uniqueness of the positive root](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116) and the [operator theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30).

**Strong continuity.** Represent a Hilbert–Schmidt operator $T$ by its square-summable columns $(Tb_j)_j$. Parseval's identity and interchange of two nonnegative sums show that adjoints, change of basis and unitary conjugation preserve the squared column norm. Strong continuity of $U_g$ makes every $U_gTU_g^\dagger b_j$ continuous. Finite-column approximation gives weak continuity in the column space. Strong continuity follows from

$$
\|V_gT-V_hT\|_2^2=2\|T\|_2^2-2\operatorname{Re}\langle V_gT,V_hT\rangle_2 .
$$

We can now integrate in the column space and apply the result to any vector. The [continuity proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78) and the [Haar theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) connect this construction to Eqs. (1) and (2). The result holds without a fixed finite-dimensional truncation.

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

For each $c>4/3$ a qubit channel and a choice of Eq. (5) satisfy the first condition but violate the second. Thus $[0,4/3]$ is the exact range valid uniformly over these designs. See the [Lean test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) and the [proof in an arbitrary orthonormal basis](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72).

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

Our diamond norm has no factor of $1/2$. It is the supremum of the induced trace norm over arbitrary finite ancillas [10]. The result takes bounds on the three errors as given. It does not include the statistical cost of estimating a spectral function from finitely many copies. The constants depend on dimension and spectral gap. For a small gap the bound may reduce to 2. See the [Lean error theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) and the [proof of Eq. (12)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91).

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

The infinite superposition is still normalizable and has infinite mean excitation. Only measured energy differences enter. The ground state of this device supplies no absolute zero for the universe. See the [two-level example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116) and the [unbounded excitation example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114).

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

Write $D=D_S+D_O$. The [pointwise identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98) and its [integrated form](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27) allow direct accumulation of the squared response norm without storing both curves. If the spatial metric is fixed in material coordinates, so are $A,B$ and the proper volume element. Every finite reading and any finite $J_S+J_O$ are then constant. For divergent integrals we have equality only in the extended reals. The bounded encoding $H(v)=v/(1+v)$, $H(\infty)=1$ is exactly invertible, although finite precision near saturation makes tail sizes hard to resolve.

---

## 12　Metric and matter assumptions

Begin with data at one time. Let $G>0$, with zero cosmological constant, spherical symmetry and zero shift. Use radial proper distance $\xi$ and areal radius $r$ defined by sphere area $4\pi r^2$. Allow a positive lapse $N$ that varies in space and time.

$$
d\ell_4^2=-N(t,\xi)^2dt^2+d\xi^2+r(\xi)^2d\Omega^2 .
$$

**Inputs.** The proper radial coordinate runs over $[0,\infty)$. At the center $r(0)=0$ and $q(0)=1$, where $q=dr/d\xi$. Both functions are continuous. On the positive half-line require $r>0$, $q>0$ and $q^2>2/3$, with the local differentiability used below. The matter density satisfies $\epsilon\ge0$. The normal and radial field equations are $G_{nn}=8\pi G\epsilon$ and $G_{11}=0$. We assume no finite volume integral, asymptotic flatness or timelike Killing field.

Lean expresses $q$ as a continuously differentiable function of $x=r^3$ on $x>0$. Frame calculations also use local differentiability of $N$ and its radial logarithmic derivative. The slope bound and the mean value theorem make $r$ strictly increasing and unbounded. Continuity then gives every positive radius, allowing a global change of radial variable. See [coverage](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64) and [coordinate agreement](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62).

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

Both the [curvature](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92) and [Einstein tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) calculations differentiate the metric coefficients. The [mass derivative](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74) follows from the component equations. At this point $m$ is a geometric quantity on a sphere. Section 13 establishes its relation to an independently calibrated reading.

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

Since $v^2<1/4$, the dominant energy condition holds. Nonnegative density is a matter assumption. Positivity of an information intensity gives no sign for the matter. See the [radial equation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114), [transverse pressure](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51) and [energy condition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102).

For fixed spatial geometry the right side of Eq. (22) is fixed. Normalize a continuous central clock by $N(t,0)=1$. The difference of $\log N$ at two times has zero spatial derivative and zero central value. The mean value theorem gives equality. The [central-clock proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156) is specific to this model. Energy recovery below does not require this normalization in advance.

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

Nonnegative addition remains valid even for infinite values. Subtract only once $E$ is finite. Gravity then contributes $-B_{\mathrm{bind}}$ relative to the proper matter sum. This is a global relation on the specified slices and requires no prescription for a local gravitational energy density in general spacetimes. See the [finite ball](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60) and [whole-space identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71).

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

The Lean proofs of the [phase rate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69), [complete turn](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94) and [existence of a trajectory](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113) check the differential equation, accumulated angle and realizability separately. A final orientation measured only modulo $2\pi$ is outside this protocol.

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

The comparison uses independently prepared solutions. The preparation parameter $L$ carries no assumption of mass conservation along a time evolution. See the [construction of standards](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30), [inertial bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97), [positive-mass calibration](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56), [zero point](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63) and [existence of an instrument](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159). This calibrates readings at finite positions. A rule for extending them to an entire space is still needed.

---

### 13.2　A global reading independent of the signal integral

At each $\xi>0$ allow either of two local instruments. One uses the instantaneous ratio of spin to orbital angular speed on a free circular orbit with the calibration of Section 13.1. Section 15.4 replaces rates by a complete turn. The other measures $k_T$ by the opposite-velocity tidal experiment of Eq. (30) and reads $r^3 k_T/(2G)$. The instruments agree wherever both apply. The tidal experiment is also defined in vacuum, including flat regions with $m=0$.

Let $\ell(\xi)$ denote a choice of readings along the radius. The choice between spin and tides can vary with position. We require compliance with the local experiment at every sufficiently large $\xi$. Write $\mathcal R_t(M)$ for the following assertion.

**Instrument limit.** For every admissible instrument and every admissible arrangement, $\ell(\xi)\to M$ for a real number $M$. On noncompact spherical spaces we adopt this common radial limit as the extension rule for the total reading.

The definition uses no $D$, matter volume integral or conservation in time. One must establish existence of arrangements to avoid a vacuous universal quantifier. The [existence theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45) supplies one at every positive distance. By [station equivalence](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73) and Eqs. (20), (23) and (30), every admissible reading equals the same $m(r(\xi))$. Consequently

$$
\mathcal R_t(M)\quad\Longleftrightarrow\quad
M\ge0\quad\land\quad E_t=M<\infty .
$$

Here $E_t$ is the extended nonnegative integral of Section 12.3. The [real reading theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) follows by uniqueness of limits. If $E_t=+\infty$, every arrangement diverges to positive infinity and none gives a real value.

### 13.3　Endpoint terms and measurement conditions

Let $\mathcal A$ be the action. Along a variation $z_\lambda$ add the endpoint difference $F(b(z_\lambda))-F(a(z_\lambda))$. If both endpoints are fixed in a neighborhood of $\lambda=0$, the added term is constant and

$$
\left.\frac{d}{d\lambda}\right|_0
[\mathcal A(z_\lambda)+F(b(z_\lambda))-F(a(z_\lambda))]
=\left.\frac{d}{d\lambda}\right|_0\mathcal A(z_\lambda).
$$

The [variation lemma](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24) proves equivalence of having any given derivative on the two sides. For a fixed physical solution and fixed physical boundary conditions the local geometry, standards and readings are unchanged. This argument excludes changes of physical boundary conditions. The energy zero comes from the experimental calibration.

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

**Proof structure.** [Agreement of the four readings](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) combines the [station limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113), [weighted integral](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155) and [scale limits](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208). Sections 14.2 and 15.1 prove the finite and unbounded cases respectively. Everything to this point concerns a single time. No comparison of energies across times has been used.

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

If $M=0$, the profile vanishes identically. Restoring the factor gives $\lim sD_O=2\sqrt2\pi^2 GM/3$. See the [vanishing correction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191), [kernel integral](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39) and [reference limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119).

### 14.3　Why measuring the sum suffices

For finite mass, $A\ge0$, $q\ge q_*$ and Section 14.1 imply that $A$ is integrable in proper volume. Pointwise, $s^{-2}\Phi(s^2 A)\to0$ with majorant $A/2$, so $sD_S(s)\to0$. This [vanishing invariant term](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164) gives the same large-scale coefficient for the total and the order term. If $M$ is unbounded, it will suffice to prove $sD_O(s)\to\infty$, since adding the nonnegative invariant term preserves this limit.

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

**Formal detail.** Lean lets $T$ grow with $k$, avoiding an estimate of the precise last crossing. The [last crossing](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78) and [integral lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127) use finite intervals. The [divergence proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152) passes to a nonnegative extended integral. This avoids interpreting a default integral value for a nonintegrable real function as a physical reading.

---

### 15.2　Finiteness, nonzero readings and spatial distribution

From $q_*<q\le1$ and Theorem 4, without an exterior boundary condition,

$$
M<\infty\quad\Longleftrightarrow\quad
\int_0^\infty D_S(s)\,ds<\infty
\quad\Longleftrightarrow\quad D_O(s)=O(s^{-1})\quad(s\to\infty).
\tag{25}
$$

The total version of Eq. (24) adds the equivalent test $D(s)=O(s^{-1})$. Write $\mathcal B(D)$ for this tail condition. There exist $s_0>0$ and finite $b$ such that whenever $s\ge s_0$, $sD(s)\le b$. A finite limit is eventually bounded. Conversely, Section 15.1 implies divergence of the scaled reading whenever mass is unbounded. See the [finiteness tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70).

**Constraints across scales.** For $0<s\le t$, compare the pointwise responses in Eq. (3) first and integrate over both channels to get

$$
s^3 D(s)\le t^3 D(t),\qquad sD(t)\le tD(s).
$$

The first inequality uses monotonicity of $\Phi$ on the nonnegative axis. The second uses the decrease of $\Phi(v)/v^2=1/(1+v^2)$, checking $v=0$ separately. A zero at any one scale forces zeros at every positive scale. Since density is continuous and nonnegative away from the center, if $\epsilon>0$ somewhere then $A>0$ on an interval by Eq. (20). This gives a positive reading at every scale. Conversely, if $\epsilon=0$ everywhere, the center gives $m=0$, so Eq. (21) implies $A=B=0$. For any prescribed $s_*>0$,

$$
D(s_*)\ne0\ \Longleftrightarrow\ E>0\
\Longleftrightarrow\ \exists\,\xi>0,\ \epsilon(\xi)>0 .
$$

This tests the sign and allows infinity. Both the [scale constraints](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50) and [visibility test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29) concern the sum.

**A volume test.** Set $V(b)=\operatorname{Vol}\{x:B(x)>b\}$ and $z=s^{-2}$. Layer integration gives

$$
\frac{z}{2}V(z)\le sD_O(s)=
\int_0^\infty\frac{2zt\,V(zt)}{(1+t^2)^2}\,dt .
$$

If $J_O<\infty$, then $b^{3/2}V(b)\le J_O/\kappa$ controls large thresholds. Boundedness of $bV(b)$ near zero now gives a global bound $bV(b)\le C$. Substitution on the right gives $C\pi/2$ as an upper bound. Use the left side for the converse. Thus under this hypothesis finiteness of energy is equivalent to $\limsup_{b\downarrow0}bV(b)<\infty$. See the [superlevel-set criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50).

---

### 15.3　How the conserved sum fixes gravitational energy

Let $T$ be any set of times with $t_0\in T$. Each $t$ supplies metric and matter data as in Section 12, with common $G$ and units. Each chart has zero extrinsic curvature. Comparing such charts does not construct a four-dimensional solution for an arbitrarily evolving spatial metric.

**Conservation corollary.** Suppose that for all $t\in T$ and $s>0$ we have $D_t(s)=D_{t_0}(s)$. Then all extended instrument limits coincide, $E_t=E_{t_0}$ and $E_{t_0}+B_{\mathrm{bind},t}=E_{\mathrm{prop},t}$. A unique real $M$ is reported at every time if and only if $\mathcal B(D_{t_0})$ holds. For any prescribed $s_*>0$, strict positivity of that real number is equivalent to the additional condition $D_{t_0}(s_*)\ne0$.

**Proof.** First obtain $\mathcal R_t$ from local experiments at one time and the scale limit from Theorem 4. We now use conservation across times for the first time,

$$
E_t=\lim_{s\to\infty}C_GsD_t(s)
=\lim_{s\to\infty}C_GsD_{t_0}(s)=E_{t_0}.
$$

The outer equalities are single-time results. The middle equality uses only the sum of the two curvature responses in common units. The components need not be conserved separately. No time derivative is exchanged with a limit at infinity. In fact agreement at all sufficiently large scales for each $t$ suffices. See the [proof for the unsplit squared norm](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68).

Section 15.2 equates the reference bound with $E_{t_0}<\infty$. Section 13.2 then forces the reported real value to equal this number and supplies at least one instrument arrangement. The nonzero test gives positivity. Section 12.3 ensures finiteness of both terms in the following identity at every time,

$$
M=E_{\mathrm{prop},t}-B_{\mathrm{bind},t}
=\int_{\Sigma_t}\epsilon_t\,dV_t
-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

The conserved real number includes the negative binding contribution. No separate conservation law for proper matter energy or binding was imposed. The [metric theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) gives both extended and real conclusions. The [finite balance identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66) justifies subtraction.

**How fixed space provides the premise.** In a common proper-distance coordinate fix $r_t^2=r_{t_0}^2$. Positive radii give $r_t=r_{t_0}$ and uniqueness of differentiation gives $q_t=q_{t_0}$. The spatial curvature and volume in Eqs. (17) and (18) are fixed, so $D_t=D_{t_0}$. The [static implication](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) stops here. It uses neither equality of energy nor stationarity of the lapse. For fixed space, Eq. (20) also fixes the enclosed mass directly. The scale argument identifies that same quantity from the observable sum and permits the weaker comparison of Section 15.5.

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

Substitution in the free-motion and transport equations gives a complete turn. Whenever $E>0$, monotonicity ensures such records at every sufficiently large radius. See [connection invariance](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34), [trajectory construction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68) and [existence of distant records](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45).

Thus for each $M>0$, $\mathcal G(M)\Longleftrightarrow\forall t,\ \mathcal R_t(M)$. The reverse direction uses the nonvacuity just proved. The forward direction uses uniqueness of the limit of actual records and Section 15.3. Hence

$$
(\exists!\,M>0,\ \mathcal G(M))
\ \Longleftrightarrow\ \mathcal B(D_{t_0})\ \land\ D_{t_0}(s_*)\ne0 .
$$

If the tail bound fails, records exist and all diverge. Flat vacuum has no forward free circular turn. Neither case reports a positive real number. See the [complete-turn theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90).

**Realization in coordinate time.** With real time and a continuous normalized central clock, Section 12.2 supplies a common $N(\xi)$. For any starting time $t_i$ take $t(\tau)=t_i+\Gamma\tau/N(\xi)$, which increases strictly. The [coordinate-time theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) verifies this realization separately.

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

Lean checks [sampled conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98), [finiteness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36), [stability](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78), the [error limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155) and the [equality case](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) separately.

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

Thus $m(R)=o(R)$. Compactness, orbital speed and precession per revolution tend to zero. This estimate cannot be improved to $m(R)=O(1)$ in general. Time conservation propagates finiteness of a known information integral. The initial value itself still needs to be checked. See the [uniform tail](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178), [compactness decay](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73) and [consequences across times](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75).

### 16.2　Changing the response function

Replace $\Phi$ by a measurable nonnegative $L$ satisfying $L(v)\le C\min(v^p,1)$ with $p>3/2$. For $0<\nu<2p$,

$$
\int_0^\infty s^{3-\nu}D_{j,L}(s)\,\frac{ds}{s}
=\frac12\left(\int_0^\infty L(v)v^{-1-\nu/2}\,dv\right)
\int_\Sigma a_j^{\nu/2}\,dV_h .
$$

Here $D_{j,L}$ uses $L$ in Eq. (18). Substitute $v=s^2a_j$ to obtain the formula. The logarithmic scale integral selects $\nu=3$ and the ordinary scale integral selects $\nu=2$. On a space of infinite volume these impose distinct integrability conditions. See the [Mellin integral proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103).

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

**One instrument on two metrics.** The integrand bound for Eq. (26) gives $\sup_{s>0}D(s)\le (J_S+J_O)/\kappa<\infty$. Nevertheless $sD(s)\to+\infty$. Compare this metric with the finite one in Appendix A.1. Any common calibrated gyroscope admits complete turns at all sufficiently large distances in both. All readings diverge here and tend to $a/(16G)$ there. See the [unbounded metric](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99), [spatial completeness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39) and [paired experiments](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25).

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

Here $A(x_j)$ denotes the intensity at dimensionless radius $x_j$. In the gaps choose $y_j=9R_j$. Then $A(y_j)=0$ and $a^2 B(y_j)=O(y_j^{-3})$. Thus neither local intensity has a limit at infinity. See the [two subsequences](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67) and the [pointwise counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83).

### 17.2　Why integrated tails still vanish

On each layer $f'$ is bounded by a constant times $R_j^2$, so both $a^2A$ and $a^2B$ are uniformly bounded. Its proper volume is $O(a^3R_j^2 h_j)=O(a^3d_j)$. Since $\sum_j d_j=1$, the layers have finite total contributions to both logarithmic integrals. In the distant gaps the integrals are bounded by a constant times $\int_1^\infty x^{-5/2}\,dx$. Thus the [all-scale information is finite](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106).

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

The [necessary components](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68) follow from the full four-dimensional Killing equation without assuming a spherically symmetric candidate. See also the [direct obstruction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98), [global space](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30) and [metric component equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74).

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

Since $Y$ is time independent, $T(n,n)=3C_0$ and the mixed normal-spatial components vanish. Along each unit spatial direction the pressure is $\Lambda-3C_0=C_0(-3+2/N)$. This gives precisely the stresses needed in Section 18. The [internal field equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71) and the [stress variation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77) are checked separately.

### 18.2　Relation to global calibration

The constrained field and metric are consistent with each other. This tests logical compatibility. We claim neither perturbative stability nor a model of the actual matter content of the universe.

For the uniqueness question alone one may set $\delta=0$, so $N=1$. With the unconstrained Lagrangian $\mathcal L=-a^2 C_0 X$ the same map gives $\epsilon=3C_0$ and $p=-C_0$. The [constant-lapse variant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67) retains the same spatial curvature and information curves. This separates two questions. Does fixed space force time-translation symmetry? Do the available instrument standards select a unique total on the universe?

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

Only when $V_*<\infty$, add $\alpha V_*^{1/3}/G$ to the order-channel expression in Eq. (24). Every $\alpha>0$ agrees with all cluster instruments and the flat zero, yet gives a different positive finite value $\alpha(2\pi^2)^{1/3}a/G$ on the sphere. The [agreement theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26) and [nonuniqueness proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78) show that these requirements do not select $\alpha$.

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

This is a smooth anisotropic stress solution with no radial energy flux. Both $J$ values are finite and constant, yet the exterior tidal calibration (30) gives $-\mu$. It violates the weak energy condition and cannot be realized by ordinary particles on circular orbits. Excluding it requires a matter restriction. See [flat vacuum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45) and the [negative-mass stress solution](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135).

### 20.2　A translation-invariant noncompact system

Take the spacetime metric $-dt^2+dz^2+a^2d\Omega^2$, $z\in\mathbb R$. The principal sectional curvatures are $a^{-2},0,0$, giving $A=1/(3a^2)$ and $B=\sqrt2/(3a^2)$. The field equations give $\epsilon=C_0$, $p_z=-C_0$, $p_{\perp}=0$ with $C_0=1/(8\pi Ga^2)$. The angular identity map to the unit two-sphere with $\mathcal L=-a^2C_0 X/2$ realizes this stress. Space is complete and the dominant energy condition holds.

Both intensities are positive constants, so both curves in Eq. (18) are infinite at every positive scale. The [complete cylinder](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69) shows that fixed geometry alone does not imply spatial integrability of information.

Every intrinsic local scalar respecting translations is constant along $z$. More generally take a nonnegative translation-invariant measure on space. Split space into $[n,n+1)\times S^2$ for $n\in\mathbb Z$. Every slab has the same measure, so countable additivity forces a total of zero or infinity. Such a [measure](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119) cannot give a finite nonzero total for every fixed space. General nonlocal gravitational energy need not have this additivity.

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

Locality makes $U_k$ open. Every finite prefix extends to a compact-source standard of mass greater than $k$. By correctness this extension belongs to $U_k$, so $U_k$ is dense. The Baire category theorem gives an element common to all $U_k$. Choosing successively later steps gives a subsequence tending to positive infinity. See [extension to a standard](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125), [diagonal selection](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73) and the [proof of Proposition 6](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87).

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

Commutation with the simple-spectrum $D$ forces a diagonal matrix. Commuting also with $P_+$, whose entries are all $1/d$, forces equal diagonal entries. Thus every $K_a^\dagger K_b$ is scalar. Choose a nonzero $K_a$. Then $K_a^\dagger K_a=\lambda I$ with $\lambda>0$, so division by $\sqrt\lambda$ gives a unitary. All $K_b$ are multiples of it and trace preservation gives the same unitary conjugation. See [Eq. (32)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101), the [intertwining relations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124) and the [commutant proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158).

### 21.5　What the formal proofs establish

The quantum proofs begin with operator and Hilbert basis conditions or with finite complex matrices. For finite channels Lean starts with linearity, complete positivity and trace preservation. It applies the map to half of an unnormalized maximally entangled state, factors the positive matrix and [constructs a Kraus representation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63). The [dilation proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72) and [matrix proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751) give separate derivations. The stability proof includes the trace norm estimate with finite ancillas and the supremum over ancilla dimensions.

The gravitational inputs are the metric functions, regularity, matter restrictions and field equation components of Section 12. The formalization checks frame differentiation, coordinate changes, nonnegative integrals, limits, local measurement equations and counterexamples. The choice of physical model, empirical adequacy of the instrument rules and interpretation of the common radial limit as total energy require physical judgment and experiments.

Kernel checking establishes validity relative to each declaration's stated premises. A dependency audit can detect specified forbidden dependencies. Names and call graphs alone cannot establish equivalence of physical concepts. Appendices B and C give proof entry points and the replay record.

---

## 22　From spatial patterns to prediction experiments

Part I splits a structural signal by an orthogonal projection. Appendix D.8 identifies a difficulty. One direction of a compact space can lengthen without external exchange, increasing both spatial curvature readings. In the flat radiation model of D.10 both readings vanish throughout an evolution in which the gravitational mass of a sphere changes. Renormalizing curvature alone can miss information about motion.

### 22.1　Three separate questions

**Measurement.** An observer predicts which of two equally likely preparations was used, based on a real score. First restrict the observer to tests invariant under a chosen physical symmetry. Then measure how much predictable structure remains. Both optimal gains have the same unit of squared loss. The symmetry, the preparations and the full set of accessible observables specify the experiment.

**Conservation.** Isolation concerns exchange with the exterior. The proof also asks whether observations at two epochs can simulate one another. Reversible closed quantum dynamics and complete gravitational data with unique reversible Cauchy development meet corresponding conditions. Partial records require a separate test.

**Reconstruction.** Let $I$ collect arbitrarily many invariant labels and let $L$ be the current system size. A single-valued relation $E=F(I,L)$ exists exactly when any two events with equal inputs give equal target readings. This [factorization criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93) leaves the choice of energy experiment open. Section 30 tests the criterion within a single cosmological history.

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

Always predicting zero incurs unit loss. The [mean squared loss](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L39) after a measurement is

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

The outer fit selects a symmetric template. The inner test measures the remaining signal. This [residual experiment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L70) requires no prior value of a total. Here “order” is structure missed by the symmetric templates. Directional arrangements or phase coherence may contribute to it. No general monotone relation with thermodynamic entropy is implied.

---

### 23.2　Decomposition and constraints across scales

**Theorem 7 (decomposition of optimal gain)**　Let $I=\sup_{A\in\mathcal A}J(A)$. For every additive subgroup $V$ we have $S_V+O_V=I$. Both terms are nonnegative and $0\le I\le1$. The symmetry being tested can change while the preparations stay fixed.

**Proof.** The zero score gives a lower bound and squared loss gives an upper bound. Expanding the cross moment yields

$$
2[L(A)-B(C,A)]-Q(A)+J(C)=J(C+A).
$$

For each $C$, translation is a bijection of the full score space. The inner optimum plus $J(C)$ therefore equals $I$. Taking the infimum over templates gives the [decomposition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L113). The residual predictor can always choose zero, so its optimal gain is nonnegative. Each term was defined by a separate optimization, and neither optimum needs to be attained. The [bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L115) also hold for a quadratic form with null directions.

### 23.3　What finer resolution adds

Suppose a finer measurement enlarges the score class from $V$ to $W$. Restrict the inner search in Eq. (34) to $W$ and call the resulting gain $\Delta(V,W)$. The same translation argument gives

$$
S_W=S_V+\Delta(V,W),\quad
O_V=O_W+\Delta(V,W),\quad \Delta(V,W)\ge0 .
\tag{35}
$$

Thus $U\subseteq V\subseteq W$ implies $\Delta(U,W)=\Delta(U,V)+\Delta(V,W)$. This is a [constraint across scales](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L127) when experiments refine one another. The increments along any finite nested chain sum to at most one. The bound does not control how much spatial volume lies far away. Instruments at two arbitrary wavelengths need not be nested. Section 27 treats spatial integration separately.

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

Density in the full space yields $I=\|d\|^2$. On the symmetric class, orthogonality reduces the first optimization to approximation of a projection. Theorem 7 then gives the second value. The Lean [representation theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Projection.lean#L82) starts with a dense realization and a continuous linear functional. The preceding paragraph gives the boundedness argument for the quotient construction. The general optimization theorem needs neither of these data.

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

**Proof.** By Eq. (33) a simulated score has at least the gain of the original. Taking a supremum gives the [processing inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L136). Apply it in the opposite direction and use Theorem 7 to obtain [conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L145). The two simulations need not be inverse functions. The proof assumes no invariance of a structural norm.

### 24.1　When simulation is available in only one direction

For any candidate score the [loss decomposes exactly](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L152) as

$$
I_P-J_Q(b)=[I_P-J_P(f(b))]+[q_Q(b)-q_P(f(b))].
$$

The first term is the shortfall of the simulated score from the earlier optimum. The second is the extra second moment removed by simulation. Both are nonnegative. Conservation holds exactly when for every $\epsilon>0$ a single candidate makes both terms smaller than $\epsilon$. Necessity follows by approaching the later supremum. Conversely the sum can then be made arbitrarily small, so the later supremum is at least the earlier one. This [equality criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L45) covers measurements attaining the optimal value only in a limit.

An instrument retaining only a constant independent of the preparation erases the label signal. Coarse graining within an isolated system may have precisely this effect.

For example, changing the symmetry class while retaining the optimum can change the symmetry gain. Theorem 7 only requires

$$
S_W(Q)-S_V(P)=-[O_W(Q)-O_V(P)].
$$

Section 26 gives an experiment that exchanges the two components exactly.

---

### 24.2　Quantum observables and gravitational Cauchy data

**Quantum systems.** Let the pullback $\alpha$ from later to earlier observables be a unital star-algebra isomorphism. Evolve both states as $\omega_{\pm,t}=\omega_{\pm,0}\circ\alpha$. The identity $\alpha(A^2)=\alpha(A)^2$ transports the label mean and the second moment of a self-adjoint score. The inverse isomorphism supplies the reverse simulation, proving [conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L86). In particular $\alpha(A)=U^\dagger A U$ works for any unitary. Each pair of epochs can use a different operator. No group depending only on time differences is required. The proof imposes no dimension bound on the underlying Hilbert space and applies to algebras of bounded observables.

**Classical gravity.** Let $\mathcal H$ be a space of physical solutions modulo gauge equivalence, with two probability measures for the preparations. Complete data include the spatial metric, extrinsic curvature, matter data and all retained gravitational degrees of freedom. Suppose that at both epochs evaluation $e_t:\mathcal H\to X_t$ is a measurable equivalence. Pull any bounded measurable score back by $e_t$. The pushforward integration formula applies to the score and its square. The sums at both epochs therefore equal the same optimum on solution space.

For either preparation measure $\nu$ and any bounded measurable score $A$, the identity is

$$
\int_{X_t} A^k\,d(e_t)_*\nu
 =\int_{\mathcal H}(A\circ e_t)^k\,d\nu,\qquad k=1,2.
$$

Composition with the inverse realizes any score on solution space as a present score. Each direction supplies one of the inequalities in Theorem 8.

This [history-space theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L22) treats compact and noncompact slices alike. Probabilities are normalized over preparations, with no normalization of spatial volume. The interpretation requires an appropriate well-posed initial value problem and measurable structure. Maximal globally hyperbolic development in general relativity provides context [27]. Global well-posedness of the Einstein equations is outside the Lean proof.

**Joint experiments.** A bijection of classical records with a different unitary at each record gives the [same result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Joint.lean#L33) on an algebra of operator-valued functions. Both preparations may be correlated. This example specifies no general dynamics of quantum gravity.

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

For any record map $r$, this value is preserved for every pair precisely when $r$ is injective. A merger of two points exhibits unit loss. An injection preserves whether the points coincide. The [Lean proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L79) uses real functions on arbitrary sets. For general probability spaces, a set-theoretic injection need not have a measurable inverse.

The quantifier “every pair” matters. A recorder can merge events three and four while preserving events one and two. Testing three against four reveals the loss. Testing one against two misses it entirely. Success for one experiment cannot certify that all degrees of freedom were recorded.

### 24.4　Why a reference matters

A statistic of just one point invariant under every bijection is [constant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L94), as seen by interchanging any two points. This quantifier ranges over all bijections. The realizable dynamics in a particular theory of gravity may form a much smaller class and allow other nontrivial invariants.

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

The optimization covers all self-adjoint matrices. Allowing off-diagonal scores gives no improvement. Substituting the optimizer and rotating back gives the [spectral formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Spectrum.lean#L105). The two parts for any additive subgroup [sum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L49) to (37).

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

Since $f_\tau'(y)=1/2-2\tau^2/(y+\tau)^2$ increases with $y$, summation by parts gives $\sum_i f_\tau'(z_i)(p_i-z_i)\ge0$. If the gains agree, every term on the right of (38) vanishes, so [the spectra agree](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Rigidity.lean#L36).

To see the sign explicitly, set $h_j=\sum_{i=1}^j(p_i-z_i)$. Majorization gives $h_d=0$ and nonnegative remaining partial sums. Then

$$
\sum_i f_\tau'(z_i)(p_i-z_i)
=\sum_{j=1}^{d-1}h_j\left[f_\tau'(z_j)-f_\tau'(z_{j+1})\right].
$$

Each term on the right is nonnegative. Even with repeated output eigenvalues, the positive coefficient in (38) forces entrywise agreement.

All three inputs therefore retain their purity. The [purity test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L262) of §5 yields one common unitary conjugation. Conversely, unitary conjugation preserves every spectrum, so (37) gives the claim. The [full proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) uses exact equality. The error bounds in §§7–9 concern a different statistic and cannot be transferred directly.

---

### 25.3　What is missing between two levels

In a two-level system of fixed size prepare the two basis states $\rho_0,\rho_1$. They have the same spectrum. Thus for any chosen symmetry subgroup, even with independently chosen observation classes,

$$
I_{\mathrm{tr}}(\rho_0)=I_{\mathrm{tr}}(\rho_1)=1/3 .
$$

Choose an independently specified energy observable $H=\operatorname{diag}(e_0,e_1)$ with $e_0\ne e_1$. The mean energies are $e_0,e_1$, respectively. A single-valued function reading only total gain and size would have to return two different values at one input.

The [obstruction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Levels.lean#L53) applies to any state label invariant under all unitary conjugations, including an array of arbitrarily many such labels. The swap matrix only establishes that the inputs lie in the same orbit. There is no claim that $H$ generates the swap or that the energy of a given isolated system changes with time. The relative orientation of state and energy observable is physical information absent from the spectrum of the state alone.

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

The same [squared difference identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L11) yields optimal gain $81/350$. The symbolic program in Appendix C separately checks these specific matrices, the optimum and a simultaneous rotation.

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

These [readings](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L72) allow a test of conversion. Keep the scoring rule fixed and [exchange the arms](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L104) of both preparations. The two parts switch places and the total remains unchanged.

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

Thus the [total alone](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L66) recovers the sum. If both parts are read, (39) also gives $x=2S/(1-2i)$ and $y=2O/(1-2i)$. To measure only the first input, set the contrast of the second arm to zero. Any record admitting two-way simulation with that experiment can then [recover](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L77) the input.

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

The first equality is an [identity of nonnegative integrals](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55), since $4\pi r_t^2d\xi$ is the shell volume. The second follows from Theorem 4. Calibration starts with local orbits, spin and the normal field equation, and the reading includes a binding correction. Pointwise conservation makes all $D_t(s)$ identical across epochs, so the limits agree. This [inference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110) holds in the extended nonnegative reals.

To see the sign of the gravitational term, substitute $q=dr/d\xi$ and shell density $\epsilon$ in (20). In the finite case, shell integration gives

$$
E_t=\int q\,\epsilon\,dV_h
=\int\epsilon\,dV_h-\int(1-q)\epsilon\,dV_h .
$$

The last term is the binding correction. By $q^2>2/3$ and $q>0$ both terms are finite when the left side is finite. For unbounded energy use the additive identity of nonnegative integrals to avoid subtracting infinities.

### 27.1　When is spatial rigidity enough?

With common radial labels, fixed lengths in every direction give $r_t^2=r_0^2$. Away from the centre the radii are positive. The radius functions on neighbouring spheres, and their first and second derivatives, therefore agree. Both spatial sectional curvatures agree, so identity maps simulate the experiments both ways. Apply Theorem 8, then (41). The [full proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) does not require identical clock rates. Regularity at the centre, vanishing radial pressure and the matter hypotheses of §12 remain in force.

---

### 27.2　Finiteness, strict positivity and uniqueness

Theorem 10 first gives a common limit. There is a unique finite real report precisely when $sD_0(s)$ admits a common finite upper bound at sufficiently large scales. Given this condition, choose any one fixed $s_*>0$. Strict positivity is then equivalent to $D_0(s_*)\ne0$. These criteria can be checked independently on the original data, as in §15.

**Finite with binding.** For the Plummer profile of scale $a>0$, the instrument gives the unique report $a/(16G)$ at every epoch, with strictly positive binding. On the same [metric data](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29) the calibration in §13 and the predictive experiment satisfy

$$
E_{\mathrm{prop}}-B_{\mathrm{bind}}=a/(16G).
$$

**Bounded readings can still diverge.** The positive-density noncompact cluster in §17 satisfies $0\le I_{t,\xi,s}<1/2$. Even $D_t(s)$ has a finite bound uniform in all epochs and scales. Yet mass grows without bound with radius, so $sD_t(s)$ tends to infinity. This is a [direct counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) for the new definition. Compressing local quantities into a finite interval leaves the volume weight in place.

In the notation of (28),

$$
\frac{Gm(r)}{r}=\frac{\lambda Z}{L}\longrightarrow0,\qquad
\frac{Gm(r)}{a}=\frac{\lambda xZ}{L}\longrightarrow\infty .
$$

Mass relative to radius can fall while accumulated mass rises. Smallness of the first expression gives no uniform bound on the second.

**Zero and closed extensions.** Two zero inputs yield [zero](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L53) gain, consistent with the calibration of a flat empty region. On the closed geometry of §18, even recovery of all original local responses through (40) still [permits](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L59) the two different positive extensions of §19. Spaces without an outer end require a specified whole-slice rule.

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

The first formula follows directly from (40). The second uses only symmetry and bilinearity of the metric. For any two positive definite metrics $h,k$ this gives the [equivalence](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L61)

$$
(\forall v,w,\ I_h(v,w)=I_k(v,w))\quad\Longleftrightarrow\quad h=k.
$$

This is precisely the condition of no expansion or contraction in any direction. Volume alone is insufficient. For instance, stretching three orthogonal edges by $2,1/2,1$ keeps the volume fixed and quadruples the squared length of the first edge.

In three dimensions take a basis $e_1,e_2,e_3$ and the three pairwise sums. The basis gives the three diagonal entries of the metric matrix. For each sum, subtract the two diagonal readings and halve the result to obtain the corresponding off-diagonal entry. These six settings test anisotropic changes at each point.

### 28.1　Meaning of the family of readings

Under this identification every single-valued [functional](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L77) of the complete spatial metric and fixed markers stays constant with this family of totals. An entire family is used, with variable directions at every point. A spatial integral of them can discard data needed for polarization.

For repeated fresh measurements this conservation is equivalent to spatial rigidity. It transmits known rigidity and cannot also serve as an independent dynamical proof of rigidity. For stored experiments recover the reference metric first. An independently measured linear deformation $B$ then gives the [deformed reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L85) $h(Bv,Bw)$.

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

If the directional totals are fixed throughout the collar, $J,B$ remain fixed, hence $T=0$ and $H$ is fixed. Even with clock rates depending on position and time this gives [conservation on every surface](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L114). A fixed aggregation function applied to the full family of masses therefore [stays constant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35).

Without rigidity, write $R_t,C_t$ for the two geometric quantities. When $R_u>0$, [subtraction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L85) gives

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

The shape integral cancels between epochs, giving [(44)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceMotion.lean#L60). No smallness expansion of that integral is involved.

In particular, using $A_0=4\pi R_0^2$ separates the contributions,

$$
\int T_t^2\,dA_t=16\pi R_0^2 v_t^2,\qquad
\int H_t^2\,dA_t=\int H_0^2\,dA_0.
$$

The first retains squared velocity. In the second the scaling of squared mean curvature exactly cancels the scaling of area.

### 28.4　An outer limit

Along one family of surfaces suppose $R_0\to\infty$ and $M_u$ has a finite limit. Then $M_t$ has a finite limit [if and only if](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L118) $v_t^2=v_u^2$. In that case the limits scale in proportion to the size. Otherwise the right-hand side grows without bound in magnitude as the cube of the radius. The criterion tests the second limit given the first. It does not guarantee the first. On finite surfaces the velocity term need not vanish.

---

### 28.5　Spheres under nonuniform deformation

Use a dimensionless material label $x$. Let $R_0(x),X_0(x)$ be the reference area radius and radial width. Record two experiments with inputs $(R_0,X_0)/\ell$ and $(R_0,2X_0)/\ell$. Suppose each record admits two-way simulation with its original experiment. Decode the two stored totals by (40) as $d_1,d_2$. Then

$$
R_0=\ell(2d_1-d_2),\qquad X_0=\ell(d_2-d_1).
$$

Recovering functions on a neighbourhood recovers their derivatives. The first setting alone cannot [distinguish](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Rods.lean#L70) length pairs $(1,2)$ and $(2,1)$.

Supply measured tangential and radial stretches $\lambda,\beta>0$ and a clock rate $N>0$. Set $R=\lambda R_0,\ X=\beta X_0$ and take $U=R_0\partial_t\lambda/N,\ Q=\partial_x(\lambda R_0)/X$. In spherical symmetry (43) gives $m=R(1+U^2-Q^2)/(2G)$. Subtract at the same marker,

$$
m_t-\frac{\lambda_t}{\lambda_u}m_u
=\frac{R_t}{2G}\left(U_t^2-U_u^2+Q_u^2-Q_t^2\right).
\tag{45}
$$

This [reconstruction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94) distinguishes velocity and radial gradients. If the limits $m_u\to M$ and $\lambda_t/\lambda_u\to b$ at the outer end are finite, then $m_t\to E$ precisely when the right-hand side tends to $E-bM$. This [criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L115) allows cancellation between the two corrections.

To make the required deformation data explicit, substitution gives

$$
Q=\frac{(\partial_x\lambda)(2d_1-d_2)
+\lambda(2\partial_xd_1-\partial_xd_2)}{\beta(d_2-d_1)} .
$$

This requires consistent labels and units in a neighbourhood and nonzero reference radial width. Two numbers on a single sphere cannot give the spatial derivatives.

When both stretches are identically one, the velocity term vanishes and the gradient is fixed. Each sphere reading and every fixed [whole-system function](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L140) of them then stay constant.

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

Here $M$ is the equatorial mass and the [maximum mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L59) in this family of spheres. It contains both spatial curvature and motion. The effective volume $4\pi R^3/3$ differs from the proper volume of a curved hemisphere. A convention is needed for the whole space.

### 29.1　Weighting both hemispheres equally

Adding mass changes from each pole towards the equator gives the unsigned total variation on the whole slice,

$$
E_{\mathrm{var}}=\int_0^\pi|\partial_\chi m|\,d\chi=2M .
$$

Since $\partial_\chi m=3M\sin^2\chi\cos\chi$, the profile rises on the first half and falls on the second. Integration on the two intervals gives [this formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L64). The signed change returns from zero to zero, and its integral [vanishes](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L81).

If each monotone cap is assigned the peak less its polar value and the two caps are additive, the whole reading is [uniquely](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L73) twice the peak. Uniqueness depends on these two measurement rules. The closed geometry alone does not prescribe them.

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

The coefficient in the second equation follows from the [connection](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L29) of the metric. The two terms in the product derivative cancel, giving

$$
\frac{d}{dt}\left[a^2(\varepsilon^2-m_*^2)\right]=0,\qquad
\varepsilon(t)=\sqrt{m_*^2+k^2/a_t^2},\quad k=a_r|\boldsymbol p_r|.
\tag{47}
$$

The reference epoch is $r$. This [redshift law](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L59) allows particle energies to change. It uses only the local free-motion equations and the positive-energy branch of the mass shell.

The vanishing derivative is explicitly

$$
2av(\varepsilon^2-m_*^2)+2a^2\varepsilon\dot\varepsilon
=2av|\boldsymbol p|^2-2av|\boldsymbol p|^2 .
$$

Evaluation at the reference epoch selects the nonnegative root in (47). Massive particles at rest are included, since the argument never divides by momentum.

### 29.3　Recording occupation numbers

Group particles by rest mass and reference momentum. Let $N_i(t)$ be the nonnegative total weight of group $i$. Use $\mathcal P(N_i(t),0)$ to measure its total gain $I_{i,t}$. If particles correspond bijectively between epochs and each particle retains its statistical weight, reindexing the finite sum gives the same inputs. The experiments are [equivalent](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KineticGas.lean#L54) and Theorem 8 applies.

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

**Proof.** Conservation and (40) recover later weights from early total gains. Equation (47) gives the group energies. Substitution in (46) produces the coefficient from the effective ball volume divided by the volume of the whole space. Compare squares term by term for the bounds. The [full argument](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) uses the field constraint at two epochs and free motion between them.

Put $b=a_r/a_t$. The two single-particle bounds follow from

$$
\varepsilon_r^2-\varepsilon_t^2=(1-b^2)k^2/a_r^2,\qquad
\varepsilon_t^2-b^2\varepsilon_r^2=(1-b^2)m_*^2 .
$$

Both right sides are nonnegative. Take positive roots before summing with nonnegative weights. A mixed spectrum need not obey a single power law.

![Figure 7　Mass ratio versus scale ratio. Dust at rest and massless particles attain the upper and lower bounds. The intermediate curve has reference momentum equal to rest mass.](figures/kinetic.svg)

*Figure 7　Mass ratio versus scale ratio. Dust at rest and massless particles attain the upper and lower bounds. The intermediate curve has reference momentum equal to rest mass.*

Both bounds are [attainable](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L63). The whole-slice reading $E_{\mathrm{var}}$ satisfies the [same bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L86). Equal sizes give equal masses. This statement concerns two events satisfying the hypotheses. It does not assert that these particles alone can sustain an eternally static closed universe.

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

The [uniform estimates](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L42) hold at all real times. Each spatial slice is a three-sphere with intrinsic distances equal to the unit great-circle distances multiplied by $a(t)$. It is [compact, complete and without boundary](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L24). The coordinate poles are regular. Completeness here refers to the intrinsic distance on a slice. No claim about four-dimensional geodesic completeness is needed.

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

Since $a|w|\le(67/64)(13/64)<1$, we obtain $|1+v^2+2aw|<3(1+v^2)$ and hence $\rho>|p|$. The strict dominant energy condition [holds everywhere](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L58).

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

Substituting (50) and differentiating cancels the acceleration terms and the remaining terms separately. This [direct check](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L80) uses no global energy conservation. Both coefficients depend only on the field value. The [coupled equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L113) hold in regular coordinates and extend to the poles by smoothness.

In fact $K'/2+V'=\rho'$ and

$$
\rho'=\frac{3v}{4\pi G a^3}\left[aw-(1+v^2)\right],\qquad
K=\frac{1+v^2-aw}{4\pi G a^2}.
$$

These expressions cancel directly, including at the turning points $v=0$.

The pressure work relation $\dot m=-4\pi pR^2\dot R$ [follows](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L75) from the metric and local field equations. It permits sphere mass to change without external exchange.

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

This [difference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L43) can be [recovered](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L32) by the local observations of Appendix D.4, independently of distant scattering or a flux at infinity. For the rule covering both hemispheres, $E_{\mathrm{var}}(\pi)-E_{\mathrm{var}}(0)=1/(128G)$, also [strictly positive](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L104).

The curves use the analytic formulas. Equality of scale and the mass gap are proved with exact trigonometric values, independently of plotting resolution and numerical tolerance.

---

### 30.4　Redefining the invariant cannot separate these events

**Theorem 13 (failure within one history)**　Let $I$ be constant on a history, with values in any set. Let $L$ be any single-valued function of the present intrinsic geometry and sign of expansion. No function gives $M=F(I,L)$ at every epoch of (49). The same holds for $E_{\mathrm{var}}$.

**Proof.** Every quantity conserved along the history has equal values at the two epochs. By (51) the geometry and sign agree while the masses differ, violating the factorization criterion of §22. The [counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) also covers an array of arbitrarily many invariants. Whatever the estimator, at least one of the two absolute errors is at least

$$
\tfrac12|M(\pi)-M(0)|=1/(512G).
$$

Write $c$ for the common estimate. The triangle inequality gives

$$
|M(\pi)-M(0)|\le |M(\pi)-c|+|M(0)-c|
\le2\max_{t\in\{0,\pi\}}|M(t)-c| .
$$

The midpoint attains this [sharp lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L73). This also illustrates §24.3. For the full events the point-pair gain is one. Keeping only the stated data merges the events and the gain [falls to zero](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L35).

### 30.5　Which whole-slice rules are covered?

Put $f(\chi)=\sin^3\chi$. Suppose that at unit scale $H(1,cf)=cH(1,f)$ for every $c>0$, with $H(1,f)\ne0$. The rule $H(a,m)$ then gives different answers at the two events of (51). This [result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L100) requires homogeneity on just one ray.

Adding an independent measurement of $v^2$ immediately [recovers](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L114) mass by (46). The example leaves room for laws involving rates, equations of state, histories or different measurement conventions. Renaming or enlarging a list of invariants alone cannot restore the present state of motion.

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

**Derivation.** The radial Einstein component in this frame is $2\mathcal R_{\theta00\theta}-\mathcal R_{\theta\phi\phi\theta}$. Multiply by $r^3/(2G)$ and use $G_{\hat r\hat r}=8\pi Gp_r$ to obtain the [pressure term](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L26).

Both readings thus pass all the [zero-radial-pressure standards](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L34) of §12. They use the metric, orthonormal frame and curvature directly. Adding an endpoint term to the action while keeping the bulk equations and physical solution fixed leaves both local numbers unchanged. Neither requires a canonical Hamiltonian, a net gravitational flux or distant light rays.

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

The first rule gives $E_{\mathrm{ang}}=a/(2G)$. At $t=0$ the tidal reading vanishes everywhere, so $E_{\mathrm{mix}}=a/(4G)$. At $t=a$ the station $\chi=\pi/3$ already gives a nonzero tidal reading and the mixed value [strictly increases](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140). The spatial metric and angular experiments are unchanged.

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

Retain the equal priors and quadratic loss of (33). Randomly select one of two arms with equal probability. Keep the pairing of labels and preparations in the signal arm. Independently resample labels in the control arm. The pooled second moment is the same in both arms, and the label correlation vanishes in the control arm. This gives [a two-arm gain](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L44).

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

The transformation acts on pairs of scores and preserves pooled quadratic cost. By [the fixed-point calculation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Reflection.lean#L40), $V_x$ consists exactly of the fixed scores. The symmetry is a reflection between experimental channels. It does not count spacetime isometries.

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

Set $(u,w)=(1,x)$ to conclude. This [orthogonal implementation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L127) provides a second way to measure order by optimizing directly in the perpendicular arm.

### 34.3　What belongs to the system

For identical preparations $I=0$ and all [readings vanish](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L96). Perfectly distinguishable preparations give $I=1/2$. The amount depends on the reference preparation. Merely rotating the template can redistribute gain without changing the system.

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

**Proof.** Substitute the first inverse into the circle equation and cancel $4s$ to get $s(1+x^2)=I$. Both readings now agree. Necessity follows from (57). [The positive-reading condition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L76) excludes the open point in the figure.

---

### 34.5　Constraints across detector scales

Fix geometry and preparation with $I>0$. Change the dimensionless gain $\lambda$ of the detector arm, replacing $x$ by $\lambda x$. At every nonzero gain (58) gives the same invariant

$$
\frac{I/S_{\lambda x}-1}{\lambda^2}=x^2,\qquad S_{\lambda x}\ge I/2\quad\Longleftrightarrow\quad |\lambda x|\le1 .
\tag{59}
$$

One positive reference suffices to compare any two settings. Failure near half gain calls for checking noise, drift of the reference and label randomization. This operation changes detector gain. A change in the size of a body can also alter curvature and its rates.

Under the conservation condition of Section 35, with $x$ differentiable in proper time, [the transfer rate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L64) is

$$
\dot O_x=-\dot S_x=\frac{2Ix\dot x}{(1+x^2)^2}.
\tag{60}
$$

The first derivative vanishes at zero speed even with nonzero acceleration. An instantaneously flat gain curve does not imply a static space.

### 34.6　Error intervals

Assume $I\in[l,j]$, $s\in[a,b]$, $l\ge0$ and $a>0$. Direct interval propagation gives [the interval](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L81) without a small-error expansion.

$$
\max(0,l/b-1)\le x^2\le j/a-1 .
$$

If also $d\in[u,v]$, take the smaller of $(2u-j)/(2a)$ and $(2u-j)/(2b)$ for a lower bound. For the upper bound replace the numerator by $2v-l$ and take the larger quotient. [The signed bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L88) remain valid across zero in the numerator. If the symmetric interval reaches zero, this argument gives no finite upper bound on speed.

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

Write $J_*,J_t^*$ for the one-arm suprema on histories and on a slice, respectively. Restricting observations cannot increase the latter. The [parallelogram identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L54) for the quadratic cost gives

$$
J(B')+J(2A-B')=2J(A)-2Q(A-B'),\qquad B'=j_t B .
$$

Consequently,

$$
0\le J_*-J_t^*\le 2[J_*-J(A)]+2Q(A-j_tB).
\tag{62}
$$

First make the optimization error small, then use (61). This yields $I_t=J_*/2$. The sum agrees at any two epochs even with [different rates](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L80).

Approximation of a single score suffices. For each tolerance choose a nearly optimal history score, then approximate just that score on the slice. Conversely, two instruments missing the same signal can agree at every time. A comparison with the full history can reveal the common loss.

---

### 35.2　Weak preparations expose missing scores

To test whether (61) is too strong, fix a normalized positive state $\omega$. Only additivity, positivity on squares and unit expectation are required. Neither normality nor a trace is assumed. Take a self-adjoint score $H$ with $\omega(H)=0$ and write $q(X)=\omega(X^2)$. For amplitude $\eta\ne0$ prepare two new states

$$
\omega_\pm(Y)=\frac{\omega((1\pm\eta H)Y(1\pm\eta H))}{D_\eta},\qquad D_\eta=1+\eta^2 q(H).
\tag{63}
$$

Here $H$ specifies the preparation direction. At $Y=B^*B$ the numerator is an expectation of a square. Centering makes the denominators equal. Real homogeneity on self-adjoint elements follows from [positivity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Observables.lean#L64).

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

**Proof.** Scaling is bijective. By (64) the left side is the infimum of $q(jB-H)+\eta^2\omega(H(jB)^2H)$ over $B$. The extra term is nonnegative. Fix a score approaching the infimum of the first term, then send the amplitude to zero to obtain [the limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L27). No interchange of limits with infinite-dimensional optimization is required.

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

**Proof.** B implies A. For a given pair apply B to [the pooled state](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L33) to obtain (61). Use (62) and Theorem 15.

A implies C. The history experiment may choose $X=H$. By (64) its loss lies between zero and $\eta^2\omega(H^4)$. A transfers the same [bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48) to the slice.

C implies B. Given $A$, take $H=A-\omega(A)1$. Equation (65) gives approximants to $H$. Add back the constant to approximate the original score, since $j1=1$. This step explains the role of constant scores. [This proves the equivalence.](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L82)

The quantifier covers all positive states of the chosen algebra. An observer inside a universe may have access to very few. For just one pair, (61) remains sufficient. Necessity depends on which preparations are accessible.

---

### 35.4　Isolation, reversibility and access

**Quantum systems.** When each slice algebra is realized by a star isomorphism onto the history algebra, (61) holds with zero error. Any two [unitary conjugations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L59) are examples. They need not generate a one-parameter group. Interactions, apparatus and quantum gravitational degrees of freedom can all be included if the theory supplies the relevant physical observables and states.

**Classical gravity.** In a sector with a well-posed Cauchy problem, use the spatial metric, extrinsic curvature and full matter data subject to the constraints. Identify gauge-equivalent descriptions. If histories and full Cauchy data are measurably equivalent over their common interval of existence, (61) is exact for bounded measurable scores.

The physical background is uniqueness of Cauchy development [27]. The measurable quotient and relational markings must still be checked. Lean proves [the implication given this equivalence](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L70). The space may be compact without boundary.

### 35.5　An erasure test

Use two distinct point histories as preparations. The full experiment can read the label exactly, so $I=1/2$. If the recorder merges the histories, the conditional data are identical and $I'=0$. This [counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L90) holds at every pair of rates.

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

The radial geodesic equation and the Einstein equation at zero radial pressure give $\alpha=zy/R$ and $2\alpha y/R=(1-y^2)/R^2$, respectively. Eliminating $\alpha$ gives [the spatial reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L22).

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

**Proof.** By (68) the quotient in (69) is $2a(R)/(1+2z)$. The coefficient follows from [uniqueness of limits](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L57). Substitution verifies [existence](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L66).

### 36.3　Why mixing matters

Add $(R/G)\max(pq,0)^2$ to (70). This passes every frame test and agrees everywhere on $pq\le0$, yet doubles the response at $p=q=1$. Observations in the untrapped regime alone [cannot determine](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L75) the extension to trapped surfaces.

---

## 37　What area rates determine

Consider a closed two-surface carried by spatial markings. Use local orthogonal normal coordinates $(t,z)$ with clock and radial scale factors $N,B>0$. At $z=0$ write $dA=J\,d\mu$. Define

$$
T=N^{-1}\partial_t\log J,\quad H=B^{-1}\partial_z\log J,\qquad x=RT/2,\quad y=RH/2 .
\tag{71}
$$

Here $H$ denotes the trace of the spatial second fundamental form. The area is finite and nonzero, the area density positive and the weighted moments below integrable. On a sphere (71) recovers the two rates of Section 36.

### 37.1　Two later symmetric readings suffice

Let $i>0$ be the earlier sum. Transmit only $s=S_x,c=S_y$ at the later event. By (61) and Theorem 15 the later sum is still $i$. Combining (58) with (70) gives [the pointwise decoder](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L32).

$$
\widehat F_R=\frac R{2G}\left[1+i\left(\frac1s-\frac1c\right)\right]=\frac R{2G}(1+x^2-y^2).
\tag{72}
$$

Put $\langle f\rangle_A=A^{-1}\int f\,dA$ and $C=\int(T^2-H^2)\,dA$. The physical area average gives

$$
m_{\mathrm{H}}=\langle\widehat F_R\rangle_A=\frac R{2G}\left(1+\frac C{16\pi}\right).
\tag{73}
$$

The coefficient uses $R^2=A/(4\pi)$. This is [the Hawking mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L45) [28]. It reduces to the Misner–Sharp mass in spherical symmetry [12]. The decoder needs an earlier reference and independent geometric inputs. Information conservation does not set $G$.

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

The raw readings can now be compared directly. [The geometric condition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L63) gives identical settings. [The conserved reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L94) gives identical symmetric gains at those settings. Thus the [raw averages](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L101) in (72) agree. Calibration identifies the mass only at the last step.

### 37.3　A test in flat vacuum

On a Euclidean slice let $\kappa_1,\kappa_2$ be the principal curvatures of a surface. For spherical topology, the Gauss equation and Gauss–Bonnet give [a correction to the mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L43)

$$
m_{\mathrm{H}}=-\frac{R}{32\pi G}\int(\kappa_1-\kappa_2)^2\,dA .
$$

Given the total curvature integral, the mass [is strictly negative](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L53) if the integral of the squared difference is positive. The trace alone leaves a shape term. The next experiment resolves two tangent directions and their cross term.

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

Theorem 18 fixes $a(1)=R/(2G)$ from round spheres and weak orbits. Let $D=\mathrm{diag}(1,-1)$ and write $E$ for the identity. Both $E\pm D$ are singular, so [the parallelogram identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L105) gives

$$
0=B(E+D,E+D)+B(E-D,E-D)=2a(1)+2a(-1).
$$

Thus $a(k)=kR/(2G)$ for either sign of curvature and at zero. Expanding $B(Y+Z,Y-Z)$ proves (78). Polarization gives the [full formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L142) for any inputs,

$$
\Phi(k,P,Q)=\frac R{2G}(k+p_0 q_0-p_1 q_1-p_2 q_2).
\tag{79}
$$

Direct substitution proves existence and [invariance](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L44) under tangent rotations and reflections and all positive normal boosts.

---

### 38.3　The gravitational component being measured

Write the spacetime sectional curvature as $\mathcal K=g(\mathrm{Riem}(e_1,e_2)e_2,e_1)$, positive on a round sphere in a positively curved spatial product. Use $T_{ab}=g(\nabla_{e_a}n,e_b)$ and $H_{ab}=g(\nabla_{e_a}s,e_b)$, so that $Y=RT,\ Z=RH$.

By metric compatibility the normal part of $\nabla_{e_a}e_b$ is $T_{ab}n-H_{ab}s$. Substitute this in the two iterated derivatives defining curvature. The tangential terms combine into intrinsic curvature. The remaining terms give [the component Gauss equation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L84).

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

**Proposition 21 (sparse ambiguity).** At a common radius with $k=1$, six gains alone do not identify the patch mass. Consider [two experiments](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L34) in the triple notation.

$$
(i,Y,Z)=\big(1/4,(1,0,0),(0,0,0)\big),
$$

$$
(i',Y',Z')=\big(1/2,(\sqrt3,1,1),(1,1,1)\big).
$$

In both cases (56) gives $s=(1/8,1/4,1/4)$ and $c=(1/4,1/4,1/4)$. The responses in (78) differ by $R/(2G)$. Both references are realized by the four-outcome model of Section 26. An additional [uncoupled gain](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L50) can also determine the reference locally.

---

## 39　From local readings to a static system

Fix spatial markings and surfaces carried by the normal flow. Write the spatial metric on their collars as $h_t(z,x)$. Fixed coordinate values need not imply fixed lengths. For the same material or geometric marker $x$, collar position $z$ and every spatial direction $v$, the static hypothesis is

$$
h_t(z,x)(v,v)=h_r(z,x)(v,v)\quad\text{for all }t,r .
\tag{83}
$$

For normal evolution this excludes both expansion and shear. With a shift one must first pull back along the selected normals. Neither fixed volume nor coordinates preserving the coordinate volume element suffice.

### 39.1　Compare raw instruments first

Use (61) for the complete slice realizations and one early reference. By [transport of gain](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L36) and Theorem 15, for every real setting $b$,

$$
S_t(b)=i/(1+b^2)=S_r(b).
$$

By polarization (83) fixes all bilinear coefficients. The area measure, radius, intrinsic curvature and outward form follow from the same spatial collar and the same sampling prescription. Holding the current tangent rods fixed when differentiating gives

$$
Y_{ab}=\frac R{2N}\,\partial_t h_t(e_a,e_b)=0 .
$$

All six settings now agree at every patch. Equation (82) gives [equality of the raw reconstructions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L78). Theorem 20, allowing separate calibrations at the two epochs, gives [conservation on each surface](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L84). The lapse need never be constant in time.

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

This total is invariant under [reversal and monotone relabeling](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L89). Its range is $[0,\infty]$. An infinite value is not a finite physical energy. For a nonempty class $\mathcal A$ specified geometrically before observing the outcome, one may further define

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

**Proof.** Section 39.1 fixes each surface value and hence each finite sum. Take the supremum and then the infimum. This [system theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53) needs no condition at infinity. One finite value implies the same finite value at every epoch.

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

Each individual sweep satisfies [the corresponding inequalities](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L111). These formulas avoid subtraction of infinities. Finite readings at individual leaves need not have a finite total.

---

### 39.5　Binding, noncompact ends and the zero point

The mass in Theorem 23 includes a geometric contribution. In the static spherical clusters of Section 27, let $R$ be area radius, $l$ proper radial distance and $y=dR/dl>0$. Both normal forms are shear free. The angular reading gives

$$
m(R)=\frac R{2G}(1-y^2),\qquad dV_h=4\pi R^2\,dl .
$$

Along the monotone sweep from a regular center, the constraint $dm/dR=4\pi R^2\epsilon$ makes the finite variation sums telescope. Taking the supremum gives [the one-end identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L48) and [the binding correction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L57).

$$
E_\sigma=\int y\epsilon\,dV_h,\qquad E_\sigma+\int(1-y)\epsilon\,dV_h=E_{\mathrm{prop}}.
\tag{89}
$$

On this branch $0<y\le1$. The additive form remains meaningful over extended nonnegative reals. The Plummer-type example in Section 27.2 gives $a/(16G)$ and a positive binding correction.

**Convergence in space.** The noncompact cluster in (28) also fits the new calibration. Local symmetric gains stay bounded and $Gm(R)/R\to0$. Yet $m(R)\to\infty$. Isotropy gives the same profile for the directional rule, so (84) [still diverges](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L74). A reference fixed in time cannot bound sums over arbitrarily many spatial shells.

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

The profile increases from the north pole to the equator, then falls to zero at the south pole. Equation (84) therefore [counts both hemispheres](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ClosedTotal.lean#L53). The signed difference of endpoint values vanishes.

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

The sum is unchanged and the symmetric gain strictly decreases. Equation (91) recovers the [mass gap](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Returned.lean#L65) in the original example. If the scale stays fixed throughout, the speed vanishes and $E_{\mathrm{round}}=a/G$ is constant.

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

[The full proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) computes the right sides from the early spectrum and the specified later scale. A sign measurement is still needed to identify the direction of motion.

---

### 40.2　Which scales admit a real speed?

Fix the earlier spectrum. Put $c=1+v_r^2$ and $\Delta(b)=2G F_r(b)-b$. The sign of this one-variable function determines whether the given scale admits a real speed.

**Theorem 26 (upper scale).** There is exactly one positive $b_*$ with $\Delta(b_*)=0$, and

$$
a_r\sqrt c\le b_*\le a_r c,\quad \exists v\in\mathbb R:\ b(1+v^2)=2GF_r(b)\quad\Longleftrightarrow\quad b\le b_* .
\tag{96}
$$

**Proof.** Every term of (93) is nonincreasing, so the reserve is continuous and strictly decreasing. The bounds in (48) give opposite weak signs at the endpoints. Continuity and strict monotonicity give the unique zero. When the reserve is nonnegative take $v=\sqrt{\Delta(b)/b}$. [This proves the criterion.](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Gate.lean#L70)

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

This holds for every admissible amplitude. To supplement the volume record, the two inputs in (100) suffice to [recover every sphere](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L79).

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

For example, $[e_0,e_1]=-\alpha e_1$ and $[e_1,e_2]=-he_2$. The brackets, zero torsion and metric compatibility uniquely determine [the connection](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Chart.lean#L87). Directional derivatives of the connection retain $\mathcal D\alpha,\mathcal D\beta$.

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

In general $j$ does not vanish. It is [an internal momentum component](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Components.lean#L93). Setting it to zero at the outset would exclude this example.

---

### 41.3　Poles and the dominant energy condition

Set $z=\sin^2\chi$, $b=fz$, $P(b)=(1+b)^2(1+3b)$ and $P_1(b)=5+7b+3b^2$. Use $P-1=bP_1$ to cancel the apparent polar denominator in $K$. Then

$$
K=\frac{P^2-fP_1(P+1)}{a^2w^2},\qquad L=\frac{w[P-2f(1-z)P']}{a^2}.
\tag{105}
$$

Also $j=-2\dot f\sin\chi\cos\chi(5+9b)/a$. Write $Z=\cos\chi$, so $dZ=-\sin\chi\,d\chi$. [The polar factorization](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Poles.lean#L43) shows that $X^2-a^2w^2$ and $p-q$ both contain the factor $z$, while $j$ contains $\sin\chi$.

The spatial metric is a smooth multiple of the unit round metric plus a smooth multiple of $dZ^2$. The same decomposition handles the anisotropic stress and flux. The remaining coefficients are smooth global functions with only nonzero powers of $a,w$ in denominators.

For (98) interval estimates give $17/20\le K,L\le23/20$, $|\alpha|,|\beta|\le1/40$ and $|u|,|v|\le1/25$. Substituting in (103) and (104) and bounding the flux separately gives

$$
\rho\ge5/2,\qquad |j|\le1/10,\qquad -5/4\le p,q\le-3/4 .
\tag{106}
$$

Normalize two nonzero future causal vectors to $(1,\mathbf x)$ and $(1,\mathbf y)$. The spatial bilinear term has magnitude at most $5/4$ and the combined flux terms at most $1/5$. The stress pairing is strictly positive, satisfying [the strict dominant energy test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Material.lean#L51).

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

Evaluate at the identity map with $g=g_0$. Since $\tfrac12\mathrm{tr}_g M+V=2$, the variational stress is exactly $M-2g=\widehat T_0$. This [algebraic identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Divergence.lean#L58) holds in any frame.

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

Differentiate (98)–(105) and use $[\partial_t,\mathcal D]=-\alpha\mathcal D$. Both right sides vanish identically. Lean differentiates the functions and checks [both cancellations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Equations.lean#L27) and [the lowered field equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60). An independent program recomputes them in coordinates. No vanishing stress divergence is supplied as an input.

### 41.6　An identifiability bound

**Theorem 27 (shear on one history).** For the spherical sweep of (97), any prediction $b_t$ based only on conserved tags, the current spatial metric, volume scale and its speed incurs at least the following error at one of the two observations.

$$
\max\{|b_0-E_0|,|b_\pi-E_\pi|\}\ge4\epsilon^2/G .
\tag{111}
$$

**Proof.** Equal inputs give equal predictions. Apply [the triangle inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L65) to (102). By (99), adding the full volume history labeled by relative time still leaves the inputs equal.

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

At fixed $r$ put $s=\sin\chi$. Dividing the induced metric by $a^2$ gives diagonal entries $\chi_u^2+s^2/(1-u^2)$ and $s^2(1-u^2)$ with zero cross term. Thus [the area ratio](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Corrugation.lean#L48) is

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

Include the prefactor in (114). The partition consisting of the two endpoints and the middle leaf then gives [the lower bound on the total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Width.lean#L66) by (112).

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

**Proof.** At the specified leaf the mass is at least $M$. The three-point partition bounds each variation below by $2M$. The round sweep attains it by (90). Finally apply (91). This is a [sufficient area criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L25).

Take the paths in (113) with $\omega=0$ and all $\omega\ge64$. Equation (115) directly verifies [the test for every sweep](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L46). The infimum in this class is finite and attained, while the supremum is infinite. Its [particle forecast](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) remains (94).

### 42.4　Limits of the example

The area test is not imposed on arbitrary spaces. Equation (116) neither establishes the required sweep class on every topology nor identifies sweep minimization with optimization over reference isometric embeddings [33].

Different paths can use different normal frames. Normal boosts leave the patch response invariant. Replacing the surface can change both the area and which sectional curvatures are sampled. These choices have different consequences.

---

## 43　Two experiments for quantum rates

Replacing an operator rate with its mean in (56) can discard fluctuations. Distinguish a rate acting within the same preparation from a multiplier supplied by an independent copy. Both experiments can conserve the sum while their components differ substantially.

### 43.1　A rate acting on the same score

Let $X$ act real-linearly on scores. At gain $\lambda$ constrain the control arm to the graph. One implementation for a self-adjoint rate $V$ uses [the Jordan product](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L34).

$$
W_\lambda=\{(A,\lambda XA)\},\qquad X A=(VA+AV)/2.
\tag{117}
$$

Apply the two optimizations of (55) with $W_\lambda$ as template set. A closed graph in a Hilbert realization is the fixed space of orthogonal reflection in it. For the general case, taking the suprema and infima over the original graph still gives the split.

**Theorem 30 (graph conservation).** Under the slice condition the sums agree for arbitrary choices of rate operators and gains. In particular, two [unitary transformations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L41) can use noncommuting rate operators.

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

Suppose $d=jb$ and there is a vector $h$ satisfying $\langle jXb,jXA\rangle=\langle h,jA\rangle$ for all scores in the domain. Put $M=\|jXb\|^2/2$. A second pair of [finite-gain bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L35) is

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

The [domain condition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L25) need not hold for an arbitrary unbounded rate.

---

### 43.4　Surface response weighted by contrast

First keep the area radius classical. Extend the calibration of (70) by an independent test. Let the response to two Hilbert inputs be $F(0,0)+B(u,v)$ with $B$ symmetric bilinear. Match equal inputs to the scalar calibration,

$$
F(0,0)+B(w,w)=F(\|w\|/\|d\|,\|w\|/\|d\|).
$$

For $i=I>0$, [polarization](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Polarization.lean#L49) by sums and differences gives uniquely

$$
B(u,v)=\frac R{2G}\frac{\langle u,v\rangle}{\|d\|^2}.
$$

Let $T,W$ act in the temporal and spatial channels. Take $u=Td+Wd,\ v=Td-Wd$. The cross terms cancel, so

$$
m_d=\frac R{2G}\left(1+\frac{M_T-M_W}{i}\right)=\lim_{\lambda\to0}\widehat m_\lambda .
\tag{121}
$$

In $\widehat m_\lambda$ replace the two limiting moments by the observable statistics $q_T,q_W$ from (119). With $b=R\lambda^2/(2Gi)$, subtraction of the two pairs of bounds gives [the deterministic interval](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumSurface.lean#L43).

$$
\widehat m_\lambda-b\|W\|^2 q_W\le m_d\le\widehat m_\lambda+b\|T\|^2 q_T .
\tag{122}
$$

The interval covers bias due to finite gain. Sampling error requires separate analysis. A rate can annihilate a contrast in the cost space even when the rate has a substantial second moment in the original state.

---

### 43.5　An independent copy and a qubit blind spot

Use a separate rate sample $V$ and multiply only the control score by it. Put $m=\mathbb E(V^2)$. The quadratic cost admits the [factorization](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Independent.lean#L24)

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

The difference is verified with [explicit complex matrices](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Contrast.lean#L89).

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

**Proof.** Even when $UV\ne VU$, the mean of $(U+V)(U-V)$ and its reverse is $U^2-V^2$. Theorem 18 fixes the offset and coefficient. The two moments [are recovered exactly](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumProbe.lean#L67) from the symmetric gains on independent copies.

### 43.7　Order can affect the result

Take $\rho=(1+Z/2)/2$, $B=2+Z$ and $V=X$. The numerator of (124) is $7$. Reversing the order gives $\mathrm{tr}(\rho X B^2 X)=3$. [The two values](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ordering.lean#L32) differ by four. This observable consequence prevents any claim that conservation of the sum uniquely selects a quantum ordering.

---

### 43.8　Six operators and the static implication

Represent the two directional rates by self-adjoint triples $Y,Z$. Measure the dimensionless intrinsic curvature $\hat k$ separately. On the three basis axes of (79) use the symmetrized moments of (124) and take a linear expectation of the intrinsic term. No joint spectrum of the six entries is required.

$$
\mathcal Q(Y)=Y_0^2-Y_1^2-Y_2^2,\qquad \bar k=\omega(B^*\hat kB)/b .
$$

Write $s,c$ for the two triples of symmetric readings at the same nonzero gain. Decoding componentwise by (81) and (123) yields [the ordered moment formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102).

$$
m=\frac b{2G}\left[\bar k+\frac{d_i(s)-d_i(c)}{\lambda^2}\right]=\frac{\omega\big(B^*(\hat k+\mathcal Q(Y)-\mathcal Q(Z))B\big)}{2G}.
\tag{126}
$$

Denote the bracket by $\Xi$. This gives [the scale relation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93)

$$
m_t-\frac{b_t}{b_r}m_r=\frac{b_t}{2G}(\Xi_t-\Xi_r).
$$

**Theorem 34 (quantum static implication).** In a common history algebra let directional length observables separate spatial records. Use fixed functions of the record for the filter, intrinsic and spatial settings. The time branch depends on the record and its derivative and vanishes at zero derivative. If each length observable is fixed and the slice condition holds, (126) is constant at each location. Ordered variations and their infimum over a fixed class are constant too.

**Proof.** Separation fixes the record. Its derivative vanishes. Reference transport fixes all six [raw statistics](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56). Apply (126), then [aggregate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75).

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

In (66) the approximating score can depend on the state. Equation (128) reverses the quantifiers. We prove this [stronger conclusion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) below.

The history algebra must be specified independently. Defining histories to contain only slice-accessible data would make (127) impossible to falsify. One can include correlation measurements at separated times in the original list of experiments.

---

### 44.2　Bounded readings on spaces of arbitrary size

In the real vector space $V=\mathfrak A_{\mathrm{sa}}$, let $e$ denote the unit. Define a positive cone $C$. For every state $p$ and filter $Z$ require $p(Z^*XZ)\ge0$ for membership $X\in C$. Define a two-sided bound

$$
W(X,s)\quad\Longleftrightarrow\quad se+X\in C,\quad se-X\in C .
\tag{129}
$$

Each self-adjoint reading needs some finite bound. In a unital $C^*$ algebra use $s=\|X\|$. Continuous functional calculus expresses both $se\pm X$ as positive squares $Y^*Y$. Filtering preserves positivity. Lean [uses functional calculus directly](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L18).

Bounded functions can probe unbounded fields. Reconstructing an unbounded operator still needs spectral and domain information. Equation (129) places no finiteness condition on spatial volume, shell count or total energy.

If $s>0$ and (129) holds, filter by $se-X$ and $se+X$ respectively. Since $X$ commutes with its own polynomials, the sum of the two nonnegative readings gives

$$
0\le p\big((se-X)(se+X)(se-X)+(se+X)(se-X)(se+X)\big)
$$

$$
=2s\,[s^2-p(X^2)] .
$$

From $p((X-p(X)e)^2)\ge0$ we obtain [a uniform bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L17) and [the variance bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L57)

$$
p(X)^2\le p(X^2)\le s^2 .
\tag{130}
$$

The argument does not require a trace state and holds for noncommuting observables.

Quantifying over all filters makes the test stable under further filtering. The identity filter gives ordinary positivity of expectations. An experiment allowing only one prescribed filter need not support this cone extension argument.

---

### 44.3　One pair witnessing a failure of approximation

**Theorem 36 (minimax witness).** Suppose every self-adjoint reading admits a finite bound in (129). For fixed $X$ and $r>0$ the following three statements [are equivalent](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62).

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

Both states are normalized since $e\in U$. Positivity and projection to the self-adjoint part let them [extend to the algebra](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PairStates.lean#L20). They agree on $U$, proving (132).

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

This [lower bound on loss](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Visible.lean#L58) holds for arbitrary choices of the two rates.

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

**Proof.** The states agree initially. Equation (137) [propagates](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L38) their agreement by induction. Uniqueness of the limit in (138) gives [identifiability](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L52). Apply Theorem 35.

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

**Proof.** Theorems 35 and 15 give equality in (139). Take a separating score $X$ with a positive bound $L$. Use the trial score of the first part of (136) with $r$ equal to half the expectation gap. This gives strictly positive [gain](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Anchor.lean#L23). Identical states give zero.

For classical geometry the two calibrations need only pass the same independent tests. Equation (128) applies in the pooled state, and (139) supplies the denominator for inversion. Theorem 23 gives [the static result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46) and [the dynamic bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56).

The quantum branch keeps the filter order. Invert the independent-copy moments with the same reference and apply Theorem 34 for [the static total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75) and [the moving correction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L87).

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

On a fixed leaf the normalized area measure is unchanged. Gaussian curvature is divided by $a^2$ and the outward shape operator by $a$, keeping the dimensionless $k,Z$ fixed. Each tangential rod in (140) has the same [temporal rate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L22), giving $Y=R_0 v\,\mathbf 1$.

With $\langle\cdot\rangle_0$ denoting the reference area average, (82) gives two time-independent coefficients

$$
A=\frac{R_0}{2G}\langle k-\det Z\rangle_0,\qquad B=\frac{R_0^3}{2G},\qquad m=a(A+v^2 B).
\tag{141}
$$

Here $A,B$ vary over the leaves. The first term contains the reference geometry. The second comes from the rate. Equation (141) can be [measured independently](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L73) using the earlier reference and six current symmetric gains.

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

Thus $m=a(A+v^2B)$ once again. The calculation never moves $F$ past $L$ or a directional observable. The six independent-copy gains of (123) [recover this value](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledQuantum.lean#L88).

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

**Proof.** For every finite partition, first express the calibrated masses in terms of six gains. Equation (141) or (143) factors the constant $a>0$ out of each absolute value. Take the supremum, then the infimum. [Classical](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) and [quantum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) proofs both derive the reference from identifiability.

At equal absolute speeds $a_rE_*(t)=a_tE_*(r)$, even between expansion and contraction. With every direction fixed, $v=0$ and $a$ is constant. Equation (145) then gives static conservation.

Combine two inputs on a fixed sweep. The triangle inequality shows that $H_\sigma$ [is convex](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L46). An infimum need not preserve convexity. With $D=\sup_\sigma\mathrm{Var}_\sigma B_\sigma$ we still have [two-sided control](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L59)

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

**Proof.** Each surface satisfies $m_j/a_j=A+q_jB$. Substitute the first two values in (147). The normalized weights sum to one and their weighted squared speed equals $q_3$. Apply the original variation and selection rules to this predicted profile for the third [global result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ReadScale.lean#L55).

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

**Proof.** For a real constant $c$ the partition definition gives [homogeneity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L21) and [the triangle inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L98)

$$
\mathrm{Var}(cf)=|c|\,\mathrm{Var}(f),\qquad \mathrm{Var}(f+g)\le\mathrm{Var}(f)+\mathrm{Var}(g).
$$

Given two finite values, subtract the normalized profiles. This gives finite variation of $(p-q)B$. Since $p\ne q$, the profile $B$ has finite variation. Subtraction then gives the same for $A$. The converse is immediate and gives finiteness at every finite input.

If the reference areal radius is unbounded on the sweep, $B$ in (141) is unbounded. Comparing with one fixed point shows that [its total variation is infinite](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L32). Hence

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

Lean verifies [the angular constant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L23), [the directional mean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L36) and [the area implication and minimization](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79). The next section specifies the geometric data used for the path estimate and limits.

---

### 46.3　Checking the random arc estimate

Measure lengths in units of the sphere radius and write $b=A/(4\pi a^2)$. Let $P_0,Q_0$ be the region indicators at the random endpoints. Their values are zero or one, so

$$
|Q_0-P_0|=P_0+Q_0-2P_0Q_0 .
$$

Both means equal $z$. Independence gives product mean $z^2$. We can therefore [integrate this identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/EndpointLaw.lean#L35). Write $t\in[0,1]$ for the parameter along each arc and $F_n(t)$ for the smooth approximating reading.

Let $A_0(s)$ be normalized parallel area. Let $\nu$ have probability density $\eta'$ and let $r_n$ denote tube widths tending to zero. At every fixed arc parameter, rotation invariance and change of variables give

$$
g_n=\int A_0(r_n u)\,d\nu(u),\qquad \mathbb E|\partial_t F_n(t)|=\frac{\pi}{2}\,\frac12\,\frac2\pi\, g_n.
\tag{154}
$$

The factors are the mean angle, mean absolute projection and ratio of area to volume normalizations. Given this factorization, apply the fundamental theorem of calculus on almost every arc, then [interchange the integrals](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L50) to obtain

$$
\mathbb E|F_n(1)-F_n(0)|\le g_n/2.
$$

Bounded convergence gives the limit $2z(1-z)$ on the left. Area is bounded in a fixed small tube and continuous at zero. Thus $g_n\to b$. This proves (152).

Lean obtains [the area bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80) from endpoint moments, arc derivatives, integrability, (154) and the local convergence data. The spherical rotation measure, tubular coordinates and geometric changes of variables are justified in the text.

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

Consequently we have [the bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L49)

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

The volume bound follows from $0<H\le1$ and $\sqrt{1-d}\ge1-d$. Lean checks both determinant expansions and [the volume bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L62).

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

Apply (152) to the surface and its image. This gives [two lower bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L81)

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

The latitude sweep gives the upper bounds in (102). The second equals the lower bound. This proves (155). Since the specified inputs agree by (98)–(99), the triangle inequality gives (156), [proving Theorem 43](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72).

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

[The proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) derives the reference from (127) and retains the geometry of Theorem 43. Equation (156) excludes a forecast from volume data alone. Equation (168) uses additional directional readings.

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

The two [directional responses](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L49) agree at the poles. Averaging over the three principal directions gives $V$. Cancellation of the second term in the volume is exact to all orders.

Set $V=\tau v$ and $\Sigma=\tau k s$ with $\tau,k\in\{-1,1\}$. We work on

$$
0\le 2s\le v\le 1/100 .
$$

Reversing time orientation changes both signed rates together. The sign $k$ records their relative orientation. Either branch can be used when $s=0$. The range covers both closed examples. Its maximal extent remains open.

---

### 48.2　Mass of an arbitrary cut

On the unit reference sphere put $x=\cos\chi$ and $z=x^2$. Resolve the polar unit vector into components $n$ along the surface normal and $u_1,u_2$ along two orthonormal surface tangents. Thus $z+n^2+u_1^2+u_2^2=1$. Areas below refer to the unit sphere.

Write $P_k=v+ks(1-z)$. By (170) the tangential rate matrix multiplied by $\rho$ is $\tau(P_k\mathbf 1-3ks\,uu^\top)$ with $u=(u_1,u_2)^\top$. Take its [determinant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L63) and use the Gauss equation. Spacetime sectional curvature multiplied by radius squared is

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

This [result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65) exhibits sweeps attaining the infimum. Uniqueness of the minimizer is unnecessary. When $s=0$, both expressions reduce to (153). When $s>0$,

$$
L_+-L_-=\tfrac43vs-\tfrac{31}{15}s^2\ge\tfrac35s^2 .
$$

This [effect of the relative sign](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRates.lean#L67) leaves a binary choice if only the magnitudes of the two rates are given.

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

Integrate a smooth approximation of the inside indicator along the arc. This length moment multiplies the directional bound. The normalized gradient integral in the tube still tends to $2b/\pi$. The [weighted endpoint inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeightedArc.lean#L68) follows,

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

Lean establishes the [independent product expansion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarMoment.lean#L52) by induction on the exponent. The [height moment bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Deficit.lean#L81) also uses (176). Rotation averages for each weight enter as geometric inputs. At exactly the equatorial area all these even moments agree on both sides for every polar axis.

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

Here $a_1$ denotes the derivative of the auxiliary map. [Differentiation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L29) gives $dy/dx=a_1(z)$ and $La_1=A+Cz-Dz^2$. Conversely, integrating this derivative with the endpoint conditions gives (180). The construction uses no fit to the total energy of a candidate sweep.

From $2s\le v$ we have $A\ge1$ and $2D\le C\le3vs$. The rate bounds in Section 48.1 give

$$
1\le L\le2,\qquad 0\le q\le p\le1/1000,\qquad Lp\le vs .
$$

The map is odd, fixes both poles and has [positive derivative](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L60) throughout. Every latitude has exactly one image and one preimage.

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

The identity $B-a_1=(1-z)H$ writes the pullback as $B g-(T/B)\,dx\otimes dx$ with no polar denominator. Its [Gram determinants](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L32) on a tangent pair and a full frame give the area and volume factors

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

This [coefficient bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L58) lets the extra curvature compensate for an increase of area as the normal turns. Substituting (179) and (182) gives

$$
F_+^2-L^2J_2^2
=L(2a_1g_1-LT)n^2+g_1^2 n^4\ge0 .
\tag{184}
$$

Both quantities being compared are nonnegative. Taking square roots gives the [second inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76).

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

Equation (177) gives $|M_{j0}|\le d$. Multiply (185) by $\phi z^jU^l$ and integrate for the [recursion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L38)

$$
M_{j,l+1}=\sum_{i=1}^4 c_i M_{j+i,l}-M_{j,l+2}/8 .
\tag{186}
$$

The absolute value on the right is at most $3M/8$. Hence $M\le\max(d,3M/8)$ and $M\le d$. This [uniform estimate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L58) requires neither exchange of an infinite series with an integral nor closure at finite order.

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

The sum of the five absolute coefficients is less than $1/2$. Use the [mixed moment estimate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeTilt.lean#L73) in Section 49.6 and apply (152) to the image region. Then

$$
|\delta|\le\tfrac12\sqrt{b-1},\qquad
b'\ge1-\delta^2\ge1-(b-1)/4 .
\tag{188}
$$

This [bias bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52) vanishes at $b=1$. The coarser estimate (165) missed this property.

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

Thus $\sqrt b I\ge L$, completing the [separator proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74). The area radius in (172) is essential. It compensates for the possible volume bias of the image.

Along every sweep the enclosed fraction varies continuously from zero to one. The intermediate value theorem supplies a half-volume cut. A partition with the two endpoints and this cut gives at least twice its positive mass in (84). Hence

$$
E_{\sigma,k}\ge\frac{\rho}{G}L_k .
\tag{191}
$$

Taking the infimum over all sweeps gives the [lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CrossSections.lean#L63) in Theorem 45. No calculation on a named competitor or assumption that the infimum is attained enters this step.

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

Using the two moments yields the [rotated average](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Rotated.lean#L59)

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

The [costs of these sweeps](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47) and (191) give the two equalities in (174). **This proves Theorem 45.**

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

**Proof.** Both visits have $\rho=1$, $v=2\epsilon$ and $s=\epsilon$, with opposite relative signs. Equation (171) reduces to (158), so the surface masses are the same as in Section 47. Substitution into (173) and (174) yields the [exact gap](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68). If the class is only known to contain the original latitude sweep, use the [stronger lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L50) and the upper bound in (102) for the first value.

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

The triangle inequality gives the lower bound. The midpoint attains it, as verified in the [two-event minimax result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74). A predictor may be designed for this known pair of possible events. Performance in other universes is a separate question.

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

The [orientation bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L28) gives $-2\le\lambda\le1$. Conversely every such value is realized on the equator by $r=(1-\lambda)/3$. A fixed direction can be any preassigned oblique direction.

Use a single location on the equator. Set $r=1/3$ on the first rod and $r=0$ on the second. Then

$$
x_{1/3}=V,\qquad x_0=V+\Sigma .
\tag{199}
$$

The first [response](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L33) equals the mean of the three principal rates. It requires no simultaneous volume measurement elsewhere. The second rod is angular. Since $2s\le v$, the two magnitudes are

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

**Proof.** Theorem 38 gives a common positive reference at every setting. By (56), (201) recovers the two quantities in (200). If $s>0$, comparing them determines the relative sign. Substitute $s=|p-v|$ in (174) for the two branches. The [complete implication](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) covers expansion, contraction and zero rates.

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

**Proof.** First let $p\ge v$ and $q\ge u$. If $v+u=0$, both points are the origin. Otherwise set $y=(p+q)/(v+u)$, so $1\le y\le3/2$. Expanding (202) gives the [secant identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Secant.lean#L20)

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

The first expression gives $m\le1/100$. Splitting at the [intersection](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L21) $(m,m)$ gives squared-coordinate errors exactly $te$ and $(1-t)e$. Apply the previous estimates on the two pieces and use the triangle inequality. Interchanging the endpoints handles the other order and completes the [global bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L64). In rate coordinates the two maximum errors need not add up to the original one.

For example (207) gives $m^2-v^2=t(u^2-v^2)$ and the same coefficient for the other coordinate. The common factor is nonnegative and can be taken outside the maximum of the two absolute differences.

To show that the coefficient cannot be reduced take $b=1/300$ and $0<d\le b/5$. Move inward from the boundary point $(v,p)=(2b,3b)$ to $(u,q)=(2b+3d,3b-2d)$. Both points fall in the first case. Substitution gives

$$
e=12bd+9d^2,\qquad
D(u,q)-D(v,p)=\tfrac{41}{18}e-\tfrac{169}{6}d^2 .
\tag{208}
$$

As $d$ decreases to zero, $d^2/e$ tends to zero. This proves [optimality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35) over all input pairs in the specified region. A particular history may realize only a curve within it.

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

Since $(1+9/40000)^2<1001/1000$, (205) gives the [gain bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77). This rounded coefficient is convenient. We make no optimality claim for it.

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

All rows satisfy $2|\Sigma|\le V\le1/100$. At $\lambda=-2$ both rates in the third row vanish. The [four evaluations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Visits.lean#L34) include this endpoint. Periodicity belongs to this particular solution. The derivation uses no continuous time translation symmetry.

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

For example $|\ddot a|\le\epsilon(4\cdot5/2+4+3/4)$ and $|\ddot f|\le\epsilon(3/2+1+1/4)$. The amplitude restriction gives [uniform bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/UniformBands.lean#L38)

$$
\begin{aligned}
(|a-1|,|\dot a|,|\ddot a|)&\le(1/200,1/100,1/50),\\
\max\{|f|,|\dot f|,|\ddot f|\}&\le1/200 .
\end{aligned}
\tag{215}
$$

The component calculations, pole cancellations and stress estimates of Sections 41.2–41.5 need only the derivative relations and these bounds. For each fixed direction and amplitude, specify the matter target functions once by (107) and (108), then vary independently. The identity field and the metric from (213) satisfy the Einstein and matter Euler equations and the strict dominant energy condition.

The [component check](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71) spans the history. All four visits use one matter model. Examples for different directions can have different couplings. Existence for a prescribed standard matter model remains open.

A common period only guarantees equal readings one full period apart. It leaves open what happens to the chosen total within a period, where the next section compares four events.

---

### 53.3　Identical signals, different totals

Write $y=x_r/\epsilon$ and subtract the static contribution from the optimized total,

$$
h=\frac{GE_*-1}{\epsilon^2}.
\tag{216}
$$

Insert the four rows of Section 53.1 in (198) and Theorem 45. With both axes available the [optimized results](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40) are as follows.

| $t$ | $y$ | $h$ |
| --- | --- | --- |
| $0$ | $2+\lambda$ | $8/5$ |
| $\pi$ | $2-\lambda$ | $1$ |
| $2\pi$ | $2+\lambda$ | $(2+\lambda)^2$ |
| $3\pi$ | $2-\lambda$ | $(2-\lambda)^2$ |

Rows 1 and 3 have the [same signal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L60), as do rows 2 and 4. All rows have $X=1$ and $R=\sin\chi$. Even the full spatial shape together with one directional rate leaves at least one pair of visits indistinguishable with unequal totals.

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

The [joint proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) connects the field equations, energy condition, identical inputs and strictly positive error bound on the same solution. A conserved information total appended to the rod still leaves the missing direction unresolved.

---

### 53.5　Attaining the bound

Choose $\lambda=3/40$, realized by $r=37/120$ on the equator. The signals $83\epsilon/40$ and $77\epsilon/40$ differ. Define a function of the raw rate alone that returns the arithmetic mean of the two true values at each signal and any value elsewhere. By (218) the two distances agree, so all four errors equal the right side of (217). With this [attainment construction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55),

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

## 55　Part IV　Isolation, directions and shear

One rod missed directional information in Section 53. Even a complete set of directions leaves a different question. In one physical theory with no outside world, can two preparations with identical data at one time become distinguishable later?

Separate three assertions. Write $I_s(p,q)$ for the optimal gain (53) on slice $s$ and allow all history tests for $I_{\mathrm{h}}$. The two gains $S_{s,c},O_{s,c}$ use six directional offsets $c$. The last line requires a separate measurement protocol for $E$.

$$
S_{s,c}+O_{s,c}=I_s,\qquad I_s=I_{\mathrm{h}},
$$

$$
[\,\forall i,\ \ell_i|_{[s,t]}=\mathrm{const.}\,]\ \Longrightarrow\ E(t)=E(s).
$$

The first equality is an orthogonal decomposition within one experiment. The second requires retention of correlations across times at each slice. The third also requires gravitational units and an aggregation rule. Each step admits a separate test.

**Plan.** We first exhibit gravitational branching without external input. A proposed bound on internal couplings then leads to a sharp threshold. We measure shear in six directions, compare classical and quantum readings, and apply the full argument to two closed spacetime models. Spatial rest still means constant lengths in all comoving directions on an interval. Matter fields may evolve.

### 55.1　Two routes through the argument

For universality start with the shared past in Theorem 52, then the same round three-sphere in Theorem 72, the zero in Theorem 77 and the noncompact end in Theorem 85. These test identifiability, uniqueness, nonvanishing and finiteness separately. Repairing one need not repair the other three.

For the positive argument, Theorems 54 and 55 give dynamics, Theorems 61 and 62 give conservation and inversion, and Theorem 66 connects inversion to gravitational mass. Theorem 82 starts from specific matter equations. Theorem 84 supplies solutions for direct substitution. Appendix B matches inputs to proof parameters.

---

## 56　A common past without an external source

Take a periodic space $T^3$ with metric $-dt^2+a^2(t)d\mathbf x^2$ and set $8\pi G=1$. Matter is a spatially homogeneous canonical real scalar. Write $H=\dot a/a,\ y=\dot\phi$. Fix a single potential for all solutions. For real $x$ put

$$
q=(\max\{x,0\})^{1/4},\quad f=-1-\tfrac87 xq^3,\quad V(x)=3f^2-8xq^2.
\tag{220}
$$

The equations involve the [continuous derivative](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Potential.lean#L86) $V'(x)=-12fq^3-12q^2$. At zero the difference quotients follow directly from the powers. Here $V'$ [fails local Lipschitz continuity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Failure.lean#L19). At $x=u^4,\ u\downarrow0$ its leading term is $-12u^2$.

The density and pressure are $\rho=y^2/2+V$ and $p=y^2/2-V$. For $x\ge0$ expansion gives

$$
V-\tfrac{13}7=\tfrac{192}{49}q^{14}+
\tfrac87(q-1)^2\sum_{j=0}^5(j+1)q^j\ \ge0.
\tag{221}
$$

On the other side $V=3$. Thus all homogeneous data satisfy the [dominant energy condition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Torus.lean#L28) $\rho\ge |p|$. Branching requires no negative density, open boundary or externally switched source. We check this condition to characterize the example. The conservation proof below does not use it.

### 56.1　The waiting time labels a solution

The constrained equations, in proper time, are

$$
3H^2=\rho,\quad 2\dot H=-3H^2-p,\quad \dot y=-3Hy-V'(\phi).
\tag{222}
$$

Choose $b\in\mathbb R$ and set $u=(t-b)_+$. The following functions solve the equations even at the join.

$$
\phi=u^4,\quad y=4u^3,\quad H=-1-\tfrac87u^7,\quad a=\exp(-t-u^8/7).
\tag{223}
$$

**Check.** Along the solution $q=u,\ f=H$, so $y^2/2$ cancels the last term of the potential. The last two equations follow from $\dot H=-8u^6$ and $\dot y=12u^2$. Only powers of $u$ of degree at least two are differentiated at the join. The one-sided derivatives agree. The checks cover [the scalar equation and constraints](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Torus.lean#L46) and [all sixteen trace-reversed Ricci components](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L28).

Take $b<c$. For $t\le b$ both complete homogeneous data sets $(a,H,\phi,y)$ equal $(e^{-t},-1,0,0)$. By $t=c$ the volumes, rates and fields differ. From the same earlier clock surface these differences are specified by elapsed proper time and physical readings. The parameter $b$ never enters the potential or equations.

---

### 56.2　Limits on redefining the two parts

**Theorem 52 (Obstruction from identical pasts).** Allow any settings and the entire record up to the present. Suppose the sum vanishes on equal records and is strictly positive on unequal ones. On the two branches of (223) such a sum cannot agree at all times.

**Proof.** Apply [the two requirements](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/NoGo.lean#L26) before and after the records diverge. Point preparations in (53) give [a numerical refinement](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38). For $s\le b<c$ all directions and offsets yield

$$
S_s+O_s=0,\qquad S_c+O_c=1/2.
\tag{224}
$$

![Figure 19　One potential and one past. The scalar field and the spatial rate separately reveal the split.](figures/directional-branch.svg)

*Figure 19　One potential and one past. The scalar field and the spatial rate separately reveal the split.*

Storing the future branch label in the past requires an extra physical degree of freedom. The example allows a $C^1$ potential and leaves intact Einstein–matter results under the usual well-posedness hypotheses. It identifies a missing premise between absence of an exterior and distinguishability of histories.

**Quantifiers.** Instruments may differ at every time and retain every past measurement. If matching records always give zero total gain, varying the instrument cannot remove the contradiction. Restricting isolated systems to those with unique initial-value evolution would exclude this example by adding a separate source of uniqueness.

---

## 57　From isolation to identifiable histories

### 57.1　A principle of bounded response across levels

Specify the fields, external inputs and clock independently. At each level $n=0,1,\ldots$ take normalized readings $X_{ni}(t)$ of norm at most one. The level may count support size, product degree or resolution. The family of indices $i$ may be arbitrarily large. Fix the levels and normalization before comparing states.

On each finite time window we propose the following **internal coupling principle**. Take positive nondecreasing $w_n$. Next-level readings at the same time approximate each internal derivative in norm. Write $P_{ni}$ for the coupling to the exterior. The bar denotes norm closure and sums are finite.

$$
\dot X_{ni}-P_{ni}\in
\overline{\left\{\sum_k c_k X_{n+1,j_k}:\ c_k\in\mathbb R,\ \sum_k|c_k|\le w_n\right\}}.
\tag{225}
$$

$$
\sum_{n=0}^{\infty}\frac1{w_n}=\infty.
\tag{226}
$$

Physical isolation gives $P=0$. Equations (225) and (226) require separate checks of interaction range and strength. They refer to no pair of times, history inversion or energy. Internal couplings may vary with time. We will prove that the second condition is the exact threshold for a uniform guarantee from these bounds.

**Independent check.** Suppose an internal equation at level $n$ uses at most $m_n$ terms, each with normalized coefficient of magnitude at most $a_n$. Start with the bound $m_na_n$. One plus its running maximum is a positive nondecreasing envelope. Test (226) on that envelope before solving for the time evolution of any pair of preparations.

Cancellations can improve a bound obtained by counting. Failure of (226) for a coarse estimate only limits that estimate. The counterexample below concerns a guarantee over an entire class of equations.

---

### 57.2　An estimate using finitely many levels

Begin with real discrepancies $d_{ki}$ bounded by one in absolute value. Let $J_{st}$ be the closed interval with endpoints $s,t$. Whenever all next-level discrepancies on $J_{st}$ are bounded in magnitude by $M\ge0$, require

$$
|d_{ki}(t)-d_{ki}(s)|\le w_k |t-s| M.
\tag{227}
$$

Require this on every subinterval. A [two-sided mean-value bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Locality.lean#L41) gives it for zero input and the corresponding pointwise derivative bound. We will also derive it directly from (225).

Let $B_n(s)$ mean that for all $k,i$ we have $|d_{ki}(s)|\le 2^{k-n}$. Normalization makes only $k<n$ relevant for precision. Put $\delta_n=1/(4w_n)$.

**Theorem 53 (Propagation at finite precision).** For nonnegative integers $n,m$,

$$
B_{n+m}(s),\quad |t-s|\le\sum_{k=n}^{n+m-1}\delta_k
\quad\Longrightarrow\quad B_n(t).
\tag{228}
$$

In particular, if $0<w_k\le C(k+1)$ and $n\ge1$,

$$
B_{n2^m}(s),\quad |t-s|\le m/(8C)\quad\Longrightarrow\quad B_n(t).
\tag{229}
$$

### 57.3　Descending one level at a time

**Proof.** Suppose $B_{n+1}(s)$ and $|t-s|\le\delta_n$. Start with a coarse bound $|d_{ki}|\le(2^{-n}+A)2^k$ over the whole interval, initially with $A=1$. For $k<n$, use $w_k\le w_n$ and (227) to obtain, at every $u$ on the interval,

$$
2^{-k}|d_{ki}(u)|\le 2^{-n-1}+\tfrac14\,2(2^{-n}+A)=2^{-n}+A/2.
\tag{230}
$$

For $k\ge n$ the unit bound suffices. We may therefore [halve the excess](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Threshold.lean#L77) repeatedly on the same interval. Let it tend to zero to get $B_n(t)$. [Split the interval](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L33) into the required durations and descend from larger indices to prove (228). No interchange of infinite differentiation and summation is needed.

Under the linear bound each term from $n$ to $2n-1$ is at least $1/(8Cn)$. Each doubling thus contributes at least $1/(8C)$. Iteration proves (229).

**Exact consequence.** If all initial discrepancies vanish, then for any $n$ condition (226) supplies a finite $m$ covering the given time span. Thus $B_n(t)$ holds for every $n$. Fix $k$ and let $n$ grow to conclude that [all discrepancies vanish](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L73). This proof works both into the past and into the future.

---

### 57.4　How fast may internal couplings grow?

**Theorem 54 (Sharp threshold for a uniform guarantee).** Fix positive nondecreasing $w_n$. The following conditions are equivalent.

**A.** Condition (226) holds.

**B.** In every differentiable real system with the unit bound, zero input and the pointwise derivative bound used in (227), simultaneous zeros at one instant persist.

**C.** In every complex $C^*$ algebra, normalized zero-input fields satisfying (225) that all lie in a closed real star subalgebra at one instant remain in it in both directions.

**Sufficiency.** B was proved above. For C, use the underlying real normed space and quotient by the closed subspace. The quotient map $T$ is contractive. Put $d_{ki}=\|TX_{ki}\|$. By (225), whenever the next level is bounded by $M$,

$$
\|T\dot X_{ki}\|\le w_k M,\quad
|d_{ki}(t)-d_{ki}(s)|\le\|TX_{ki}(t)-TX_{ki}(s)\|.
\tag{231}
$$

Apply the triangle inequality to finite sums and pass to norm limits. A mean-value bound on the vector curve gives (227) without differentiating a norm at zero. The initial quotient vanishes and [stays zero](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Subspace.lean#L47).

### 57.5　A counterexample with infinitely many levels

**Necessity.** If the series in (226) converges, set $T_n=\sum_{j\ge n}2/w_j$. Let $r(x)$ be zero for $x\le0$. For $0<x<1$ let it equal $3x^2-2x^3$. Set it to one for $x\ge1$. Set

$$
x_n=\tfrac12 w_n(t-T_{n+1}),\quad d_n=r(x_n),\quad a_n=\tfrac12w_n r'(x_n).
\tag{232}
$$

When $a_n\ne0$ we have $d_{n+1}=1$. Hence $\dot d_n=a_n(t)d_{n+1}$ with $0\le a_n\le w_n$. The zero solution and this nonzero one satisfy [the same homogeneous equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cascade.lean#L76). All components vanish at zero. Level zero reaches one by $T_0$.

![Figure 20　Left, the rising segments for geometric growth. Right, cumulative durations for two coupling bounds.](figures/directional-cascade.svg)

*Figure 20　Left, the rising segments for geometric growth. Right, cumulative durations for two coupling bounds.*

Multiply $d_n$ in $\mathbb C^2$ by the projection $(0,1)$. Initial values lie in the equal-coordinate subalgebra but [later leave it](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Binary.lean#L55). Both B and C fail. The threshold concerns a uniform guarantee. A particular system may admit better bounds or uniqueness through other constraints.

---

## 58　Identifying the entire history

### 58.1　From a slice to products across times

Specify a unital history $C^*$ algebra $\mathfrak A$. Use real star homomorphisms $j_s:\mathfrak B_s\to\mathfrak A$ for unital slice readings. Impose two kinematic conditions. First, the current slice can approximate each current field. Second, fields at all times together generate the history algebra under real linear combinations, products, adjoints, the unit and norm limits. Include the imaginary unit as a constant field if needed.

**Theorem 55 (Isolation and history states).** Under these kinematics, if bounded response holds on each finite window, physical isolation implies

$$
\overline{j_s(\mathfrak B_s)}=\mathfrak A,\qquad
p\circ j_s=q\circ j_s\ \Longrightarrow\ p=q.
\tag{233}
$$

**Proof.** Fix $s$ and use C of Theorem 54 with the closed subalgebra on the left. It contains each field at every time, so [generation proves the first equality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L44). For every state, positivity and normalization give $|p(X)|\le\|X\|$ on self-adjoint readings. Symmetrize approximants using $X+X^*$ to obtain [the second assertion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClosedRange.lean#L53). Equality of states here is tested on all self-adjoint observables.

### 58.2　What isolation actually transmits

History includes products at several times. Equal one-point means at every time still allow different joint laws. Equation (233) puts every ordered product in one slice closure without presuming its expectation has already been measured on the slice. This relates to the time-slice condition in algebraic quantum field theory [31,39]. Here generation by one slice is a conditional conclusion.

By the full-state criterion in Theorem 35, for arbitrary preparations $p,q$ and clock slices $s,t$,

$$
I_s(p,q)=I_{\mathrm{h}}(p,q)=I_t(p,q).
\tag{234}
$$

The quantity transmitted is the [optimal gain](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L62) in (53). This determines neither its split in a particular experiment nor a conversion from information to joules. A history test separating the preparations makes [the saved reference strictly positive](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L60). Identical preparations give a conserved zero, unusable as a divisor.

**Independence check.** No input, bounds on internal couplings and completeness of the field list play separate roles. Adjoining an unlisted independent binary system to the history can leave (225) intact while breaking generation. Allowing branching makes (224) contradict (234) directly. Both failures are visible before introducing gravitational mass.

---

### 58.3　Local quantum interactions

Consider a Heisenberg reading $X$ and set $\hbar=1$. At time $t$ only finitely many self-adjoint local terms $H_\alpha$ act directly on this reading. They may depend on time and position. For each contact require a joint local algebra containing the pair of operators, with its whole unit ball covered by next-level readings.

$$
\dot X=P+\sum_\alpha i[H_\alpha,X],\qquad
2\sum_\alpha\|H_\alpha\|\le C(n+1).
\tag{235}
$$

**Theorem 56 (Local quantum systems).** If (235) holds for every reading at every level with a common $C>0$ on each window, the kinematics of Section 58.1 hold and external input vanishes, then (233) and (234) follow.

**Proof.** For $\|X\|\le1$ we have $\|i[H_\alpha,X]\|\le2\|H_\alpha\|$. Divide each nonzero term by this bound to obtain a next-level element. Zero terms may be dropped. This gives [(225)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Commutator.lean#L50). Apply [divergence for linear bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Stability.lean#L56) and Theorem 55.

For instance, grade two-site interactions on a bounded-degree graph by support size when each contact adds at most one site. Uniform bounds on contact count per site and local norms suffice. The estimate here controls errors from higher levels, a separate question from spatial propagation speed [40]. It requires no convergent sum defining a global Hamiltonian.

### 58.4　Time-dependent quadratic fields

On a finite window rescale all basic fields $z_i$ by one common factor to make their norms at most one. After isolation, let each derivative be a finite real combination of constants, linear terms and ordered quadratic terms with absolute coefficient sum at most $C$. Coefficients may vary while product order is retained.

**Theorem 57 (Slice generation for quadratic fields).** If each slice has access to its basic fields and all times together generate the history, one slice distinguishes history states.

**Proof.** At level $n$ list ordered products of length at most $n+1$, including the empty product. Submultiplicativity gives the unit bound. Differentiate a product of length $m$,

$$
\frac{d}{dt}(z_1\cdots z_m)
=\sum_{j=1}^m z_1\cdots z_{j-1}\dot z_j z_{j+1}\cdots z_m.
\tag{236}
$$

Each term has length at most $m+1$ and the combined coefficient sum is at most $mC$. This [constructs the hierarchy](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Quadratic.lean#L33) for Theorem 54. Initial products lie in the same closed subalgebra. At the other endpoint take words of length one and undo the rescaling. Each window admits its own normalization.

Four real gravitational variables below have this form. The [operator model with specified product order](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EinsteinModel.lean#L48) also satisfies the conclusion. This extension concerns algebraic dynamics only. A constraint algebra and a physical state space for quantum gravity remain separate questions.

---

### 58.5　From classical trajectories to probability laws

An instantaneous state may be a point in a real normed space. Take differentiable paths with a common continuous clock factor $N$ and common input $P$. Let the internal vector field $F$ be $C^1$.

$$
\dot x=NF(x)+P,\quad \dot y=NF(y)+P,\quad
\|\dot x-\dot y\|\le C\|x-y\|.
\tag{237}
$$

**Derivation.** The union of segments joining $x,y$ at each time of a finite window is compact as a continuous image of two compact intervals in product. Both $DF$ and the clock factor are bounded on the relevant sets. Apply the mean-value estimate along each segment. Scale the difference into the unit ball, repeat its norm at every level and take a constant bound. The argument for (227) gives [equality throughout from equality at one instant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cauchy.lean#L20). Here even a common known input is allowed. For isolation set it to zero.

**Theorem 58 (From trajectories to preparations).** Let $\Omega$ be a standard Borel space of distinct physical histories. For a measurable injective snapshot $f_s$ into a countably separated space, (234) holds for arbitrary probability laws $p,q$ and the common gain is positive for distinct laws.

### 58.6　Inverting probability laws and obtaining a reference

**Proof.** By the measurable embedding theorem [38], $f_s$ has a [measurable inverse](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L31) on its image. Push a probability law onto that image and back to obtain

$$
(f_s^{-1})_*(f_s)_*p=p,\qquad
(f_s)_*p=(f_s)_*q\ \Longrightarrow\ p=q.
\tag{238}
$$

Composition in both directions matches all bounded measurable predictors. Their first and second moments under both preparations agree, as do the supremal gains. Lean constructs [this experiment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L66) on the actual image.

For distinct measures choose a measurable event $B$ of unequal probabilities. Use the score $2\mathbf{1}_B-1$, whose square is one. Multiply it by the probability difference and use zero on the control arm. Substitution in (53) gives [the lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EventTest.lean#L50)

$$
I_{\mathrm{h}}(p,q)\ge \tfrac12[p(B)-q(B)]^2>0.
\tag{239}
$$

Below we do not presume injective snapshots. We first prove from the common equations and clock that agreement of gravity and matter data at one instant fixes the whole record. Only then do we apply Theorem 58. Coordinate labels describing the same physical history must first be removed.

---

## 59　All directions in one experiment

### 59.1　From lengths to the rate tensor

Fix a time slice at a marked spatial point. Use comoving coordinates transported along the temporal normal with lapse $N>0$. Let $h$ be the spatial metric and $R>0$ an independently measured length at this instant. On a surface use the area radius. Choose an orthonormal frame for $h$ at this point. Differentiate at fixed material vectors before taking frame components.

$$
K=\frac R{2N}\partial_t h,\qquad
\ell_d=\sqrt{h(d,d)},\qquad
d^\top Kd=\frac R N\,\partial_t\log\ell_d .
\tag{240}
$$

The last formula holds for a direction $d$ of unit length at the event. It [follows directly](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L92) from $2\ell_d\dot\ell_d=\dot h(d,d)$. This $K$ is dimensionless with expansion positive. In other coordinates remove the metric change due to the drift of the markings first.

$$
\theta=\tfrac13\operatorname{tr}K,\qquad
\sigma=K-\theta\mathbf{1},\qquad d^\top Kd=\theta+d^\top\sigma d.
\tag{241}
$$

Here $\theta$ is one third of the usual volume expansion times $R$. Even a full history of the local volume element directly gives only trace information. Shear has five independent components and may persist at constant volume.

### 59.2　Six icosahedral lines

Set $g=1/\sqrt5,\ p=(1-g)/2,\ q=(1+g)/2$. In cyclic order $(i,j)=(1,2),(2,3),(3,1)$ choose six unoriented lines. Retain their labels on the instrument.

$$
d_{ij}^{\pm}=\sqrt p\,e_i\pm\sqrt q\,e_j,\qquad
x_{ij}^{\pm}=pK_{ii}+qK_{jj}\pm2g K_{ij}.
\tag{242}
$$

![Figure 21　Six lines yield six marked rates. Reversing a rod leaves the quadratic form unchanged.](figures/directional-frame.svg)

*Figure 21　Six lines yield six marked rates. Reversing a rod leaves the quadratic form unchanged.*

Since $p+q=1,\ pq=g^2=1/5$, each vector has unit length and the absolute cosine between any distinct lines is $g$. Equation (242) follows by [expanding the quadratic form](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L77) and [reading actual rods](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38). This configuration is related to spherical designs [41]. All coefficients and the inverse below can be checked directly.

---

### 59.3　Why six rods cover all directions

**Theorem 59 (Directional inversion and frame independence).** The map $K\mapsto x$ is bijective. The mean of the six readings is $\theta$. Their mean square depends only on the trace and the size of the shear.

$$
Q(x)=\tfrac16\sum_{j=1}^6 x_j^2
=\frac{(\operatorname{tr}K)^2+2\|K\|_F^2}{15}
=\theta^2+\tfrac2{15}\|\sigma\|_F^2.
\tag{243}
$$

**Proof.** Let $a,b,c$ denote the means within the three successive pairs. Use $(p+q,pq)=(1,1/5)$ to solve the cyclic linear system, obtaining

$$
K_{11}=\tfrac{3-5g}4a-\tfrac12 b+\tfrac{3+5g}4c,\quad
K_{12}=\tfrac{5g}4(x_{12}^+-x_{12}^-).
\tag{244}
$$

Cycle the indices for the remaining components. Substitution verifies [the left inverse](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L97) and [the right inverse](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L103). The linear step works for components in any real vector space. For real components sum the squares within pairs. The cross terms cancel and $p^2+q^2=3/5$ gives (243).

Orthogonal changes preserve the trace and the trace of the square, hence [the mean square](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Objectivity.lean#L32). The labeled components still distinguish directions. Frame independence of the mean square is compatible with recovery of direction.

### 59.4　Why use these six lines?

**Theorem 60 (Optimal conditioning for six directions).** For any six unit directions write $Q_D(K)$ for the equal-weight mean square. Suppose that for every real symmetric tensor

$$
a\|K\|_F^2\le Q_D(K)\le b\|K\|_F^2 .
\tag{245}
$$

Then $a\le2/15,\ b\ge1/3$. The design (242) attains both bounds. For the Frobenius and root mean square norms on the two sides the minimum condition number is $\sqrt{5/2}$.

**Proof.** Testing the identity matrix gives the second inequality. For the first, use five trace-free matrices. Let $D=\operatorname{diag}(1,-1,0)$ and $E=\operatorname{diag}(1,1,-2)$. Each of $F,L,M$ has ones in one symmetric off-diagonal pair and zeros elsewhere. Expand the quartic for a unit direction and average to get

$$
3[Q_D(D)+Q_D(F)+Q_D(L)+Q_D(M)]+Q_D(E)=4.
\tag{246}
$$

The weighted sum of squared norms is $30$, so $30a\le4$. Equation (243) and $\|K\|_F^2=3\theta^2+\|\sigma\|_F^2$ give [the attaining design](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TightFrame.lean#L32). This optimality concerns the linear directional measurement. Gain errors require a separate calculation.

---

## 60　Directional symmetry and order information

### 60.1　Choose the template before sampling a direction

Retain the signal and control arms of (53). On the control arm select one of the six directions uniformly and multiply its score $B$ by $x_j-c_j$. The instrument sets the offset $c$. Both arms use the same pair of preparations. Choose predictors before the draw, independently of which direction will be sampled. The draw is independent of the label and preparation being scored.

Write $Q_{\mathrm{p}}$ for the quadratic prediction cost in the pooled preparation. Quadratic scaling gives [the actual mean cost](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L27)

$$
\tfrac16\sum_j Q_{\mathrm{p}}((x_j-c_j)B)=D_c Q_{\mathrm{p}}(B),
\qquad D_c=Q(x-c).
\tag{247}
$$

Replace the cost in (55) by $[Q_{\mathrm{p}}(A)+D_c Q_{\mathrm{p}}(B)]/2$ and retain signal functional $L(A)/2$. Define **symmetry information** as the optimal gain on the template $A=B$. Define **order information** as the least remaining predictive gain, taking a supremum over residual scores before the infimum over templates.

In equal-weight coordinates the template has reflection slope $\sqrt{D_c}$. Optimizing separately before averaging defines a different experiment. Rods physically supply the directional settings. The preparation alone need not determine a metric.

### 60.2　Exchange between symmetry and order

**Theorem 61 (Directional symmetry–order conservation).** The two quantities are nonnegative. For every slice and setting,

$$
S_{s,c}=\frac{I_s}{1+D_c},\qquad
O_{s,c}=\frac{D_c I_s}{1+D_c},\qquad S_{s,c}+O_{s,c}=I_s.
\tag{248}
$$

At $c=0$, equation (243) gives

$$
\frac{O_{s,0}}{S_{s,0}}=\theta^2+\tfrac2{15}\|\sigma\|_F^2,\qquad I_s>0.
\tag{249}
$$

Under Theorem 55 the sum at any time and setting equals the same history gain. Requiring this equality relative to history for all states is equivalent to slice identifiability.

**Proof.** Change the control coordinate to $\sqrt{D_c}B$ and use the residual experiment in (55) for [both optimizations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L34). Even for $D_c=0$ a free signal arm with zero control gives the same supremum. Use (234) across times and [the criterion of Theorem 35](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L49) for the converse.

With positive reference, [zero order gain at zero offset is equivalent to a zero tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L47). This tests instantaneous rest. It makes no claim about thermodynamic entropy or a unique amount of information independent of the preparation pair.

---

### 60.3　Seven settings with a reference

Save one early sum $i>0$. At the later time transmit only symmetry gains. Now let $e_j$ denote the unit vectors of the six-dimensional offset space. All settings use the same tensor at the event. Repeated trials estimate the population gains.

**Theorem 62 (Minimum with a reference).** For arbitrary real symmetric three-dimensional tensors, seven fixed settings in (248) are necessary and sufficient. Use zero and the six unit offsets to obtain

$$
D_c=i/S_{t,c}-1,\qquad x_j=\frac{1+6(D_0-D_{e_j})}{2}.
\tag{250}
$$

**Proof.** [Transport across time](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L56) gives $I_t=i$. Subtract two squared distances. The cross term retains the signed component. Equation (244) then yields [the entire tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L66).

For at most six offsets take one base point $b$. Differences from it span at most five dimensions. Choose a nonzero orthogonal vector $v$. The points $b+v,b-v$ are equidistant from every offset. Surjectivity in (244) realizes them as [distinct admissible tensors](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L70), indistinguishable even if both gains are transmitted.

This counts offset settings of one instrument. A single plane determinant or prior knowledge of repeated eigenvalues can change the minimum.

### 60.4　What the saved reference buys

**Theorem 63 (An eighth setting without a reference).** With unknown $I_t>0$ and symmetry gains alone, universal recovery of the real tensor takes exactly eight fixed offsets. No choice of seven suffices.

**Sufficiency.** Add $-e_1$ to (250). A second difference of reciprocals eliminates every tensor component, yielding [a local reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L93)

$$
I_t^{-1}=3\left(\frac1{S_{t,e_1}}+\frac1{S_{t,-e_1}}-\frac2{S_{t,0}}\right).
\tag{251}
$$

**Necessity.** If the seven offsets lie in an affine hyperplane, use reflection again. Otherwise six linear equations obtained by subtraction give a [circumcenter](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Reflection.lean#L19) $o$. Suppose $Q(o-c)=r$ for these offsets. Choose $Q(z)=(1+r)/2$. For $x=o+z,\ y=o+2z$ expansion gives

$$
1+Q(y-c)=2[1+Q(x-c)].
\tag{252}
$$

Take $I_t=1/4,1/2$ respectively. All seven symmetry gains agree. Both references are realized on [a four-point system](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L25). One saved sum therefore replaces exactly one current setting. If both gains are available now, their sum also supplies a reference.

---

### 60.5　Worst error for seven settings

**Theorem 64 (Sharp bound for calibrated errors).** Suppose corresponding values of $D_c$ in two records differ by at most $\varepsilon\ge0$ at the seven settings. The tensors output by (250) and (244) satisfy

$$
\|K-K'\|_F^2\le\tfrac{225}2\varepsilon^2 .
\tag{253}
$$

**Proof.** Write $a$ for the discrepancy at zero offset, $v_j$ for the differences of reconstructed rates and $s$ for their sum. Using $|v_j-3a|\le3\varepsilon$ and [the inverse norm identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TightFrame.lean#L44),

$$
\|K-K'\|_F^2=\tfrac54\sum_j v_j^2-\tfrac18s^2
\le\tfrac{135}2\varepsilon^2+45a^2-\tfrac18(s-30a)^2 .
\tag{254}
$$

Use $a^2\le\varepsilon^2$. For actual directional data set each of the first five entries to $1/10\pm3\varepsilon$ respectively and both last entries to zero. The discrepancy at zero is $\varepsilon$, and each unit offset has that magnitude, with $s=30a$. This gives [exact attainment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L53).

This constant applies after calibration. Taking reciprocals amplifies error near zero gain. The same number cannot simply be applied to raw data without a gain floor.

### 60.6　Returning to four round visits

The universe of Section 53 visits the same round metric four times. Use its length units and notation, with two tangential axes and one radial axis at the equator. Take $s$ signed.

$$
K=\operatorname{diag}(v+s,v+s,v-2s),\quad
\theta=v,\quad Q(x)=v^2+\tfrac45s^2.
\tag{255}
$$

**Theorem 65 (Ambiguity and recovery at round visits).** At the first two visits, equal references give equal zero-offset gains separately for symmetry and order, yet the optimized totals differ. Under the sweep and geometry assumptions of Theorem 45 the seven equatorial symmetry gains and a positive reference reconstruct the optimized totals at all four visits in the same history.

**Proof.** Replace $s$ at a general latitude by $s\sin^2\chi$ to check [every actual rod](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L24). The first two visits have identical mean rates and opposite shear. Thus [both zero-offset gains agree](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L54) at every latitude. Formula (249) retains only squared shear.

Recover signed $K$ by (250). At the equator, insert $\theta,K_{11}$ into the two-rod rule (203). [All four values agree](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L72) with the geometric computation, the first strictly exceeding the second. A scalar sensitive to shear can still miss orientation. For this restricted family the two-rod rule itself uses fewer readings.

---

## 61　From directional conservation to an energy including gravity

### 61.1　Which part of shear enters a surface?

At a point of a two-surface let $\nu$ be the spatial unit normal and let $u,v$ be an orthonormal tangent pair. Restrict $K$ to the tangent plane to obtain the dimensionless rate matrix $Y$ for the future normal. Write $\operatorname{cof}K$ for the cofactor matrix.

$$
d_\nu(K)=\det Y=K(u,u)K(v,v)-K(u,v)^2
=\nu^\top\operatorname{cof}(K)\nu .
\tag{256}
$$

$$
d_\nu(K)=\theta^2-\theta\,\nu^\top\sigma\nu
+\|\sigma\nu\|^2-\tfrac12\|\sigma\|_F^2 .
\tag{257}
$$

**Proof.** Expand the product of the two quadratic forms and subtract the squared mixed term. This gives the [cofactor form](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L44) on $u\times v$. Since $u\times v=\pm\nu$, orientation sign cancels. Substitute $K=\theta\mathbf{1}+\sigma$ and use zero trace to obtain [the second formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L56). Both are polynomial identities valid at singular matrices.

In a principal frame let $K$ have eigenvalues $r_1,r_2,r_3$. The [directional weights](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L50) give

$$
d_\nu(K)=\nu_1^2r_2r_3+\nu_2^2r_3r_1+\nu_3^2r_1r_2.
\tag{258}
$$

### 61.2　Where gravitational calibration enters

A two-surface also supplies normalized area measure, area radius $R$, dimensionless intrinsic curvature $k$ and dimensionless deformation $Z$ along the spatial outward normal. They are read from the spatial metric on the surface and its neighborhood. The same marking rule chooses the tangent frame. Equal area alone does not determine these inputs.

Use the independent local tests of Section 38.1. Independent mixing and exchange constrain a bilinear term. Flat quadratic patches set the zero. Weak-field circular orbits supply the dimensional factor. Theorem 20 then polarizes the response for arbitrary inputs. This gives

$$
m(S,t)=\frac R{2G}\left\langle k-\det Z+d_\nu(K)\right\rangle_A
=\frac{R^3}{2G}\langle\mathcal K\rangle_A .
\tag{259}
$$

The first equality combines [rods and calibration tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Screen.lean#L52). The second uses the Gauss equation in Section 38.3. The spacetime sectional curvature $\mathcal K$ may be nonzero in vacuum. This mass includes gravity without adding a coordinate-dependent gravitational density pointwise to matter.

No canonical generator or temporal boundary variation enters. An endpoint term leaving the metric, markings, tests and equations unchanged leaves (259) unchanged. This establishes endpoint independence for the stated measurement. Choices of aggregation still produce a computable difference in a closed universe.

---

### 61.3　From six physical rods to a whole-system reading

For a nonempty sweep class $\mathcal W$ fix an ordered parameter set $J$ and all material labels. Each sweep should cover the system as in Section 39. Use zero at a degenerate end only after establishing a zero mass limit. Write $m_w(l,t)$ for the surface mass (259) on sweep $w$ at $l$. Require integrable surface responses.

$$
E_{\mathcal W}(t)=\inf_{w\in\mathcal W}\operatorname{Var}_J m_w(\cdot,t)
\ \in [0,+\infty].
\tag{260}
$$

**Theorem 66 (From rods to the aggregate).** Take an isolated system as in Theorem 55 and two preparations separated by a history test. Impose the local conditions and tests of Section 61.2 on every surface. Require differentiability of the metric components at measurement and an orthonormal tangent frame completed by a third direction. One earlier sum, seven later symmetry gains per point and spatial geometry determine (260). When all directional lengths remain fixed, both the full mass profiles and the total are strictly conserved.

“Whole” here uses the additive variation rule of Section 39. The answer may be infinite for infinite systems. The theorem establishes equality of readings and bounds on their change without presuming an attaining sweep.

### 61.4　Steps of the static proof

**Step 1. History.** Theorem 55 derives identifiability from internal coupling and zero input. Theorem 61 makes the saved sum available to later directional experiments. Distinguishable preparations give positivity. Curvature response plays no role here.

**Step 2. Local reading.** Take the logarithmic length derivative in (240) along each marking. The [six physical directions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38) give (242). Apply (250) to the symmetry gains they produce. Restriction of the recovered $K$ gives $Y$. Three routes now agree surface by surface,

$$
m_w^{\mathrm{gains}}(l,t)=m_w^{\mathrm{rods}}(l,t)=m_w^{\mathrm{cal}}(l,t).
\tag{261}
$$

**Step 3. Spatial rest.** Hold the lengths of every marked vector fixed throughout the time domain, including neighborhoods of each surface. Polarization fixes the metric and hence the area measure and $R,k,Z$. Vanishing temporal derivatives give [the zero tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L36) even with varying clock rates. Zero derivatives at one instant would be insufficient.

**Step 4. Aggregation.** Equal surface masses give equal partition sums on each sweep. Take the supremum and then the infimum over the same class for [strict conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L74). Complete metric data also suffice directly in step 3. The extra role of information conservation lies in remote reconstruction in step 2.

---

### 61.5　Moving systems and limits of the inference

For principal stretches with material metric $\sum_j a_j^2\,\eta_j^2$ in a fixed comoving coframe we have $r_j=R\dot a_j/(N a_j)$. Substitution of (258) and (259) in (260) gives

$$
E_{\mathcal W}=\inf_w\operatorname{Var}_J
\left[\frac R{2G}\left\langle k-\det Z+
\sum_{\mathrm{cyc}}\nu_i^2 r_jr_k\right\rangle_A\right].
\tag{262}
$$

For rotating principal axes differentiate the material metric itself and use (257). Differentiating only instantaneous eigenvalues can miss the motion of the axes. Curvature and area also depend on the spatial distribution of scales. Formula (262) usually cannot reduce to a function of volume alone.

Put $\Delta=\sup_w\operatorname{Var}_J[m_w(\cdot,t)-m_w(\cdot,u)]$. Apply the triangle inequality for variation on each sweep and take infima to obtain [the two bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L63)

$$
E_{\mathcal W}(t)\le E_{\mathcal W}(u)+\Delta,\qquad
E_{\mathcal W}(u)\le E_{\mathcal W}(t)+\Delta.
\tag{263}
$$

These bounds avoid subtracting infinities. They compare given geometric records. Forecasting from a single time still requires dynamics. We next treat quantum readings and then derive integrable transport laws in closed universes without spherical symmetry.

**Local test.** Take a patch normal to the third principal axis with dimensionless rates $u,-u,0$. Volume rate vanishes, yet the tangent contribution is $-u^2$. For a normal along the first axis the contribution is zero. Both ratios in (249) are $4u^2/15$. Even when the shear norm is known its direction relative to the surface matters.

This also explains the variation of a mass difference in (263). Controlling its maximum value allows increasingly rapid oscillations along the sweep. On the unit interval $\sin(2\pi n l)/n$ tends uniformly to zero, yet its total variation is four for each positive integer $n$.

---

## 62　Quantum directional measurements

### 62.1　Symmetry and order with fluctuations

Take an independently prepared probe state $\omega$ and a filter $B$. Follow the ordering in Section 43 and let $b=\omega(B^*B)>0$. For self-adjoint $X$ put

$$
m(X)=\omega(B^*X^2 B)/b,\qquad
q(Y)=\tfrac16\sum_{i=1}^6 m(Y_i).
\tag{264}
$$

Take six self-adjoint components of $K$ and form the real combinations $Y$ in (242). On each copy measure just one selected combination. Replace the coefficient in (247) by $q(Y)$ and keep both optimizations. The [optimization formulas](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L25) still give

$$
S=\frac I{1+q(Y)},\quad O=\frac{Iq(Y)}{1+q(Y)},\quad S+O=I.
\tag{265}
$$

Use the same definitions of operator mean $\theta$ and trace-free part $\sigma$. [Polarization of operator squares](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumFrame.lean#L69) gives

$$
q(Y)=m(\theta)+\tfrac2{15}\left(\sum_i m(\sigma_{ii})
+2\sum_{i<j}m(\sigma_{ij})\right).
\tag{266}
$$

Expand squares of sums and differences. Cross terms cancel in pairs in their original order. No trace state or commutation between components is required. Variances contribute on the right. Squaring means would discard them.

### 62.2　A blind spot for all real offsets

Now write $K=(X,Y,Z,P,Q,T)$ for the three diagonal and three cyclic off-diagonal entries. Denote the six readings (242) by $L(K)$. Mark direction three as surface normal. The quantity needed is

$$
d=m((X+Y)/2)-m((X-Y)/2)-m(P).
\tag{267}
$$

In the deterministic commuting limit this is $XY-P^2$. In general one obtains the symmetric combination of $XY$ and $YX$, with both inside the filter.

**Theorem 67 (Indistinguishability with the same filter).** Even with both gains for all real six-dimensional offsets and a positive reference, recovery of (267) need not be possible.

**Proof.** Use the maximally mixed two-level state and identity filter. For Pauli matrices $A=\sigma_x,\ C=\sigma_z$ we have $A^2=C^2=1$ and $AC+CA=0$. Set

$$
K_1=\operatorname{diag}(A,A,C),\quad
K_2=\operatorname{diag}(A,C,A),\qquad (d_1,d_2)=(1,0).
\tag{268}
$$

All directional means vanish, so offsets [add only their mean square](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Offsets.lean#L40) $Q(c)$. Both unshifted mean squares are $11/15$. Hence [the complete offset curves agree](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Pauli.lean#L75) while their marked-plane responses differ.

---

### 62.3　Uncertainty remaining after every offset

**Theorem 68 (Exact interval and minimax error).** Given $q=q(L(K))$, every filter satisfies

$$
-\tfrac{15}4 q\le d\le \tfrac94 q,\qquad
|d+\tfrac34q|\le3q .
\tag{269}
$$

For the common centered curve $c\mapsto q+Q(c)$ with identity filter, every point of the interval is attained. The least worst-case absolute error using only this curve is $3q$.

![Figure 22　A single offset curve allows an interval of curvature readings. The distance from the midpoint to either endpoint gives the worst error.](figures/directional-quantum.svg)

*Figure 22　A single offset curve allows an interval of curvature readings. The distance from the midpoint to either endpoint gives the worst error.*

**Bound.** [Regroup the nonnegative terms](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Interval.lean#L25) in (266) for the marked plane, obtaining

$$
15q=\tfrac53 m(X+Y)+3m(Z+(X+Y)/3)
+m(X-Y)+4[m(P)+m(Q)+m(T)].
\tag{270}
$$

Keep the squares controlling the positive or the negative terms in (267) to get the interval. Its midpoint is $-3q/4$.

More explicitly, positivity of the second moments gives two inequalities that can be checked separately.

$$
d\le\tfrac14m(X+Y)\le\tfrac9{4}q,\qquad
-d\le\tfrac14m(X-Y)+m(P)\le\tfrac{15}4q .
$$

The first uses coefficient $5/3$ in (270), the second uses $1,4$. Without further moments no smaller common radius will cover both sides about the midpoint. We now check whether dropping these nonnegative terms permits equality.

---

### 62.4　Realizing the whole interval with two levels

**Endpoints and interior.** Keep the same mixed state and identity filter. Only one Pauli matrix $A$ is needed. For given $q,d$ take nonnegative roots

$$
u^2=\frac{45q+12d}{32},\qquad v^2=\frac{45q-20d}{32}.
\tag{271}
$$

Nonnegativity of both right sides is exactly the interval in (269). Put

$$
K=\operatorname{diag}((u+v)A,(u-v)A,-2uA/3).
\tag{272}
$$

Substitution into (270) and (267) gives

$$
15q=\tfrac{20}3u^2+4v^2,\qquad d=u^2-v^2.
\tag{273}
$$

Every directional observable is a real multiple of $A$ and hence centered. All $d$ produce [the same curve](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Twin.lean#L45). Any predictor outputs just one value on that curve. Its two possible endpoints differ by $6q$. At one endpoint the error is at least $3q$, making [the midpoint minimax](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L60).

This stronger ambiguity occurs even with commuting components. It arises from averaging six second moments and using only scalar shifts. Section 62.2 separately shows its presence for noncommuting components.

**Endpoint check.** Fix $q=1$. At $u=0$ we get $v^2=15/4$ and contribution $-15/4$. At $v=0$ we get $u^2=9/4$ and contribution $9/4$. With the same positive reference both gains are $I/2$ at zero offset. Even over all offsets the instrument returns the same function

$$
c\longmapsto\left(\frac I{2+Q(c)},\,\frac{I[1+Q(c)]}{2+Q(c)}\right).
$$

The fixed mixed state and filter preclude explaining the gap by changing the preparation or instrument normalization. For $q=0$ the endpoints merge and (269) already determines $d=0$.

---

## 63　Completing the quantum measurements

### 63.1　Three fixed real combinations

**Theorem 69 (Minimum extra measurements for a marked plane).** Given a positive reference, allow gains at all real offsets. If one may also measure fixed real combinations of the six original directional operators, universal recovery of (267) requires and is achieved by three combinations. Each can be probed on a separate preparation. It suffices to transmit one symmetry gain per combination.

**Upper bound.** Equation (244) remains an inverse on the real vector space of self-adjoint operators. This prescribes the following combinations in advance,

$$
A_0=(X+Y)/2,\qquad A_1=(X-Y)/2,\qquad A_2=P.
\tag{274}
$$

For each $A_j$ fill all six input slots with that observable. Equation (265) recovers its [filtered second moment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L35). Given $s_0,s_1,s_2$, use

$$
d=(i/s_0-1)-(i/s_1-1)-(i/s_2-1).
\tag{275}
$$

Realize the linear combination on the instrument before measuring its square. Postprocessing six classical mean records alone cannot recover the mixed second moments. This distinction matters especially for noncommuting observables.

### 63.2　What any two settings miss

**Lower bound.** First construct two real tensors. Split the coordinates using triples $a,b$ indexed from zero,

$$
J(a,b)=(a_0+a_1,a_0-a_1,b_0-2a_0/3,a_2,b_1,b_2).
\tag{276}
$$

Write $W(b)=3b_0^2+4b_1^2+4b_2^2$. In these coordinates let $q=Q(L(J))$. Then

$$
15q=\tfrac{20}3a_0^2+4(a_1^2+a_2^2)+W(b),\quad
d=a_0^2-a_1^2-a_2^2.
\tag{277}
$$

After composing any two fixed measurements with $L$, choose [nonzero common kernel vectors](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TwoMaps.lean#L35) $a,b$ in the respective three-dimensional subspaces. With $w=(a_0,-a_1,-a_2)$ put

$$
\gamma=-\frac{20a_0^2/3-4(a_1^2+a_2^2)}{W(b)},\quad
K_\pm=J(w\pm a,(\gamma\pm1)b).
\tag{278}
$$

The kernel conditions match the two readings. The choice of $\gamma$ cancels the odd part of $q$, but $d_+-d_-=4\|a\|^2>0$. Multiply every component by one Pauli matrix. The two combinations agree [even as operators](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MinimumTaps.lean#L24). Centering matches the whole offset family. This proves the claim for fixed combinations. Adaptive and general joint measurements lie outside this comparison.

---

### 63.3　From filtered readings to an energy including gravity

Return to the notation of Section 43. Use the filter weight $b$ as the length scale, $k$ for the intrinsic input and three self-adjoint components $Z_0,Z_1,Z_2$ for the spatial normal. Use (275) for the temporal normal and three square moments for the spatial normal. Define

$$
F=\frac{\omega(B^*kB)}b+d-m(Z_0)+m(Z_1)+m(Z_2),\qquad
m_{\mathrm{f}}=\frac b{2G}F.
\tag{279}
$$

By [ordered calibration](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L40) this equals the reading in Section 43 with the full curvature operator between $B^*,B$. Two probes using one positive reference give [a local scale relation including fluctuations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L55)

$$
m_{\mathrm{f}}(t)-\frac{b_t}{b_u}m_{\mathrm{f}}(u)=\frac{b_t}{2G}(F_t-F_u).
\tag{280}
$$

Under this rule take local state expectations before variation along a sweep. Taking absolute values of signed quantities before averaging generally changes the result. The order of operations and the sweep choice must be specified for both classical and quantum systems.

### 63.4　A quantum criterion for spatial rest

**Theorem 70 (Whole-system consequence for quantum instruments).** Assume Theorem 55 applies and the preparations are separated by a history test. Use a fixed probe state and positive filter weights. At each site all marked length operators together determine the spatial configuration $g$. Filter, intrinsic and outward inputs depend only on that configuration. Temporal rates depend on $g,\dot g$ and vanish at zero velocity.

All sums of the two gains agree. The sweep total from (279) is recovered by the measurements above and obeys the analogues of (263) in motion. Time-independent length operators in all directions imply strict conservation of the total.

**Proof.** Reduce each reading by [the saved positive reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L28) and (265). Formula (275) gives [the whole profile](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumTotal.lean#L63). Apply the triangle inequality for variation. Under spatial rest, separation by lengths fixes the configuration. Its derivative vanishes, fixing [all surface data](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumTotal.lean#L36). This completes [the inference starting at isolation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38).

Fixed mean lengths alone generally do not suffice. Comparable length operators and filtered experiments are explicit inputs. Theories of quantum gravity lacking such clocks or instruments still require a separate construction.

---

## 64　A gravitational experiment with no outer boundary

### 64.1　A three-sphere with two independent scales

On the unit three-sphere in $\mathbb C^2$ use points $(\cos\chi\,e^{i\phi},\sin\chi\,e^{i\psi})$ with $0\le\chi\le\pi/2$ and both angles of period $2\pi$. In the interior set

$$
\alpha=\sin\chi\cos\chi\,(d\phi-d\psi),\qquad
\beta=\cos^2\chi\,d\phi+\sin^2\chi\,d\psi .
\tag{281}
$$

Use a biaxial homogeneous metric with $N,a,b$ positive functions of time $s$. Here $b$ is the length scale on the fiber. The two horizontal scales agree.

$$
ds_4^2=-N^2 ds^2+a^2(d\chi^2+\alpha^2)+b^2\beta^2,\qquad
D=N^{-1}\partial_s .
\tag{282}
$$

The spatial metric is $a^2$ times the unit round metric plus $(b^2-a^2)\beta^2$. The representation $\beta=\operatorname{Im}(\bar z_1 dz_1+\bar z_2 dz_2)$ gives a smooth extension over the two limiting circles and invariance under the unitary group. Only angular coordinates degenerate there.

$$
x=1/a,\quad y=b/a^2,\qquad U=Da/a,\quad V=Db/b .
\tag{283}
$$

The principal rates are $U,U,V$. A nonzero $V-U$ directly measures anisotropic expansion.

### 64.2　Covering all of space by tori

The interior level sets of $\chi$ are flat tori since their metric coefficients are angle independent. The regions $0\le\chi'\le\chi$ grow from tubes about a circle to the whole three-sphere. Use this sweep and its isometric images as the admissible class of Hopf torus sweeps. The [two-dimensional determinant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L28) gives

$$
A=4\pi^2 ab\sin\chi\cos\chi,\quad
R=R_0\sqrt{\sin(2\chi)},\quad R_0=\sqrt{\pi ab/2}.
\tag{284}
$$

Use the orthonormal surface coframe $(a\alpha,b\beta)$ and outward normal $a^{-1}\partial_\chi$. With $\partial_\chi\alpha=2\cot(2\chi)\alpha$ and $\partial_\chi\beta=-2\alpha$, differentiation of the metric gives

$$
Y=R\begin{pmatrix}U&0\\0&V\end{pmatrix},\qquad
Z=R\begin{pmatrix}2x\cot(2\chi)&-y\\-y&0\end{pmatrix}.
\tag{285}
$$

For example, let $m,n$ be coframe readings on a fixed material vector. The outward deformation divided by $R$ is $2x\cot(2\chi)m^2-2ymn$. The [cross term](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L49) comes from twisting of the fiber direction in space. Diagonal entries alone would incorrectly give zero for $\det Z$.

---

### 64.3　Exact total for the entire sweep

**Theorem 71 (Scaling for Hopf sweeps).** Put $u=2\chi\in[0,\pi]$. Under the independent tests of Section 38 let $\Psi=y^2+UV$. The torus profile and sweep total are

$$
m(u)=\frac{R_0^3}{2G}\Psi\,(\sin u)^{3/2},\qquad
E_{\mathrm{H}}=\frac{R_0^3}{G}|\Psi| .
\tag{286}
$$

**Proof.** Flatness gives $k=0$. From (285), $\det Y=R^2UV,\ \det Z=-R^2 y^2$. The latter is independent of the cotangent entry. Substitution in (259) gives [the signed mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L85).

The [continuous limits](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L33) of mass vanish at both ends even if individual deformation components diverge. Sine rises on the first half and falls on the second. Add the two variations for nonnegative profiles and use invariance under sign reversal for negative ones to obtain [twice the absolute peak](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L56). All isometric images give the same profile, hence also the same infimum.

Equation (286) is invariant under increasing reparametrizations of the clock. It depends on scales, the spatial twist and two rates. No Einstein equation has yet been used.

### 64.4　Can one universe give two totals?

**Theorem 72 (Two coverage rules).** On the same round three-sphere take $a=b,\ U=V$. Write $E_{\mathrm{S}}$ for the spherical sweep total. Both the spherical and the toroidal sweep cover the space and use the local response (259). They give

$$
E_{\mathrm{S}}=\frac aG(1+a^2U^2),\qquad
E_{\mathrm{H}}=(\pi/2)^{3/2}E_{\mathrm{S}}>E_{\mathrm{S}}>0.
\tag{287}
$$

![Figure 23　Stereographic cross section of the tori and the two mass profiles. Their maximum area radii differ.](figures/directional-scans.svg)

*Figure 23　Stereographic cross section of the tori and the two mass profiles. Their maximum area radii differ.*

**Proof.** Use (153) for spheres. Substituting $R_0=a\sqrt{\pi/2}$ in (286) gives [the strict inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39). Taking the infimum over the union would simply select the smaller value. The comparison concerns two specified classes and leaves the global minimum over all surfaces open.

The difference persists even at $U=0$. Endpoint independence of the local instrument and information conservation leave the aggregation rule undetermined.

---

## 65　Dynamics in a closed vacuum model

### 65.1　From metric to connection

To test the gravitational content of (286), first evaluate the vacuum Einstein equations. Put $\eta=\phi+\psi$. Rotate $(d\chi,\alpha)$ in the horizontal plane and write

$$
\lambda_1=\cos\eta\,d\chi+\sin\eta\,\alpha,\quad
\lambda_2=-\sin\eta\,d\chi+\cos\eta\,\alpha,\quad \lambda_3=\beta .
\tag{288}
$$

Using $d\eta=2\beta-2\cot(2\chi)\alpha$ and the derivatives before (285), obtain the cyclic [structure equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Coframe.lean#L39) $d\lambda_i=-2\lambda_j\wedge\lambda_k$. Thus $(Nds,a\lambda_1,a\lambda_2,b\lambda_3)$ is an orthonormal coframe. Denote the dual frame by $T,X,Y,Z$. These letters now denote vector fields.

Write $h=2/b$. The nonzero brackets follow by antisymmetry from

$$
[T,X]=-UX,\quad[T,Y]=-UY,\quad[T,Z]=-VZ,
$$

$$
[X,Y]=2yZ,\qquad[Y,Z]=hX,\qquad[Z,X]=hY.
\tag{289}
$$

For example $\nabla_XY=yZ$, $\nabla_ZX=(h-y)Y$ and $\nabla_XX=UT$. Check the connection componentwise by [zero torsion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Connection.lean#L58) and [metric compatibility](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Connection.lean#L63). Only derivatives along $T$ can change the coefficients.

### 65.2　Spacetime curvature and the vacuum constraint

Set $H=2U+V$. Use $\mathcal R(A,B)=[\nabla_A,\nabla_B]-\nabla_{[A,B]}$ for curvature. Contract by tracing the map $A\mapsto\mathcal R(A,B)C$. All off-diagonal entries vanish. Since $hy=2x^2$, [the remaining entries](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L19) are

$$
\mathrm{Ric}_{TT}=-2(DU+U^2)-(DV+V^2),
\tag{290}
$$

$$
\mathrm{Ric}_{XX}=\mathrm{Ric}_{YY}=DU+HU+4x^2-2y^2,\quad
\mathrm{Ric}_{ZZ}=DV+HV+2y^2.
\tag{291}
$$

The [sectional curvature](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L27) of the mixed spatial plane $XZ$ is exactly $\Psi$. In the horizontal plane it is $4x^2-3y^2+U^2$. This independently checks the curvature factor in (286).

**Theorem 73 (Vacuum component equations).** Within (282), $\mathrm{Ric}=\Lambda g$ is [equivalent](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L37) to the following equations with rates as in (283),

$$
C=4x^2-y^2+U^2+2UV-\Lambda=0,
\tag{292}
$$

$$
DU=\Lambda-4x^2+2y^2-HU,\qquad DV=\Lambda-2y^2-HV.
\tag{293}
$$

Solve the spatial equations for the derivatives, then use the temporal equation for the constraint. Reverse the substitution for sufficiency. Differentiating with $Dx=-Ux,\ Dy=(V-2U)y$ gives $DC=-2HC$.

---

### 65.3　Why one slice identifies vacuum histories

Use a continuous positive $N$ and common $\Lambda$ on one interval. Treat $(x,y,U,V)$ as four basic fields. Equation (293) and the length derivatives give an internal quadratic law with zero input. No unique solution operator is presumed.

On a compact window take $M>0$ bounding the lapse and the magnitudes of all four fields. Divide each field by $M$. One derivative produces constant and quadratic terms. The largest quadratic coefficient sum occurs in $DU$ and is $4+2+2+1=9$. Thus one can take

$$
w_n=(|\Lambda|+9M^2)(n+1).
\tag{294}
$$

**Injectivity.** For two solutions on this clock, form one pair in $\mathbb C^2$ per variable. If their initial $(a,b,U,V)$ agree, all four pairs lie in the closed equal-coordinate star subalgebra. Equations (236) and (294) allow Theorem 54. Equality persists at the other endpoint. Using $a=1/x,\ b=y/x^2$ gives [equality of the physical tuples](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumUnique.lean#L54).

After removing duplicate records every slice [separates history labels](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ensemble.lean#L38). With the measurability conditions of Theorem 58, any two distinct probability laws on histories thus give a positive conserved reference.

### 65.4　A vacuum shear transport law

**Theorem 74 (Shear-driven transport).** For vacuum solutions of (282) put $J=a^3(\Psi-\Lambda/3)$. Then

$$
D\Psi=U(\Lambda-3\Psi)+3(V-U)y^2,\qquad
DJ=3a^3y^2(V-U).
\tag{295}
$$

**Proof.** Differentiate $\Psi=y^2+UV$ and substitute (293). Before using the constraint the derivative contains one extra term $-VC$. Equation (292) removes it. Use $D(a^3)=3Ua^3$ in the product rule to cancel the terms proportional to $\Psi$. No integration constant is postulated as energy.

Between two times the [fundamental theorem of calculus](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Transport.lean#L55) gives

$$
J(t)=J(s)+\int_s^t 3Na^3y^2(V-U)\,dz .
\tag{296}
$$

Evaluate the integrand at $z$. Equation (286) now yields

$$
E_{\mathrm{H}}(t)=\frac{R_0(t)^3}G
\left|\frac{\Lambda}3+\frac{J(t)}{a(t)^3}\right| .
\tag{297}
$$

Integrate signed curvature before taking the absolute value. Even if the source for $J$ vanishes, the area radius can change. Transport between two times uses no assumption of time translation symmetry.

---

### 65.5　Two instruments and an independent forecast

**Theorem 75 (Complete inference for the closed vacuum model).** Take two distinct preparation laws on the vacuum history family above. Probe one specified actual history. The seven-offset instrument, one horizontal rod with the vacuum constraint, and initial signed curvature with transport (296) all give the total (286).

**Proof.** The preceding argument gives injectivity and a positive reference. Order rates along a horizontal tangent, fiber and spatial normal as $R\,\operatorname{diag}(U,V,U)$. Recover this tensor by Theorem 62 and combine with spatial data for [all surface readings](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfDetector.lean#L35).

The second instrument uses $a$ as length unit. One of the six directions lies in the horizontal plane and has rate $aU$. Denote its single-direction symmetry gain (56) by $s_h$. Eliminate $UV$ by (292) to get

$$
2\Psi=\Lambda-4x^2+3y^2-\frac{i/s_h-1}{a^2}.
\tag{298}
$$

No division by $U$ is needed. Use (297) for the third calculation. In the [combined proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27) the laws calibrate the instrument and the actual history supplies geometry. Averaging over geometries would change the question. Biaxial shape and the vacuum constraint are what make one rod sufficient.

**Inputs of the three tests.** The first uses seven offsets and spatial data on each leaf, allowing a general symmetric tensor. The second uses a single horizontal channel given biaxial geometry and the vacuum constraint. The third also reads shear and lapse across the interval. It checks consistency between direct curvature measurements at the endpoints.

For example, two measurements with equal signed initial $J(s)$, equal final lengths and the same integral predict equal totals by (297). Supplying only $|J(s)|$ generally leaves inequivalent signs after adding a known nonzero integral. This identifies the sign the transport experiment must retain.

---

## 66　Counterexamples in vacuum itself

### 66.1　An explicit Taub vacuum solution

Use the homogeneous region of a Taub solution [42]. Let $L>0$, take a real parameter $\mu$ and put $\Lambda=0$. On the open interval where $f>0$ define

$$
g=1+s^2,\quad f=(1+2\mu s-s^2)/g,\quad
N=\frac L{2\sqrt f},\quad a=L\sqrt g,\quad b=2L\sqrt f .
\tag{299}
$$

The [horizontal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Taub.lean#L85) and [fiber derivatives](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Taub.lean#L95) in (283) give the rates

$$
U=\frac{2s\sqrt f}{Lg},\quad V=\frac{f'}{L\sqrt f},\quad
gf'=2\mu-2s-2sf .
\tag{300}
$$

**Vacuum check.** Differentiating the quadratic polynomial $gf$ yields

$$
sgf'=(1-s^2)f-g,\qquad gf''=-2-2f-4sf'.
\tag{301}
$$

After multiplication by $L^2g^2/4$ the constraint reduces to $g-(1-s^2)f+sgf'$. Differentiate (300) and eliminate $sgf'$ and $gf''$ by the two identities. This gives the [horizontal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L50) and [vertical](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L64) evolution equations. Theorem 73 verifies [vacuum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L79). Only the regular region is needed, with no choice of extension.

### 66.2　Opposite shears on round slices

Given any $r\ne0$, take

$$
s=r,\qquad L=g(r)^{-1/2},\qquad
\mu=\frac{g(r)^2/4-1+r^2}{2r}.
\tag{302}
$$

Then $f(r)=g(r)/4>0$, so $a=b=1$. The horizontal rate is $r$. The vacuum constraint gives

$$
V=-\frac{3+r^2}{2r},\qquad
\vartheta=\frac{2U+V}{3}=\frac{r-1/r}{2},\qquad
z=\frac{U-V}3=\frac{r+1/r}{2}.
\tag{303}
$$

The substitution $r\mapsto-1/r$ preserves $\vartheta$ and reverses $z$. With a common rod unit $R$, the mean reading is $R\vartheta$ and the mean square is

$$
Q_R=R^2(\vartheta^2+\tfrac45 z^2).
\tag{304}
$$

Thus for one common reference [both zero-offset gains agree](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L24) at every scale. Yet $\Psi=-(1+r^2)/2$, so

$$
E(r)=\frac{(\pi/2)^{3/2}}{2G}(1+r^2),\qquad E(r)=r^2E(-1/r).
\tag{305}
$$

These events are on two vacuum solutions. Section 60.6 gave a separate example within one history.

---

### 66.3　No uniform multiplicative guarantee

**Theorem 76 (Unbounded multiplicative error from scalars).** Given the common round metric, $\vartheta$ and the entire function $R\mapsto Q_R$, any estimate $F$ and any finite $B>0$ violate a two-sided factor bound at some realized vacuum event,

$$
E>B F\qquad\lor\qquad F>B E .
\tag{306}
$$

**Proof.** Choose $r^2>B^2$. If both events met the bounds, [identical inputs](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L22) would give $E(r)\le B^2 E(-1/r)$, contradicting (305) and positivity.

![Figure 24　Normalized symmetry gains coincide on the left. The two totals separate on the right. The horizontal axis gives the first horizontal rate.](figures/directional-pair.svg)

*Figure 24　Normalized symmetry gains coincide on the left. The two totals separate on the right. The horizontal axis gives the first horizontal rate.*

For $r=2,-1/2$ take $(U,V)=(2,-7/4),(-1/2,13/4)$ with $\vartheta=3/4,\ Q_1=29/16$. The totals [differ by a factor of four](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L40). Adding the horizontal reading in (298) separates the two branches exactly.

The restriction here concerns the unbiased six-direction average. With directional additive offsets (250) still recovers the distinct tensors. Recording the same zero-offset gain before and after the event makes higher time derivatives available in Section 72. Each experiment provides different data.

---

### 66.4　A zero in nonflat vacuum

**Theorem 77 (A regular crossing and cusp).** In (299) take $L=\mu=1$. The entire interval $0\le s\le2$ lies inside the regular region. All Hopf masses and the total vanish at an instant with nonzero spacetime curvature. The total is not differentiable there.

**Proof.** The numerator satisfies $1+s(2-s)\ge1$. Expand (300) to get

$$
\Psi=\frac{4(1-s)(1+4s+s^2)}{(1+s^2)^3},\qquad
g(\mathcal R(T,X)Y,Z)=(V-U)y.
\tag{307}
$$

At $s=1$ we have $U=1,V=-1,y=1$. The mixed component is $-2$ while $\Psi=0,\ \Psi'=-3$. The prefactor in (286) is smooth and strictly positive. The absolute value creates [a nondifferentiable cusp](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Crossing.lean#L52) at the simple zero.

![Figure 25　The teal curve is signed sectional curvature. The dashed curve is a different curvature component. The right panel shows the nonnegative total.](figures/directional-zero.svg)

*Figure 25　The teal curve is signed sectional curvature. The dashed curve is a different curvature component. The right panel shows the nonnegative total.*

The zero is distinct from the absence of an outer boundary. Cancellation occurs on each leaf, so variation cannot recover the missing curvature components. Section 71 establishes the cusp property at every zero in this biaxial vacuum model with vanishing cosmological constant.

---

## 67　Matter and gravity in one system

### 67.1　A source-free electromagnetic field

Keep spacetime (282). Denote the orthonormal coframe of Section 65.1 by $\theta^0,\theta^1,\theta^2,\theta^3$ and put $\theta^{ij}=\theta^i\wedge\theta^j$. Absorb $8\pi G$ into matter densities and its square root into the electromagnetic field normalization. Align electric and magnetic fields with the fiber,

$$
\mathcal F=E\theta^{03}+B\theta^{12},\qquad
{*}\mathcal F=B\theta^{03}-E\theta^{12} .
\tag{308}
$$

Here $E$ denotes the electric field and the subscripted $E_{\mathrm{H}}$ the total. The structure equations give $d\theta^3=V\theta^{03}-2y\theta^{12}$ and $d\theta^{12}=2U\theta^{012}$. The sole independent coefficient of $d\mathcal F$ is $DB+2UB+2yE$. Apply the same computation to the dual.

Consequently $d\mathcal F=d{*}\mathcal F=0$ [is equivalent to](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L60)

$$
DE=2yB-2UE,\qquad DB=-2yE-2UB.
\tag{309}
$$

Spatial twist converts the two components into each other. Put $W=(E^2+B^2)/2$. [Contracting the electromagnetic stress tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L75) using antisymmetry gives covariant frame components $\operatorname{diag}(W,W,W,-W)$. Fiber pressure has the opposite sign to horizontal pressure.

### 67.2　The constraint fixes the dust density

Add neutral pressureless comoving dust of density $L$. The trace-reversed Einstein equations require the diagonal entries of the Ricci tensor to be

$$
L/2-\Lambda+W,\quad L/2+\Lambda+W,\quad
L/2+\Lambda+W,\quad L/2+\Lambda-W .
\tag{310}
$$

**Theorem 78 (Equivalent reduction with matter).** For positive scales and lapse assume differentiable metric rates and electromagnetic components. The Einstein component and source-free Maxwell equations are equivalent to (309) together with the following system, again with $H=2U+V$,

$$
L=4x^2-y^2+U^2+2UV-\Lambda-W ,
\tag{311}
$$

$$
\begin{aligned}
DU&=\Lambda-4x^2+2y^2-HU+L/2+W,\\
DV&=\Lambda-2y^2-HV+L/2-W .
\end{aligned}
\tag{312}
$$

**Proof.** Equate (291) with (310) to obtain the accelerations. Eliminate them in (290) to get (311). Reverse substitution recovers [all component equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41). No continuity equation for $L$ is imposed. For physical dust take $L\ge0$. Both principal pressure magnitudes are then bounded by the total density.

---

### 67.3　Deriving two matter balances

**Theorem 79 (Matter balances).** On an open time interval the solutions in Theorem 78 satisfy

$$
DW=-4UW,\qquad DL=-(2U+V)L.
\tag{313}
$$

$$
D(a^4W)=0,\qquad D(a^2 bL)=0 .
\tag{314}
$$

**Proof.** Compute $EDE+BDB$. The cross terms in (309) cancel, giving [the first differential equation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L79). Differentiate the right side of (311) and insert $Dx=-Ux,\ Dy=(V-2U)y$ and both accelerations. With $C$ the left side of (292), algebra gives

$$
D(C-W)=-HL-2H(C-L-W).
\tag{315}
$$

The differentiated expression on the left contains no dust derivative. The constraint removes the last term. Since $L=C-W$ throughout the open interval, this gives [the derivative of the supplied density](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Laboratory.lean#L64). Apply the product rule for (314).

Dust scales with inverse volume. The electromagnetic weight involves only the horizontal scale. Both local balances follow from the component equations. Neither is an input to the total-energy calculation.

### 67.4　Identifiability from physical data

Use a common continuous lapse and cosmological constant for all solutions on one open interval. Register six measurable channels,

$$
z=(x,y,U,V,E,B),\qquad \partial_s z=N(s)F_\Lambda(z).
\tag{316}
$$

**Theorem 80 (Identifying coupled histories).** Within the model (282) and (308), equality of the six channels at an instant makes the full physical records, including dust, equal throughout the common interval. For measurable histories as in Theorem 58, any one slice thus separates every pair of distinct probability laws.

**Proof.** Eliminate $L$ by (311). Then $F_\Lambda$ consists of (309), (312) and the derivatives of the two length variables. This polynomial in six variables is [continuously differentiable](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterODE.lean#L34). The response estimate proved for (237) implies that zero discrepancy [persists in both directions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19). Recover scales from $x,y$ and dust from the constraint.

Complete time records must separate history labels. Separation at a single instant is a conclusion. Dropping the marked electromagnetic fields while keeping their stress will give an explicit failure of identification below.

---

## 68　Instantaneous and integrated energy formulas

### 68.1　How electromagnetism and shear change curvature

**Theorem 81 (Transport with matter).** Keep $\Psi=y^2+UV$ and $J=a^3(\Psi-\Lambda/3)$. From the physical equations of Section 67 we obtain

$$
\mathcal S=(V-U)(3y^2-L/2)-UW,\qquad
D\Psi=U(\Lambda-3\Psi)+\mathcal S .
\tag{317}
$$

$$
J(t)=J(s)+\int_s^t Na^3\mathcal S\,dz .
\tag{318}
$$

**Proof.** Expand $D(y^2+UV)$ and replace both accelerations by (312). The only term beyond the right side of (317) is $-V(C-L-W)$, zero by (311). Applying the product rule to $J$ gives $DJ=a^3\mathcal S$. Differentiable fields and continuous lapse give a continuous integrand, so we can [integrate across the interval](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L64).

Setting $L=W=0$ gives (296). Even at an instant with zero shear the electromagnetic term $-UW$ may remain. The balances (314) cannot replace this transport equation since they do not track the same sectional curvature.

**Sign test.** Consider a slice with $V=U$. The shear term vanishes, yet $U>0,\ W>0$ gives $DJ=-a^3UW<0$. With the electromagnetic field absent, the signs of $V-U$ and $3y^2-L/2$ enter separately. The same mean rate need not distinguish these cases.

The transported $J$ is signed. Its increase or decrease need not match that of the measured total. The scan includes an area factor, and its endpoints can lie on opposite sides of a zero of curvature. Section 71 computes the rate of the measured total.

---

### 68.2　From isolation to the measured total

**Theorem 82 (Complete inference with gravity and matter).** Take the history family of Theorem 80, two distinct probability preparations, common clock and markings, gravitational unit $G>0$ and the Hopf sweep. Fix the actual history and at time $s$ save the sum $i$. At any $t$ the aggregate of the seven-offset instrument equals both expressions below,

$$
E_{\mathrm{H}}=\frac{R_0^3}{2G}
\left|\Lambda+L+W-4x^2+3y^2-\frac{i/s_h-1}{a^2}\right| ,
\tag{319}
$$

$$
E_{\mathrm{H}}(t)=\frac{R_0(t)^3}G\left|
\frac{\Lambda}3+\frac{J(s)+\int_s^t Na^3\mathcal S\,dz}{a(t)^3}\right| .
\tag{320}
$$

If every directional scale remains fixed throughout the open interval, then

$$
0<E_{\mathrm{H}}(t)=E_{\mathrm{H}}(s)
=\frac1G\left(\frac{\pi ab}2\right)^{3/2}\frac{b^2}{a^4}<\infty .
\tag{321}
$$

All inputs on the right of the first formula are read at $t$ apart from the saved reference. Here $s_h$ is the horizontal symmetry gain of Section 65.5. The second uses known evolution or source data over the interval. The signed initial curvature must be retained.

### 68.3　Proof of the combined theorem

**Physical inputs.** The open time interval may be bounded or unbounded. Use derivative bounds only on the compact interval between the clocks being compared. Source-free Maxwell and Einstein equations give (316). Theorem 80 separates all histories on each slice. Theorem 58 recovers the preparations. Equations (239) and (248) give

$$
S_{t,c}+O_{t,c}=i>0\qquad(\forall t,c).
\tag{322}
$$

**From reference to total.** Recover rates by (250) and the outward determinant by (285). Equation (261) and Theorem 71 give [the full curve and its total variation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterMeter.lean#L55). Eliminate $UV$ by (311) to obtain (319). Substituting (318) into the algebraic expression in (297) gives (320).

**Spatial rest.** Constant horizontal and vertical scales give $U=V=0$. In (286) we have $\Psi=y^2>0$, giving (321) directly. Finiteness follows from monotonicity on the two halves, positivity from spatial twist. [The complete proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Complete.lean#L30) imposes no time translation invariance on electromagnetic fields.

---

## 69　Static space with an evolving matter field

### 69.1　Which sources are forced by the equations?

**Theorem 83 (Necessary static sources).** If $a,b$ in Theorem 82 are constant on an open interval, the field equations force

$$
L=2y^2>0,\qquad W=2(x^2-y^2),\qquad
\Lambda=2x^2-y^2,\quad b\le a .
\tag{323}
$$

**Proof.** Constant lengths and positive lapse give $U=V=0$. This holds throughout the interval, so $DU=DV=0$. Substitute into (290), (291) and (310) to obtain

$$
0=L/2-\Lambda+W,\quad
4x^2-2y^2=L/2+\Lambda+W,\quad
2y^2=L/2+\Lambda-W .
\tag{324}
$$

Solving this linear system gives [all three source parameters](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Forced.lean#L19). Use $W\ge0$ and positive scales to obtain $b\le a$. Since $y>0$, this closed family has no static vacuum branch. Realization of (321) therefore calls for a matter solution.

Zero velocity at one instant does not imply zero acceleration. The open interval excludes solutions momentarily at rest at an extremum of a scale.

### 69.2　A solution on the entire time axis

**Theorem 84 (A static closed universe with evolving electromagnetic fields).** Choose any $0<b<a$ and hold both lengths constant. Set $N=1$ and use the densities and cosmological constant in (323). For any real phase $c$ and all proper times $t$, set

$$
A=2\sqrt{x^2-y^2},\qquad
E=A\sin(2yt+c),\qquad B=A\cos(2yt+c).
\tag{325}
$$

This is a solution satisfying the dominant energy condition. At zero phase the electric field starts with strictly positive derivative. The whole-system reading in Section 68 gives a positive finite constant.

**Proof.** Both rates vanish. Differentiation gives (309). With $E^2+B^2=A^2$ we have $W=2(x^2-y^2)$. Substitute into (324) and (311), then [reverse the reduction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41) to recover [the physical field equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Standing.lean#L66). Since $L>0$, matter satisfies [the principal pressure bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Coupled.lean#L47).

Finally $\dot E(0)=2yA>0$ for $c=0$. Thus spatial rest permits an evolving observable. The proof does not invoke the static symmetry of this metric. See [43] for another example of a field failing to inherit a metric symmetry.

---

### 69.3　Two preparations with the same stress

Fix a marked electromagnetic orientation and clock origin. Choose the phases $0,\pi$ as two histories. Their fields are opposite everywhere with positive amplitude, hence distinguishable at every instant by the field components. Yet their [metric, rates, densities](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L59) and [full electromagnetic stress tensors](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L68) agree.

Take the two point preparations. The event consisting of the first history in (239) has probability difference one. The gain ceiling gives [the exact reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L36). Since $K=0$ we obtain

$$
i=1/2,\qquad S_{t,0}=1/2,\qquad O_{t,0}=0 .
\tag{326}
$$

Two implications are worth separating. Metric and stress, even as full time series, need not identify matter-field histories. Also, zero order gain refers to the chosen spatial rate template. It cannot establish rest of every field.

The pair would be unavailable in a theory identifying these phases, or with a detector of stress alone. Here signed field strengths are observables. Gauge changes of the electromagnetic potential preserve field strength and do not by themselves identify it with its negative.

### 69.4　A numerical instance with exact checks

Let $a=2,\ b=1,\ N=1$. Then $x=1/2,\ y=1/4$. Equations (323) and (325) give

$$
L=\tfrac18,\quad W=\tfrac38,\quad\Lambda=\tfrac7{16},\quad
A=\tfrac{\sqrt3}2,\quad 2y=\tfrac12.
\tag{327}
$$

![Figure 26　The components rotate in phase space and reverse after half a period. Stress, reference and total stay fixed.](figures/directional-static.svg)

*Figure 26　The components rotate in phase space and reverse after half a period. Stress, reference and total stay fixed.*

The preparations above give [the complete instrument output](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L52)

$$
R_0=\sqrt\pi,\quad
E_{\mathrm{H}}=\frac{\pi^{3/2}}{16G},\qquad
\dot E(0)=\sqrt3/4\quad(c=0).
\tag{328}
$$

This whole-space result includes gravity and matter without using net flux through a closed space. The local field density is distinct from the measured aggregate. Section 64.4 shows that a single local calibration can still admit different whole-space rules.

---

## 70　Does conservation constrain spatial infinity?

### 70.1　Distinguishing two clusters at a finite radius

Return to the two static Einstein clusters of Appendix A.1 and (28), denoted by $P,L$. Use the same length parameter $a>0$, gravitational unit $G>0$ and central proper time. With area radius $R$ and proper radial distance $\ell$, write the spatial gradient as $q=dR/d\ell$. Take these two physical histories as the preparation space.

Direct metric readings on the sphere of finite radius $R=a$ give

$$
1-q_P^2=\frac1{16\sqrt2},\qquad
1-q_L^2=\frac1{16(1+\log 2)}.
\tag{329}
$$

**Proof.** Put $x=R/a$ in the original metrics. Both expressions follow from $x^2/[8(1+x^2)h(x)]$ with either $h=\sqrt{1+x^2}$ or $h=1+\log(1+x^2)$. Set $x=1$. The values differ since $\log 2\ge1/2$ and $\sqrt2<3/2$.

Thus the gradient at this one radius [separates the labels](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Profiles.lean#L56) at every instant. Theorem 58 gives a positive conserved reference for any two distinct preparation laws. Selecting these preparations and proving injectivity require no knowledge of convergence at infinity.

### 70.2　One reference, two different tails

**Theorem 85 (Directional conservation with spatial divergence).** The temporal rate tensor vanishes on the preparation space of Section 70.1. For any two distinct preparations use their common positive reference $i$. At all times and offsets,

$$
S_{t,c}=i/(1+Q(c)),\quad S_{t,c}+O_{t,c}=i,\quad O_{t,0}=0.
\tag{330}
$$

On a spherical sweep from the center through the entire end also read the spatial gradient gain $s_q$ on each sphere. The reconstructed totals are

$$
E_P=\frac a{16G},\qquad E_L=+\infty .
\tag{331}
$$

**Proof.** Equation (250) recovers the zero tensor, and (58) gives $q^2=i/s_q-1$. Insert in (259) for the [sphere reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L33) $R(1-q^2)/(2G)$. It is the monotone mass starting at the regular center. The [variation equals the volume integral](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L42), giving the stated results.

The second example also has positive matter density and uniformly bounded structural signals of Part I at every positive scale. The [combined result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41) shows why a positive temporal reference and decodable directional data do not supply summability of the spatial tail.

---

### 70.3　Experiments that can challenge the inference

**Internal couplings.** For the chosen fields and normalizations, measure how the derivative at each level depends on the next one. With linear bounds, (229) gives an error test at a finite time separation. If it fails, check input isolation, measurement error and unregistered variables separately. One conserved number cannot distinguish these causes.

**Directional readings.** At the same geometric event use (251) to measure the reference independently. Compare it with the saved sum. Then check (240) on additional directions. Even with a constant sum, failed prediction of a new direction would challenge the quadratic tensor input.

**Gravity.** Compute (259) by spacetime curvature and integration. Independently reconstruct that surface from the gains and spatial rods. In vacuum also check (298). With matter compare (319) and (320) across several times. Retain curvature signs at crossings.

**Domain.** These comparisons start with idealized readings. The error constants and counterexamples are mathematical results. No observational data are used here to establish a new universal law of nature. The combined theorems require distinguishable preparations, a common clock and a specified surface measurement rule.

### 70.4　What verification can answer

Lean starts from specified fields, frame components, surface data, regularity and lapse. An independent calculation checks components from the coordinate metric and differential forms. Identifying charts with one global manifold, determining whether an apparatus can measure an operator and choosing which coverage classes should represent physical energy still require geometric and physical arguments.

The next two sections distinguish constancy of the total from its recovery by a calibrated experiment. Recovery can hold even in a vacuum model where the total is nowhere locally constant.

---

## 71　Exactly when the total is conserved

### 71.1　From curvature transport to the rate of the entire scan

Equation (320) evaluates the total at each time. Differentiating the absolute value to test constancy on an open interval would miss zeros. First define a signed reading. Here $C_0$ is a geometric prefactor, distinct from the constraint residual $C$.

$$
C_0=R_0^3/G,\qquad F=C_0\Psi,\qquad E_{\mathrm{H}}=|F|,\qquad
DC_0=\tfrac32(U+V)C_0.
\tag{332}
$$

The last identity follows by differentiating $R_0^2=\pi ab/2$. Substitute (317) in the product rule to obtain the [full rate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Power.lean#L76)

$$
DF=C_0\mathcal P,\qquad
\mathcal P=U(\Lambda-W)+(V-U)(\tfrac32\Psi+3y^2-L/2).
\tag{333}
$$

When $\Psi\ne0$, $DE_{\mathrm{H}}$ equals $DF$ times the sign of $\Psi$. At a zero the signed derivative and the two sides matter. The lapse is positive throughout. No lapse derivative enters.

### 71.2　Testing the measured total directly

**Theorem 86 (Criterion on an open interval).** Under Theorem 82, on any connected open time interval $J_0$ one has

$$
(\forall s,t\in J_0,\ E_{\mathrm{H}}(s)=E_{\mathrm{H}}(t))
\quad\Longleftrightarrow\quad
(\forall t\in J_0,\ \mathcal P(t)=0).
\tag{334}
$$

**Proof.** Apply the [instrument identity of Theorem 82](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L27) to replace the scan by (332). If the total vanishes throughout, so does $F$. For a positive constant total, continuity keeps the sign of $F$ fixed near every point. Either case gives $DF=0$. Conversely, by $C_0>0$ and (333) the right side makes the ordinary derivative of $F$ zero everywhere. Apply the mean value theorem. The [combined proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38) uses the actual dust density input.

At spatial rest set $U=V=0$ to obtain conservation. Even without shear, $U(\Lambda-W)$ may survive. The criterion supplies a source identity open to independent tests. Isolation alone does not force it to vanish.

---

### 71.3　Two sources of stationary points in vacuum

Consider any regular biaxial vacuum solution with $\Lambda=0$ on an open interval. We no longer select a particular solution. Write

$$
\delta=V-U,\qquad Z_*=\Psi+2y^2,\qquad
\mathcal P=\tfrac32\delta Z_* .
\tag{335}
$$

**Theorem 87 (Vacuum zeros and extrema).** Whenever $\Psi=0$ the total vanishes and has a nondifferentiable strict local minimum. The total is differentiable with zero derivative exactly when $\delta=0$ or $Z_*=0$. Every such point is a positive strict local maximum.

**Proof.** If $\Psi=0$, then $UV=-y^2<0$, the rates differ and $Z_*=2y^2>0$. Thus $F$ has nonzero derivative. Its absolute value [has a cusp](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L24) there. At all other points (333) gives the [stationary point criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L38).

To classify the points differentiate the smooth square, obtaining

$$
g_*=\Psi\delta Z_*,\qquad
\frac{d}{dt}E_{\mathrm{H}}^2=3NC_0^2g_* .
\tag{336}
$$

### 71.4　Derivative signs on both branches

Equations (293) and (295) give

$$
\begin{aligned}
D\delta&=4(x^2-y^2)-(2U+V)\delta,\\
DZ_*&=-3UZ_*+(7V-5U)y^2 .
\end{aligned}
\tag{337}
$$

**First branch.** At $\delta=0$ the constraint gives $y^2=4x^2+3U^2$. Hence $D\delta<0$ with $\Psi,Z_*$ both positive. Thus $Dg_*<0$.

**Second branch.** At $Z_*=0$ one has $\Psi=-2y^2$ and $UV=-3y^2$. Opposite signs give $(V-U)(7V-5U)>0$. Thus [this branch also has negative derivative](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Critical.lean#L69).

On both branches $g_*$ changes from positive to negative. Its multiplier in (336) is positive. Apply the [mean value theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PeakTest.lean#L23) on short intervals to the left and right to get strict local maxima of the square and total. This also excludes constant open intervals. Testing a numerical derivative at one time could mistake evolution near a maximum for conservation.

---

### 71.5　Synchronizing the clocks

**Theorem 88 (Conserved information with a varying vacuum total).** Take the vacuum family of Section 65 with $\Lambda=0$ on an open interval. Two distinct preparation laws give a common positive reference. On every actual history, for any $t$ and $\epsilon>0$, a time $u$ on that history satisfies

$$
|u-t|<\epsilon,\qquad E_{\mathrm{H}}(u)\ne E_{\mathrm{H}}(t).
\tag{338}
$$

**Proof.** By Theorem 75 the instrument measures (286). Failure of the claim gives an open interval of constancy. Every point would be differentiable and stationary, contradicting strict maximality in Theorem 87. The [conclusion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52) allows two different times to happen to give equal readings.

**Concrete preparations.** To put the two branches of Section 66 in one population, set proper time zero at the round event of each orbit. For the original coordinate $s$ and event $s_*$ take

$$
\tau(s)=\int_{s_*}^s N(v)\,dv,\qquad \frac{ds}{d\tau}=\frac1{N(s)}.
\tag{339}
$$

### 71.6　Two moving histories with a common reference

Near each event the lapse is continuous and strictly positive. Take a [local inverse](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ProperTime.lean#L42) and apply the chain rule to the four components to obtain unit lapse. The time intervals overlap in an open neighborhood of zero. To use real-line integration Lean bounds the square-root denominator below by a small positive constant. The physical comparison stays where this continuation agrees with the original.

Choose $r\ne0$. Horizontal rates at zero are $r,-1/r$, which cannot agree. Hence the histories form a [distinguishable two-point family](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Synchronized.lean#L22). Take the two point masses as preparations. Theorem 58 and (239) give, at every time and offset,

$$
S_{\tau,c}+O_{\tau,c}=\tfrac12,\qquad
E_r(0)=r^2 E_{-1/r}(0)>0.
\tag{340}
$$

Probe each actual history by the same protocol. Use (305) for the ratio and (338) for variation along either history. This yields [all conclusions in the same experiment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46). Whether a time series resolves the degeneracy at zero depends on the order of derivatives available.

---

## 72　Can a scalar time series replace directional readings?

### 72.1　Transmitting one channel

Restrict the experiment to the vacuum model of Section 71.3 with a common proper clock and origin. The slice at some $t_*$ is known to be round, so $a=b$. Its radius is unknown. Other slices need not be round. Take one fixed unit of reference length and use compatible derivative units throughout.

Keep the six-direction randomizer and record only its zero-offset symmetry gain. A saved experiment gives $i>0$. Theorems 61 and 75 give the [scalar time series](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRecord.lean#L33)

$$
Q(t)=i/S_{t,0}-1=T^2+\tfrac45 w,\quad
T=(2U+V)/3,\quad z=(U-V)/3,\quad w=z^2 .
\tag{341}
$$

Here $Q$ denotes the function in (304) at unit reference length. A dot denotes a proper-time derivative. We allow its value and derivatives through a given order at $t_*$. Spatial reconstruction of arbitrary tensors at one time and temporal reconstruction within a solution class are different experiments.

### 72.2　Differentiate before imposing roundness

Write $X=x^2,\ Y=y^2$. Along the actual solution near the event, Section 65 gives

$$
\begin{aligned}
\dot T&=-T^2-2w,&\dot z&=\tfrac43(Y-X)-3Tz,\\
\dot X&=-2(T+z)X,&\dot Y&=-2(T+4z)Y .
\end{aligned}
\tag{342}
$$

The first equation eliminates spatial curvature by the vacuum constraint. Put $A=Y-X,\ B=4Y-X,\ m=zA$. By the product rule,

$$
\begin{aligned}
\dot w&=\tfrac83m-6Tw,&\dot m&=\tfrac43 A^2-5Tm-2wB,\\
\dot A&=-2TA-2zB,&\dot B&=-2TB-2z(16Y-X).
\end{aligned}
\tag{343}
$$

Set $X=Y$ only at the round event. The [constraint and geometry](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRates.lean#L69) give $w=T^2+X>0$. Further differentiation yields

$$
m=0,\quad \dot m=-6wX,\qquad \ddot m=78TwX+60wzX.
\tag{344}
$$

The last term comes from $\dot B$. Treating $A$ as identically zero before differentiating would erase it.

---

### 72.3　Measuring the radius at low order

**Theorem 89 (Radius without a radius input).** The values $Q,\dot Q,\ddot Q$ at a known round event determine $X,T,w$ uniquely. No horizontal direction has to be marked separately.

**Proof.** Write $q=Q,\ f=\dot Q,\ g=\ddot Q,\ u=T^2$. Evaluate (342)–(344) at the event to obtain

$$
\begin{aligned}
0&\le u,\qquad 9u<5q,\qquad f=-T(11q-9u),\\
2g&=15q^2+186qu-189u^2 .
\end{aligned}
\tag{345}
$$

To display the substitution explicitly, use $w$ for squared shear throughout, reserving $b$ for the fiber length. Before eliminating $w$ the derivative is

$$
g=6u^2+(432uw+24w^2)/5,\qquad w=5(q-u)/4.
$$

The two candidate roots of the quadratic are

$$
c=31q/63,\qquad u_\pm=c\pm\sqrt{c^2+(15q^2-2g)/189}.
\tag{346}
$$

Take a root satisfying the inequalities and $f^2=u(11q-9u)^2$. Existence follows from the actual solution. Uniqueness requires proof.

### 72.4　Why at most one root qualifies

Suppose distinct roots $u,v$ both qualify. Subtract the quadratics and the squares of the first-derivative identities in (345), then cancel $u-v$ to obtain

$$
u+v=\frac{62}{63}q,\qquad 81uv=[11q-9(u+v)]^2=(15q/7)^2 .
\tag{347}
$$

Since $u,v<5q/9$, both exceed $3q/7$. Yet the second equality gives $uv=(5q/21)^2$, strictly below $(3q/7)^2$. This [rules out distinct roots](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RadiusRoot.lean#L47). A repeated root has only one value. It follows that

$$
X=\frac{5q-9u}{4},\quad a=b=\frac1{\sqrt X},\quad
T=-\frac{f}{11q-9u},\quad w=u+X .
\tag{348}
$$

Since $X>0$ and $11q-9u>6q>0$, all divisions are safe. The scale remains recoverable even at zero mean rate. The [constructive formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScaleFromTime.lean#L39) tries the smaller root first and takes the larger if the test fails.

The sign of $z$ remains unresolved. When the spatial information only indicates roundness at this time, derivatives through order two cannot always distinguish the signs.

---

### 72.5　The only odd term at third order

Write $T_j,w_j$ for derivatives of order $j$ at the round event. Recursion using (342) and (344) gives

$$
\begin{aligned}
T_1&=-T^2-2w,\qquad w_1=-6Tw,\\
T_2&=-2TT_1-2w_1,\\
w_2&=-16wX-6(T_1w+Tw_1),\\
T_3&=-2(T_1^2+TT_2)-2w_2,\\
w_3&=208TwX-6(T_2w+2T_1w_1+Tw_2)+160Xwz .
\end{aligned}
\tag{349}
$$

The terms with coefficients 208 and 160 come from $(8/3)\ddot m$. Write $w_3^+$ for the right side without its final term. Three derivatives of $Q=T^2+4w/5$ give

$$
\begin{aligned}
B_3&=6T_1T_2+2TT_3+\tfrac45 w_3^+,\\
Q^{(3)}&=B_3+128Xwz .
\end{aligned}
\tag{350}
$$

Equation (348) already determines $B_3$. The [derivative proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarJet.lean#L46) uses the signal and dynamics only near the event. Extension outside the observation window is immaterial.

### 72.6　From one time series to the whole gravitational total

**Theorem 90 (Third-order inversion at roundness).** Under Section 72.1, the recorded $Q$ and its first three derivatives determine both lengths, both principal rates, the actual history in the family and the Hopf total. Explicitly,

$$
\begin{aligned}
z&=\frac{Q^{(3)}-B_3}{128Xw},\quad U=T+z,\quad V=T-2z,\\
E_{\mathrm{H}}&=\frac{(\pi a^2/2)^{3/2}}{G}|X+UV|.
\end{aligned}
\tag{351}
$$

**Proof.** An earlier sum supplies a positive reference. Equation (341) gives $Q$. Theorem 89 gives $X,T,w$. Since $Xw>0$ we can solve (350). The four instantaneous quantities now determine [the history](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L50) by the orbit uniqueness used in Theorem 75. Finally apply (286). The other side of the [instrument theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28) is the variation of the seven-offset mass profile. No energy at any time is supplied.

Uniqueness concerns the registered vacuum orbits, markings and sweep. Time unit, reference length, $G$ and recognition of roundness remain independent inputs.

---

### 72.7　Why second order still falls short

**Theorem 91 (Minimum temporal order in the same experiment).** Fix any finite $C>0$. Two vacuum histories of Section 71.6 on one open interval can use the same preparations. For any choice of reference time the following hold at their synchronized round events.

$$
Q_1^{(j)}(0)=Q_2^{(j)}(0)\quad(0\le j\le2),\qquad E_1(0)>C E_2(0)>0.
\tag{352}
$$

Subscripts one and two label the histories. The difference at third order is

$$
Q_1^{(3)}(0)-Q_2^{(3)}(0)=256z^3\ne0 .
\tag{353}
$$

**Proof.** Set $r=C+1$. By (340) the ratio is $r^2>C$. Both branches have $X=1$, the same mean rate and opposite shear parameters. Equation (345) gives agreement through order two. Subtraction in (350) gives the [third-order difference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarTwins.lean#L55) with $z=(r+1/r)/2$. The reconstruction of Theorem 90 applies to [that very pair](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30).

This minimum refers to derivatives of one scalar at a point. Directional offsets or separate observations at other times would change the available data.

### 72.8　Reproducing the factor of four

Take $r=2$ from Section 66.3. In common units, (345) and (350) give

$$
\begin{aligned}
(q,f,g)&=(29/16,-357/32,11463/128),\\
(Q_1^{(3)},Q_2^{(3)})&=(-94879/128,-158879/128).
\end{aligned}
\tag{354}
$$

Equation (346) gives $9/16$ and $1231/1008$. The latter violates $9u<5q$. The former gives $X=1,\ T=3/4,\ w=25/16$. Both have $B_3=-126879/128$. Remainders $250$ and $-250$ give shear parameters $5/4$ and $-5/4$. Substitution in (351) yields the factor of four.

![Figure 27　The two records use the same proper clock. The right panel subtracts their common quadratic and divides by time cubed. At zero the limit is one sixth of the third derivative.](figures/directional-temporal.svg)

*Figure 27　The two records use the same proper clock. The right panel subtracts their common quadratic and divides by time cubed. At zero the limit is one sixth of the third derivative.*

The curves are numerical illustrations. Estimating third derivatives from noisy samples can amplify error, especially on short windows. The order result concerns exact derivatives.

---

### 72.9　What each experiment presupposes

**Seven offsets.** Treat the six directions at each time as samples of a general real symmetric tensor. Given a positive reference the reconstruction needs no field equations. The seven settings in Theorem 62 recover every component. Finding one plane determinant within a restricted solution class can be much easier.

**One time series.** Theorem 90 uses a saved reference and a continuously recorded symmetry component. A constant sum alone loses this time series. Inversion requires measuring a component. The odd term at third order depends on the vacuum dynamics. Adding dust or an electromagnetic field changes (342) itself.

**Quantum filtering.** In Section 62 fluctuations enter each squared reading. The interval in Theorem 68 persists even with every offset at one time. The three linear combinations in Theorem 69 are formed at operator level. Applying the present temporal method would require dynamics for those operators.

**Test sequence.** First reject records with no admissible root in (345). Next invert by (351). Independently obtain the tensor with seven offsets and check the inferred components and total. Comparing only final totals can hide compensating sign errors.

### 72.10　Two numerical checks

**Positivity can leave a choice.** With $a=b=1,\ r=6$ one has $q=1289/80$. The two candidates from (346) are $1225/144$ and $37043/5040$. Both lie below $5q/9=1289/144$. Only the former satisfies $u(11q-9u)^2=f^2$. Choosing the smaller root of the quadratic alone would return an incorrect radius.

**Changing the physical radius.** For round events with common $T,X$ and shears $z,-z$, subtracting (350) gives $256Xz^3$. Equation (353) used $X=1$. For instance, with $a=b=2,\ T=0,\ z=1/2$ and unchanged clock and rod units, the third-order difference is $8$. The regression check recurses directly on (293) and the scale equations through order three at three radii.

---

## 73　Conclusions and tests

**How are the two parts measured?** For a pair of preparations we measure reductions in prediction loss in a template experiment and a residual experiment. A chosen reflection defines symmetry. Order measures the remaining predictable structure. Equation (248) incorporates all directional rates into both parts. Equation (249) resolves the contributions of mean strain and shear. This decomposition holds at a single time.

**When is the sum conserved?** For all states, Theorems 35 and 61 reduce conservation relative to history to identifiability. With zero outside input alone, two histories can coincide and then separate in Theorem 52. Given fields accessible now, generation of history and the response bounds (225)–(226), Theorem 55 derives identifiability from isolation. Theorem 54 gives the sharp threshold for this class of bounds.

**Why is energy conserved at spatial rest?** In Theorem 66 conservation transports a positive reference. Later symmetry gains recover directional data. With all lengths fixed, independently calibrated surface masses and their specified sweep total are constant. Theorems 82 and 84 exhibit a closed universe with an evolving electromagnetic field. Complete geometry also allows direct computation. Conservation reduces the measurements required.

**What changes with scale?** Equation (262) retains directions, spatial curvature and sweep data. Uniform rescaling gives (145). Equations (318)–(320) give an integral relation between times for one class of closed universes. Theorem 86 tests constancy. Third-order inversion works at round vacuum events. In Appendix E identical ordinary scalar histories admit unbounded ratios in triaxial vacuum. One nonlinear gain and a positive reference recover the marked history. With quantum fluctuations even the full offset curve leaves ambiguity. Theorems 68 and 69 give the exact interval and additional measurements.

**How general is the result?** The argument assumes neither time-translation symmetry nor energy conservation. Theorems 72, 77 and 85 exhibit dependence on coverage, a zero in curved vacuum and divergence at a noncompact end. Symmetry–order conservation alone cannot provide a unique, finite, nonzero absolute energy for every isolated system.

**Further results.** In Appendix F calibrated volume scans agree on a fixed slice. Theorems 180–187 measure mass for spherical bodies and test a dynamic solution. Equation (575) isolates the use of gain conservation.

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
| 2–3 | Projection and quantum signal | [Density.HS.haar_signal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) |
| 4–6 | Three-state test | [Kraus.theorem2](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) |
| 7–9 | Diamond-norm bound | [Kraus.theorem3](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) |
| 11–12 | Metric to Einstein tensor | [MetricChart.einstein_eq](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) |
| 13.1 | Instrument calibration | [Apparatus.measured](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151) |
| 13.2 | Real instrument limit | [EinsteinInput.station_value](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) |
| 14–15.1 | Agreement of four readings | [Data.theorem4](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) |
| 15.3 | Fixed space implies the law | [EinsteinInput.static_law](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) |
| 15.3 | Gravitational energy | [EinsteinInput.gravitational_energy](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) |
| 15.4 | Complete turns alone | [EinsteinInput.gyroscope_energy](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) |
| 15.4 | Coordinate time | [EinsteinInput.timed_limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) |
| 15.5 | Sparse-scale law | [EinsteinInput.sampled_energy](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98) |
| 15.5 | Sharp coefficient | [EinsteinInput.sampled_sharp](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) |
| 17, A.1 | Finite and divergent readings | [Radial.spin_examples](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) |
| 18–19 | Closed universe | [World.full_counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) |
| 20 | Three obstructions | [Radial.energy_obstructions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) |
| 20.3 | Finite-region procedure | [Stream.finite_observer](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87) |

### B.1　Dependencies in the gravitational proof

Read the static implication before the metric theorem. The former takes fixed spatial geometry only as far as invariance of the signal. The latter starts with that invariance and uses separate scale limits at each time to prove energy equality. Its [20 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L711) include metric differentiation, field equations, instruments, the lower bound for divergent integrals and the finite binding correction.

The complete-turn theorem has [18 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L657), with records defined from differential equations for spin components. The sampling theorem has [13 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L628) and uses single-time limits directly. It does not call the metric theorem for exact conservation at every scale. See Appendix C for commands.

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

The [information-to-energy theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110) uses B.3 and changes the estimator. It also gives the finiteness and positivity criteria. The [22 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L477) include both optimizations in (34), decoding, pointwise integration and the gravitational conclusion with binding.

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

The two calls to [source_from_tracks](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L30) use (47) at the two epochs. The last line derives two-way simulation from weight-preserving bijections. There are [21 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L559).

### B.6　Scope of the conserved-label test

The [25 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L590) of the [counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) cover the scalar field equation, dominant energy, spatial distances, measured sphere mass, total variation and failure of general reconstruction. The label type is unrestricted. The only hypothesis on its value is constancy along one history. Geometry and the field equations determine the mass gap.

Lean checks statements given their definitions and hypotheses. Physical access to the inputs in one experiment still calls for the separate arguments in §§24, 26 and 29.

---

### B.7　Both directions of the universal criterion

In [Scope.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L72), `law` compares the slice and history totals for every pair of preparations. The predicate `complete` is density in (66). The two equivalences below compare conditions A and B, then A and C in Theorem 17.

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

The first equivalence has [15 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1093) including centering, positivity of the weak states, loss bounds and pooling. For the converse, read [criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L59) and [vanishing](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48). The definition of `complete` contains no equality of totals.

### B.8　Inputs to mass calibration

Under the tests `h` of Section 38, [Directions.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L136) yields (78). Here `A` and `B` give dimensionless directional rates along the two normals.

```lean
theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith
```

The [mixed increment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L94) and [zero-rate intercept](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L122) are fixed separately. Neither a slice state nor a comparison of times enters this step.

---

### B.9　From slice completeness to global conservation

In [Bridge.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53), `full` is (61), `hp` requires a positive reference and `cal` requires independent calibration. The family `C` marks collars. An empty slot denotes a regular zero end. The functions `total` and `low` implement (84) and (85).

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

The [28 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1181) for `whole` connect gains at different times through local readings to the static result. The [11 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1211) for `moving` retain the change bounds without the static condition. The collar compatibility and fixed geometry conditions are explicit in the types.

---

### B.10　Different inputs for prediction and its obstruction

The [track forecast](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) has [20 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1253) using collisionless transport. The [shear example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Solution.lean#L52) below has [24 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1282). The tag type `Z` is arbitrary. Its only condition `hc` is constancy on one history.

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

The result `sky` concerns the underlying space. Component equations hold in regular charts. Pole factors and [matter equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60) have separate checks. Section 41 gives the geometric argument for smooth gluing.

---

### B.11　Static quantum geometry readings

[QuantumHistory.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) connects two experiments. The link `L` carries the label reference. The condition `pos` requires positive filter weights on an independent geometry copy. The condition `fix` is the operator hypothesis of Section 43.8. Check preparation, filtering and directional rates separately.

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

Among the [14 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1371), [reconstruction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102) expresses the ordered expectation in six gains. The result [same_data](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56) compares the readings at two times using the fixed geometry. The last two lines pass surface equality to the scan total.

### B.12　Limits of the verification

The [change law](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93) omits `fix`. These results do not construct quantum states for arbitrary gravitational systems or infer static operators from a static classical metric. Both extensions require an independent physical theory.

---

### B.13　From identifiable histories to all preparations

In [Identify.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Identify.lean#L30), `determines` means that agreement on a slice implies agreement on histories. The hypothesis `bounded` supplies the order bounds (129). A contradiction gives uniform approximation. Evaluation at a single state then gives approximation for that state.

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

The [minimax result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62) has [12 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1396) for the witness states. The [equivalence for all states](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) has [10 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1418) including the order bounds and converse. A restricted set of physical states needs a separate argument.

---

### B.14　Obtaining a positive reference and static energy

In [Physical.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46), `unique` is identifiability and `sep` distinguishes the two label preparations. The result `anchor` deduces a positive reference. The hypothesis `cal` contains only the local tests.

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

The [23 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1444) cover the state criterion, the inversion denominator, a common reference across time and conservation for each sweep and for the total. Geometric compatibility `loc` and fixed lengths `fixed` remain hypotheses. There is no energy equality among the inputs.

The same file proves the [moving relation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56) without `fixed`. Its [quantum branch](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75) needs a way to compare filters and operators on the geometry copy at different times.

---

### B.15　From a past reference to scale and squared speed

[TwoScales.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) uses a reference at `r` and symmetric readings at `t`. Here `a` is the scale factor and `v` its proper time derivative. The conclusion `law` gives both parts of (145).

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

The classical branch has [14 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1506) and the [quantum branch](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) has [15 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1522). The [minimum on a round space](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79) has [7 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1548). Section 46 identifies the inputs to the area estimate.

---

### B.16　The optimized counterexample

The [10 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1563) for the [area estimate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80) cover independent endpoints, arc derivatives, order of integration and the tube limit. They enter the [10 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1582) in [HalfLeaf.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L95). Here `f` supplies geometric data and `e` bounds the amplitude.

```lean
theorem integrated (half : s.volume = 1/2) :
    1 + 5/4*ε^2 ≤ s.moment ε 1 ∧ 1 + ε^2 ≤ s.moment ε (-1) := by
  obtain ⟨t,u⟩ := images e f half
  obtain ⟨x,y⟩ := comparison_average f e
  constructor
  · nlinarith [(small_d e).2.2,mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
  · nlinarith [mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
```

The [bounds for the total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AllSweeps.lean#L92) have [12 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1594) including latitude sweeps. The [20 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1608) for the [single-history example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72) reach the gravitational solution, volume history and prediction error.

### B.17　From identifiability to the observed gap

The [19 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1630) in [Minimized.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) recover the gap using the reference and three directional gains.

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

The [separator estimate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74) has [12 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1687) including moments, volume bias and area compensation. The [two axes](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65) have [14 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1721). Here `d` supplies both sweeps and `c` supplies the required geometry at bisections for every sweep in the class.

```lean
theorem two_speed {ρ G : ℝ} (hr : 0 < ρ) (hg : 0 < G) (c : S.smooth w) :
    S.E w (ρ/(2*G)) 1 = ENNReal.ofReal (ρ/G*(1+w.v^2-2/3*w.v*w.s-16/15*w.s^2)) ∧
    S.E w (ρ/(2*G)) (-1) = ENNReal.ofReal (ρ/G*(1+(w.v-w.s)^2)) := by
  obtain ⟨a,b⟩ := exact_pair d w (by positivity : 0 < ρ/(2*G)) c
  rw [a,b,w.exact_form.1,Rates.reverse]
  constructor <;> congr 1 <;> ring
```

For the original periodic solution the [specific gap](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68) has [9 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1737) including agreement of the two surface mass formulas.

```lean
theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring
```

The [two-point error with full volume history](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74) has [5 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1748). Geometry determines the gap before equality of inputs restricts prediction.

**Reading the proof.** The first two values cover equal and opposite signs of the shear and volume rates. The second excerpt sets the radius to one and inserts the rates of Section 41. The extended nonnegative reals allow infinite variation on individual sweeps. The conversion to real numbers for subtraction takes place only after finiteness of the two optima has been established.

---

### B.19　The two-rod proof

[TwoRods.lean](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) has [16 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1766) to identifiability, reference, rods and optimization. The function `report` uses the radius, gravitational unit, early reference and two symmetric gains.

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

[Optimality in squared coordinates](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35) has [8 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1833). A coefficient works for all admissible input pairs exactly when it is at least $41/18$. The [boundary perturbation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L17) proves necessity. The [mixed estimate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L50) covers a crossing of the corner for sufficiency.

The [normalized bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77) has [7 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1843). Here `band` specifies the region and `ratio` is the normalized gain introduced before (209). Each gain is first converted to squared rates, to which the optimal estimate applies.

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

The [four-visit field equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71) have [11 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1784). Both histories satisfy the same derivative and range conditions. These are established before readings and masses are computed on each history.

The [one-rod error bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) has [15 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1808). Here `w` fixes the orientation coefficient and amplitude, `hl` links the actual position and orientation to that coefficient, and `hc` makes the tag constant on this history. The estimator `F` is arbitrary.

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

The [attainment result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55) has [6 checked paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1825) and does not use the lower bound. It returns the midpoint of a pair of energies at each of two distinct readings. The audit also checks that the two arguments are separate.

The code blocks reproduce the linked sources line by line. Their modules give the surrounding variables, spaces and function definitions.

For a direct check, read the equal-input proof before the mass table. The first uses the direction projection and intrinsic metric. Only the second uses the separator estimate. They meet at the error comparison.

---

### B.22　Where isolation falls short

[Two scalar gravity solutions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38) ([14 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1852)) agree up to a common time. `P` and `Q` use the past records of the same two histories at two cuts. `ricci` and `stress` compare Ricci components with the trace-reversed source. `K,H` and both offsets are arbitrary.

```lean
theorem isolated_pair {s b c : ℝ} (hs : s ≤ b) (hb : b < c) (K H a d : Six ℝ) :
    let P := observe (Point.atPoint (past s b)) (Point.atPoint (past s c))
    let Q := observe (Point.atPoint (past c b)) (Point.atPoint (past c c))
    (∀ t, ricci b t = stress b t ∧ ricci c t = stress c t) ∧
    EinsteinScalar (scale b) (rate b) (φ b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (φ c) (speed c) ∧
    (∀ t ≤ s, data t b = data t c) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    Axes.S P K a + Axes.O P K a = 0 ∧ Axes.S Q H d + Axes.O Q H d = 1/2 :=
  ⟨fun t => ⟨full _ t,full _ t⟩,obstruction hs hb K H a d⟩
```

For other decompositions the [faithfulness test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/NoGo.lean#L26) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1868)) requires only a zero sum on identical records and a positive sum on distinct records. This already excludes conservation on all such past records.

```lean
theorem faithful {s b c : ℝ} (hs : s ≤ b) (hb : b < c)
    (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (positive : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past s b) (past s c) + O s (past s b) (past s c) <
    S c (past c b) (past c c) + O c (past c b) (past c c) := by
  rw [identical hs hb.le,nil]
  exact positive _ _ _ (later hb)
```

The [force](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Failure.lean#L19) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1876)) exceeds any given linear response bound arbitrarily close to the origin. The branching field has no external input and fails the regularity used below. The test concerns present and past records. Providing the entire future in advance would change the experiment.

---

### B.23　A threshold in both directions

[Propagation through levels](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L73) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1882)) first controls every finite depth. Divergence in every tail then removes the residual. `h` is divergence and `hz` is equality at the initial time. `n` controls precision and `k` selects the observed level.

```lean
theorem propagate (h : ¬ Summable (step w)) : Silent d t := by
  have hc (n : ℕ) : Tendsto (travel w n) atTop atTop :=
    (not_summable_iff_tendsto_nat_atTop_of_nonneg (fun k => (step_pos r (k+n)).le)).mp
      (fun hs => h ((summable_nat_add_iff n).mp hs))
  have h₁ (n : ℕ) : Bound d (level n) t := by
    obtain ⟨m,hm⟩ := ((hc n).eventually (eventually_ge_atTop |t-s|)).exists
    exact finite_bound r e inside hz n m hm
  intro k i
  have lim : Tendsto level atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have lim' := lim.mul_const ((2:ℝ)^k)
  rw [zero_mul] at lim'
  exact abs_nonpos_iff.mp (ge_of_tendsto lim' (Eventually.of_forall fun n => h₁ n k i))
```

The [finite bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Subspace.lean#L60) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1892)) uses a finite number of levels to trade initial tolerance for final error over a finite time. The converse to exact recovery needs an example that can cross all levels in finite time.

```lean
theorem all_orders {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ ¬ Summable (step w) := by
  constructor
  · intro h a
    obtain ⟨eq,inside,out⟩ := Binary.escaped r a
    exact out (h eq Binary.diagonal Binary.closed_diag inside 0 ())
  · intro time A I inst s t x eq U cl init
    exact closed r time eq (fun _ _ _ _ => rfl) U.toSubalgebra.toSubmodule cl init

theorem real_test {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ Resolves w :=
  (all_orders r).trans (sharp r).symm
```

The converse in the [closed subalgebra test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OptimalTime.lean#L32) ([13 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1901)) uses a two-point algebra. The forward proof treats the closed subalgebra as a closed subspace and eliminates the error in the quotient. The threshold concerns all internal equations allowed by a budget. A particular model with a loose bound may still identify histories.

---

### B.24　From zero outside input to history states

[History generation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L44) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1916)) starts with the closed algebra accessible at a chosen time. `here` registers the fields on a slice. `history` registers what the fields at all times generate together. Both leave open whether any one time can generate all the others.

```lean
structure Network (j : ℝ → B →⋆ₐ[ℝ] A) (I : Type*) where
  field : ℕ → I → ℝ → A
  port : ℕ → I → ℝ → A
  here : ∀ s n i, field n i s ∈ (j s).range.topologicalClosure
  history : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ n i t, field n i t ∈ U) → U = ⊤
  coupling : ∀ s t, ∃ w, Rates w ∧ ¬ Summable (step w) ∧ Equation [[s,t]] w field port
```

```lean
def isolated := ∀ t n i, D.port n i t = 0

variable (iso : D.isolated)

include iso

omit po so in
theorem full (s : ℝ) : (j s).range.topologicalClosure = ⊤ := by
  let U := (j s).range.topologicalClosure
  have cl : IsClosed (U : Set A) := (j s).range.isClosed_topologicalClosure
  apply D.history U cl
  intro n i t
  obtain ⟨w,r,time,h⟩ := D.coupling s t
  exact closed r time h (fun v _ => iso v) U.toSubalgebra.toSubmodule cl (D.here s) n i

include po so

theorem identifies (s : ℝ) : determines (j s) :=
  determines_of_dense (j s) (D.full iso s)
```

`iso` removes the input. `closed` propagates the subspace constraint along the unordered interval. Only after density is proved do we infer [state identification](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L54) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1923)) and apply the prediction criterion.

The [local quantum system](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Quantum.lean#L61) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1930)) and [noncommuting quadratic fields](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Quadratic.lean#L97) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1937)) obtain response bounds from interaction support and the product rule respectively. Field normalization and generation remain part of both tests.

---

### B.25　Dynamical and rod inputs

[Comparison for smooth equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cauchy.lean#L20) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1949)) allows both paths to have the same outside input. It cancels on subtraction. A response bound is built on the two paths over a compact interval. Global existence for every initial state is unnecessary. `N` may vary with time.

```lean
theorem cauchy {x y : ℝ → X} {F : X → X} {N : ℝ → ℝ} {input : ℝ → X}
    (hf : ContDiff ℝ 1 F) (hn : ContinuousOn N [[s,t]])
    (hx : ∀ u ∈ [[s,t]], HasDerivAt x (N u • F (x u) + input u) u)
    (hy : ∀ u ∈ [[s,t]], HasDerivAt y (N u • F (y u) + input u) u)
    (eq : x s = y s) : x t = y t := by
  obtain ⟨C,hc,h⟩ := tube hf
    (x := x) (fun u hu => (hx u hu).continuousAt.continuousWithinAt)
    (y := y) (fun u hu => (hy u hu).continuousAt.continuousWithinAt) hn
  apply sub_eq_zero.mp
  apply silent_curve (z := fun u => x u-y u) hc _ (sub_eq_zero.mpr eq)
  intro u hu
  refine ⟨_,(hx u hu).fun_sub (hy u hu),?_⟩
  rw [add_sub_add_right_eq_sub,← smul_sub]
  exact h u hu
```

The [four-field operator model](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EinsteinModel.lean#L48) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1956)) treats ordered products by another route. Either model needs a separate connection between observations and geometry. Here is the statement of the [length formula in all directions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L92) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1967)).

```lean
theorem all_lengths (r : Rods X V) (t : ℝ) (x : X)
    (reg : ∀ y z, DifferentiableAt ℝ (fun s => r.space s 0 x y z) t)
    (u v n : V) (a b c : ℝ)
    (unit : r.space t 0 x (vector u v n a b c) (vector u v n a b c) = 1) :
    ray (tensor (r.screen t).R (r.pace t x) u v n) a b c =
      (r.screen t).R * (deriv (fun s => log (length r x (vector u v n a b c) s)) t /
        r.room.N t x) := by
```

Normalize the vector at the event and hold its label fixed during differentiation. `R` is a length standard and `N` converts coordinate to local time. Renormalizing the length to one at every time before differentiation would erase the signal.

---

### B.26　How both gains measure shear

In shared loss units `evenMean` and `oddMean` optimize two predictions. All six entries of `read` use one template. `dist` returns the mean squared difference. The definitions and [shear decomposition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L40) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1973)) give (248) and (249).

```lean
def S (K c : Six ℝ) := evenMean P (nn (read K-c)) 1
def O (K c : Six ℝ) := oddMean P (nn (read K-c)) 1
def signal (i : ℝ) (x c : Six ℝ) := i / (1+dist x c)
```

```lean
theorem formula (K c : Six ℝ) :
    S P K c = signal P.I (read K) c ∧
    O P K c = dist (read K) c * P.I / (1+dist (read K) c) ∧
    S P K c + O P K c = P.I := by
  simpa only [S,O,signal,dist,one_pow,one_mul] using pair_mean P (nn (read K-c)) 1

theorem shear_gain (K : Six ℝ) :
    let d := theta K^2 + 2/15 * frobenius (shear K)
    S P K 0 = P.I / (1+d) ∧ O P K 0 = d * P.I / (1+d) := by
  dsimp only
  rw [← split,(formula P K 0).1,(formula P K 0).2.1,signal,dist,sub_zero]
  exact ⟨rfl,rfl⟩

theorem rest (hi : 0 < P.I) (K : Six ℝ) : O P K 0 = 0 ↔ K = 0 := by
  rw [(formula P K 0).2.1,dist,sub_zero,div_eq_zero_iff,
    or_iff_left (show (1+square (read K)) ≠ 0 by linarith [nn (read K)]),
    mul_eq_zero,or_iff_left hi.ne',zero]
```

The [rest test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L47) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1979)) needs a positive reference. Otherwise both gains vanish. `frobenius` returns a squared norm. Under an orthogonal frame change, [objectivity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Objectivity.lean#L32) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1985)) preserves the mean square and squared shear norm. Comparing a nonzero offset requires specifying its directions as well.

[Optimality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Optimal.lean#L45) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1990)) compares bounds for six equally weighted unit lines, using pure shear and pure dilation. This constrains conditioning and leaves the labeling of optimal lines open.

---

### B.27　Calibration, count and error

[Calibrated inversion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L66) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1994)) uses zero and six coordinate offsets. [One fewer](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L70) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1999)) allows an arbitrary fixed base and at most five more centers. Even reporting both gains admits collisions.

```lean
theorem seven {i : ℝ} (hi : 0 < i) (K : Six ℝ) :
    reconstruct i (signal i (read K)) = K := by
  rw [reconstruct,(calibrated hi _).2,recover,inverse]

theorem necessary {m : ℕ} (hm : m < 6) (base : Six ℝ) (c : Fin m → Six ℝ) :
    ∃ K H : Six ℝ, K ≠ H ∧
    (S P K base,O P K base) = (S P H base,O P H base) ∧
    ∀ i, (S P K (c i),O P K (c i)) = (S P H (c i),O P H (c i)) := by
```

[Without a saved reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L93) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2005)) one more opposite offset suffices. The [seven-setting collision](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L42) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2010)) allows two realizable positive references and observes symmetry alone. Both lower bounds concern centers fixed in advance.

```lean
theorem independent {i : ℝ} (hi : 0 < i) (K : Six ℝ) (k : Fin 6) :
    let s := signal i (read K)
    contrast k s = i ∧ reconstruct (contrast k s) s = K := by
  dsimp only
  rw [eighth hi,seven hi]
  exact ⟨rfl,rfl⟩
```

```lean
theorem dark_seven (b : Six ℝ) (c : Fin 6 → Six ℝ) :
    ∃ i j : ℝ, realized i ∧ realized j ∧ 0 < i ∧ 0 < j ∧
      ∃ K H : Six ℝ, K ≠ H ∧ signal i (read K) b = signal j (read H) b ∧
        ∀ k, signal i (read K) (c k) = signal j (read H) (c k) := by
```

The [error bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L32) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2018)) concerns squared distances inferred from gains. The zero-offset error is shared by all six coordinates. [Attainment by tensors](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L53) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2024)) rules out an artificial loss from bounding errors independently.

```lean
theorem saturation (ε : ℝ) (he : 0 ≤ ε) :
    ∃ x y : Six ℝ, Close (dist x) (dist y) ε ∧
      frobenius (form (dist x) - form (dist y)) = 225/2 * ε^2 := by
```

---

### B.28　From local lengths to a static total

[Six marked directions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2029)) connect rods with tensor readings. The [history criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L49) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2036)) tests all pairs of preparations under restriction to a slice. A single pair that happens to give a constant reading cannot replace this quantifier.

```lean
theorem rods (h : Ready r t x n) :
    sixRates r t x n = read (atRod r t x n) := by
  have e (a b c : ℝ) (u : a^2+b^2+c^2 = 1) :
      actualRate r t x n a b c = ray (atRod r t x n) a b c :=
    (all_lengths r t x h.smooth _ _ _ _ _ _ ((h.frame a b c).trans u)).symm
  obtain ⟨a,b,_⟩ := roots
  rw [directions,sixRates]
  congr 1 <;> apply e <;> simp only [neg_sq,a,b] <;> linarith [weights.2.2.1]
```

[Surface mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Screen.lean#L52) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2043)) computed from lengths and shear equals the rule fixed by independent tests. `Local` records geometry and `Tests` records the calibration of the rule.

```lean
theorem gravity (r : Rods X V) (t : ℝ) (n : X → V) (G : ℝ) (h : r.Local)
    {F : Rule} (f : Tests G (r.screen t).R F) :
    fromLengths r t n G = (r.screen t).calibrated F := by
  unfold fromLengths Screen.calibrated
  simp_rw [f.resolve,← Axes.shear_section,Axes.restrict r h t]
```

This is the last part of the [static proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L74) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2049)). `fixed` eliminates the rate tensor and fixes the spatial term. `hm` equates instrument readings and `ha` equates the independent surface readings. The final rewrites pass to variation and the infimum over sweeps.

```lean
    | some r =>
      have fixed := f w l r e
      unfold fromLengths
      simp_rw [Axes.fixed r fixed,r.same (loc w l r e) fixed t u]
  have hm : meter C N U G i t = meter C N U G i u :=
    (readout C N U hi same t).trans (hg.trans (readout C N U hi same u).symm)
  have ha : actual C F t = actual C F u := (he t).symm.trans (hm.trans (he u))
  refine ⟨he t,he u,hm,?_,?_,?_⟩
  · intro w
    rw [hm]
  · rw [hm]
  · rw [ha]
```

---

### B.29　Checking the premises for energy conservation

The [zero-input network theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L60) ([15 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2054)) packages its conclusions in `Result`. `i` is saved in a prediction experiment. `D` measures the difference of geometric profiles. Only the final implication uses fixed lengths in all directions. The comparisons allow extended nonnegative values.

```lean
def Result (j : ℝ → B →⋆ₐ[ℝ] A) : Prop :=
  let U := detector p q j
  let i := saved p q j r H c
  let A₁ := meter C N U G i
  let E := fun v => low (A₁ v) J
  let D := ⨆ w, total (fun l => geometry C N G t w l - geometry C N G u w l) J
  (∀ s, Universal (j s)) ∧ 0 < i ∧
  (∀ s K d, Axes.S (U s) K d + Axes.O (U s) K d = i) ∧
  (∀ s K, Axes.reconstruct i (Axes.S (U s) K) = K) ∧
  E t = low (geometry C N G t) J ∧ E t = low (actual C F t) J ∧
  E t ≤ E u + D ∧ E u ≤ E t + D ∧
  ((∀ w l a, C w l = some a → a.room.fixed) →
    A₁ t = A₁ u ∧ (∀ w, total (A₁ t w) J = total (A₁ u w) J) ∧
    E t = E u ∧ low (actual C F t) J = low (actual C F u) J)
```

```lean
variable (sep : distinguish p q)
    (loc : ∀ w l a, C w l = some a → a.Local)
    (cal : ∀ w l a, C w l = some a → ∀ s, Tests G (a.screen s).R (F w l s))

include po so sep loc cal

theorem energy (law : ∀ s, Universal (j s)) : Result p q C F N J G r H c t u j := by
  have hi := lit p q j cstar sep law r H c
  have eq := transfer p q j law r H c
  have m := moving C F N J (detector p q j) hi eq loc cal t u
  exact ⟨law,hi,eq,fun s => earlier hi (eq s),m.1,m.2.1,m.2.2.1,m.2.2.2,
    fun f => (stationary C F N J (detector p q j) hi eq loc cal f t u).2.2⟩

theorem closed_system (M : Response.Network j I) (iso : M.isolated) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (isolate M iso)
```

`sep` selects distinguishable preparations. `loc` and `cal` specify the surface and independent mass tests. The inner theorem `energy` takes a symmetry–order law. The last line proves this input from isolation and internal equations. The value of `E` also depends on geometry, the gravitational constant and the sweep family.

---

### B.30　Two dynamics for the same geometry

[Quadratic equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L64) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2071)) and [local quantum evolution](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L68) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2081)) separately give the symmetry–order law used by `energy`. Both use the same classical rod experiment. Operator-valued directions require a further treatment of fluctuations.

```lean
theorem field_system (M : Response.Quadratic j I) (iso : ∀ a v, M.port a v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (nonlinear M iso)

theorem quantum_system (M : Response.Spin j I) (iso : ∀ v k l, M.port k l v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (spin M iso)
```

The [mean readings on four visits](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L54) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2091)) compare the first two events. `c` is a common scale parameter. Both zero-offset gains agree even though the mean signal includes squared shear.

```lean
theorem blind (c : ℝ) :
    let A := mark w 0 c
    let B := mark w π c
    Axes.S (P 0) A 0 = Axes.S (P π) B 0 ∧ Axes.O (P 0) A 0 = Axes.O (P π) B 0 := by
```

[Directional inversion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L72) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2097)) returns the correct total at all four events and the first two totals differ strictly. In this excerpt `visits` provides the events, `table` the independently computed totals and `thresholds` the comparison inequalities.

```lean
theorem resolves {Y L : Type*} [MeasurableSpace L] (S : Family Y L)
    (d : S.Axes) (c : ∀ u, S.smooth u) {G : ℝ} (hg : 0 < G) :
    (∀ t ∈ ({0,π,2*π,3*π} : Set ℝ), estimate P w i G t = value S w G t) ∧
    value S w G π < value S w G 0 := by
  obtain ⟨a,b,p,q⟩ := w.visits
  obtain ⟨h₀,h₁,h₂,h₃⟩ := w.table S d c hg
  obtain ⟨u,v,r,l⟩ := w.thresholds
```

Detecting shear and identifying its signed directions are distinct goals. Here the latter resolves the mass difference.

---

### B.31　Quantum data lost at all offsets

In the [operator shear formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L48) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2102)) `moment` takes the expectation of a filtered quadratic expression. The operator sum precedes squaring. Squaring a mean would omit variance.

```lean
theorem shear_gain (K : Six (selfAdjoint A)) :
    let d := moment ω B (theta K) + (2/15)*size ω B (shear K)
    S ω B P (Axes.read K) = P.I/(1+d) ∧ O ω B P (Axes.read K) = d*P.I/(1+d) := by
  dsimp only
  rw [← isotropic]
  exact ⟨(settings _ _ _ _).1,(settings _ _ _ _).2.1⟩
```

The [Pauli pair](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Pauli.lean#L75) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2110)) agrees in both gains at every classical offset. Combining directions before measurement gives reconstructed values one and zero.

```lean
theorem blind {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    (c : Six ℝ) (h : 0 < P.I) :
    let X := shift (Axes.read K) c
    let Y := shift (Axes.read H) c
    S state 1 P X = S state 1 P Y ∧ O state 1 P X = O state 1 P Y ∧
    Directions.reduce P.I (taps state 1 P (Axes.read K)) = 1 ∧
    Directions.reduce P.I (taps state 1 P (Axes.read H)) = 0 := by
  dsimp only
  rw [(settings _ _ _ _).1,(settings _ _ _ _).1,
    (settings _ _ _ _).2.1,(settings _ _ _ _).2.1,indistinguishable,
    decode _ _ _ h rfl,decode _ _ _ h rfl]
  exact ⟨rfl,rfl,distinguish⟩
```

The [radius bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Interval.lean#L45) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2118)) holds generally. For a particular centered family of curves the [range theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L49) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2125)) realizes every point in the interval. The [minimax lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L60) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2132)) allows access to the whole curve. Its midpoint estimate is sharp.

```lean
theorem exact_range (q d : ℝ) :
    (∃ K, compatible q K ∧ QShape.diagonal state 1 (plane K) = d) ↔
    -15*q/4 ≤ d ∧ d ≤ 9*q/4 := by
```

---

### B.32　Quantum measurements and classical rods

[The two-measurement collision](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MinimumTaps.lean#L36) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2139)) works for any two fixed sets of weights. Even the linear combinations of operators agree, so functions of those combinations cannot distinguish the pair.

```lean
theorem minimum {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    {i : ℝ} (hi : 0 < i) (ref : P.I = i) (w : Fin 2 → Six ℝ) :
    ∃ K H : Six (selfAdjoint M),
      (∀ c, S state 1 P (shift (Axes.read K) c) = S state 1 P (shift (Axes.read H) c) ∧
        O state 1 P (shift (Axes.read K) c) = O state 1 P (shift (Axes.read H) c)) ∧
      (∀ j, lin (w j) (Axes.read K) = lin (w j) (Axes.read H)) ∧
      Directions.reduce i (taps state 1 P (Axes.read H)) <
        Directions.reduce i (taps state 1 P (Axes.read K)) := by
```

The [filtered local change formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L55) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2150)) retains both face weights and curvature terms. The [whole quantum experiment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2156)) uses one positive reference derived from history. `pos` also requires positive filter weights.

```lean
theorem chain (M : Response.Network j I) (iso : M.isolated) (t u : ℝ) :
    let i := saved p q j r H c
    (∀ s, Universal (j s)) ∧ 0 < i ∧
    (∀ s B₀ Y, S ω B₀ (detector p q j s) Y + O ω B₀ (detector p q j s) Y = i) ∧
    Result ω (detector p q j) C G i S₀ t u := by
  have h := isolate M iso
  have hp := lit p q j cstar sep h r H c
  have hc (s : ℝ) : (detector p q j s).I = saved p q j r H c :=
    (Axes.formula _ 0 0).2.2.symm.trans (transfer p q j h r H c s 0 0)
  exact ⟨h,hp,fun s B₀ Y => (control p q ω r H c sep h s B₀ Y).2,
    both ω (detector p q j) C G _ S₀ hp hc pos t u⟩
```

The [rod version](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ReadingChain.lean#L81) ([16 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2168)) obtains classical directional data from length derivatives. `frames` checks orthonormality and regularity at each site.

```lean
theorem from_rods (frames : regular C N) (M : Response.Network j I) (iso : M.isolated) :
    Readout p q C F N J G r H c t u j := by
  unfold Readout
  simp only [equals C N _ frames]
  exact closed_system p q C F N J G r H c t u sep loc cal M iso
```

---

### B.33　How a surface mass becomes a sweep total

In a [Hopf sweep](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L78) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2186)) the profile goes from zero to a signed peak and back to zero. `absolute` gives twice the magnitude of that peak as total variation. The absolute value follows from partitions of the profile.

```lean
theorem absolute (m : ℝ) : total (curve m) (Icc 0 π) = ENNReal.ofReal (2*|m|) := by
  rcases le_total 0 m with h | h
  · rw [abs_of_nonneg h,positive h]
  · have e : (fun u => -curve m u) = curve (-m) := by funext u; simp [curve]
    rw [← invert (curve m),e,abs_of_nonpos h,positive (neg_nonneg.mpr h)]

def point (G a b U V : ℝ) := peak a b ^ 3/(2*G) * psi (twist a b) U V
def energy (G a b U V : ℝ) := peak a b ^ 3/G * |psi (twist a b) U V|

theorem energy_eq {G : ℝ} (hg : 0 < G) (a b U V : ℝ) :
    total (curve (point G a b U V)) (Icc 0 π) = ENNReal.ofReal (energy G a b U V) := by
  have h : 0 ≤ peak a b ^ 3/(2*G) := by unfold peak; positivity
  rw [absolute,point,abs_mul,abs_of_nonneg h,energy]
  congr 1
  ring
```

Once the rule passes its tests, different markings give the same profile. Taking the infimum over that family preserves the result. Geodesic spheres give a [different finite total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2195)) even on the same round three-sphere.

```lean
theorem two_totals {G t : ℝ} (hg : 0 < G)
    {a : ℝ → ℝ} (ha : 0 < a t) (U : ℝ) (speed : deriv a t = a t*U) :
    let S := total ((Radial.ProperRound.metric a).mass G t) (Icc 0 π)
    let T := total (curve (point G (a t) (a t) U U)) (Icc 0 π)
    0 < S ∧ S < T ∧ T < ⊤ ∧ T = ENNReal.ofReal factor * S := by
```

`S` and `T` each use one type of sweep. They share a factor containing the same gravitational constant and rate. Surface geometry gives the ratio. No adjustable rescaling of the separate local rules enters the proof. Combining the two options into one family would select the smaller value by the infimum. That choice still needs a physical reason.

---

### B.34　From the vacuum field to the total

The [Ricci tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Einstein.lean#L59) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2202)) is computed component by component in an orthonormal frame. The constraint and two evolution equations in `At` imply the Einstein equations. `lapse` permits cancelling the time conversion.

```lean
theorem full :
    ric (U s) (V s) (Y a b s) (H b s) (D N U s) (D N V s)
      (D N (Y a b) s) (D N (H b) s) = diagonal (-Λ) Λ Λ := by
  have rel : H b s * Y a b s = 2 * (1/a s)^2 := by
    have ha := h.horizontal
    have hb := h.vertical
    unfold H Y twist
    field_simp
  apply (einstein _ _ _ _ _ _ _ _ rel).2
  rw [D,D,h.hu.deriv,h.hv.deriv,mul_div_cancel_left₀ _ h.lapse.ne',
    mul_div_cancel_left₀ _ h.lapse.ne']
  exact ⟨h.constraint,rfl,rfl⟩
```

The [integrated forecast](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Transport.lean#L70) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2206)) combines initial signed data with a shear source. [Orbit uniqueness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumUnique.lean#L54) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2213)) compares two paths with a shared clock and initial values in either time order.

```lean
theorem predict (hp : p.Solves N Λ [[s,t]]) (hq : q.Solves N Λ [[s,t]])
    (hn : ContinuousOn N [[s,t]]) (start : p.snapshot s = q.snapshot s) :
    p.snapshot t = q.snapshot t := by
  obtain ⟨ha,hb,hU,hV⟩ := data (hp t right_mem_uIcc) (unique hp hq hn (read_eq start))
  rw [snapshot,snapshot,ha,hb,hU,hV]
```

The [vacuum measurement theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27) ([18 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2225)) joins these steps to state identification and decoding. Its three expressions use the two-scale profile, one directional measurement and integrated transport.

```lean
    0 < i ∧ m = Hopf.profile F d (v.a t) (v.b t) (v.U t) (v.V t) ∧
    E = ENNReal.ofReal (energy G (v.a t) (v.b t) (v.U t) (v.V t)) ∧
    E = ENNReal.ofReal (gravity G M.Λ (v.a t) (v.b t)
      (squared i (tap P (v.a t) (v.U t) (v.V t))/(v.a t)^2)) ∧
    E = ENNReal.ofReal (peak (v.a t) (v.b t)^3 / G *
      |M.Λ/3 + (contrast v.a v.b v.U v.V M.Λ s +
        ∫ z in (s:ℝ)..(t:ℝ), source v.a v.b v.U v.V M.N z)/v.a t^3|) := by
```

---

### B.35　Same radius and mean, different masses

The [Taub equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L79) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2245)) require positivity conditions on the parameters and interval. Both sets of data in the [factor of four example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L40) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2256)) lie on vacuum solutions. In common units the mean rate and squared shear agree.

```lean
theorem vacuum : At (a L) (b L μ) (U L μ) (V L μ) (N L μ s) 0 s := by
  obtain ⟨hn,ha,hb⟩ := lapse hf hl
  exact ⟨hn,ha,hb,horizontal hl hf,vertical hl hf,temporal hl hf,du hl hf,dv hl hf⟩
```

```lean
theorem anchor_pair (G : ℝ) :
    Event firstL firstM 2 2 (-7/4) ∧
    Event secondL secondM (-1/2) (-1/2) (13/4) ∧
    theta 2 = 3/4 ∧ shear 2 = 5/4 ∧
    Axes.square (Axes.read (K 2 1)) = 29/16 ∧
    energy G 1 1 2 (-7/4) = 4*energy G 1 1 (-1/2) (13/4) := by
```

The [zero-offset collision](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L24) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2264)) holds for every reference length. The [unbounded factor proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L31) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2269)) uses the square of the proposed factor as a threshold. If one prediction could approximate both values in both directions, the true ratio could not exceed that square.

```lean
theorem no_factor {G B : ℝ} (hg : 0 < G) (hb : 0 < B) (f : (ℝ × (ℝ → ℝ)) → ℝ) :
    ∃ v, Realized v ∧ (E G v > B * f (input v) ∨ f (input v) > B * E G v) := by
  obtain ⟨v,hv,ha,hc,_,_,he⟩ := unbounded hg (B^2)
  by_contra! h
  have hu := (h v ha).1
  have hl := (h (-1/v) hc).2
  rw [collapse hv] at hu
  linarith only [he,hu,mul_le_mul_of_nonneg_left hl hb.le]
```

A [horizontal measurement](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L51) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2279)) retains a selected direction and recovers the total using the vacuum constraint at the round slice.

```lean
theorem axis {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Rate.Experiment A)
    {i : ℝ} (hi : 0 < i) (eq : P.I = i) (G : ℝ) :
    E G r = peak 1 1^3/(2*G) * (i/tap P 1 r (transverse r)) :=
  round P (initial (event hr)) hi eq
```

---

### B.36　Evolution in a coupled system

[Reduction of the physical equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2286)) goes both ways. Geometry and the source-free Maxwell equations imply evolution. Conversely one substitutes the solution back into the component equations. Dust density `L` must equal the constraint value computed from the other variables.

```lean
theorem reduce {p : Path} {N Λ L s : ℝ} :
    p.Physical N Λ L s ↔ p.On N Λ s ∧ L = p.dust Λ s := by
```

[Comoving balances](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterBalance.lean#L38) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2297)) follow by differentiation. The scale powers differ. Neither balance supplies conservation of the whole mass.

```lean
theorem comoving :
    HasDerivAt (fun t => p.a t^2 * p.b t * p.dust Λ t) 0 s ∧
    HasDerivAt (fun t => p.a t^4 * p.light t) 0 s := by
  constructor
  · convert ((h.ha.fun_pow 2).fun_mul h.hb).fun_mul (dust_rate h) using 1
    norm_num
    ring
  · convert (h.ha.fun_pow 4).fun_mul (photon h) using 1
    norm_num
    ring
```

[Uniqueness from six values](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2306)) applies smooth comparison to two solutions with the same initial data. Outside input is zero here.

```lean
theorem same {p q : Path} {N : ℝ → ℝ} {Λ s t : ℝ}
    (hn : ContinuousOn N [[s,t]])
    (hp : ∀ u ∈ [[s,t]], p.On (N u) Λ u)
    (hq : ∀ u ∈ [[s,t]], q.On (N u) Λ u)
    (e : p.read s = q.read s) : p.read t = q.read t :=
  Response.cauchy (input := 0) (smooth Λ) hn
    (fun u hu => Path.jet (hp u hu)) (fun u hu => Path.jet (hq u hu)) e
```

The [integral with matter](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L81) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2314)) still transports a signed value. `flow` includes dust, shear and electromagnetic terms. Take the absolute value after integration.

```lean
theorem forecast (G : ℝ) (h : ∀ r ∈ [[s,t]], p.On (N r) Λ r)
    (hn : ContinuousOn N [[s,t]]) :
    energy G (p.a t) (p.b t) (p.U t) (p.V t) =
      peak (p.a t) (p.b t)^3 / G *
      |Λ/3 + (contrast p.a p.b p.U p.V Λ s + ∫ z in s..t, p.flow N Λ z)/p.a t^3| := by
```

---

### B.37　Positivity and finiteness in a static closed universe

This register asks complete time records to separate samples. The premise in `separate` quantifies over all times in the interval. Separation by a single snapshot must be derived.

```lean
structure Laboratory (Ω : Type*) [MeasurableSpace Ω] (J : Set ℝ) where
  path : Ω → Path
  L : Ω → ℝ → ℝ
  N : ℝ → ℝ
  Λ : ℝ
  region : OrdConnected J
  interior : IsOpen J
  clock : ContinuousOn N J
  field : ∀ x, ∀ s ∈ J, (path x).Physical (N s) Λ (L x s) s
  separate : ∀ x y, (∀ t ∈ J, (path x).read t = (path y).read t ∧ L x t = L y t) → x = y
  observe : ∀ t ∈ J, Measurable (fun x => (path x).read t)
```

[Staticity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Forced.lean#L32) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2322)) forces both rates to vanish and restricts the sources. Here is the proof of the [full theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Complete.lean#L30) ([21 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2329)). `hs` already supplies identification, calibration and the total from the field equations. `fixed` is used afterwards.

```lean
  have hs (u : J) := M.sample.chain p q s u H c G x sep hg
  refine ⟨fun z => ⟨M.infer_dust x z z.property,M.balance x z⟩,hs t,?_⟩
  intro a b fixed
  have e (z : J) : M.sample.totalRead p q s H c G x z =
      ENNReal.ofReal (peak a b^3/G*(twist a b)^2) := by
    obtain ⟨hu,hv⟩ := M.rest fixed z
    obtain ⟨ha,hb⟩ := fixed z z.property
    refine (hs z).2.2.2.2.1.trans (congrArg ENNReal.ofReal ?_)
    change energy G ((M.path x).a z) ((M.path x).b z)
      ((M.path x).U z) ((M.path x).V z) = _
    rw [ha,hb,hu,hv,energy,psi,zero_mul,add_zero,abs_of_nonneg (sq_nonneg _)]
  obtain ⟨ha,hb⟩ := fixed t t.property
  have ha' := (M.field x t t.property).ah.trans_eq ha
  have hb' := (M.field x t t.property).bh.trans_eq hb
  have hp : 0 < peak a b^3/G*(twist a b)^2 := by unfold peak twist; positivity
  exact ⟨(e t).trans (e s).symm,e t,(ENNReal.ofReal_pos.mpr hp).trans_eq (e t).symm,
    (e t).trans_lt ENNReal.ofReal_lt_top⟩
```

Positivity uses positive lengths and gravitational constant. Finiteness follows from an explicit real value. Both arguments concern this family of Hopf sweeps.

---

### B.38　Evolving fields at fixed spatial lengths

[Two electromagnetic histories](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L68) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2352)) have equal stress. Stress alone cannot distinguish them. The preparation retains the electric and magnetic directions. The [explicit experiment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L52) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2359)) obtains a positive reference of one half from two point preparations. `H,c` select the initial settings.

```lean
theorem observe_all (s t : (univ : Set ℝ)) (x : Bool) (H c : Axes.Six ℝ) :
    let M := sample ha hb lt
    let T := M.totalRead left right s H c G x
    let u := M.view.instrument left right t
    M.view.base left right s H c = 1/2 ∧
    Axes.S u 0 0 + Axes.O u 0 0 = 1/2 ∧
    T t = ENNReal.ofReal (fixed G a b) ∧
    0 < T t ∧ T t < ⊤ ∧ T t = T s := by
```

The [realization theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Realization.lean#L38) ([16 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2367)) proves a positive electric derivative at the origin, checks geometry, Maxwell equations and source inequalities at each time, and compares arbitrary times. `E` inside `M.path` denotes the electric field, `T` the total.

```lean
theorem realized (hg : 0 < G) (s t : (univ : Set ℝ)) :
    let M := lab ha hb lt
    let T := M.sample.totalRead left right s 0 0 G false
    0 < deriv (M.path false).E 0 ∧
    (∀ x u, (M.path x).Physical 1 M.Λ (M.L x u) u) ∧
    (∀ x u, let l := M.L x u
            let r := (M.path x).light u
            0 < l ∧ |r| ≤ l+r ∧ |-r| ≤ l+r) ∧
    M.sample.Outcome left right s t 0 0 G false ∧
    T t = T s ∧ T t = ENNReal.ofReal (fixed G a b) ∧ 0 < T t ∧ T t < ⊤ := by
  let M := lab ha hb lt
  have h := M.full left right s t 0 0 false distinct hg
  have k : ∀ x u, 0 < M.L x u := by
    intro x u
    have hp := (order ha hb lt.le).1
    change 0 < 2*twist a b^2
    positivity
  exact ⟨(moving ha hb lt.le 0 lt).1,fun x u => M.field x u (mem_univ _),
    fun x u => ⟨k x u,(positive_energy _ _ _ (k x u).le).2⟩,h.2.1,
    h.2.2 a b (fun _ _ => ⟨rfl,rfl⟩)⟩
```

Fixed spatial lengths leave a directly measurable change in the fields. This example separates the two conditions.

---

### B.39　Zeros and spatial infinity

The [vacuum zero](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Crossing.lean#L52) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2385)) has a nonzero curvature component. Mixed curvature crosses zero with nonzero slope. The absolute value creates a cusp. The simultaneous conclusions are as follows.

```lean
theorem crossing {G : ℝ} (hg : 0 < G) :
    (∀ s ∈ Icc (0:ℝ) 2, At (a 1) (b 1 1) (U 1 1) (V 1 1) (N 1 1 s) 0 s) ∧
    cross 1 = -2 ∧ deriv (mixed (a 1) (b 1 1) (U 1 1) (V 1 1)) 1 = -3 ∧
    energy G (a 1 1) (b 1 1 1) (U 1 1 1) (V 1 1 1) = 0 ∧
    ¬ DifferentiableAt ℝ
      (fun u => energy G (a 1 u) (b 1 1 u) (U 1 1 u) (V 1 1 u)) 1 := by
```

A different issue occurs on noncompact space. [Finite-radius separation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Profiles.lean#L56) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2397)) precedes the limit. The [radial meter](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L42) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2403)) also takes spatial data. Its `data.q` input to `P.even` cannot be replaced by zero-offset strain readings.

```lean
theorem radial (hi : 0 < i) (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    (data : EinsteinInput G) : result P G i data = data.energy := by
  rw [result,EinsteinInput.energy_eq,Data.energy_eq,Data.massEnergy_eq,
    Radial.Slice.energy_identity,← monotone_end]
  have e : (fun x => meter G i (radius x) (Axes.S P 0) (P.even (data.q x))) =
      data.data.spatial.cluster.m := by
    funext x
    exact local_meter P hi same _ _ _
  rw [e]
```

The [cluster comparison](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41) ([12 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2412)) uses one preparation pair and the same temporal curves. One end mass is finite and the other diverges. The final line also bounds the structural signal of Part I at every positive scale.

```lean
    (∀ v, ∀ μ ν : Measure Bool, μ.map (now ha hg v) = ν.map (now ha hg v) → μ = ν) ∧
    (∀ k, (scene ha hg s k).g = (scene ha hg t k).g) ∧
    0 < i ∧ (∀ K c, Axes.S U K c + Axes.O U K c = i) ∧
    (∀ c, Axes.S U 0 c = i/(1+Axes.square (-c))) ∧ Axes.O U 0 0 = 0 ∧
    result U G i (scene ha hg t false) = ENNReal.ofReal (a/(16*G)) ∧
    result U G i (scene ha hg t true) = ∞ ∧
    (∀ z > 0, 0 < (scene ha hg t true).ρ z) ∧
    (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ v r, 0 < r → (scene ha hg v true).sum r ≤ B) := by
```

---

### B.40　When the total is conserved

The [signed derivative](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Power.lean#L76) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2426)) includes a positive factor and an algebraic expression of variable sign. Taking an absolute value requires care at zero.

```lean
def factor (G : ℝ) (a b : ℝ → ℝ) (s : ℝ) := peak (a s) (b s)^3/G

def signed (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  factor G a b s * mixed a b U V s

def reading (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  energy G (a s) (b s) (U s) (V s)

def power (y U V Λ L W : ℝ) :=
  U*(Λ-W)+(V-U)*(3/2*psi y U V+3*y^2-L/2)
```

The [open interval criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/BalanceTest.lean#L61) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2434)) treats zeros before using the mean value theorem. `field` registers the coupled equations and `source` uses dust inferred from the constraint.

```lean
theorem test {G : ℝ} (hg : 0 < G) (p : Matter.Path) {N : ℝ → ℝ} {Λ : ℝ}
    {J : Set ℝ} (op : IsOpen J) (con : OrdConnected J) (field : ∀ s ∈ J, p.On (N s) Λ s) :
    (∀ s ∈ J, ∀ t ∈ J,
      reading G p.a p.b p.U p.V s = reading G p.a p.b p.U p.V t) ↔
      ∀ t ∈ J, source p Λ t = 0 := by
```

The [instrument test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38) ([13 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2442)) uses the actual dust density. Finiteness precedes conversion to a real value. The gain sum is constant regardless of the power. The total is constant if and only if power vanishes throughout the interval.

```lean
theorem power_test :
    let v := M.path x
    let E := M.sample.totalRead p q s H c G x
    let i := M.sample.view.base p q s H c
    0 < i ∧
    (∀ t : J, ∀ K b,
      Axes.S (M.sample.view.instrument p q t) K b +
      Axes.O (M.sample.view.instrument p q t) K b = i) ∧
    ((∀ u t : J, E u = E t) ↔
      ∀ t ∈ J, power (v.y t) (v.U t) (v.V t) M.Λ (M.L x t) (v.light t) = 0) := by
  have h := (M.full p q s s H c x sep hg).2.1
  refine ⟨h.2.2.1,h.2.1,?_⟩
  have e := M.read_eq p q s H c x sep hg
```

---

### B.41　Change on arbitrarily short intervals

Here the cosmological constant vanishes in biaxial vacuum. At [both types of critical point](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Critical.lean#L69) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2457)) `testField` crosses from positive to negative. A zero of mixed curvature cannot be such a point. The resulting [cusp](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L24) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2465)) is a strict local minimum.

```lean
theorem descends (h : At a b U V n 0 s)
    (z : V s-U s = 0 ∨ level a b U V s = 0) :
    mixed a b U V s ≠ 0 ∧ testField a b U V s = 0 ∧
    ∃ r, r < 0 ∧ HasDerivAt (testField a b U V) r s := by
```

```lean
theorem zero_crossing (hg : 0 < G) (h : At a b U V n 0 s)
    (zero : mixed a b U V s = 0) :
    reading G a b U V s = 0 ∧
    ¬ DifferentiableAt ℝ (reading G a b U V) s ∧
    ∀ᶠ t in 𝓝[≠] s, 0 < reading G a b U V t := by
```

The [strict maximum proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L62) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2472)) passes to the square of the signed value. Its derivative is a positive coefficient times `testField`. `peak_test` uses the mean value theorem on both sides.

```lean
  have law : ∀ᶠ t in 𝓝 s, ∃ c : ℝ, 0 < c ∧
      HasDerivAt (fun u => signed G a b U V u ^ 2) (c*testField a b U V t) t := by
    filter_upwards [field] with t ht
    refine ⟨3*N t*(factor G a b t)^2,?_,ledger G ht⟩
    exact mul_pos (mul_pos (by norm_num) ht.lapse)
      (sq_pos_of_pos (positive hg ht.horizontal ht.vertical))
  filter_upwards [peak_test law eq dr hr] with t ht
  exact sq_lt_sq.mp ht
```

The [nearby change theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2482)) excludes constancy in any neighborhood. Preparations, reference time and gravitational constant stay fixed.

```lean
theorem drift (vac : M.Λ = 0) (op : IsOpen J) (t : J) {ε : ℝ} (he : 0 < ε) :
    let E := M.totalRead p q s H c G x
    let i := M.view.base p q s H c
    0 < i ∧
    (∀ u : J, ∀ K b, Axes.S (M.view.instrument p q u) K b +
      Axes.O (M.view.instrument p q u) K b = i) ∧
    ∃ u : J, |(u:ℝ)-t| < ε ∧ (E u).toReal ≠ (E t).toReal := by
```

---

### B.42　One clock for two vacuum solutions

[Proper time synchronization](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Synchronized.lean#L22) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2494)) integrates each positive lapse and takes local inverses. Intersect the valid neighborhoods and choose an open interval containing zero. This allows comparison of actual time derivatives.

```lean
theorem synchronized {r : ℝ} (hr : r ≠ 0) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J), matched M r := by
  have hn : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  obtain ⟨v,hv,sv⟩ := calibrated hr
  obtain ⟨w,hw,sw⟩ := calibrated hn
  obtain ⟨l,u,h0,sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (sv.and sw)
  let J := Ioo l u
```

The [same moving histories](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2502)) meet all the following conditions. The reference is always one half. At the round event `z` both zero-offset gains agree for all reference lengths. For any saving time `s` there is a fixed ratio of totals, and both branches vary arbitrarily close to every time.

```lean
def trial (M : Ensemble Bool J) (z : J) (G r : ℝ) : Prop :=
  let P := M.view.instrument left right
  (∀ t : J, ∀ H c, Axes.S (P t) H c + Axes.O (P t) H c = 1/2) ∧
  (∀ R, Axes.S (P z) (K r R) 0 = Axes.S (P z) (K (-1/r) R) 0 ∧
        Axes.O (P z) (K r R) 0 = Axes.O (P z) (K (-1/r) R) 0) ∧
  (∀ s : J, let T := reported M s G
    0 < T true z ∧ T false z = r^2 * T true z ∧
    ∀ x (t : J), ∀ ε : ℝ, 0 < ε → ∃ u : J, |(u:ℝ)-t| < ε ∧ T x u ≠ T x t)
```

```lean
theorem two_histories (hr : r ≠ 0) (hg : 0 < G) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r), trial M ⟨0,h.2.1⟩ G r := by
  obtain ⟨J,M,h⟩ := synchronized hr
  refine ⟨J,M,h,fun t H c => (M.view.history left right t H c).trans control,
    fun R => (equal hr _ R).2.2,?_⟩
  intro s
  have l := at_origin h hg s false
  have u := at_origin h hg s true
  have hv : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  refine ⟨(energy_pos hv hg).trans_eq u.symm,
    l.trans ((ratio hr G).trans (congrArg (fun e => r^2 * e) u.symm)),?_⟩
  intro x t ε he
  exact (M.drift left right s 0 0 G x distinct hg h.2.2.1 h.1 t he).2.2
```

`false` and `true` label two fixed trajectories throughout.

---

### B.43　Removing the unknown radius from the time record

The [derivative theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarJet.lean#L46) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2515)) starts with observed `q` agreeing locally with the geometric signal. Passing neighborhood equalities through two derivatives allows a third derivative at the center. Extensions outside the window need not satisfy the equations.

```lean
theorem reads {q : ℝ → ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) :
    Samples q s (Q v s) (Q₁ v s) (Q₂ v s) (Q₃ v s) := by
  have e := law.self_of_nhds
  have d₁ : deriv q =ᶠ[𝓝 s] Q₁ v := by
    filter_upwards [law,same.deriv] with t ht he
    exact he.trans (dq ht).deriv
  have d₂ : deriv (deriv q) =ᶠ[𝓝 s] Q₂ v := by
    filter_upwards [law,d₁.deriv] with t ht he
    exact he.trans (dq₁ ht).deriv
  exact ⟨same.eq_of_nhds,(dq e).congr_of_eventuallyEq same,
    (dq₁ e).congr_of_eventuallyEq d₁,(dq₂ e).congr_of_eventuallyEq d₂⟩
```

[Inversion at known radius](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarInverse.lean#L49) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2525)) uses the odd third-order term to separate opposite shears. In [radius recovery](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScaleFromTime.lean#L39) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2533)), `selects` chooses the admissible algebraic root. `j` replaces geometric expressions by the recorded value and two derivatives. Positivity fixes the square root.

```lean
theorem found {v : Orbit} {q : ℝ → ℝ} {s : ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) (r : v.a s = v.b s) : radius q s = v.a s := by
  have e := law.self_of_nhds
  have ha := e.horizontal
  obtain ⟨pos,xy,b⟩ := round e r
  have j := reads law same
  obtain ⟨d₁,d₂,_⟩ := coefficients xy
  have sel : select (Q v s) (Q₁ v s) (Q₂ v s) = h v s^2 := by
    rw [d₁,d₂]
    exact selects (polynomial pos b)
  have eq : inverseRadius (Q v s) (Q₁ v s) (Q₂ v s) = X v s := by
    rw [inverseRadius,sel,Q,b]
    ring
  rw [radius,j.base,j.one.deriv,j.two.deriv,eq,X,
    sqrt_sq (by positivity : 0 ≤ 1/v.a s),one_div,one_div,inv_inv]
```

Order two suffices for the radius. We claim no lower bound here for recovering the radius alone.

---

### B.44　Output of the scalar time experiment

[Full inversion in one experiment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28) ([14 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2542)) requires positive gravitational constant, a round slice, distinct preparations, an open interval, zero cosmological constant and a unit proper clock. `S` denotes the time record inferred from symmetry gain. `s` saves the reference and `t` marks roundness.

```lean
    (s t : J) (sep : p ≠ q) (op : IsOpen J) (vac : M.Λ = 0) (clock : ∀ r, M.N r = 1)

include sep op vac clock

theorem timed {G : ℝ} (hg : 0 < G) (x : Ω) (r : (M.orbit x).a t = (M.orbit x).b t) :
    let S := record M p q s x
    let i := M.view.base p q s 0 0
    0 < i ∧
    (∀ u : J, ∀ H c, Axes.S (M.view.instrument p q u) H c +
      Axes.O (M.view.instrument p q u) H c = i) ∧
    infer S t = M.snap t x ∧
    total G (radius S t) S t = (M.totalRead p q s 0 0 G x t).toReal := by
  obtain ⟨f,e⟩ := on_window M p q s x sep op vac clock t
  have a := complete f e r G
  exact ⟨M.view.positive p q s 0 0 sep,M.view.equal p q s 0 0,a.1,
    a.2.trans (M.decodes p q s 0 0 G x sep hg t).2.symm⟩
```

[History identification](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L50) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2558)) equates snapshots by two inversions, then uses injectivity proved from the field equations. `one_pos` instantiates the gravitational constant at one for a theorem whose snapshot conclusion is used.

```lean
theorem identifies (x y : Ω) (rx : (M.orbit x).a t = (M.orbit x).b t)
    (ry : (M.orbit y).a t = (M.orbit y).b t)
    (eq : data (record M p q s x) t = data (record M p q s y) t) : x = y := by
  have a := timed M p q s t sep op vac clock one_pos x rx
  have b := timed M p q s t sep op vac clock one_pos y ry
  exact M.inject t (a.2.2.1.symm.trans ((from_data eq).trans b.2.2.1))
```

Derivatives are evaluated at the round event. Neighboring slices need not be round, and roundness imposes no equality of the instantaneous rates.

---

### B.45　Testing minimal order on the same solutions

The [third-order gap](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarTwins.lean#L55) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2567)) compares records at a common proper time origin. `twice` stores data through order two. `comparison` includes a low-order collision, a third-order difference, an arbitrarily large factor and inversion identities on both branches.

```lean
def comparison {J : Set ℝ} (M : Ensemble Bool J) (z : J) (G C : ℝ) :=
  ∀ s : J,
    let q := record M left right s
    let T := reported M s G
    twice (q false) = twice (q true) ∧
    Trace.third (q false) z ≠ Trace.third (q true) z ∧
    C*T true z < T false z ∧
    ∀ x, Trace.infer (q x) z = M.snap z x ∧
      Trace.total G (Trace.radius (q x) z) (q x) z = T x z
```

[Optimal order](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30) ([18 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2576)) depends on the quantifiers. First prescribe a factor, then construct one pair of histories. Any reference time can be used afterwards. The last two lines apply inversion in the same experiment.

```lean
theorem optimal {G : ℝ} (hg : 0 < G) (C : ℝ) :
    ∃ (r : ℝ) (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r),
      trial M ⟨0,h.2.1⟩ G r ∧ comparison M ⟨0,h.2.1⟩ G C := by
  let r := |C|+1
  have hp : 0 < r := by unfold r; positivity
  have gt : C < r^2 := by
    unfold r
    nlinarith [sq_nonneg |C|,le_abs_self C,abs_nonneg C]
  obtain ⟨J,M,h,w⟩ := two_histories hp.ne' hg
  let z : J := ⟨0,h.2.1⟩
  refine ⟨r,J,M,h,w,?_⟩
  intro s
  have gap := third_gap h hp.ne' s
  have e := w.2.2 s
  refine ⟨gap.1,gap.2.2,(mul_lt_mul_of_pos_right gt e.1).trans_eq e.2.1.symm,?_⟩
  intro x
  have eq := h.2.2.2.2 x
  simp only [Orbit.snapshot,Prod.mk.injEq] at eq
  exact (Trace.timed M left right s z distinct h.1 h.2.2.1 h.2.2.2.1 hg x
    (eq.1.trans eq.2.1.symm)).2.2
```

---

## Appendix C　Verification results and reproduction

### C.1　Replay record

[Proof revision 12e26e8b98e5](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder.lean) uses Lean 4.24.0 and pinned Mathlib. Independent checks use Python 3.12.16, SymPy 1.14.0 and mpmath 1.3.0 [19–21]. The table summarizes the [run log](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/RESULTS.txt).

| Check | Result |
| --- | --- |
| Build and replay | 647 modules, 13,093 declarations, 9,212 theorem constants |
| Transitive axioms | Only `propext`, `Classical.choice`, `Quot.sound` |
| Proof dependencies | 422 roots, 5,068 paths, 430 dependency separation checks |
| Paper index | 1,744 entries, 586 numbered equations, 2,846 distinct proof citations |
| Algebra and numerics | 30 groups, 181 exact scalar residuals, 56 assertions, 21 numerical comparisons |
| Eight supplements | Groups / exact residuals per file in order of citation, 11 / 90, 9 / 80, 13 / 86, 32 / 194, 27 / 130, 36 / 341, 15 / 96, 39 / 520 |

Replay imports only external dependencies. Counts include generated helpers. One theorem identical to an upstream entry was replayed under a fresh name. Local axioms, incomplete proofs and unsafe or partial definitions fail the audit. Dependency exclusions check specified names. Physical hypotheses still need review.

The [first](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/REVIEW.txt) and [second](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/MOVING.txt) supplements check Appendix D. The [third](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PREDICTION.txt) checks prediction, surface mass and the scalar counterexample. The [fourth](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/RATE.txt) checks rates, curvature and matter equations. The [fifth](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/SHARP.txt) checks the two rates and four visits. The [sixth](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/DIRECTIONAL.txt) checks isolation, shear and coupled spacetimes. The [seventh](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/KASNER.txt) adds triaxial vacuum and nine integrals. The [eighth](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/INTRINSIC.txt) checks nonlinear measurements, stars and dust with 34 high-precision comparisons. [151 external applications](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/Applications.lean) use the built library. [99 regression tests](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/TESTS.txt) include damaged formulas, proof extracts, links and declarations that should fail.

### C.2　Reproduction

With Git, elan and Python 3.10 or later, run the following in `symmetry-order/verification`. The first run downloads pinned dependencies.

```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace all
```

The last line prints all paths. For Theorem 180 replace `all` by `Intrinsic.Spherical.Body.Model.whole`. Look for `AUDIT OK` and `Lean: passed.`.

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

Here $G$ denotes a group only in this discussion. Since $P$ is a Hilbert–Schmidt orthogonal projection, $w_G=\operatorname{Tr}[\rho\,P(\rho)]=\operatorname{Tr}[(P\rho)^2]$. Thus $S=w_G$ and $O=w_0-w_G$. Subtracting expectations avoids preparing an indefinite residual as a state. See the [observable](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30), [trace identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38) and [two protocols](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67).

Closed unitary evolution preserves purity while allowing conversion between components. Order here quantifies deviation from the chosen symmetry. A link to crystallinity or thermodynamic order would require separate evidence. Dividing both terms by their sum makes the normalized sum one and removes the dynamical test.

For example, average identity and phase flip on a qubit. A diagonal pure state gives $(S,O)=(1,0)$. A balanced pure superposition twirls to the maximally mixed state and gives $(1/2,1/2)$. Both components change at fixed total. Specifying the group is part of the experiment.

**Reconstruction.** For readings $I$ and a target $E$ on a state space, equality of readings implies equality of energies for every pair exactly when some function $F$ on attained readings satisfies $E=F\circ I$. Choose one representative at each reading. Equality on each fiber makes its energy independent of that choice. The converse follows by substitution. Distinct levels in Section 10.2 show that purity fails this [test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93). Physical trajectories may obey additional dynamical constraints.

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

Thus vanishing of the left side is necessary and sufficient for energy to scale with size between the two preparations. Their profiles can differ at small scales. See the [extended limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31) and the [proportionality test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92).

If the absolute discrepancy on the left is eventually bounded by $\delta$, the energies per unit length differ by at most $C_G\delta$. The raw difference tending to zero says little. Curves with different finite energies both tend to zero. The comparison must include relative probe length.

If $D_1(\lambda s)=D_0(s)$ for all sufficiently large $s$ with $\lambda>0$, a real report for the reference preparation alone suffices to obtain

$$
E_1=\lambda E_0 .
$$

Evaluate the same limit with a rescaled argument. If the tails also agree at the same physical probe lengths and $0<E_0<\infty$, then $\lambda=1$. See the [scaling identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48), [instrument reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58) and [rigidity result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64).

For a common dimensionless cluster profile, the spatial metric scales by $\lambda^2$, the volume element by $\lambda^3$ and curvature intensities by $\lambda^{-2}$. In Eqs. (18)–(19) both curves dilate horizontally while each logarithmic integral stays fixed. The energy $E=a/(16G)$ in Appendix A.1 doubles with $a$. This [comparison](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114) does not specify the evolution of one expanding object. That requires a calculation with a moving metric.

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

The proof proceeds from [normalization](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93), [connection uniqueness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129) and [differentiation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214) to the [sectional terms](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102) and [field tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238). It assumes no time translation symmetry and recomputes the geometry with a moving spatial metric.

---

### D.4　Recovering a sphere mass from local responses

Write $U=\dot R=HR$ and $Q=R'$. Use the Misner–Sharp mass in spherical symmetry [12, 13] as a reference. Substituting the squared gradient of areal radius gives

$$
m=\frac{R}{2G}(1+U^2-Q^2)
=\frac{R^3}{2G}(K_t+H^2).
$$

This geometric quantity belongs to a specified sphere. Its definition is insensitive to action endpoint terms. The expansion term vanishes on fixed space. In motion, even known intrinsic curvature must be supplemented by the magnitude of angular expansion. See the [two derivatives](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33) and [mass decomposition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50).

Use the local responses $w_S,w_O$ in Eq. (18) before spatial integration. Put $\bar K=(K_t+2K_r)/3$. At a fixed positive probe length $s$, inverting $\phi(z)=z^2/(1+z^2)$ gives

$$
b_s(w)=\frac{1}{s^2}\sqrt{\frac{w}{1-w}},\qquad
b_s(w_S)=|\bar K|,\quad b_s(w_O)=\frac{\sqrt2}{3}|K_t-K_r|.
$$

The last term is the root mean square deviation of the three principal values. Supply the signs $\sigma$ and $\tau$ of $\bar K$ and $K_t-K_r$, taking positive signs at zero. Solving the two linear combinations gives

$$
K_t=\sigma b_s(w_S)+\sqrt2\,\tau b_s(w_O).
$$

Substitution recovers $m$ on this sphere. See the [inverse response](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31), [tangential curvature](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49) and [local recovery theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80). The two components, signs and motion data provide more information than their spatially integrated sum.

At finite intensity the response is strictly below one. Near saturation the inverse can amplify measurement errors. Section 15.5 bounds discrepancies in the tail of an integrated curve and supplies no noise bound for this local inverse.

**Loss of sign.** In common curvature units consider $(K_t,K_r)=(5,2)$ or $(1,4)$. Both have mean $3$ and spread $\sqrt2$. Each channel agrees at every probe length, yet the tangential curvatures differ. This [pointwise counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64) makes no claim of two global solutions satisfying all of Section 12.

---

### D.5　When sphere balance extends to a total

Choose the outward radial frame vector. Put $p=T_{11}$ and $j=T_{01}$, so outward energy flux density is $-j$. At fixed comoving $x$ we have $\dot U=\beta R$ and $\dot Q=(H-H_\parallel)Q$. Differentiate the geometric mass in D.4, then substitute two Einstein equations to obtain

$$
\dot m=\frac{R^2}{2G}(-U G_{11}+Q G_{01})
=4\pi R^2(-pU+jQ).
$$

For $j=0$ this gives $dm=-p\,4\pi R^2dR$. The factor $4\pi R^2dR$ is generally different from a change of proper volume on a curved slice. See the [geometric derivative](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86), [flux term](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99) and [pressure work](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109).

**Radial end test.** Specify an end on which the total is defined by the sphere-mass limit as $x\to\infty$. At each sufficiently large $x$, assume regularity and the stated equations between the two times, and time integrability of the following integrand. Integration on a finite sphere gives

$$
W_x=\int_{t_0}^{t_1}4\pi R^2 N(-pU+jQ)\,dt
=m(t_1,x)-m(t_0,x).
$$

Given a finite initial limit $m(t_0,x)\to E_0$, for every real $E_1$ we have

$$
m(t_1,x)\to E_1\quad\Longleftrightarrow\quad W_x\to E_1-E_0 .
$$

In particular, conservation is equivalent to $W_x\to0$. The proof adds and subtracts limits. It never interchanges time differentiation with a limit at infinity. The readings in D.4 satisfy the same [equivalence](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88).

Retain the signs of both contributions. A zero limit permits cancellation of pressure work against flux. Even when flux across a comoving surface vanishes, the pressure work must be checked. The fixed spheres of Section 12 satisfy a stronger geometric restriction.

If $R\to\infty$ and $m\to E$ is finite, D.4 further requires $K_t=-H^2+2GE/R^3+o(R^{-3})$. Finiteness implies this asymptotic form. Conservation of the sum alone does not supply the [necessary limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121). A closed three-sphere has no such end.

---

### D.6　An exact test for dilation of one system

In D.3 take proper time, $N=1$, $X=Y=a(t)>0$, with a fixed profile $f$ and $f(x)\to\infty$. Here $x,f$ are dimensionless and $a$ has units of length. Write $f_x$ for the coordinate derivative. D.4 gives

$$
m(t,x)=\frac{a f}{2G}\left[1+\dot a^2 f^2-f_x^2\right].
$$

**Dilation test.** Subscripts denote evaluation at two times. Assume the initial sphere-mass limit $E_0$ is real. For every real $E_1$ the following [equivalence](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58) holds.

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

If both limits are finite, the parenthesis on the right must vanish. Conversely, when it vanishes, sphere masses are already proportional at every radius and one may take the limit. See the [finite-sphere identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47) and [profile limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34).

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

**Step 1. Acceleration.** By D.6, $\dot a^2$ is constant near the observation time. If $\dot a_*\ne0$, differentiation gives $\ddot a_*=0$. If $\dot a_*=0$, the speed vanishes throughout the neighbourhood, again giving $\ddot a_*=0$. This includes the static case. See the [two speed cases](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179).

**Step 2. Radial derivative.** Evaluate all quantities at $t_*$. Finiteness gives

$$
f_x^2=1+\dot a^2 f^2-\frac{2Gm}{af},
\qquad \frac{2Gm}{af}\longrightarrow0 .
$$

Hence $f_x^2>1/2$ on a tail. Since $f\to\infty$, for each point on this tail there is a later point with larger value. The mean value theorem gives $f_x>0$ somewhere between them. The derivative is continuous and has no zero on the tail, so $f_x>0$ throughout it. See the [orientation proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142).

The first step compares nearby times. The second uses only a single mass limit and spatial regularity. Neither assumes a mass sign or an outward orientation of the profile.

---

### D.7.1　The ratio and product of mass and radius

**Step 3. Null directions.** At $t_*$ write

$$
R=af,\qquad A=\dot a^2 f-f_{xx},\qquad
B=1+\dot a^2 f^2-f_x^2 .
$$

Here $A,B$ are local abbreviations. Set $\ddot a=0$ in the tensor of D.3. Its [radial](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78) and [tangential](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214) contractions give

$$
\mathcal N_r=\frac{2A}{a^2 f},\qquad
\mathcal N_\theta=\frac{fA+B}{a^2 f^2}.
$$

Since $m=RB/(2G)$ and $B_x=2f_x A$, differentiation with two different radius weights gives

$$
\partial_x(m/R)=\frac{a^2 f f_x}{2G}\mathcal N_r,\qquad
\partial_x(mR)=\frac{a^4 f^3 f_x}{G}\mathcal N_\theta .
$$

Both coefficients are strictly positive on a tail. See the derivatives of the [ratio](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95) and the [product](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231).

**Step 4. Limits.** If $\mathcal N_r\ge0$, then $m/R$ is nondecreasing on a tail. Since $m$ has a finite limit and $R\to\infty$, the ratio tends to zero. It must therefore be nonpositive on that tail, giving $E_*\le0$. This proves the [radial bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200).

If $\mathcal N_\theta\ge0$, then $mR$ is nondecreasing on a tail. Fix a point $x_0$ there. We have

$$
m(x)\ge\frac{m(x_0)R(x_0)}{R(x)}\longrightarrow0
\qquad (x\to\infty).
$$

Thus $E_*\ge0$. See the [tangential bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251). Combine both bounds, then apply D.6 to any time with positive scale and a finite mass limit. The [result across times](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287) is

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

The [first](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27) and [second derivatives](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34) give an exterior with $f,f_x>0$ and $f\to\infty$. See [unbounded growth](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42) and [regularity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46).

**Determine the mass.** Substitute into D.6 and collect powers of $y$ to obtain

$$
m=\frac{t}{2G}(1-y^2/4+b y^3)(6b+b y^2/2-3b^2 y^3),
\qquad E(t)=\frac{3bt}{G}.
$$

Every $b$ gives a finite limit. See the [finite-sphere identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51) and the [limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63).

**Test the two conditions.** Substitution into the contractions in D.7.1 gives

$$
\mathcal N_r=\frac{-6b y^2}{t^2 f},\qquad
\mathcal N_\theta=\frac{b y(3+5y^2/4-6b y^3)}{t^2 f^2}.
$$

The parenthesis tends to $3$. On a tail the radial condition is equivalent to $b\le0$ and the tangential one to $b\ge0$. See the [contractions](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72), [sign tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92) and [family theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113).

| Parameter | Radial test | Tangential test | End mass |
| --- | --- | --- | --- |
| $b>0$ | Negative | Positive | Positive, increasing |
| $b=0$ | Zero | Zero | Identically zero |
| $b<0$ | Positive | Negative | Negative, decreasing |

The middle row can be checked pointwise. At $b=0$ the mass and the Einstein tensor vanish at every regular sphere, with $\dot a=1$. See the [vacuum example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125).

Finiteness and both null conditions are compatible, and zero end mass allows a varying scale. These examples specify only an exterior. They require no regular centre and assign no total energy to a closed universe.

---

### D.8　Both terms can grow on a compact isolated space

Take spatial topology $S^1\times S^2$ with $z$ of period $2\pi$. For $t,b>0$ let

$$
d\ell_4^2=-dt^2+t^2dz^2+b^2d\Omega^2 .
$$

Space is compact without boundary. The change $T=t\cosh z$, $Z=t\sinh z$ exhibits local flatness in the first two dimensions. Periodic identification in $z$ acts by an isometry. Only the circle expands. See [compactness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40) and the [local metric identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50).

Substituting $N=1,X=t,Y=b,f=1$ in D.3 gives the mixed Einstein tensor $b^{-2}\operatorname{diag}(-1,-1,0,0)$. As in Section 20.2, $\epsilon=1/(8\pi Gb^2)$, longitudinal pressure is $-\epsilon$, and transverse pressure and flux vanish. The dominant energy condition holds. Each symmetry sphere has mass $b/(2G)$. A single sphere does not encompass all positions along the circle. See the [metric calculation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49).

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

Both terms increase strictly at every fixed positive scale, as do their logarithmic integrals. All are finite at finite positive times. See the [period integral](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97), [exact coefficient](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81) and [strict inequalities](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146). This rules out universal conservation for the proposed curvature definition.

---

### D.9　The same slice can support different energy laws

Use conformal time $\eta$ in a closed universe. Write $v=da/d\eta$, $w=dv/d\eta$. Set $N=X=Y=a(\eta)$ and $f(\chi)=\sin\chi$. The round three-sphere gives

$$
D_S(s;a)=\frac{2\pi^2a^3s}{a^4+s^4},\qquad D_O=0,\qquad J_S+J_O=\frac{\pi^3}{\sqrt2}.
$$

At fixed $s$, the sums for $a=s$ and $a=2s$ are $\pi^2$ and $16\pi^2/17$. See the [local projections](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89), [log integrals](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25) and [fixed-probe test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40).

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

![Figure 28　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.](figures/size.svg)

*Figure 28　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.*

Both solutions obey $dE_{\mathrm{mat}}=-p\,d(2\pi^2a^3)$. Pressure work accounts for the difference. See the [metric equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122), [dust](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70), [radiation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90) and [work identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116).

---

### D.10　Equal readings and conservation along a trajectory

**Degeneracy on closed slices.** Fix a comoving sphere $\chi$. D.4 and the first field equation of D.9 give

$$
R=a\sin\chi,\qquad
m=\frac{R}{2G}\left(1+\frac{v^2\sin^2\chi-a^2\cos^2\chi}{a^2}\right)
=\frac{4\pi}{3}\epsilon R^3 .
$$

Take $\eta=\pi/2$ for dust and $\eta=\pi/6$ for radiation. Both solutions are expanding at radius $a=L/2$. Their full spatial curves agree pointwise. Radiation has twice the matter energy and twice the sphere mass at $\chi=\pi/2$. By D.1 even radius and both curves together fail to determine either quantity across these solutions. See the [mass formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136), [metric comparison](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24) and [reconstruction obstruction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177).

**One trajectory.** Consider a noncompact spatially flat radiation solution. In fixed length units take $N=X=Y=\eta>0$ and $f(x)=x$. D.3 yields

$$
8\pi G\epsilon=3/\eta^4,\quad p=\epsilon/3,\qquad
K_t=K_r=0,\qquad m(\eta,x)=\frac{x^3}{2G\eta}.
$$

At every time and every positive probe length both components and their logarithmic integrals vanish. Yet the sphere mass at any $x>0$ decreases strictly in time and diverges as $x\to\infty$. See the [field equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70) and [trajectory counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110). A conserved spatial signal guarantees neither a constant sphere mass nor a finite total on the end.

The tests answer different questions. In D.8 a compact space fails conservation of the readings. D.9 compares states and tests uniqueness of reconstruction. Here one noncompact trajectory preserves the readings despite pressure work. This last example does not exhibit a finite global mass that changes in time.

**Conclusion.** Section 15 recovers gravitational energy in static clusters under independent calibration. D.2 tests size proportionality between preparations. D.5–D.7 give mass balance and sign bounds for specified evolving models. Neither the matter integral nor mass on one sphere automatically defines a unique total energy of a closed universe.

---

## Appendix E　The shear spectrum and energy in triaxial vacuum

### E.1　A cubic invariant in the gain experiment

Theorem 90 uses biaxial vacuum dynamics to recover directional information from a time series. How long a record do three unequal rates require? In the closed vacuum family below one signed ruler identifies the history at any instant. Pool the six directions into the ordinary scalar gain and even the entire time axis can lose information.

Start with any real symmetric three-by-three matrix $K$ of dimensionless rates from marked rulers. Put $\theta=\operatorname{tr}K/3$, $\sigma=K-\theta I_3$ and $V=\operatorname{tr}\sigma^2$. Transform the tensor at the instrument before the common six-axis optimization of Sections 59–60. For any resulting tensor $H$ use a positive reference $i$ saved from an earlier experiment. The readout is

$$
\begin{aligned}
Q(H)&=\frac{(\operatorname{tr}H)^2+2\operatorname{tr}(H^2)}{15},\\
S(H)&=\frac{i}{1+Q(H)},\qquad O(H)=\frac{iQ(H)}{1+Q(H)} .
\end{aligned}
\tag{355}
$$

Both gains come from separate risk optimizations. Equation (355) uses the equality of total gains across slices. Send the inputs $K$, $K-I_3$ and $\sigma+\sigma^2$ through the device. Apply $i/S-1$ in turn to obtain $D_0,D_1,D_s$.

**Theorem 92 (three scalar readings).** Under these conditions three symmetry gains determine the principal rates with multiplicities.

$$
\begin{aligned}
\theta&=(1+D_0-D_1)/2,\qquad V=\tfrac{15}{2}(D_0-\theta^2),\\
\det\sigma&=(15D_s-2V-2V^2)/12 .
\end{aligned}
\tag{356}
$$

The count concerns transmitted gains. Forming the third input requires the whole tensor and saves no raw rulers. The [three inversion formulas](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L37) use no energy.

---

### E.2　What the principal rates can determine

**Proof of Theorem 92.** First recover the three quadratic statistics from (355). Translation gives $Q(K-I_3)=Q(K)-2\theta+1$, and $Q(K)=\theta^2+2V/15$. For a real traceless symmetric matrix with eigenvalues $a,b,-a-b$, expansion gives

$$
\begin{aligned}
\operatorname{tr}\sigma^3&=3\det\sigma,\quad \operatorname{tr}\sigma^4=V^2/2,\\
15Q(\sigma+\lambda\sigma^2)&=2V+12\lambda\det\sigma+2\lambda^2 V^2 .
\end{aligned}
\tag{357}
$$

Taking $\lambda=1$ proves (356). The sum of pairwise products of the three eigenvalues is $-V/2$. With $w=z-\theta$ this yields

$$
\det(zI_3-K)=w^3-\tfrac12 Vw-\det\sigma .
\tag{358}
$$

The spectral theorem for real symmetric matrices finishes the argument. Lean checks the [nonlinear response](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Spectrum.lean#L43) and [determinant identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57) directly in six entries, including repeated roots. Squaring here means matrix multiplication. Squaring projected rates separately on each rod generally gives a different experiment.

**Theorem 93 (orientation).** Orthogonal conjugation preserves all three gains and can change the determinant on a fixed plane.

$$
K_1=\operatorname{diag}(s,s,0),\qquad K_2=\operatorname{diag}(0,s,s).
\tag{359}
$$

**Proof.** All three transformations commute with orthogonal conjugation, which preserves the trace and the trace of the square. Exchanging axes one and three relates the matrices. Keep the first two axes as the marked plane. The restricted determinants are $s^2$ and $0$. [This difference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55) can enter gravitational calibration directly. We retain the axis labels below.

---

### E.3　Three scale factors and the vacuum equations

Give the three spatial coordinates of the Kasner solution [44] period $2\pi$. The quotient is a torus with no spatial boundary. Use a common length and proper-time unit with light speed one. Lengths and times below are numerical values in these units. All three scales equal one at $t=1$. Take $u>1$ and put $N=u^2+u+1$.

$$
\begin{aligned}
ds^2&=-dt^2+a^2d\xi^2+b^2d\eta^2+c^2d\zeta^2,\qquad t>0,\\
(a,b,c)&=(t^p,t^q,t^r),\qquad (p,q,r)=\frac{(u+1,-u,u(u+1))}{N}.
\end{aligned}
\tag{360}
$$

**Theorem 94 (closed triaxial vacuum).** The metric (360) solves the vacuum equations with zero cosmological constant and has nonzero curvature everywhere. Volume divided by coordinate volume equals proper time.

**Proof.** Substitution gives $q<0<p<r<1$ and

$$
\begin{aligned}
p+q+r&=p^2+q^2+r^2=1,\\
(H_1,H_2,H_3)&=(p,q,r)/t,\qquad abc=t .
\end{aligned}
\tag{361}
$$

Let $T=\partial_t$ and take $X_j$ along each unit spatial direction. The only nonzero connection terms are $\nabla_{X_j}T=H_jX_j$ and $\nabla_{X_j}X_j=H_jT$. [Zero torsion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L33) and [metric compatibility](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L37) determine the connection. [Contraction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L62) gives the diagonal Ricci tensor

$$
\begin{aligned}
\mathrm{Ric}_{00}&=-\sum_j(\dot H_j+H_j^2)=0,\quad
\mathrm{Ric}_{jj}=\dot H_j+H_j\sum_kH_k=0,\\
\langle R(X_1,X_2)X_2,X_1\rangle&=pq/t^2<0 .
\end{aligned}
\tag{362}
$$

Equation (361) cancels all Ricci components. The local calculation descends to the quotient. Lean checks all sixteen entries. A separate calculation starts from the coordinate metric. The geometric interpretation of the quotient is given above.

---

### E.4　Why one ruler identifies the history

Use $\Omega=(1,\infty)$ as the history space. Each point represents a complete solution of (360) with the stated ordering, clock origin and units. There are no hidden material degrees of freedom within a label. Observe the signed logarithmic rate $H_2$ at the slice. The ruler is marked along the contracting axis and the device knows $t$.

**Theorem 95 (from solutions to probability laws).** At any positive time the ruler distribution determines the history law. For any distinct pair of probability preparations the sum of gains is positive and independent of time and instrument setting.

**Proof.** Eliminate the other two powers using the Kasner constraints. Their sum is $1-q$ and their product is $q^2-q$. Thus

$$
\begin{aligned}
q&=tH_2,\qquad d_q=\sqrt{(1-q)(1+3q)},\\
p&=(1-q-d_q)/2,\qquad r=(1-q+d_q)/2,\qquad u=r/p .
\end{aligned}
\tag{363}
$$

The map $u\mapsto q/t$ is a [continuous](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L35) [injection](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L40) on a standard Borel space. Its inverse on the image is measurable. Each history event can be read as a current ruler event. Write $\mu,\nu$ for the preparations and $j_t$ for this map. Then

$$
\begin{aligned}
(j_t)_*\mu=(j_t)_*\nu&\ \Longrightarrow\ \mu=\nu,\\
\mu\ne\nu&\ \Longrightarrow\ S_t(H)+O_t(H)=i>0 .
\end{aligned}
\tag{364}
$$

The [transfer theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L83) of Section 58 gives the second line. The proof uses vacuum constraints, the specified history space and access to the ruler. Removing all external inputs still allows the branching of Section 56.

---

### E.5　A full time record and one nonlinear setting

Keep the raw rulers at the instrument. The receiver knows the positive reference $i$ for the same pair of preparations and can specify an independent probe length $L>0$. Put $x=L/t$, $P=\operatorname{diag}(p,q,r)$ and $K=xP$. The ordinary setting returns both gains. Even with the mean rate disclosed the data reduce to

$$
\theta=x/3,\quad V=2x^2/3,\quad Q(K)=x^2/5,\quad S=\frac{i}{1+x^2/5} .
\tag{365}
$$

**Theorem 96 (loss and recovery).** All ordinary histories of gains are independent of $u$. Use $K+\lambda K^2$ instead. At any given positive $\lambda$ one exact symmetry gain recovers the history.

**Proof.** Equations (361) and (355) give (365). Put $\Pi=pqr$. From $pq+qr+rp=0$ we get $\operatorname{tr}P^3=1+3\Pi$ and $\operatorname{tr}P^4=1+4\Pi$. Substitution gives

$$
\begin{aligned}
Q(K+\lambda K^2)&=b_\lambda+c_\lambda\Pi,\\
b_\lambda&=\frac{x^2(1+\lambda x)^2}{5},\qquad
c_\lambda=\frac{4\lambda x^3(3+2\lambda x)}{15}.
\end{aligned}
\tag{366}
$$

$$
\begin{aligned}
\Pi&=(i/S_\lambda-1-b_\lambda)/c_\lambda=q^3-q^2,\\
f&=-q=\frac{u}{u^2+u+1}\in(0,\tfrac13),\qquad -\Pi=f^2(1+f),\\
\frac{i}{1+b_\lambda}&<S_\lambda<
\frac{i}{1+b_\lambda-\tfrac4{27}c_\lambda}.
\end{aligned}
\tag{367}
$$

Here $c_\lambda>0$. The cubic in the first line is strictly increasing on the negative half-line. Insert the [unique negative root](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L57) into (363). This extra measurement sends one real number given the saved reference. [Coincident ordinary records](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L38) also have identical time derivatives wherever defined. The finite-order recovery of Theorem 90 depends on biaxial dynamics.

**Admissibility.** The contraction magnitude decreases continuously from one third to zero, excluding both endpoints. The second cubic increases strictly. By (366) the last denominator expands into positive terms. Reciprocation gives the exact range in (367). The [receiver proof](https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/Readout.lean) constructs the unique marked history for each interior reading.

---

### E.6　A periodic sweep with regular endpoints

Register the surfaces before comparing their masses on a closed slice. Use the same angular chart at every time. For $0\le v\le 2\pi$ sweep the space with tori invariant under translations along the second axis,

$$
\begin{aligned}
h(v)&=(1-\cos v)/2,\qquad \zeta=v+h(v)\sin\xi,\\
\partial_\xi\zeta&=h(v)\cos\xi,\quad
\partial_v\zeta=1+\tfrac12\sin v\sin\xi\ge\tfrac12 .
\end{aligned}
\tag{368}
$$

**Theorem 97 (coverage and area).** One period covers space once. The initial and final leaves are the same torus of positive area. The following formulas give the area and area radius of each leaf.

**Proof.** For each $\xi$, (368) gives a strictly increasing lift on the real line. The endpoints map to $0$ and $2\pi$. The intermediate value theorem gives [unique coverage](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L49), and [periodicity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L44) permits identification. Put

$$
\begin{aligned}
Y&=(c/a)^2,\qquad y=Yh(v)^2,\quad s=(c/a)h(v)\cos\xi,\\
W(y,\xi)&=\sqrt{1+y\cos^2\xi}=\sqrt{1+s^2},\qquad dA=abW\,d\xi\,d\eta .
\end{aligned}
\tag{369}
$$

Angle brackets denote the uniform coordinate average over a period in $\xi$. Define the area radius by equating the area to $4\pi R^2$. Then

$$
\begin{aligned}
F(y)&=\langle W\rangle,\quad J(y)=\langle\cos^2\xi/W\rangle,\\
|\Sigma_v|&=4\pi^2abF(y),\qquad R=\sqrt{\pi ab F(y)} .
\end{aligned}
\tag{370}
$$

The diagonal entries of the induced metric are $a^2W^2,b^2$. Arc length along the first direction gives a flat product. The second direction is straight, so only the first diagonal entry of the spatial second fundamental form can be nonzero.

---

### E.7　Two calculations of the same mass curve

**Theorem 98 (graph mass).** Let $G>0$ and impose the tests of Section 38 at the appropriate local scale. The reading on (368) is given by (373), independently of the sign of transverse bending.

**Proof.** Use the orthonormal tangents $(X_1+sX_3)/W$ and $X_2$. Compute the [spacetime sectional curvature](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L51) of their plane. The two mixed curvature components vanish, giving

$$
\mathcal K=\frac{H_2(H_1+s^2H_3)}{1+s^2}
=\frac{q}{t^2}\frac{p+rs^2}{1+s^2} .
\tag{371}
$$

Now compute the same contribution from local tests. The dimensionless temporal and spatial forms on the tangent plane are

$$
\begin{aligned}
U&=R\operatorname{diag}\left(\frac{H_1+s^2H_3}{1+s^2},H_2\right),
\qquad Z=R\operatorname{diag}(d,0),\\
\mathcal L(0,U+Z,U-Z)&=\frac R{2G}(\det U-\det Z)=\frac{R^3}{2G}\mathcal K .
\end{aligned}
\tag{372}
$$

The [calibration theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L64) allows $d$ to vary with position. Take the coordinate mean of the local response with area weight $W/F$. Using $s^2=y\cos^2\xi$ yields

$$
\begin{aligned}
C&=\frac{(\pi ab)^{3/2}}{2Gt^2},\qquad y=Yh(v)^2,\\
m(v,t)&=Cq\sqrt{F(y)}\left[pF(y)+(r-p)yJ(y)\right].
\end{aligned}
\tag{373}
$$

The [profile identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L42) holds for all pointwise rules passing the tests. The reference $i$ decodes the directional rates. Gravitational calibration supplies the mass unit. Equation (373) makes no direct identification of dimensionless information with energy.

---

### E.8　Variation over a full period

Fix the sweep (368) and use the least additive total of Section 39.2. Introduce two geometric functions with no fitted parameters,

$$
\begin{aligned}
A(y)&=F(y)^{3/2}-1,\qquad B(y)=\sqrt{F(y)}\,yJ(y),\\
\Delta(y)&=pA(y)+(r-p)B(y).
\end{aligned}
\tag{374}
$$

**Theorem 99 (positive finite variation).** At every $t>0$ the specified sweep gives

$$
\begin{aligned}
E_u(t)&=\operatorname{Var}_{[0,2\pi]}m(\cdot,t)=2C(-q)\Delta(Y)\\
&=\frac{(\pi ab)^{3/2}}G(-H_2)\left[H_1A(Y)+(H_3-H_1)B(Y)\right].
\end{aligned}
\tag{375}
$$

**Proof.** The identity $yJ=F-\langle1/W\rangle$ makes $A,B$ nondecreasing, both zero at the origin. At positive arguments $B>0$. Mass decreases from $Cqp<0$ to its minimum at $v=\pi$ and returns. Each leg contributes $C(-q)\Delta(Y)$. The [concatenation proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Shape.lean#L77) inserts no zero endpoint.

![Figure 29　Sections of the tori in the first and third angular coordinates at left. The calibrated mass curves at the unit slice close up at right.](figures/kasner-graphs.svg)

*Figure 29　Sections of the tori in the first and third angular coordinates at left. The calibrated mass curves at the unit slice close up at right.*

---

### E.9　Two complete sweeps in one spacetime

Consider parallel tori $\zeta=v$. The derivative of the lift with respect to $v$ is one and the derivative with respect to $\xi$ is zero. This family also [covers](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L22) each slice, with every leaf regular. Keep the coordinate periods, preparations, rulers, gravitational constant and pointwise calibration tests fixed.

**Theorem 100 (choice of sweep).** The parallel sweep has zero total at every positive time. The sweep (368) has strictly positive total at every positive time. Requiring equal initial masses for the two sweeps preserves this discrepancy.

$$
\begin{aligned}
m_{\parallel}(v,t)&=m(0,t)=Cqp<0,\\
\operatorname{Var}_{[0,2\pi]}m_{\parallel}(\cdot,t)&=0<E_u(t).
\end{aligned}
\tag{376}
$$

**Proof.** The first two axes span the parallel tangent plane everywhere and its area radius is $\sqrt{\pi ab}$. Set $s=d=0$ in (372). Integration gives [mass independent of the leaf label](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L40). A constant function has zero variation. Equation (375) gives the strict inequality. Rules passing the tests exist for both [parallel](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L37) and [corrugated](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L28) leaves.

If the class in (85) includes the parallel planes, its infimum is zero by nonnegativity and the zero member. Coverage, continuity and the local experiments alone cannot select a strictly positive universal energy.

A specified sweep does admit a directional forecast. For any positive time $z$, recover $u$ by (367) and evolve the three scales and rates to that time. The resulting [variation agrees with pointwise experiments](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48). Decoding needs no initial energy.

---

### E.10　A shape estimate without differentiating an integral

Fix the corrugated sweep (368) for the rest of the analysis. Increasing tilt and decreasing rates enter the same total. Comparing these effects requires control of the growth of $\Delta$. We use algebra and order preservation of integration.

For $y,z\ge 0$ abbreviate $W_y=W(y,\xi)$. For every real $\ell$ use $(W_y-\ell W_z)^2\ge0$ to obtain

$$
\begin{aligned}
2\ell W_y&\le(\ell^2+1)W_z+(y-z)\frac{\cos^2\xi}{W_z},\\
F(y)^2&\le F(z)^2+(y-z)F(z)J(z).
\end{aligned}
\tag{377}
$$

For the second line, average first and choose $\ell=F(y)/F(z)$, using $F(z)\ge1$. Put $a_0=\sqrt{F(y)}$ and $b_0=\sqrt{F(z)}$. The nonnegative left side of the identity below converts this estimate into one for the mass factor.

$$
\begin{aligned}
(a_0-b_0)^2(3a_0^2+2a_0b_0+b_0^2)&=3a_0^4-4b_0a_0^3+b_0^4,\\
4b_0[A(y)-A(z)]&\le3[F(y)^2-F(z)^2].
\end{aligned}
\tag{378}
$$

Write $l(z)=3\sqrt{F(z)}J(z)/4$. Combining (377) with (378) gives a [supporting line](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L73). It follows that for $0<y\le z$,

$$
\begin{aligned}
A(y)-A(z)&\le(y-z)l(z),\\
\frac{A(z)}z&\le\frac{A(y)}y,\qquad
\frac{B(z)}z\le\frac{B(y)}y,\qquad
\frac{\Delta(z)}z\le\frac{\Delta(y)}y .
\end{aligned}
\tag{379}
$$

The first line holds for all nonnegative arguments. Exchange them to see that [the slope is nonincreasing](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L84). Use $y$ as the point of support and evaluate at zero and $z$ to get the bound for $A$. Finish with $B(z)/z=4l(z)/3$ and (374). All comparisons integrate continuous functions over a finite interval.

---

### E.11　Strict decay between proper times

**Theorem 101 (transport in a moving geometry).** For fixed $u>1$ and $G>0$, the total on corrugated tori decreases strictly throughout the positive time axis. Define

$$
\begin{aligned}
\delta&=2(r-p),\qquad d=(1+3r)/2,\qquad \beta=(1+3p)/2,\\
\gamma&=d-\delta=(1-r+4p)/2,\qquad C_*=\pi^{3/2}(-q)/G .
\end{aligned}
\tag{380}
$$

All these constants are positive. For any $0<s\le t$,

$$
\left(\frac{s}{t}\right)^d\le\frac{E_u(t)}{E_u(s)}
\le\left(\frac{s}{t}\right)^\gamma .
\tag{381}
$$

**Proof.** Here $s$ denotes the earlier time. Use $ab=t^{1-r}$ and $Y=t^\delta$ in (375) to obtain

$$
\begin{aligned}
t^d E_u(t)&=C_*\Delta(t^\delta),\\
t^\gamma E_u(t)&=C_*\frac{\Delta(t^\delta)}{t^\delta}.
\end{aligned}
\tag{382}
$$

By (374) and $0<p<r$, the first right-hand side is nondecreasing. By (379) the second is nonincreasing. [Combining the inequalities](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45) with positivity from (375) proves (381). For $s<t$ the upper bound is strictly below one. Hence [strict decrease](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57).

The argument assumes neither a time derivative of the total nor time-translation symmetry. Volume always grows in proportion to $t$, yet the power bounds use different principal directions. Equation (381) supplies no single volume redshift law.

---

### E.12　Exact early and late powers

**Theorem 102 (endpoint asymptotics).** Under the assumptions of Theorem 101 the leading terms satisfy

$$
\begin{aligned}
\lim_{t\downarrow0}t^\gamma E_u(t)&= C_*(4r-p)/8,\\
\lim_{t\to\infty}t^\beta E_u(t)&=2^{3/2}(-q)r/G.
\end{aligned}
\tag{383}
$$

**Proof.** First take $y\downarrow0$. Use $1\le W\le1+y$ and $J(0)=1/2$. With (379) applied at zero and at $y$ as points of support, this gives

$$
\begin{aligned}
1\le F(y)&\le1+y,\qquad \frac{1}{2(1+y)}\le J(y)\le\tfrac12,\\
l(y)\le A(y)/y&\le l(0)=\tfrac38,\qquad B(y)/y=\sqrt{F(y)}J(y).
\end{aligned}
\tag{384}
$$

The two ratios tend to $3/8,1/2$. Substitute into the second line of (382) for the strictly positive [early coefficient](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FirstPower.lean#L33).

Now let $z=t^{r-p}\to\infty$. Bound $W(z^2,\xi)$ between $z|\cos\xi|$ and the same expression plus one. Use $F(y)-1\le yJ(y)\le F(y)$ to conclude

$$
\begin{aligned}
\frac{F(z^2)}z,\ \frac{z^2J(z^2)}z&\longrightarrow
\langle|\cos\xi|\rangle=2/\pi,\\
\frac{A(z^2)}{z^{3/2}},\ \frac{B(z^2)}{z^{3/2}}&\longrightarrow (2/\pi)^{3/2}.
\end{aligned}
\tag{385}
$$

Since $t^d=t^\beta z^{3/2}$, use the first line of (382) for the [late coefficient](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/LastPower.lean#L56). Both limits use only positive times. The singular instant at zero lies outside the observation domain.

---

### E.13　Reading the time dependence

Take $u=2$, with principal powers $(3/7,-2/7,6/7)$. Equation (380) gives

$$
d=25/14,\qquad\gamma=13/14,\qquad\beta=8/7,\qquad
\frac{4r-p}{8}=\frac38 .
\tag{386}
$$

The endpoint rates of decay differ despite strictly linear growth in volume. Each curve on the right of Figure 30 decreases, but the ordering across histories can reverse. With $G=1$ the table samples three times.

| $u$ | $E_u(0.01)$ | $E_u(1)$ | $E_u(100)$ |
| --- | --- | --- | --- |
| 2 | 42.775847 | 0.51920540 | 0.00348872 |
| 10 | 0.61634419 | 0.20511381 | 0.01272803 |
| 1000 | 0.00280635 | 0.00233902 | 0.00028058 |

![Figure 30　Directional scales at left and the total for the same prescribed sweep on three histories at right. Both axes use base-ten logarithms. Dots mark the common unit slice.](figures/kasner-time.svg)

*Figure 30　Directional scales at left and the total for the same prescribed sweep on three histories at right. Both axes use base-ten logarithms. Dots mark the common unit slice.*

For each entry integrate (371) against the area element directly. Separately evaluate $F$ and $yJ$ by complete elliptic integrals of the first and second kinds and apply (375). The nine relative differences are below $10^{-34}$. This checks numerical agreement. The [proof of Theorem 101](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57) establishes strict decrease.

---

### E.14　Identical scalar data for all times

Let $\mathcal D_u$ contain the three scales at unit time, the entire volume and mean-rate histories and both ordinary zero-offset gains at every positive time and every independent probe length. The clock and preparations are fixed. The receiver lacks the individual length histories. The probe length encodes no evolving area radius.

**Theorem 103 (unbounded ratios).** All $\mathcal D_u$ coincide, and ratios of the positive corrugated totals at unit time are unbounded.

**Proof.** The first assertion follows from [equations (360), (361) and (365)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35). Write $A_1=A(1)$, $B_1=B(1)$, $H=\pi^{3/2}/G$ and $C_0=H(A_1+B_1)>0$. On the unit slice,

$$
\begin{aligned}
E_u(1)&=H\frac{u(u+1)}{N^2}\left[A_1+(u-1)B_1\right],\\
E_2(1)&=6C_0/49 .
\end{aligned}
\tag{387}
$$

Since $A_1\ge0$ and $B_1>0$, the bracket is smaller than $u(A_1+B_1)$. Also $u^3(u+1)<N^2$, so

$$
0<uE_u(1)<C_0,\qquad \frac{E_2(1)}{E_u(1)}>\frac{6u}{49} .
\tag{388}
$$

If an estimate $a$ guaranteed factor $M\ge1$ for every history, identical data would require

$$
E_2(1)\le Ma,\qquad a\le M E_u(1),\qquad E_2(1)\le M^2E_u(1).
\tag{389}
$$

Choose $u>49M^2/6$ to obtain a [contradiction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44). The ruler still identifies each history at the slice. Information is lost when the device transmits the pooled readings.

---

### E.15　Precision limits of nonlinear measurements

**Theorem 104 (finite precision).** The positive reference is exact. Allow absolute error $\varepsilon>0$ in each transmitted gain. For every $M\ge1$ two histories have unit totals in a ratio greater than $M^2$, yet both gains at all positive times and all nonnegative $L,\lambda$ fit a single record.

**Proof.** Write $D=-\Pi$. The parametrization and (366) yield

$$
0<D=\frac{u^2(u+1)^2}{N^3}<u^{-2},\qquad
0\le c_\lambda\le\tfrac83(1+b_\lambda).
\tag{390}
$$

Use $S_*=i/(1+b_\lambda)$ and $O_*=i-S_*$ as the comparison record. Put $Q_\lambda=b_\lambda-c_\lambda D\ge0$. Then

$$
0\le S_\lambda-S_*=O_*-O_\lambda
=\frac{i c_\lambda D}{(1+Q_\lambda)(1+b_\lambda)}
\le\frac{8i}{3u^2} .
\tag{391}
$$

First take $u$ large enough for the bound to fall below tolerance. Then use (388) to choose a still larger parameter giving the required ratio. A comparison record need only be admissible as noisy output. It need not be an exact solution in the sector. Thus [no fixed factor is guaranteed](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Precision.lean#L54).

![Figure 31　The ratio at left is unbounded. At right the gain gap in (391) is divided by the positive reference. The dashed bound covers all nonnegative settings. The left endpoint is a limit.](figures/kasner-precision.svg)

*Figure 31　The ratio at left is unbounded. At right the gain gap in (391) is divided by the positive reference. The dashed bound covers all nonnegative settings. The left endpoint is a limit.*

---

### E.16　From a determinant to absolute error

Relative error is hard to control near a vanishing total. Absolute error admits a uniform bound. Restrict attention to the corrugated sweep at $t=1$. Write the total as a linear combination of two nonnegative coordinates,

$$
\begin{aligned}
f&=-q\in(0,1/3),\quad D=f^2(1+f),\\
X&=f(1+f),\quad Z=f(r-p),\\
X^2&=D(1+f),\qquad Z^2=D(1-3f),\\
E_u(1)&=H[A_1(X-Z)/2+B_1 Z].
\end{aligned}
\tag{392}
$$

Equation (363) gives the second square identity and $3f<1$. Compare two histories with $f\ge g$. Primes denote quantities for contraction magnitude $g$. Then $\delta_D=D-D'\ge0$ and

$$
\begin{aligned}
\delta_D&=(f-g)[f^2+(f+g)(1+g)],\\
0&\le3D'(f-g)\le\delta_D .
\end{aligned}
\tag{393}
$$

The second line uses $3g^2\le f+g$. Subtracting the squared coordinates in (392) gives $\delta_D(1+f)+D'(f-g)$ and $\delta_D(1-3f)-3D'(f-g)$. Nonnegative numbers satisfy $|x-y|^2\le|x^2-y^2|$. Hence

$$
\begin{aligned}
|X-X'|&\le2\sqrt{\delta_D},\qquad |Z-Z'|\le\sqrt{\delta_D},\\
|E_u(1)-E_v(1)|&\le2C_0\sqrt{|D-D'|}.
\end{aligned}
\tag{394}
$$

For the last line substitute back into the total using $A_1\ge0$ and $B_1>0$. The [resulting constant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Absolute.lean#L24) is independent of the two history parameters. They need no compact prior interval.

---

### E.17　A bound using one fixed setting

**Theorem 105 (one-setting upper bound).** Given the positive reference $i$, $G>0$ and absolute tolerance $\varepsilon\ge0$, observe the symmetry gain at $t=L=\lambda=1$. There is an estimator using only this one possibly noisy value such that

$$
|\widehat E-E_u(1)|\le2C_0\sqrt{5\varepsilon/i}\qquad (u>1).
\tag{395}
$$

**Proof.** Denote the exact gain at this setting by $S_u$ and its denominator by $b_u$. Equation (366) and nonnegativity of the quadratic statistic give

$$
\begin{aligned}
S_u&=i/b_u,\quad b_u=9/5-4D/3,\quad 1\le b_u\le9/5,\\
i|D-D'|&=\tfrac34 b_u b_v|S_u-S_v|\le\tfrac{243}{100}|S_u-S_v|.
\end{aligned}
\tag{396}
$$

Given a reported value $z$, choose any label satisfying $|S_v-z|\le\varepsilon$ and return $E_v(1)$. Use any output for an empty set. The exact symmetry gains of the true and selected histories differ by at most $2\varepsilon$. Consequently

$$
i|D-D'|\le\tfrac{243}{50}\varepsilon\le5\varepsilon.
\tag{397}
$$

Equation (394) gives the [uniform bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37). The selector computes the model total for a compatible candidate without observing the true energy. Lean uses classical choice for existence. For numerical evaluation, intersect the reading interval with the allowed exact range, take a point in the intersection and solve (367) for its unique negative root.

**A concrete selector.** Intersect the closed error interval with the open range in (367). If they meet, take the midpoint of the infimum and supremum of the intersection. Neither excluded endpoint can be the sole common point. The midpoint is feasible even at zero tolerance. Bisection on the cubic in the second line of (367) retains the root and halves the bracket width at each step. See the [receiver](https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/readout.py) and Section E.29.

---

### E.18　An error floor for every estimator

**Theorem 106 (sharp worst-case rate).** In the error model of Theorem 104 take $0<4\varepsilon\le3i$. Even a deterministic estimator given both gains at every allowed setting has a true history and compatible record on which

$$
|\widehat E-E_u(1)|>\frac{HB_1}{72}\sqrt{\frac{\varepsilon}{3i}} .
\tag{398}
$$

**Proof.** For $u\ge2$ use $N\le3u^2$, $u-1\ge u/2$ and (387) to get

$$
\frac{HB_1}{18}\le u E_u(1)<C_0 .
\tag{399}
$$

Choose $u=\sqrt{3i/\varepsilon}\ge2$ and then $v>\max\{u,2C_0/E_u(1)\}$. Equation (391) gives error at most $8\varepsilon/9$ simultaneously for both histories, so the comparison record is compatible with both. Yet

$$
E_u(1)-E_v(1)>\frac{E_u(1)}2\ge\frac{HB_1}{36}\sqrt{\frac{\varepsilon}{3i}} .
\tag{400}
$$

A single input receives one output. At least one error reaches half this separation, proving the [lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47). With Theorem 105 this gives the sharp worst-case absolute rate $\sqrt{\varepsilon}$. The constants are not optimized. Errors may be arbitrarily correlated between settings. There is no independent random noise or averaging assumption.

The worst case allows the nonnegative settings of Section E.5 and the common known data. Sending raw rulers, disclosing surface areas or adding physical observations changes the estimation problem.

---

### E.19　From six entries to three numbers

The following pages excerpt Lean sources. Links give full declarations and selected dependency paths. Start with the [characteristic polynomial](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2596)). Here `i` is the history reference and `Input` contains three symmetry gains.

```lean
def report (K : Six ℝ) : Input :=
  (S P K 0,S P (shifted K) 0,S P (bend 1 (shear K)) 0)

def mean (i : ℝ) (a : Input) := (1+squared i a.1 - squared i a.2.1)/2
def normSq (i : ℝ) (a : Input) := 15/2*(squared i a.1 - mean i a ^ 2)
def cubic (i : ℝ) (a : Input) := (15*squared i a.2.2 - 2*normSq i a - 2*normSq i a^2)/12
def recover (i : ℝ) (a : Input) := poly (mean i a) (normSq i a) (cubic i a)
```

```lean
theorem characteristic (K : Six ℝ) (z : ℝ) :
    recover i (report P K) z = (z • (1 : Mat) - mat K).det := by
  obtain ⟨a,b,c⟩ := read_three P hi law K
  rw [recover,a,b,c,polynomial]
```

[Orthogonal invariance](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L47) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2607)) uses multiplication and transpose. Here is the statement of the [marked-plane example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2613)).

```lean
theorem orientation (s : ℝ) :
    report P (xFirst s) = report P (zFirst s) ∧
    sectional (xFirst s) = s^2 ∧ sectional (zFirst s) = 0 := by
```

Holding the plane fixed is part of the experiment. Rotating it with the tensor would change the comparison.

**Checking seven gains.** Take a positive reference and seven positive readings. Recover six signed projections by (250). Their mean square equals the squared distance inferred at zero offset exactly when one compatible tensor exists. For sufficiency use (244), then differences to reconstruct all six other distances. The separate proofs `seven_test` and `calibrated_hopf` connect this check to the calibration in (286).

---

### E.20　Field equations and observation of histories

The [vacuum equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Metric.lean#L45) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2620)) and [nonzero curvature](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Metric.lean#L63) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2626)) are separate checks. The first excerpt contracts three independent rates and derivatives.

```lean
theorem contract (A B C u v w : ℝ) :
    tensor A B C u v w =
      diag (-(u+v+w+A^2+B^2+C^2)) (u+(A+B+C)*A) (v+(A+B+C)*B) (w+(A+B+C)*C) := by
  funext i j
  cases i <;> cases j <;> simp [tensor,diag,R,diff,sum,gamma,bracket] <;> ring
```

The contracting rate fixes the label first. [Transfer between slices](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L57) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2631)) then treats any distinct pair of probability preparations.

```lean
theorem detects (t : Time) : Function.Injective (ruler t) := by
  intro u v h
  have e : (powers u).q = (powers v).q := (div_left_inj' t.property.ne').mp h
  apply separate
  apply Powers.det_injective
  rw [Powers.value,Powers.value,e]
```

```lean
theorem transfer (s t : Time) (h : p ≠ q) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (apparatus.instrument p q t).I = saved p q s ∧
    ∀ K c, Axes.S (apparatus.instrument p q t) K c +
      Axes.O (apparatus.instrument p q t) K c = saved p q s := by
  have eq := apparatus.equal p q s 0 0 t
  exact ⟨apparatus.determines t,apparatus.positive p q s 0 0 h,
    (Axes.formula _ 0 0).2.2.symm.trans (eq 0 0),eq⟩
```

The last universal quantifier ranges over all tensors and offsets. No sweep total enters this step.

---

### E.21　Changing one input

The [moment formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Moments.lean#L58) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2643)) multiplies the determinant by one explicit coefficient. At the ordinary setting it vanishes.

```lean
def baseTerm (l x : ℝ) := x^2*(1+l*x)^2/5
def response (l x : ℝ) := 4*l*x^3*(3+2*l*x)/15

theorem moment (l x : ℝ) :
    square (read (P.probe l x)) = baseTerm l x + response l x * P.det := by
  rw [probe,cost3,P.first,P.second,baseTerm,response]
  ring
```

Function equality in the [coincident data](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2652)) covers all positive times.

```lean
theorem blind (h : p ≠ q) (u v : Sector) :
    signal p q 0 u = signal p q 0 v := by
  funext t R
  rw [(record p q t t h 0 u R).1,(record p q t t h 0 v R).1]
  simp [response]
```

With a positive setting and saved reference, [uniqueness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L57) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2661)) ranges over the entire marked family.

```lean
theorem single (s t : Time) (h : p ≠ q) {l R : ℝ} (hl : 0 < l) (hr : 0 < R)
    (u : Sector) :
    ∃! v : Sector, (powers v).det =
      invariant l (R/(t:ℝ)) (saved p q s) (signal p q l u t R).1 := by
  rw [decoded p q s t h hl hr]
  exact ⟨u,rfl,fun _ hv => separate (Powers.det_injective hv)⟩
```

Here `l` denotes the nonlinear coefficient and `R` the independent probe length.

**Starting with a reported value.** In `admissible` and `from_reading` the raw symmetry gain lies in a prescribed interval. A unique history, exact decoding and calibrated forecasts at all positive times follow. Take both earlier gains equal to 1/4 and set the measurement time, probe length, nonlinear coefficient and gravitational constant to one. The value 1715/5694 gives parameter 2. The proof `forecast_example` identifies the forecast at time 3.

---

### E.22　Surface geometry and local experiments

[Unique coverage](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L49) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2684)) is checked on a lift over one closed interval. The first fragment gives periodicity and the coverage statement.

```lean
theorem periodic (x v : ℝ) :
    lift x (v+2*π) = lift x v+2*π ∧ lift (x+2*π) v = lift x v := by
  simp [lift,h]
  ring

theorem covers (x : ℝ) :
    ∀ z ∈ Icc 0 (2*π), ∃! v, v ∈ Icc 0 (2*π) ∧ lift x v = z := by
```

The [area element](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L32) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2689)) follows from the metric of a graph.

```lean
theorem metric {a : ℝ} (ha : 0 < a) (c v x : ℝ) :
    a^2 + (c * Graph.slope x v)^2 = (a*W (levelAt a c v) x)^2 := by
  rw [mul_pow a,Leaf.square (ynn a c v),← tilt_sq,tilt]
  field_simp
```

The [spacetime section](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L51) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2694)) uses frame curvature. [Independent calibration](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L64) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2697)) recovers the same quantity from local tests.

```lean
def evaluate (P : Powers) (t R s d : ℝ) (L : Rule) :=
  let A := R • form (H P t s) (rate P.q t) 0
  let B := R • form d 0 0
  L 0 (A+B) (A-B)

theorem calibrated {G R : ℝ} {L : Rule} (h : Tests G R L) (P : Powers) (t s d : ℝ) :
    evaluate P t R s d L = R^3/(2*G) * curv P t s := by
  rw [evaluate,h.resolve,determinant,determinant,curv]
  ring
```

The tangent frame is orthonormal. Matrix `B` has zero determinant.

---

### E.23　Area averages and variation

The [mass profile](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L42) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2703)) retains the area weight. The rule may vary from point to point if it passes the independent tests.

```lean
def measured (P : Powers) (t a b c : ℝ) (d : ℝ → ℝ → ℝ) (L : ℝ → ℝ → Rule) (v : ℝ) :=
  let y := levelAt a c v
  avg (fun x => W y x * evaluate P t (radius a b y) (tilt a c v x) (d v x) (L v x)) / F y

def Tested (G a b c : ℝ) (L : ℝ → ℝ → Rule) : Prop :=
  ∀ v x, Tests G (radius a b (levelAt a c v)) (L v x)
```

The [full variation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Shape.lean#L77) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2712)) starts from the three actual endpoint values, splitting before addition.

```lean
theorem variation (hc : 0 < C) (hy : 0 ≤ y) :
    total (profile P C y) (Icc 0 (2*π)) = ENNReal.ofReal (2*C*(-P.q)*change P y) := by
  have h : π ≤ 2*π := by linarith only [pi_pos]
  obtain ⟨h₁,h₂,h₃⟩ := endpoint P C y
```

The [total reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L58) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2725)) includes strict positivity of a real expression. The type `ENNReal` permits infinite totals in general.

```lean
theorem reading (ht : 0 < t) (hg : 0 < G) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (test : Tested G a b c L) :
    total (measured P t a b c d L) (Icc 0 (2*π)) = ENNReal.ofReal (law P G t a b c) ∧
    0 < law P G t a b c := by
  have h : 0 < unitFactor G t a b := by unfold unitFactor; positivity
  have e : 0 < amp a c := by unfold amp; positivity
  rw [entire P d t test]
  exact ⟨variation P h e.le,mul_pos (mul_pos (mul_pos two_pos h)
    (neg_pos.mpr P.neg)) (gain_pos P e)⟩
```

---

### E.24　A comparison of sweeps

Fix the parallel tori in the same solution. Each spatial second fundamental form vanishes, and the area radius is independent of the leaf label.

```lean
def mass (L : ℝ → ℝ → Rule) (v : ℝ) :=
  Leaf.avg (fun x => Surface.evaluate P t (rad P t) 0 0 (L v x))

def tested (G : ℝ) (L : ℝ → ℝ → Rule) := ∀ v x, Tests G (rad P t) (L v x)
```

The [comparison theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L57) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2868)) addresses both initial mass and total variation. The first equality identifies every parallel mass with the start of the corrugated sweep. The second clause gives the strict inequality.

```lean
theorem distinct {G : ℝ} (hg : 0 < G) (ht : 0 < t) (d : ℝ → ℝ → ℝ)
    {L F : ℝ → ℝ → Rule} (a : P.check G t L) (b : tested P t G F) :
    mass P t F = (fun _ => P.sweep t d L 0) ∧
    total (mass P t F) (Icc 0 (2*π)) < total (P.sweep t d L) (Icc 0 (2*π)) := by
  obtain ⟨e,h⟩ := P.measurement hg ht d a
  constructor
  · funext v
    rw [profile P t b,Powers.sweep,entire P d t a,(endpoint P _ _).1]
  · rw [zero P t b,e]
    exact ENNReal.ofReal_pos.mpr h
```

Both families of calibration rules use the same gravitational constant. Leaves of different areas require different radius inputs. Existence follows from the constructions for [parallel leaves](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L37) and [general graph leaves](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L28).

---

### E.25　Monotonicity after normalization

The [supporting inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L73) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2733)) first multiplies by a positive factor and then uses (377).

```lean
theorem tangent (hy : 0 ≤ y) (hz : 0 ≤ z) :
    A y-A z ≤ (y-z)*slope z := by
  apply le_of_mul_le_mul_left _ (show 0 < 4*√(F z) from
    mul_pos (by norm_num) (sqrt_pos_of_pos (fpos hz)))
  apply (power hy hz).trans
  rw [slope]
  have e := support hy hz
```

The [two-time comparison](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2741)) fixes the same positive gravitational constant. The earlier time is positive.

```lean
theorem bound :
    (s/t)^P.exponent ≤ P.energy G t/P.energy G s ∧
    P.energy G t/P.energy G s ≤ (s/t)^P.decay := by
```

[Strict decrease](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2753)) needs the upper comparison, positivity and a strictly positive exponent.

```lean
theorem decreasing : StrictAntiOn (P.energy G) (Ioi 0) := by
  intro a ha b hb hab
  have e := P.upper hg ha hab.le
  have v := mul_lt_mul_of_pos_left
    (Real.rpow_lt_rpow (le_of_lt ha) hab P.decay_pos) (P.positive_energy hg hb)
  exact lt_of_mul_lt_mul_right (v.trans_le e) (Real.rpow_pos_of_pos ha _).le
```

The first two fragments are excerpts. The last gives the full local proof.

---

### E.26　Two different limiting normalizations

The [early limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FirstPower.lean#L33) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2761)) approaches zero from the right. First take a limit of the area ratio, then substitute the squared tilt amplitude.

```lean
theorem early_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) := by
  apply ((P.near.comp P.small_angle).const_mul (P.factor G)).congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  dsimp only [Function.comp_def]
  rw [← mul_div_assoc,← P.times G hx,mul_div_cancel_right₀ _ (P.tilt_pos hx).ne']
```

The [late limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/LastPower.lean#L56) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2771)) holds along the whole positive time axis at infinity, beyond any particular sampling sequence.

```lean
theorem late_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) := by
  rw [← P.coefficient]
  apply ((P.far.comp P.aspect_limit).const_mul (P.factor G)).congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
  have h := P.aspect_pos ht
  obtain ⟨hy,hf⟩ := P.law_factor ht
  dsimp only [Function.comp_def]
  rw [hy,← mul_div_assoc,← P.formula _ ht,hf,← mul_assoc,
    mul_div_cancel_right₀ _ (mul_pos (sqrt_pos_of_pos h) h).ne']
```

The term `factor` includes the calibration constant. Nonvanishing of the limits uses a positive gravitational constant.

---

### E.27　Equal records and arbitrary estimators

In the [all-times example](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2780)), `data` combines the unit-slice scales with three functions of time.

```lean
def data (u : Sector) : Observations :=
  ((powers u).sizes 1, volume (powers u), expansion (powers u), signal p q 0 u)

theorem coincide (h : p ≠ q) (u v : Sector) : data p q u = data p q v := by
  have a (P : Powers) : volume P = fun t : Time => (t:ℝ) := by
    funext t
    exact P.volume t.property
  have b (P : Powers) : expansion P = fun (t : Time) R => R/(t:ℝ)/3 := by
    funext t R
    exact (P.ordinary _).1
  rw [data,data,Powers.unit,Powers.unit,a,a,b,b,blind p q h u v]
```

The [factor obstruction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2792)) allows arbitrary real-valued functions, even discontinuous ones.

```lean
theorem no_factor (h : p ≠ q) {G M : ℝ} (hg : 0 < G) (hm : 0 < M)
    (f : Observations → ℝ) :
    ∃ u : Sector, (powers u).energy G 1 > M * f (data p q u) ∨
      f (data p q u) > M * (powers u).energy G 1 := by
  obtain ⟨u,he⟩ := unbounded hg (M^2)
  by_contra! hv
  have hi := (hv ref).1
  have lo := (hv u).2
  rw [coincide p q h ref u] at hi
  linarith only [he,hi,mul_le_mul_of_nonneg_left lo hm.le]
```

Transmitting the directional length histories separately would break the equality.

---

### E.28　One noisy record for all settings

The [uniform bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Uniform.lean#L50) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2801)) is stated for nonnegative settings with no upper cutoff on the probe length.

```lean
theorem uniform {l x i : ℝ} (hl : 0 ≤ l) (hx : 0 ≤ x) (hi : 0 < i) :
    let d := baseTerm l x + response l x * (powers u).det
    0 ≤ i/(1+d) - (baseline i l x).1 ∧
    (i/(1+d) - (baseline i l x).1) * (u:ℝ)^2 ≤ 8*i/3 := by
```

Here `fits` checks both gains with a reference from the same earlier experiment.

```lean
def fits (ε : ℝ) (u : Sector) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := baseline (saved p q s) l (R/(t:ℝ))
    |a.1-b.1| < ε ∧ |a.2-b.2| < ε
```

[Indistinguishability](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Precision.lean#L54) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2808)) includes a disjunction that holds for every proposed estimate.

```lean
theorem indistinguishable {ε G M : ℝ} (he : 0 < ε) (hg : 0 < G) (hm : 0 < M) :
    ∃ u v : Sector, fits p q s ε u ∧ fits p q s ε v ∧
      M^2*(powers v).energy G 1 < (powers u).energy G 1 ∧
      ∀ a : ℝ, (powers u).energy G 1 > M*a ∨ a > M*(powers v).energy G 1 := by
```

A limiting output serves as the record. Both true parameters in the example lie strictly inside the open sector.

---

### E.29　From controlled coordinates to an estimator

The [two-coordinate bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Modulus.lean#L79) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2818)) first control the squares and use nonnegativity. Here is the statement.

```lean
theorem controls :
    |X P-X Q| ≤ 2 * √|D P-D Q| ∧ |Z P-Z Q| ≤ √|D P-D Q| := by
```

The selector reads one entry. For a given tolerance it picks any compatible parameter.

```lean
def chooseAt (ε G z : ℝ) : ℝ :=
  open Classical in
  if e : ∃ v, |sample p q v-z| ≤ ε then (powers e.choose).energy G 1 else 0

def estimate (ε G : ℝ) (Y : Readings) := chooseAt p q ε G (Y ⟨1,by norm_num⟩ 1 1).1
```

The [absolute error bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2826)) uses the true parameter to prove that the feasible set is nonempty. That parameter is absent from the selector inputs.

```lean
theorem upper {G ε : ℝ} (hg : 0 < G) (u : Sector) (Y : Readings)
    (ok : consistent p q ε u Y) :
    |(powers u).energy G 1-estimate p q ε G Y| ≤ 2*common G*√(5*ε/saved p q s) := by
  let z := (Y ⟨1,by norm_num⟩ 1 1).1
  have hu : |sample p q u-z| ≤ ε := (ok ⟨1,by norm_num⟩ 1 one_pos.le 1 one_pos.le).1
  have ex : ∃ v, |sample p q v-z| ≤ ε := ⟨u,hu⟩
  change |(powers u).energy G 1-chooseAt p q ε G z| ≤ _
  rw [chooseAt,dif_pos ex]
  exact diameter p q s h hg u _ z hu ex.choose_spec
```

**Noisy input.** The theorem `midpoint_guarantee` proves (395) for the explicit midpoint in E.17. The theorem `bisection` encloses the real root. The program rejects intervals touching only an excluded endpoint. It then evaluates square roots, powers and integrals numerically. Equation (395) excludes these implementation errors.

---

### E.30　A single record gives a universal lower bound

The predicate `consistent` tests all times, every nonnegative setting and both gains. The error bound can be attained.

```lean
def consistent (ε : ℝ) (u : Sector) (Y : Readings) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := Y t l R
    |a.1-b.1| ≤ ε ∧ |a.2-b.2| ≤ ε
```

In the [worst-case lower bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2837)), the estimator `a` receives the entire record. Giving it the same record twice yields the contradiction.

```lean
theorem unavoidable {G ε : ℝ} (hg : 0 < G) (he : 0 < ε)
    (small : 4*ε ≤ 3*saved p q s) (a : Readings → ℝ) :
    ∃ u Y, consistent p q ε u Y ∧
      floorFactor G / 4 * √(ε/(3*saved p q s)) < |(powers u).energy G 1-a Y| := by
  obtain ⟨u,v,hu,hv,gap⟩ := separation p q s h he hg small
  let Y : Readings := fun t l R => baseline (saved p q s) l (R/(t:ℝ))
  have swap (z : Sector) (e : fits p q s ε z) : consistent p q ε z Y := by
    intro t l hl R hr
    exact ⟨(e t l hl R hr).1.le,(e t l hl R hr).2.le⟩
  by_contra! bad
  have a₁ := (abs_le.mp (bad u Y (swap u hu))).2
  have a₂ := (abs_le.mp (bad v Y (swap v hv))).1
  linarith only [gap,a₁,a₂]
```

The lemma `separation` supplies strictly separated totals. The last step uses the impossibility of one real number approximating two sufficiently distant values.

---

### E.31　From a time slice to a calibrated total

The [calibrated forecast](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2671)) identifies the candidate total with measured variation. Here is the [combined theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Conclusion.lean#L26) ([20 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2846)) for any distinct pair of probability preparations and positive proper times.

```lean
theorem full (s t : Time) (h : p ≠ q) {l R G : ℝ} (hl : 0 < l) (hr : 0 < R) (hg : 0 < G)
    (u : Sector) :
    let P := powers u
    let i := saved p q s
    let a := (signal p q l u t R).1
    (∀ z : Time, P.ric z = 0 ∧ (∀ μ ν : Measure Sector,
      μ.map (ruler z) = ν.map (ruler z) → μ = ν) ∧
      ∀ K c, Axes.S (apparatus.instrument p q z) K c +
        Axes.O (apparatus.instrument p q z) K c = i) ∧
    0 < i ∧ recover t l R i a = some u ∧
    (∀ z : Time, ∀ d L, P.check G z L →
      (predict t l R i a G z).map ENNReal.ofReal =
        some (total (P.sweep z d L) (Icc 0 (2*π)))) ∧
    StrictAntiOn (P.energy G) (Ioi 0) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) :=
  ⟨fun z => ⟨(powers u).vacuum z.property,(transfer p q s z h).1,
    (transfer p q s z h).2.2.2⟩,(transfer p q s s h).2.1,
    exact_reading p q s t h hl hr u,
    fun z d _ test => calibrated_forecast p q s t h hl hr u hg z.property d test,
    (powers u).decreasing hg,(powers u).early_limit G,(powers u).late_limit G⟩
```

The vacuum equations here are frame components. Section E.22 checks coverage and local curvature separately.

**Separate receiver check.** After building the library, run the command below in `verification`. The [additional record](https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/READOUT.txt) covers axiom checks for 20 Lean proofs outside the library and 10 program tests. These are separate from Appendix C. Tests include a static Hopf example and all nine values on p. 265.

```sh
python check_readout.py --lean
```

---

## Appendix F　Nonlinear gains and gravitational totals

### F.1　How many totals can one space carry?

In Appendix E two families of surfaces each cover the same vacuum torus once. The ratio of the mass variations has no upper bound. Each sweep changes the very surfaces being measured. We now fix what is measured at a spatial point before the observer chooses a route. We also test the resulting total against independent standards of gravitational mass.

**Findings.** Dependence on the sweep can be removed on a specified slice. Even positive local instruments can share an isotropic standard and disagree elsewhere. In a closed round universe no nonnegative additive assignment matches spherical mass on all small balls and hemispheres. We compute the exact error of the best approximation.

**Two independent tests.** Can observations on a single slice distinguish preparations of entire histories? What energy does one calibration assign to different geometries? The questions meet at the receiver.

$$
i=S_r+O_r>0,\qquad d_t=\frac{i}{S_t}-1 .
\tag{401}
$$

If the gain sum changes, (401) folds reference drift into the geometric signal. If the energy standard changes daily, a constant sum cannot secure a constant reading even for fixed geometry. The [combined theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53) lists the conditions for each step. Throughout this appendix static means that the same spatial markings keep their lengths in every direction.

**Reading guide.** For identification of histories start with F.5–17. Volume surveys and calibration are in F.18–27, directional scales in F.28–38 and quantum instruments in F.39–52. Sections F.53–79 compare standards on stars and closed universes. F.80–93 give the full argument with matter and gravity and an exact solution. F.94–95 summarize falsifiability. The Lean guide begins at F.96.

**Two spheres.** For two exterior readings at once (F.87), plot radius to the sixth power divided by symmetry gain against that power. The inverse slope gives the current sum. Intercept over slope gives a known multiple of squared mass.

[Derivation and bounds](https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TWO-SPHERE.en.md) · [Offline plot](https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/two-sphere.html) · [Receiver](https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/two_sphere.py) · [Lean proofs](https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TwoSphere.lean) · [Run log](https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TWO-SPHERE.txt)

---

### F.2　From directional lengths to sectional curvature

Set the speed of light to one and use numerical readings in a fixed length unit. Rates, curvatures and energy densities have units of inverse length, inverse length squared and $1/(G L_0^2)$, respectively, where $L_0$ denotes the length unit. Transport the markings normally to remove coordinate drift. With positive lapse $N$, select the six unit axes (242) in the spatial metric $h$ at the instant of measurement. Freeze each marked vector at that instant for the derivative.

$$
H=\frac{1}{2N}\partial_t h,\qquad
d_j^\top H d_j=\frac{1}{N}\partial_t\log\ell_{d_j},\quad
\ell_d^2=h(d,d).
\tag{402}
$$

Let $C$ be the intrinsic three-dimensional curvature operator, indexed by plane normals using spatial duality. The sectional curvature of the plane with unit normal $n$ is $n^\top Cn$. It requires length data across a spatial neighbourhood. Six rods at one point supply the [whole rate tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rulers.lean#L52). They alone cannot give $C$.

$$
\begin{aligned}
B&=C+\operatorname{cof}H,\qquad n=x\times y,\\
n^\top Bn&=n^\top Cn+H(x,x)H(y,y)-H(x,y)^2 .
\end{aligned}
\tag{403}
$$

Expanding the determinant gives the [second identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L22). For orthonormal $x,y$ the Gauss equation identifies it with spacetime sectional curvature in the spatial plane, with round spheres positive. Both terms [transform by the same conjugation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L82). Their relative orientation survives.

### F.3　Using nonlinearity in two separate experiments

Distinguish two equally likely preparations $p,q$ with a self-adjoint predictor $A$. Write $L(A)=(p(A)-q(A))/2$ and $Q(A)=(p(A^2)+q(A^2))/2$ for signal and cost. The full benchmark $I=\tfrac12\sup_A(2L(A)-Q(A))$ measures the distinguishability of this pair in units of the loss without prediction.

$$
x_j=3d_j^\top(\operatorname{cof}H)d_j,\qquad
D_c=\tfrac16\sum_j(x_j-c_j)^2 .
\tag{404}
$$

Use the shared template and residual experiments (55), drawing the direction uniformly after choosing the predictors. Multiply the control by $x_j-c_j$. Define symmetry information $S$ as the optimal gain on a common template and order information $O$ as the least residual optimal gain after template fitting. They have the same loss unit.

**Theorem 107 (Nonlinear decomposition).** For any real symmetric $H$ and six offsets $c$, including zero control cost, the gains satisfy

$$
S=\frac{I}{1+D_c},\qquad O=\frac{D_c I}{1+D_c},\qquad S+O=I .
\tag{405}
$$

**Proof.** The averaged control cost is $D_c Q(A)$. Substitute $3\operatorname{cof}H$ in (248) to obtain the [claim](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32). Symmetry refers to exchange of the signal and rescaled control. Order depends on the chosen comparison. The single-trial split says nothing about equality of $I$ at different times.

---

### F.4　Two shifts resolve sign and rank ambiguities

**Theorem 108 (Recovery of directional rates).** Replace $H$ by $H+aI_3$ before taking cofactors. For any one $a$, two distinct tensors can give identical gains of both kinds for every subsequent offset. With $a=0,1$ and a known positive reference, seven symmetry readings per shift suffice to recover all labelled entries.

$$
\operatorname{cof}(H+aI_3)=\operatorname{cof}H+
a\big((\operatorname{tr}H)I_3-H\big)+a^2 I_3 .
\tag{406}
$$

**Proof.** [Expand](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L22) each minor. A single group is invariant under $H\mapsto-H-2aI_3$. Any nonzero off-diagonal entry yields [distinct inputs](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L48). Without a shift every minor of a rank-one rate vanishes as well.

For each group take $c$ equal to zero and to each coordinate vector in turn. Decode squared distances with (401). Recover all six responses from $6(D_0-D_{e_j})=2x_j-1$. Apply (244) and divide by three to get the [cofactor matrix](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L66). Subtraction gives

$$
\begin{aligned}
D&=\operatorname{cof}(H+I_3)-\operatorname{cof}H-I_3,\\
H&=\tfrac12(\operatorname{tr}D)I_3-D .
\end{aligned}
\tag{407}
$$

This [recovery](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73) needs neither an energy standard nor invertibility. The instrument shifts the raw data internally.

### F.5　Isolation and perturbations at one time

A space without boundary rules out injection through a boundary. How fast nearby internal states separate is a further question. Take the full phase variable $x$ in a real normed space with a physically fixed normalization. Both the constraint set $D_t$ and the law may depend explicitly on the clock.

$$
\begin{aligned}
\dot x&=F(t,x)+p(t),\quad x(t)\in D_t,\qquad \ell_n=2^{-n},\\
\|a-b\|&<\ell_n\ \Longrightarrow\
\|F(t,a)-F(t,b)\|\le w_n\ell_n,\quad a,b\in D_t .
\end{aligned}
\tag{408}
$$

Isolation sets $p=0$. We propose a separate response condition. On each compact time interval use a common positive nondecreasing sequence $w_n$ satisfying (408) and the following test. The index $n$ describes the resolution of the same phase variable. Finer tests may allow larger slopes. Each comparison involves instantaneous inputs and outputs.

$$
\Delta_n=\frac{1}{4w_n},\qquad \sum_{n\ge0}\Delta_n=\infty .
\tag{409}
$$

**Theorem 109 (Identification in both time directions).** Under these conditions two isolated solutions agreeing at one time agree throughout the common interval. Equal prescribed inputs suffice as well. The [response test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tubular.lean#L28) need only hold at admissible phase points.

Constant $w_n$ covers uniformly Lipschitz laws. One may also take $w_n=n+1$. This is a discrete version of Osgood's uniqueness principle [47]. Any resolution can falsify a proposed bound. A finite run of successes cannot certify the infinite condition.

---

### F.6　From an error interval to an entire history

**Proof of Theorem 109.** The inputs cancel in the difference $z$ of two solutions. Suppose its norm at $s$ is at most $\ell_{n+2}$. Until the first contact with $\ell_{n+1}$ the derivative bound at level $n$ applies. The vector mean value inequality gives

$$
\ell_{n+1}-\ell_{n+2}\le |t-s|\,w_n\ell_n
\quad\Longrightarrow\quad |t-s|\ge\Delta_n .
\tag{410}
$$

The first-contact argument includes the endpoint of equality. Applying it from fine to coarse gives a [finite-resolution guarantee](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L80) for every $m\ge0$.

$$
\|z(s)\|\le\ell_{n+m+1},\quad |t-s|\le\sum_{k=n}^{n+m-1}\Delta_k
\quad\Longrightarrow\quad \|z(t)\|\le\ell_{n+1} .
\tag{411}
$$

For zero initial error, fix $n$ and choose $m$ sufficiently large. Then let $n$ tend to infinity. [Separation is impossible at any finite time](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L93). The proof uses only the absolute time difference.

**From trajectories to preparations.** Identify histories when all phase values agree, removing pure gauge labels first. The slice map is injective. For a standard Borel history space and a measurable slice map into a countably separated space, the inverse on the image is measurable. Equal slice laws therefore imply [equal history laws](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L70). A comparison of two instants along one trajectory alone would miss this statistical assertion.

### F.7　How sharp is the divergence test?

**Theorem 110 (Exact threshold for continuous scalar laws).** Suppose also that $w_n\ell_n$ is nonincreasing. Every continuous real scalar law passing (408) has uniqueness from one point at zero input if and only if (409) holds. The test covers all real inputs on the whole time axis and permits explicit clock dependence.

**Proof.** Sufficiency follows from Theorem 109. For a convergent series, construct a solution departing from zero with disjoint pulses. Set

$$
v_n=\min\{w_n/2,(3/2)^n\},\qquad
T_n=2\sum_{j\ge n}1/v_j .
\tag{412}
$$

On $[T_{n+1},T_n]$ use normalized time $u$ to set $P_n=3u^2-2u^3$, extending by zero before and one after. Write $[z]_0^1$ for clipping to the unit interval.

$$
x(t)=\sum_n\ell_n P_n(t),\qquad
F(t,y)=\sum_n\ell_n P'_n(t)[y/\ell_{n+1}]_0^1 .
\tag{413}
$$

The derivative terms are bounded by $(3/4)^n$, permitting termwise differentiation. During pulse $j$ the finer pulses already give $x\ge\ell_{j+1}$. Thus $x$ and zero both solve the law. At resolution $n$ if $j\ge n$ use the amplitude bound $w_j\ell_j/2$ and the slope bound $w_j$ otherwise. Both imply (408). The solutions agree in the past and differ by at least one at $T_0$, [proving necessity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sharp.lean#L76).

---

### F.8　How one slice generates noncommuting fields

Take a unital $C^*$ algebra $\mathcal A$ of history observables. The accessible slice algebra enters through a unital star homomorphism $j_s$. Bounded real-linear maps $u_i$ read fields in the history algebra. Each slice can approximate its current fields. The fields at all times jointly generate the history algebra. Thus

$$
u_i(x_s)\in U_s=\overline{\operatorname{ran}j_s},\qquad
\overline{\operatorname{alg}^*_{\mathbb R}}\{u_i(x_t):i,t\}=\mathcal A .
\tag{414}
$$

For every closed unital real star subalgebra $U$ and substituted input $y$, if its fields lie in $U$ then so do the fields of the internal force. Sums, products, adjoints and norm limits with real coefficients meet this test. Require (408) on all substituted inputs.

**Theorem 111 (Identification of quantum histories).** With (409) and zero external input, $U_s=\mathcal A$. Every slice identifies all history states and preserves the gain sum of each pair.

**Proof.** Set $W=\bigcap_i u_i^{-1}(U_s)$, a closed real subspace. If the distance from $x$ to it is less than $\ell_n$, choose a point in it meeting the same strict bound. The internal force test and (408) give

$$
\left\|\frac{d}{dt}(x_t+W)\right\|\le w_n\ell_n .
\tag{415}
$$

By (411) the quotient trajectory stays zero. All fields at every time lie in $U_s$. Now (414) gives [density](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L119). Continuity and Theorem 35 yield [conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138).

### F.9　One matter theory on a space without boundary

Theorem 110 involved no gravity. We now test the Einstein equations on a spatially flat three-torus. Use $8\pi G=1$ and proper time $t$ with metric $-dt^2+a(t)^2\sum_i dx_i^2$, all three spatial coordinates periodic. The sole matter is a homogeneous canonical scalar. Define a fixed potential using an auxiliary function [30], with dimensionless logarithm arguments.

$$
\begin{aligned}
L_n(x)&=x(-\log|x|)^n\quad(x\ne0),\qquad L_n(0)=0,\\
f(x)&=-6-\tfrac18 x(2L_2(x)+2L_1(x)+x),\\
V(x)&=3f(x)^2-\tfrac12 L_2(x)^2 .
\end{aligned}
\tag{416}
$$

**Theorem 112 (Regularity and the dominant energy condition).** On the entire real line $V$ is continuously differentiable and $V\ge f^2$. For every field value and velocity,

$$
|P|=\left| y^2/2-V(x)\right|\le y^2/2+V(x)=\rho .
\tag{417}
$$

**Proof.** $L_n$ is continuous at zero, and $(xL_n)'=2L_n-nL_{n-1}$ for positive integer orders, even at zero. Thus $f'=-L_2/2$ and $V'=-3fL_2-L_4+2L_3$ is continuous. For $r=|x|\le1$ we have $r\log^2 r\le2$ by continuous extension. For $r\ge1$ use $\log r\le r-1$ and $2\log^2r-2\log r+1\ge\log^2r$, splitting at four to get $|L_2|\le-2f$. Substitution gives the [potential bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Potential.lean#L84) and (417).

---

### F.10　Smooth solutions with a common past

**Theorem 113 (Nonunique continuation in a closed Einstein–scalar system).** For any $b\ge0$ the following formulas give smooth solutions of the same field equations at every finite proper time. Different values of $b$ can share an entire past. The parameter labels solutions and never enters the law.

$$
\begin{aligned}
\phi_b(t)&=\begin{cases}0&t\le b,\\ \exp[-1/(t-b)]&t>b,\end{cases}\\
h_b&=f(\phi_b),\qquad
a_b(t)=\exp\!\left(\int_0^t h_b(s)\,ds\right).
\end{aligned}
\tag{418}
$$

**Proof.** After release $L_n(\phi_b)=\phi_b/(t-b)^n$. All these functions [extend smoothly by zero](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FlatGate.lean#L24) at release. The rate and scale are therefore smooth too. Suppress the subscript. Direct differentiation yields $y=\dot\phi=L_2(\phi)$ and $\dot y=L_4(\phi)-2L_3(\phi)$. Hence

$$
\begin{aligned}
3h^2&=y^2/2+V(\phi),\quad \dot h=-y^2/2,\\
\dot a&=ha,\qquad \dot y=-3hy-V'(\phi).
\end{aligned}
\tag{419}
$$

These are the [flat homogeneous reduced equations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Release.lean#L79). Homogeneity gives the momentum constraint. The force $V'$ fails to be Lipschitz near zero since the leading term of $V'(x)/x$ is $-\log^4|x|$. Smoothness of the solutions does not cure this property of the force. Geodesic completeness is not claimed. There is no conflict with Cauchy uniqueness for regular matter [27].

### F.11　Even all past derivatives can miss a branch

Let $\mathcal R_b(s)$ contain at all times through $s$ all derivatives of $a_b,h_b,\phi_b,\dot\phi_b$, including order zero. Compare $0\le b<c$. At $t\le b$ both solutions have $a=e^{-6t}$ and vanishing field and velocity. Derivatives agree on the open past and extend to the endpoint by continuity.

$$
\mathcal R_b(b)=\mathcal R_c(b),\quad
h_b(c)<h_c(c)=-6,\quad 3h_b(c)^2>108 .
\tag{420}
$$

**Theorem 114 (Faithful discrimination versus universal conservation).** Suppose the sum of two information scores on such records vanishes for identical records and is positive for distinct ones. It cannot be constant for this pair of isolated histories. For point preparations in (405) every nonlinear setting gives

$$
(S+O)_b=0,\qquad (S+O)_c=\tfrac12 .
\tag{421}
$$

**Proof.** At $c$ the earlier branch has positive field, giving (420) by (416). Thus [any faithful sum changes](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46). Two different points can be separated perfectly with signs, yielding (421). Both branches obey (417) and the constraint. By contraposition of Theorem 109, even on admissible data (408) [cannot coexist with (409)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Phase.lean#L39).

This rules out a universal inference from accessible records alone. Adding a future branch label to the present state changes the physical input.

---

### F.12　Testing quantum isolation at the output ports

For general quantum channels statistical identification and preservation of optimal gains are different requirements. We give a second criterion, necessary and sufficient in its model, without a differential equation. It uses outgoing intensities and interference. Its physical premise is a complete model of the joint output [9,45,46,48].

Let $E,Z$ be complex Hilbert spaces. An isometry $V:E\to Z$ gives the joint evolution and $\sigma$ represents bounded system operators on $Z$ by a unital star homomorphism. Let contractions $\pi_j:Z\to E$ jointly separate vectors and satisfy

$$
\pi_j\sigma(Y)=Y\pi_j,\quad K_j=\pi_j V,\qquad
\Phi(Y)=V^*\sigma(Y)V .
\tag{422}
$$

A tensor product with an environment gives the usual example, taking components along an environmental orthonormal basis. The index set may be uncountable. For every unit input $u$ test whether each number below is independent of the input. Use distinct ports in the two-arm test.

$$
\|K_i u\|^2,\qquad \tfrac12\|K_i u+\xi K_j u\|^2,
\quad \xi\in\{1,\mathrm i\} .
\tag{423}
$$

The test asks if the outgoing ports carry any record of the input. It is stronger than absence of mean matter flux. It concerns histories only when the inputs are complete history preparations. Applied to a subsystem it concerns that subsystem alone.

### F.13　An exact output criterion

**Theorem 115 (No outgoing record and conservation).** In model (422), test (423) is equivalent to preservation of the full input benchmark by the gain sum for $p\circ\Phi,q\circ\Phi$ for every input pair and setting. Testing orthogonal pure pairs suffices. On passing the test, output expectations also determine all self-adjoint input expectations.

**First step.** Take the inner product linear in its second argument. Subtract half the sum of the single intensities. Interference gives the real part and the negative imaginary part of the cross term. Thus (423) is equivalent to the left side below. Complex polarization gives the right side.

$$
\langle K_i u,K_j u\rangle=c_{ij}\quad(\|u\|=1)
\quad\Longleftrightarrow\quad K_i^*K_j=c_{ij}1 .
\tag{424}
$$

This is the error-correction condition [45] with the whole input as the code. We prove both implications for the actual quadratic loss. We first construct a [common predictor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CompleteSpan.lean#L32) for arbitrary index sets. For finitely many arms a construction inside an abstract algebra is also possible.

For $w=(w_i)$ with finite support put $M_Xw=\sum_i K_iXw_i$. Moving operators across the inner product term by term using (424) gives

$$
\langle M_Xw,M_Yv\rangle=\langle M_1w,M_{X^*Y}v\rangle .
\tag{425}
$$

---

### F.14　One output predictor restores both moments

Choose $D^*D=\|X\|^2 1-X^*X$. Applying (425) twice gives a [norm bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SpanBound.lean#L83) independent of the chosen representation.

$$
\|M_Xw\|^2+\|M_Dw\|^2=\|X\|^2\|M_1w\|^2 .
\tag{426}
$$

For self-adjoint $X$ the map $M_1w\mapsto M_Xw$ is well defined, bounded and symmetric by (425). Its image stays in the original span. Extend continuously to the closure and by zero on the orthogonal complement, obtaining a self-adjoint $Y$. Evaluating on single terms and using joint separation gives

$$
Y K_i=K_i X,\quad \sigma(Y)V=VX,\quad
\Phi(Y)=X,\quad \Phi(Y^2)=X^2 .
\tag{427}
$$

Thus the output reproduces every input quadratic risk and [identifies the history state](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L37). Conversely, any output observable $T$ and its input version $\Phi(T)$ have the same signal. The cost cannot be smaller at the output. Indeed, put $R=\sigma(T)V-V\Phi(T)$ to get

$$
\Phi(T^*T)-\Phi(T)^*\Phi(T)=R^*R .
\tag{428}
$$

Taking the two suprema proves [exact preservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L44). No maximizing predictor or density matrix representation of all states is required.

### F.15　How leakage reduces optimal gain

**Converse of Theorem 115.** Orthogonal unit vectors $u,v$ are perfectly distinguished by the reflection $2uu^*-1$, so the input has $I=1/2$. For any self-adjoint output $T$ put $x=K_i u$ and $y=K_jv$. Self-adjointness gives

$$
2\langle x,y\rangle=\langle (1-T)x,y\rangle+
\langle x,(1+T)y\rangle .
\tag{429}
$$

Both vectors have norm at most one. Cauchy's inequality bounds the sum of squared residuals below by $2|\langle x,y\rangle|^2$. Each squared residual is at most its joint output loss since each component is a contraction. Taking the supremum with normalization (405) gives

$$
I_{\mathrm{out}}(u,v)\le
\tfrac12\left(1-|\langle K_i u,K_jv\rangle|^2\right) .
\tag{430}
$$

If all orthogonal pairs retain full score, every cross term vanishes. Fix a unit $u$. For $w\perp u$ apply the same result to the orthogonal pair $u+w,w-\|w\|^2u$. Expanding and cancelling the cross terms yields

$$
\langle K_i w,K_j w\rangle=\|w\|^2\langle K_i u,K_j u\rangle .
\tag{431}
$$

Decomposing any input along $u$ and its orthogonal complement gives (424), proving the [equivalence](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79). For example, an overlap of magnitude at least $1/2$ limits the score to $3/8$.

---

### F.16　Finite environments and abstract algebras

**Theorem 116 (An algebraic construction for finitely many arms).** In any unital complex $C^*$ algebra take finitely many $K_i$ satisfying the right side of (424) and $\sum K_i^*K_i=1$. Then $\Phi(Y)=\sum K_i^*YK_i$ preserves identification of history states and the gain sum for all pairs. No prior Hilbert space representation is needed.

**Proof.** Omit zero arms. Choose $v=K_i$ with $v^*v=c1$ and $c>0$. Put

$$
P=vv^*/c,\quad Q=1-P,\quad
(QK_j)^*QK_k=(c_{jk}-c_{ji}c_{ik}/c)1 .
\tag{432}
$$

There is one fewer arm. By induction a self-adjoint $Z$ intertwines each remaining $QK_j$. Direct multiplication gives

$$
Y=vXv^*/c+QZQ,\qquad YK_j=K_j X .
\tag{433}
$$

Normalization gives (427). For any $T$ the second-moment defect equals $\sum_j (TK_j-K_j\Phi(T))^*(TK_j-K_j\Phi(T))$, giving [both bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RecoverCP.lean#L45) as before. Several output arms can coexist with perfect discrimination. The cross terms matter.

For finite arms on the full operator algebra, the [orthogonal test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L55) is equivalent to (423). A failed test provides an orthogonal input pair for which (430) certifies a strict loss.

### F.17　Why can identifiable states lose gain?

**Theorem 117 (Statistical inversion with strict loss).** Let $X$ be the bit-flip matrix of a qubit. Flip with probability one quarter and leave the qubit unchanged otherwise. The output state determines the input state uniquely, yet the sum for the two basis preparations drops from $1/2$ to $1/8$.

$$
p'(Y)=\frac{3p(Y)+p(XYX)}4,\qquad
p(Y)=\frac{3p'(Y)-p'(XYX)}2 .
\tag{434}
$$

**Proof.** Use $X^2=1$ to verify the [inverse](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Flip.lean#L33). It has a negative coefficient and need only reconstruct states on the image. The two basis states interchange. Hence $Q$ stays fixed and $L$ halves. Thus

$$
2L'(Y)-Q'(Y)=\tfrac14\big(2L(2Y)-Q(2Y)\big).
\tag{435}
$$

Rescaling is bijective, so the optimum falls to one quarter. At the ports take $K_0=\sqrt3\,1/2$ and $K_1=X/2$. Individual probabilities stay at $3/4,1/4$, whereas in-phase interference gives

$$
\tfrac12\|K_0u+K_1u\|^2=
\tfrac12+\tfrac{\sqrt3}{4}\langle u,Xu\rangle .
\tag{436}
$$

The two flip eigenstates give different intensities, failing (423). Single-port counts alone would misclassify isolation. This also explains why the homomorphism in Theorem 111 matters.

---

### F.18　A gravitational comparison at a fixed point

Return to classical geometry. Fix a slice and its normal. Use all plane data at each point as in (403). Run two six-arm measurements with opposite biases $a=\pm\kappa$, where $\kappa\ge0$.

$$
c_j(a)=-3d_j^\top C d_j-a,\qquad
x_j-c_j(a)=3d_j^\top B d_j+a .
\tag{437}
$$

**Theorem 118 (Geometry of the nonlinear readings).** Put $m=\operatorname{tr}B$ and $\operatorname{dev}B=B-mI_3/3$. Whenever the same positive reference is available, the measured symmetry gain $S_a$ satisfies

$$
d_a=\frac{i}{S_a}-1=(m+a)^2+v,\qquad
v=\tfrac65\|\operatorname{dev}B\|_F^2 .
\tag{438}
$$

**Proof.** The six-arm mean is $m+a$. Its second moment from (243) gives (438). Both parts are [invariant under orthogonal changes](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L96). For $\kappa>0$ subtraction gives $m=(d_\kappa-d_{-\kappa})/(4\kappa)$ and then $v$. A single unbiased reading generally cannot separate them.

In geometric data $m$ is the normal component of the Einstein tensor. With the cosmological term on the left, $m=8\pi G\rho+\Lambda$. The trace-free part can respond to vacuum tidal curvature. Neither input uses distant rays, a gravitational flux or a time translation group.

### F.19　Local calibration against a reference field

We propose a calibration principle testable in its own right. For six real inputs measure an instrument response $L(z)$. Bench tests can use prescribed numbers without generating the corresponding spacetime. Impose four response relations.

$$
\begin{aligned}
L(x+y)+L(x-y)&=2L(x)+2L(y),\\
L(x+y)&=L(x-y)\quad(x_jy_j=0\ \forall j),\\
L(u e_i)&=L(u e_j),\qquad L(u\mathbf1)=u^2 .
\end{aligned}
\tag{439}
$$

**Theorem 119 (Uniqueness of the six-arm response).** An instrument satisfying (439) exists. Its response must be the mean square. Neither continuity nor the full rotation group is needed.

**Proof.** The first two tests imply additivity on disjoint supports. Split into single arms and apply the last two tests to a uniform input to get $6L(u e_i)=u^2$. Hence

$$
L(z)=\sum_j L(z_j e_j)=\tfrac16\sum_j z_j^2 .
\tag{440}
$$

Expansion [verifies all four tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Balance.lean#L30). No integration surface has been selected. At each point compare responses to opposite biases and keep the larger one. This rule ignores an overall sign reversal while retaining the stronger departure from zero. The choice is an additional physical prescription.

A positive isotropic reference source fixes the unit. For $G>0$ the equal-arm increment at reference density $e$ is $8\pi Ge$, in accordance with the Einstein constraint at zero cosmological term.

---

### F.20　From a null comparison to energy density

Increase the reference amplitude from $\kappa$ until it balances the larger response. Divide the increment by $8\pi G$ to define the calibrated density. This convention selects a nonnegative reading. It does not imply positivity of every physical gravitational energy.

$$
L((\kappa+8\pi Ge)\mathbf1)=
\max_{a=\pm\kappa}L(x-c(a)),\quad e\ge0 .
\tag{441}
$$

**Theorem 120 (Existence, uniqueness and zero response).** For fixed $G,\kappa$ and these experiments there is exactly one solution. It vanishes precisely when $B=0$.

$$
\begin{aligned}
8\pi G e_\kappa(B)&=\sqrt{(\kappa+|m|)^2+v}-\kappa\\
&=\sqrt{\max\{i/S_\kappa-1,i/S_{-\kappa}-1\}}-\kappa .
\end{aligned}
\tag{442}
$$

**Proof.** By (440) and the mean-square identity in (438), the larger response is $(\kappa+|m|)^2+v$, at least $\kappa^2$. There is a unique upward match. Subtracting the starting amplitude gives the first line. Vanishing of both components is equivalent to [vanishing of the whole sectional matrix](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L58). Independently, transport the reference and apply (438) for the [second line](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L64).

The first line is independent of gain conservation. The second explains how conservation keeps an earlier reference valid. Both survive changes of action endpoint terms that leave the physical fields and standards unchanged.

### F.21　Freedom left by an isotropic standard

Write $R_\kappa=8\pi G e_\kappa$. When $v=0$ every bias returns $|m|$. Thus no number of isotropic comparisons selects a bias.

**Theorem 121 (Observable effects of the bias).** For $v>0$ the response strictly exceeds $|m|$ and decreases strictly with $\kappa$. One known anisotropic sample and its reading determine the bias.

$$
(R_\kappa-|m|)(R_\kappa+|m|+2\kappa)=v .
\tag{443}
$$

**Proof.** Squaring (442) gives (443). Both factors are positive. If a larger bias did not lower the response, the product would grow strictly. Dividing by the first factor [determines the bias](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Pedestal.lean#L67).

**Theorem 122 (Selection by similarity).** Scaling curvature by $b>0$ and rescaling the bias gives

$$
R_{b\kappa}(bm,b^2v)=bR_\kappa(m,v),\qquad
E_{\kappa/L^2}[L^3 V,B/L^2]=L E_\kappa[V,B] .
\tag{444}
$$

The second identity holds for a uniform cell of volume $V$ and total $E=Ve$ with $L>0$. Both follow by substitution in (442). Requiring degree one with bias held fixed on even one sample with $v>0$ at some $b>1$ selects [exactly zero bias](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L25) by Theorem 121. We shall see its cost in the far field.

---

### F.22　When a scan changes only the sampling

Let $\mu$ be proper volume on a specified slice $X$. The scan has parameter space $Y$, weights $\nu$ and a measurable visit map $u:Y\to X$. Revisits with multiplicity correction and omissions of null sets are allowed. Test volume on arbitrary measurable patches.

$$
\nu(u^{-1}A)=\mu(A)\quad (A\in\mathcal B_X) .
\tag{445}
$$

Use three separate tests on a register $D$. It counts constant patches by volume, adds disjoint supports and respects increasing limits. Test fields are nonnegative measurable functions with extended values allowed.

$$
\begin{aligned}
D(c1_A)&=c\nu(A),\quad D(f+g)=D(f)+D(g)\quad(fg=0),\\
D(\sup_n f_n)&=\sup_nD(f_n)\qquad (f_n\uparrow).
\end{aligned}
\tag{446}
$$

**Theorem 123 (Exact condition for scan independence).** For each register passing (446), the following equality on all test fields is equivalent to (445).

$$
D(g\circ u)=\int_X g\,d\mu .
\tag{447}
$$

**Proof.** Pass from indicators to nonnegative simple functions and then to increasing limits. Take $g=1_A$ for necessity. Thus [any two qualified scans agree](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L70). Visiting every point once does not specify the weights without a physical volume. Agreement on a single special field need not imply (445).

### F.23　Revisiting the two sweeps of Appendix E

On the same vacuum three-torus compare parallel visits $z=v$ with the original corrugated visits. All three periods are $2\pi$. Absorb the proper volume factor and local reading in a nonnegative function $g$.

$$
z=F_x(v)=v+\tfrac12(1-\cos v)\sin x,\qquad
J=1+\tfrac12\sin v\sin x .
\tag{448}
$$

**Theorem 124 (Line-by-line correction of the corrugated visits).** The two scans yield the same total for every nonnegative measurable signal, including inhomogeneous signals and divergent totals.

$$
\int_0^{2\pi}g(x,y,F_x(v))J\,dv
=\int_0^{2\pi}g(x,y,z)\,dz .
\tag{449}
$$

**Proof.** $F_x$ fixes both endpoints and $J\ge1/2$, giving a strictly increasing surjection. One-dimensional substitution yields (449). Integrate the other coordinates. With (442), graph slope no longer selects the planes measured. [The same field gives the same reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Corrugated.lean#L77).

Appendix E measures total variation of mass along surfaces that change with the sweep. Here the instrument measures pointwise responses in one fixed space. Theorem 100 remains valid and identifies which part of the experiment must change. The weight $J$ only corrects the coordinates. It cannot turn the earlier mass variations into one common volume integral.

---

### F.24　From physical hypotheses to static conservation

**Theorem 125 (Curvature readout from conserved gains).** Under Theorem 111 choose history preparations distinguished by a self-adjoint observable. Assume positive differentiable rulers as in (402). Fixed rules obtain volume, axes and intrinsic curvature from the whole current length field. Fix $G>0,\kappa\ge0$. For measurable local readings every qualified scan yields

$$
E_\kappa(t)=\int_{X} e_\kappa(B_t)\,d\mu_t
=\int_X\frac{\sqrt{\max_{a=\pm\kappa}(i/S_{t,a}-1)}-\kappa}{8\pi G}\,d\mu_t .
\tag{450}
$$

On an open interval of fixed lengths for all marked directions everywhere, $E_\kappa$ is constant. When finite this is an exact real-valued conservation law.

**Proof.** Theorems 111 and 107 give a [positive reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L39) independent of time and settings. Apply Theorem 120 locally and Theorem 123 to obtain (450). For any $s,t$ in the interval, the fixed lengths further imply

$$
H_s=H_t=0,\qquad C_s=C_t,\quad \mu_s=\mu_t .
\tag{451}
$$

Indeed a locally constant function has zero derivative. Both sides of (450) are constant. The [complete proof](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53) permits lapse variation in space and time. It invokes no time translation symmetry, canonical Hamiltonian or prior energy conservation.

### F.25　Which step uses conservation of the gains?

**Identification.** For observation by a unital star homomorphism, the [observation criterion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Reading.lean#L31) makes preservation relative to the history benchmark for all pairs equivalent to slice identification. Two equally incomplete slices can agree with each other. Their agreement cannot replace comparison to the full history.

**Calibration.** Suppose the true present reference is $i_t$ but the receiver uses $i_r$. When $i_t>0$, (405) immediately gives

$$
1+\widehat d_{t,a}=(i_r/i_t)(1+d_{t,a}) .
\tag{452}
$$

Theorem 125 removes this error. If the receiver can remeasure the sum at every instant, local calibration suffices without transport in time. For indistinguishable preparations the reference is zero and (401) cannot be inverted.

**Geometry.** Given all local geometric data independently, (451) directly fixes the first integral in (450). Gain conservation justifies using the same physical standard with a finite set of information readings. At fixed $S+O=i$ the ratio $O/S$ can still change, so the sum alone cannot constrain energy.

**Scope.** Equation (450) responds to matter through the constraint and to vacuum curvature. Calling it a calibrated gravitational total specifies the quantity to compare. Its status as total physical energy requires separate tests against spherical mass, binding and the behaviour at infinity.

---

### F.26　Energy error from a weakened reference

Fix a physical sample. Use the full preparation pair for reference $i$. Read the two symmetry gains only at the restricted output and insert the original $i$ in the second line of (442), calling the report $\widehat e$. Denote the actual sum at the output by $j$. Compression (428) ensures $j\le i$. At $j=0$ no signal can be read. A blank report cannot count as zero energy.

**Theorem 126 (Minimum error from reference loss).** For $0<j<i$ write $r=\sqrt{i/j}$ and $z=\kappa+8\pi G e_\kappa$. For every geometry,

$$
\kappa+8\pi G\widehat e=\sqrt{r^2(1+z^2)-1} .
\tag{453}
$$

$$
\widehat e-e_\kappa\ \ge\ \delta
=\frac{r-1/r}{8\pi G}>0 .
\tag{454}
$$

**Proof.** A positive factor preserves the order of the two readings. Equation (452) gives (453). Rearranging and squaring in (454) leaves exactly

$$
r^2(1+z^2)-1-(z+r-1/r)^2=(r^2-1)(z-1/r)^2 .
\tag{455}
$$

[Equality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distortion.lean#L39) requires exactly $z=1/r$. Zero bias, zero spread and trace $1/r$ attain the bound. It is sharp uniformly in geometry and bias. A large prescribed bias can exclude the equality point.

### F.27　Can one geometric standard test conservation?

Use the same pair and channel throughout space. In the presence of a readable but strictly reduced signal, integration of (454) gives

$$
\widehat E\ge E_\kappa+\delta\,\mu(X).
\tag{456}
$$

There is no subtraction of potentially infinite quantities. On infinite volume the compromised report [diverges](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L42) even for a genuinely flat zero field. This can be tested separately from divergence caused by the geometry.

**Theorem 127 (Equivalence with a single fixed standard).** Fix one standard of positive volume and finite direct comparator reading. A static flat three-torus suffices. In model (422) three statements are equivalent.

**A.** The outgoing ports pass (423). **B.** Every preparation pair retains the full input sum. **C.** For every orthogonal pure pair, the output is readable and the total reported with $i=1/2$ on this one standard agrees with the independent comparator.

**Proof.** Theorem 115 equates A and B. Equation (442) gives C from B. Under C the value $j$ for an orthogonal pair is at most $1/2$. Any strict loss forces a strict excess by (456) and finiteness. All orthogonal pairs therefore retain full score. Equations (430) and (431) imply A. [Other geometries then follow](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L69).

C fixes the sample and still requires a complete family of input tests. A alone can supply conservation. C provides an independent converse experiment.

---

### F.28　How the three scales enter a varying total

**Theorem 128 (Principal directions at a finite time).** In a homogeneous cell use a principal frame of the current rate, with positive scales $a_1,a_2,a_3$. When the marked directions give those principal rates at the instant in question, write

$$
V=V_0a_1a_2a_3,\quad h_i=\frac{\dot a_i}{Na_i},
\quad b_i=C_{ii}+h_jh_k,\quad(i,j,k)=(1,2,3),\dots .
\tag{457}
$$

Then compute in that frame

$$
\begin{aligned}
m&=b_1+b_2+b_3,\\
v&=\tfrac25\sum_{i<j}(b_i-b_j)^2+\tfrac{12}5\sum_{i<j}C_{ij}^2,\\
E_\kappa&=\frac{V_0a_1a_2a_3}{8\pi G}
\left(\sqrt{(\kappa+|m|)^2+v}-\kappa\right).
\end{aligned}
\tag{458}
$$

**Proof.** A diagonal cofactor is the product of the other two rates. For three numbers, the sum of squared deviations from the mean is one third the sum of squared pairwise differences. Each off-diagonal entry occurs twice in the Frobenius norm. This yields [all coefficients](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37). Integration of a uniform density gives the last line.

For rotating principal frames, differentiation must still freeze the vectors as in (402). In an inhomogeneous space take spatial derivatives to form $C$ at every point and integrate by (450). Three global scale curves alone cannot replace these fields.

### F.29　Finite and differential changes

Use data $(V,m,v)$ and $(W,n,w)$ for one uniform cell at two times. Write $R=R_\kappa(m,v)$ and $R'=R_\kappa(n,w)$, where the prime only labels the second time.

**Theorem 129 (Volume and curvature contributions).** For any two finite endpoints,

$$
\begin{aligned}
8\pi G\Delta E&=(W-V)R+W(R'-R),\\
R'-R&=\frac{(|n|-|m|)(2\kappa+|m|+|n|)+w-v}{2\kappa+R'+R}.
\end{aligned}
\tag{459}
$$

When the denominator vanishes both responses are zero and the difference is zero. For measurement errors a uniform estimate holds.

$$
|R'-R|\le\sqrt{(|n|-|m|)^2+(\sqrt w-\sqrt v)^2} .
\tag{460}
$$

**Proof.** Add and subtract $WR$ and use a difference of squares. Interpret the square root as the length of $(\kappa+|m|,\sqrt v)$ and apply the [reverse triangle inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Variation.lean#L45). Where the data and absolute trace are differentiable and the square root is positive, differentiation gives

$$
8\pi G\dot E=\dot V R+
V\frac{2(\kappa+|m|)\partial_t|m|+\dot v}{2(\kappa+R)} .
\tag{461}
$$

Use (459) at zeros or cusps. Equation (461) involves derivatives of rates. Two endpoint readings and instantaneous power require different data.

---

### F.30　Pressure work from the spatial field equation

**Theorem 130 (Homogeneous isotropic limit).** Take scale $a>0$, spatial curvature constant $K$, proper speed $u=\dot a/N$ and comoving volume factor $V_0$. Every bias gives

$$
E_\kappa=\frac{3V_0 a}{8\pi G}|K+u^2|,
\qquad V=V_0a^3 .
\tag{462}
$$

Where $K+u^2$ is locally nonnegative, the spatial Einstein equation implies

$$
2a\frac{\dot u}{N}+u^2+K=-8\pi G P a^2
\quad\Longrightarrow\quad
\dot E_\kappa=-P\dot V .
\tag{463}
$$

**Proof.** With $B=(K+u^2)I_3/a^2$ the trace-free part vanishes, yielding (462). Differentiation on the stated sign interval gives

$$
8\pi G\dot E_\kappa=3V_0 Nu\big(K+u^2+2a\dot u/N\big).
\tag{464}
$$

Substitution gives the [work law](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33) without assuming fluid continuity. Include the pressure of the cosmological term when moving it to the matter side. On a round three-sphere with $K=1$ and $V_0=2\pi^2$ the result is $3\pi a(1+u^2)/(4G)$.

In this sector the Einstein constraint identifies the positive branch with effective matter density times proper volume. Adding matter energy once more would double count it. The result supplies no unique generator of gravitational time evolution for a whole universe.

### F.31　Every mean ruler stays fixed

**Theorem 131 (Fixed mean lengths need not conserve mean energy).** Two equally weighted closed homogeneous preparations can keep every mean marked length fixed and every mean velocity zero while the mean total changes. Each satisfies the Einstein and continuity equations and the dominant energy condition.

$$
a_s(t)=1+s(t+t^2/8),\quad
s=\pm1,\quad |t|\le\tfrac12,\quad N=1 .
\tag{465}
$$

**Proof.** Both scales are positive. Every marked length initially equal to $r$ still averages to $r$. Absorb $8\pi G$ into the sources and take

$$
\rho_s=3\dot a_s^2/a_s^2,\qquad
P_s=-(2a_s\ddot a_s+\dot a_s^2)/a_s^2 .
\tag{466}
$$

Differentiating gives $\dot\rho_s=-3(\dot a_s/a_s)(\rho_s+P_s)$. The bounds $a_s\le49/32$, $\dot a_s^2\ge49/64$ and $|\ddot a_s|=1/4$ imply the [dominant energy condition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FluidPair.lean#L50). Now average (462).

$$
\overline E(t)=\frac{3V_0}{8\pi G}(1+t/4)^2,\qquad
\overline E(1/2)=\tfrac{81}{64}\overline E(0).
\tag{467}
$$

The complete preparation retains its branch label. No common barotropic equation of state is imposed. The example rules out replacing equality of length fields in Theorem 125 by equality of their expectations.

---

### F.32　A closed gravitating system with evolving matter

Return to the biaxial three-sphere of Sections 67–69. The horizontal scales are $a$, the fibre scale is $b$ and the respective normal rates are $U,V$. Define

$$
\psi=(b/a^2)^2+UV,\quad
\chi=4/a^2-3(b/a^2)^2+U^2,\quad B=\operatorname{diag}(\psi,\psi,\chi).
\tag{468}
$$

**Theorem 132 (A closed Einstein–Maxwell–dust example).** For complete preparations of the coupled system any two distinct history laws give the same positive reference across slices. The resulting total is

$$
\begin{aligned}
m&=2\psi+\chi=\Lambda+L+W,\quad v=\tfrac45(\psi-\chi)^2,\\
E_\kappa&=\frac{2\pi^2 a^2 b}{8\pi G}R_\kappa(m,v).
\end{aligned}
\tag{469}
$$

**Proof.** Compute three spatial sections and three mixed entries from the frame connection of Section 67 to obtain [(468)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Squashed.lean#L39). Use the constraint and (458). Finite-interval uniqueness in the polynomial system lets the complete instantaneous field identify histories, so the instrument can [transport its reference and read the total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CoupledClock.lean#L41).

Take phases zero and $\pi$ in (325), keeping $0<b<a$ constant. The electric field has positive initial derivative on the first branch. Geometry agrees throughout, but the complete slice distinguishes the phases and gives $i=1/2$. Since $\psi>0$, (469) is [strictly positive, finite and constant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ClosedClock.lean#L42) even with moving fields.

### F.33　A nonlinear signal on the vacuum torus

**Theorem 133 (A volume calibration of vacuum curvature).** Take the Kasner vacuum family of Appendix E with scales $t^p,t^q,t^r$, $t>0$ and $p+q+r=p^2+q^2+r^2=1$. Keep the three axes marked. Both scans give

$$
B=t^{-2}\operatorname{diag}(qr,rp,pq),\quad
m=0,\quad v=D/t^4,\quad D=-12pqr/5 .
\tag{470}
$$

$$
E_\kappa(t;D)=\frac{\pi^2t}{G}
\left(\sqrt{\kappa^2+D/t^4}-\kappa\right).
\tag{471}
$$

**Proof.** The spatial slice is intrinsically flat. Its three normal rates are the exponents divided by proper time. The constraints give $pq+qr+rp=0$. Squaring yields $(pq)^2+(qr)^2+(rp)^2=-2pqr$. Hence (438) gives (470). Proper volume is $(2\pi)^3t$, so (450) gives [(471)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L73). Theorem 124 ensures agreement of the scans.

All curvature here comes from second-order combinations of directional rates. The matter tensor vanishes, directly testing sensitivity to vacuum gravity. For $D>0$ the volume grows while the total strictly decreases. Isolation alone gives no reason to interpret this decrease as energy escaping.

---

### F.34　Transmitting just one nonlinear reading

**Theorem 134 (One reading forecasts a whole time curve).** In the ordered open family of Appendix E obtain a positive reference $i$ from any two distinct history preparations. At $s>0$ measure the target geometry and transmit only its unbiased symmetry gain $S$. Given the two clock readings and instrument constants, the receiver can infer the total at any $t>0$.

$$
D=s^4(i/S-1),\qquad
E_\kappa(t)=\frac{\pi^2t}G\left(
\sqrt{\kappa^2+(s/t)^4(i/S-1)}-\kappa\right).
\tag{472}
$$

**Proof.** A signed marked ruler identifies histories, so an earlier reference remains valid. Substitute (470) in (438) for the first identity and apply (471) for the second. The trace, quadratic trace and determinant determine the three ordered exponents. Thus $D$ also [distinguishes all histories](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L47) here. The total is available even without knowing the permutation.

The ordinary gain was identical throughout these histories. Taking cofactors before squaring the responses removes that degeneracy. One number is sent, while the instrument still needs the local tensor. Equation (472) also uses vacuum dynamics. A single reading has no such predictive power with an unspecified matter law.

Set $G=s=t=1$ and parameter $u=2$. Recalculation gives $S/i\approx0.798789$. Biases zero and one yield $4.953470$ and $1.173310$ respectively.

### F.35　Strict time bounds for the vacuum total

**Theorem 135 (Vacuum decay and response slope).** Take $D>0$ and $0<s<t$. Write $E(t)=E_\kappa(t;D)$. Then

$$
(s/t)^3 E(s)<E(t)\le(s/t)E(s)<E(s).
\tag{473}
$$

$$
-3<\frac{t\dot E(t)}{E(t)}
=-1-\frac{2\kappa}{\sqrt{\kappa^2+D/t^4}}\le-1 .
\tag{474}
$$

**Proof.** Rationalize (471) in two ways to avoid subtraction of nearly equal quantities.

$$
\begin{aligned}
t E(t)&=\frac{\pi^2D/G}{\sqrt{D+\kappa^2t^4}+\kappa t^2},\\
t^3 E(t)&=\frac{\pi^2D/G}{\sqrt{\kappa^2+D/t^4}+\kappa}.
\end{aligned}
\tag{475}
$$

The first denominator is nondecreasing and the second strictly decreasing, giving [(473)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Decay.lean#L47). Differentiation of (471) gives (474). At zero bias $E=\pi^2\sqrt D/(Gt)$ exactly. For positive bias the early value of $tE$ tends to $\pi^2\sqrt D/G$ and the late value of $t^3 E$ tends to $\pi^2 D/(2G\kappa)$.

Both laws concern the same vacuum geometry. The extra curvature scale in the calibration changes the late power. Instruments of different biases on the same geometry can test the distinction directly.

---

### F.36　Which vacuum solutions fit a noisy record?

Set $x=1/u$ in Appendix E and include both endpoints. Put $d=1+x+x^2$ and take

$$
(p,q,r)=\frac1d\big(x(1+x),-x,1+x\big),\quad
D(x)=\frac{12x^2(1+x)^2}{5d^3},\quad 0\le x\le1 .
\tag{476}
$$

**Theorem 136 (Full range of realizable vacuum amplitudes).** Every parameter gives a vacuum metric. The amplitudes fill $[0,D_*]$ with $D_*=16/45$. The signal and total formulas of (470)–(472) hold at both ends as well.

**Proof.** Substitute in the constraints and frame equations to check [vacuum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L37). Put $y=x(1+x)\in[0,2]$. The identity $4(1+y)^3-27y^2=(y-2)^2(4y+1)$ proves the upper bound. The endpoints realize both extremes. Continuity gives [every intermediate value](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L78). Substitution into (458) yields the [energy formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L43).

Suppose only the normalized reading is noisy, with report $z$, tolerance $\varepsilon\ge0$ and all other standards exact. Intersect with the physical range before inversion. Define

$$
\begin{aligned}
g(D)&=(1+D/s^4)^{-1},\\
l&=\max\{g(D_*),z-\varepsilon\},\quad h=\min\{1,z+\varepsilon\}.
\end{aligned}
\tag{477}
$$

For $l>h$ the report is inconsistent with the model. Otherwise [an actual vacuum solution](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Band.lean#L57) realizes each gain in the interval.

### F.37　Exact worst-case error

**Theorem 137 (Unique optimal estimate for one report).** Let $l\le h$ and set $F(y)=E_\kappa(t;s^4(1/y-1))$. Among all compatible histories the unique estimate minimizing worst-case absolute error and its radius are

$$
\widehat E=\tfrac12(F(l)+F(h)),\qquad
\mathcal R=\tfrac12(F(l)-F(h)) .
\tag{478}
$$

**Proof.** We have $l>0$ and $F$ is nonincreasing. Both endpoint energies are attained. The larger distance to the two endpoints is at least half their separation. Equality forces the midpoint even for a degenerate interval. This gives [both bounds and uniqueness](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Noise.lean#L44).

**Theorem 138 (Error order at the weak-signal endpoint).** At $z=1$ for $0\le\varepsilon\le1-g(D_*)$,

$$
\mathcal R=\frac{\pi^2t}{2G}
\left(\sqrt{\kappa^2+(s/t)^4\frac{\varepsilon}{1-\varepsilon}}-\kappa\right).
\tag{479}
$$

This gives square-root order at zero bias. At positive bias rationalization yields the [right limit](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L62)

$$
\lim_{\varepsilon\downarrow0}\frac{\mathcal R}{\varepsilon}
=\frac{\pi^2s^4}{4G\kappa t^3} .
\tag{480}
$$

Changing the bias changes the target energy itself. A larger bias cannot improve inference of the zero-bias target from the same data.

---

### F.38　Two kinds of error in one experiment

**A weaker reference.** For the flip channel of Theorem 117 we have $i=1/2,j=1/8$, so $r=2$. At zero field and zero bias the direct comparator gives zero while the old reference yields $8\pi G\widehat e=\sqrt3$. At $z=1/2$ the error attains the minimum in Theorem 126.

![Figure 32　Left, excess reading caused by the flip channel. Right, the same gain uncertainty for two calibrated targets with unit gravitational constant and unit clock readings.](figures/intrinsic-errors.svg)

*Figure 32　Left, excess reading caused by the flip channel. Right, the same gain uncertainty for two calibrated targets with unit gravitational constant and unit clock readings.*

**A noisy report.** With an exact reference set $G=s=t=1$ and take $z=1,\varepsilon=0.01$. Equation (479) gives worst-case radii about $0.495966$ and $0.024861$ for biases zero and one. Both axes on the right are logarithmic.

The left panel holds the contrast loss fixed across different sample strengths. The right fixes precision and compares two different physical targets. A lower error there does not signify a better estimate of the same target.

### F.39　Second minors for quantum rates

Take each independent entry of $C,H$ to be a bounded self-adjoint observable in one unital $C^*$ algebra. Measure each setting on preparation $\omega$. Each run requires one self-adjoint observable. Different settings may fail to commute. A square instrument and real linear combinations determine the Jordan product

$$
X\circ Y=\tfrac12\big((X+Y)^2-X^2-Y^2\big)=\tfrac12(XY+YX).
\tag{481}
$$

Replace ordinary multiplication by this product in each second minor of (403), writing the result as $J(H)$. For instance,

$$
\begin{aligned}
B&=C+J(H),\\
J_{11}&=H_{22}\circ H_{33}-H_{23}^2,\quad
J_{12}=H_{13}\circ H_{23}-H_{12}\circ H_{33}.
\end{aligned}
\tag{482}
$$

Cyclic permutations give the other entries. Scalar multiples of the identity [recover the classical formula exactly](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Jordan.lean#L58). This specifies a quantum geometry instrument. Ordinary quantum mechanics supplies no such canonical bounded fields for arbitrary spacetimes.

Put $T=\operatorname{tr}B$ and $Y_j=3d_j^\top B d_j$. As in the directional experiment the control is chosen before the arm is known. The average multiplier of the quadratic cost is

$$
d_a=\tfrac16\sum_j\omega((Y_j+a1)^2).
\tag{483}
$$

The preparation pair supplies risk scores and $\omega$ supplies a separate control experiment. Correlated factors in the same system do not automatically factorize in expectation.

---

### F.40　Quantum fluctuations in the two gains

**Theorem 139 (Trace and trace-free responses without commutativity).** In this experiment the gains remain $I/(1+d_a)$ and $Id_a/(1+d_a)$, summing to $I$. With a common transported positive reference the receiver obtains

$$
\begin{aligned}
i/S_a-1&=(\omega(T)+a)^2+v_\omega,\\
v_\omega&=\omega(T^2)-\omega(T)^2+
\tfrac65\sum_{i,j}\omega\big((\operatorname{dev}B)_{ij}^2\big).
\end{aligned}
\tag{484}
$$

**Proof.** Expand the bias in (483). The six-arm mean is $\omega(T)$. For the unbiased squares pair the axes as in Section 59. Mixed terms occur in symmetric order. Take expectations and complete the square for the [decomposition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumBank.lean#L69). The variance is $\omega((T-\omega(T)1)^2)$, so both contributions are nonnegative. Apply the two separate risk optimizations under independent sampling.

Consider the Pauli matrices $X,Z$ on the equal mixture of the basis states. Put $C=0$ and take

$$
\begin{aligned}
H_1&=\operatorname{diag}(X,X,Z),&J(H_1)&=\operatorname{diag}(0,0,1),\\
H_2&=\operatorname{diag}(X,Z,X),&J(H_2)&=\operatorname{diag}(0,1,0).
\end{aligned}
\tag{485}
$$

All entry means vanish. With $X\circ Z=0$ the second minors retain different directions. Both [unbiased costs equal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spin.lean#L61) $9/5$. A single pooled reading still erases axis labels.

### F.41　First moments from quadratic channels

**Theorem 140 (Two groups of six entries recover the tensor means).** Two bias trials on each of twelve observables recover the six labelled $\omega(H_{ij})$. The numerical value of $C$ need not be known, provided it stays fixed across the two groups.

**Proof.** Set all six arms to the same $Y$ and add opposite unit biases. By (483),

$$
\mathcal P(Y)=\tfrac14(i/S_{+}(Y)-i/S_{-}(Y))=\omega(Y).
\tag{486}
$$

Apply (486) to the six independent entries of each of $B(H)$ and $B(H+I_3)$, shifting each diagonal by the algebra unit. Bilinearity and $X\circ1=X$ give the [operator identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L43)

$$
\begin{aligned}
D&=B(H+I_3)-B(H)-I_3=(\operatorname{tr}H)I_3-H,\\
H&=\tfrac12(\operatorname{tr}D)I_3-D .
\end{aligned}
\tag{487}
$$

Taking expectations proves [recovery](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L84). A single preparation yields six means. Identifying the operators requires a family of preparations separating them. The twelve observables are measured separately. No claim of a minimal trial count is involved.

---

### F.42　Why the root of a mean fails as an energy expectation

Equation (484) is a valid gain experiment. Inserting it directly into the second line of (442) gives a preparation-dependent root-mean-square response. Can that response be the expectation of a fixed observable?

**Theorem 141 (Two preparations and one mixture).** For every $\kappa\ge0$ there are two input states for one instrument such that this reading on their equal mixture strictly exceeds the mean reading.

**Proof.** On a qubit put $P=(1+Z)/2$ and take $H=\operatorname{diag}(P,P,P)$ with $C=0$. Since $P^2=P$ we have $B=H$. Write $q=\omega(P)$. Then

$$
d_a=\omega((3P+a1)^2)=(9+6a)q+a^2 .
\tag{488}
$$

The positive bias gives the larger response. In curvature units the two basis states and their equal mixture give

$$
R(1)=3,\quad R(0)=0,\quad
R(1/2)=\sqrt{\kappa^2+3\kappa+9/2}-\kappa>3/2.
\tag{489}
$$

Squaring leaves a gap of $9/4$ in the last comparison. Any fixed observable satisfies the midpoint identity in expectation. Thus [no such observable exists](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Mixing.lean#L75). The failure occurs even for commuting components.

The calibration must specify at what stage mixing takes place. We set up the comparison at the operator level and take expectations at the end.

### F.43　A preparation-independent quantum calibration

Put $Q=\sum_j Y_j^2/6$, obtainable from the square instruments. To extend the classical two-bias comparison, impose two balances on positive operators. Seek $U,X\ge0$ with

$$
U^2=T^2,\qquad
(X+\kappa1)^2=\kappa^2 1+Q+2\kappa U .
\tag{490}
$$

**Theorem 142 (Unique operator solution for the stated tests).** Let $Z_\kappa=\kappa^2 1+Q+2\kappa|T|$. For bounded fields the solution exists uniquely and satisfies

$$
U=|T|,\qquad X=\sqrt{Z_\kappa}-\kappa1,\qquad
e_\kappa(\omega)=\omega(X)/(8\pi G).
\tag{491}
$$

**Proof.** Uniqueness of the positive root fixes $U$. Since $Q$ averages self-adjoint squares, $Z_\kappa\ge\kappa^2 1$. Continuous functional calculus gives $\sqrt{Z_\kappa}\ge\kappa1$. A second application of positive-root uniqueness gives the [unique solution](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullOperator.lean#L47). No step requires $Q$ to commute with $T$.

For scalar data $Q=(m^2+v)1$ and $|T|=|m|1$, so we [recover (442)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScalarLimit.lean#L43). In Theorem 141 the sample has $X=3P$, giving $3/2$ in the mixture.

Equation (490) is an additional calibration choice. No pointwise maximum of noncommuting operators is assumed. The classical limit and affinity on mixtures alone do not specify all quantum corrections.

---

### F.44　Why the quantum reading is independent of spatial frame

**Theorem 143 (Spatial orthogonal covariance).** Let the real matrix $R$ be orthogonal. Apply $R^\top H R$ and $R^\top C R$ together. Then $B$ transforms by the same conjugation, while $T,Q,Z_\kappa$ and the density in (491) are unchanged.

**Proof.** Interchanging operator factors freely would invalidate the transformation of minors. Instead, use a basis for the real span of the finitely many self-adjoint elements in the calculation. There are real-linear coordinates $f_j$ and self-adjoint elements $Z_j$ such that on this list

$$
A\circ B=\sum_j f_j(A)f_j(B) Z_j .
\tag{492}
$$

Indeed, substitute both expansions into the bilinear product. Diagonal products with $f+g,f,g$ express the mixed terms and give the [finite decomposition](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Polarize.lean#L32). These coordinates serve only in the proof. They need not be states or physical measurements.

Apply the real covariance in (403) in each coordinate and recombine by (492) to obtain

$$
J(R^\top H R)=R^\top J(H)R .
\tag{493}
$$

Apply (492) again to both sets of six signals and use (243) in each coordinate. This proves [invariance of the sum of squares](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Invariance.lean#L36). The trace transforms linearly. The ambient algebra may be infinite dimensional.

### F.45　When volume is itself a quantum observable

Use a fixed measure $\mu$ on the markings and a separately specified volume amplitude $D_x$. The volume weight is $D_x^*D_x$. Given a bounded positive volume density $W_x$, for example, its positive square root can serve as amplitude. Specify the ordering by

$$
e_x(\omega)=\frac{\omega(D_x^* X_x D_x)}{8\pi G},\qquad
E_\kappa(\omega)=\int e_x(\omega)\,d\mu(x) .
\tag{494}
$$

**Theorem 144 (Positivity, mixtures and the classical limit).** The local result is nonnegative and affine in the preparation. Zero weights are allowed and volume need not commute with curvature. For geometry entries proportional to the identity,

$$
e_x(\omega)=\omega(D_x^*D_x)\,e_\kappa(B_x).
\tag{495}
$$

**Proof.** We have $D^*X D$ equal to $(\sqrt X D)^*(\sqrt X D)$. Positivity and affinity follow directly. Apply Theorem 142 for the [last formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L44). In general, multiplying mean volume by mean curvature response loses correlations.

The full amplitude is part of the experiment. Replacing $D$ by $UD$ preserves the weight for a unitary left factor but replaces $X$ by $U^*XU$. The volume operation in the fixed frame is independent of the access route. Correct the reference measure just once, without reapplying the volume density already included in the amplitude.

---

### F.46　Approximating a positive root with finitely many squares

Functional calculus fixes the target. An instrument that required the answer as input would give no independent measurement. We move both square roots into the error analysis. At each stage the transmitter needs only polynomials.

**Theorem 145 (Uniform remainder for successive squares).** Take a positive operator $A$ with range parameter $L>0$ satisfying $\|A\|\le L^2$. Define

$$
p_0^L(A)=0,\quad
p_{m+1}^L(A)=p_m^L(A)+\frac{A-(p_m^L(A))^2}{2L} .
\tag{496}
$$

Then $p_m^L(A)$ is nonnegative, increases with $m$ and satisfies the following bound even with zero in the spectrum.

$$
0\le\sqrt A-p_m^L(A)\le\eta_m(L)1,\qquad
\eta_m(L)=\frac{2L}{m+2} .
\tag{497}
$$

**Proof.** First work on $0\le x\le L^2$. For $0\le p\le\sqrt x$ the increment is nonnegative and the next error is

$$
e'=e\left(1-\frac{\sqrt x+p}{2L}\right)
\le e-e^2/(2L),\qquad e=\sqrt x-p .
\tag{498}
$$

The factor is nonnegative. The right side increases on $[0,L]$ and at $\eta_m$ is at most $\eta_{m+1}$. Functional calculus for this single operator gives the [operator inequality](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Uniform.lean#L61) and the norm estimate. Ranges may vary from point to point, without a spatially uniform bound.

### F.47　No commutation between the two iterations

**Theorem 146 (Linear amplification bound for input errors).** For any two positive operators $A,B$ with the same range bound $L^2$,

$$
\|p_m^L(A)-p_m^L(B)\|\le \frac{m}{2L}\|A-B\| .
\tag{499}
$$

**Proof.** Write $a=p_m^L(A)$, $b=p_m^L(B)$ and $d=a-b$. A simple difference-of-squares factorization would omit a commutator. Retaining a product on each side gives

$$
2L\big(p_{m+1}^L(A)-p_{m+1}^L(B)\big)
=(L1-a)d+d(L1-b)+(A-B).
\tag{500}
$$

As $0\le a,b\le L1$, the remaining two factors each have norm at most $L$. By the triangle inequality and submultiplicativity each step adds at most $\|A-B\|/(2L)$ to the gap. The initial gap is zero, giving the [linear bound](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Amplification.lean#L48).

We use this result between the two balances of (490). The intermediate load built by approximating $|T|$ typically fails to commute with the ideal $Z_\kappa$. Equation (499) still controls the outer iteration.

---

### F.48　Eliminating a spectral input

Choose ranges $M,L>0$. Specify verifiable bounds only on the raw square average and squared trace.

$$
\|T^2\|\le M^2,\qquad
\kappa^2+\|Q\|+2\kappa M\le L^2 .
\tag{501}
$$

**Theorem 147 (Inner and outer polynomial errors).** Let $D$ be the volume amplitude. The inner load and its error satisfy

$$
\begin{aligned}
Z_n&=\kappa^2 1+Q+2\kappa p_n^M(T^2),\\
0&\le Z_n\le Z_\kappa\le L^2 1,\quad
\|Z_\kappa-Z_n\|\le2\kappa\eta_n(M).
\end{aligned}
\tag{502}
$$

For outer precision $m$ choose the following count and observable.

$$
\begin{aligned}
n&=\left\lceil2\|D\|^2\kappa M m(m+2)/L\right\rceil,\\
A_m&=D^*\big(p_m^L(Z_n)-\kappa 1\big)D .
\end{aligned}
\tag{503}
$$

**Proof.** Equation (502) follows from (497) and $|T|\le M1$. Apply (499) to the two loads and multiply on the sides by the amplitude and its adjoint. Then

$$
\begin{aligned}
Y_m&=D^*(p_m^L(Z_\kappa)-\kappa 1)D,\\
\|A_m-Y_m\|&\le\|D\|^2\frac{m\kappa\eta_n(M)}L
\le\frac1{m+2}.
\end{aligned}
\tag{504}
$$

At zero bias no inner steps are needed. Neither the range choices nor the finite settings use the energy to be measured.

### F.49　Operations restricted to the current slice

**Theorem 148 (Accessible settings independent of preparation).** For a dense slice of Theorem 111 choose self-adjoint slice observables $A'_m$ satisfying the following bounds independently of the preparation. A channel passing Theorem 115 can recover the expectation of $A_m$ exactly.

$$
\|j_t(A'_m)-A_m\|\le\frac1{m+2},\qquad
\|j_t(A'_m)-Y_m\|\le\epsilon_m=\frac2{m+2} .
\tag{505}
$$

At each stage read $\mathcal P(A'_m)$ using two symmetry gains as in (486). In the channel model replace $A'_m$ by the common predictor in (427). Form the corrected local report

$$
\begin{aligned}
q_m&=\frac{\mathcal P(A'_m)-\epsilon_m}{8\pi G},\\
0&\le e_x(\omega)-q_m
\le\frac{\eta_m(L)\,\omega(D^*D)+2\epsilon_m}{8\pi G}.
\end{aligned}
\tag{506}
$$

**Proof.** Density gives approximants and taking self-adjoint parts cannot increase the error. Apply (504) and the triangle inequality for (505). States contract on self-adjoint observables. The downward correction therefore costs at most $2\epsilon_m$. Sandwich (497) with $D$ and take expectations for the first term. In the channel case use [exact lifting and the same certificate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L34).

Finiteness refers to operations and settings per stage. Exact gains are still statistical optima. Finite sampling errors require a separate analysis.

---

### F.50　Limits, integration and scanning

**Theorem 149 (Readout without a spatial dominating function).** Clip the corrected values to $w_m=\max(0,q_m)$ and assume measurable stages. Every scan and register passing (445) and (446) satisfies

$$
\lim_{m\to\infty}D_{\mathrm{scan}}(w_m\circ u)
=\int_X e_x(\omega)\,d\mu(x)\ \in[0,\infty] .
\tag{507}
$$

**Proof.** By (506), pointwise $0\le w_m\le e_x(\omega)$ and convergence holds to the integrand. The stages need not be monotone. Theorem 123 lets us compare all integrals on one slice. Hence

$$
\int e_x\,d\mu\le\liminf_m\int w_m\,d\mu
\le\limsup_m\int w_m\,d\mu\le\int e_x\,d\mu .
\tag{508}
$$

No dominated convergence theorem is needed. An infinite limit here certifies divergence and cannot count as a finite energy.

**Measurable settings.** In the dense-slice case it suffices that each $A_m(x)$ be strongly measurable. Approximate pointwise by simple functions and choose the first index entering half the slice tolerance. Approximate each simple value in the slice within the other half. The index sets are measurable and each stage uses at most countably many settings. Any real postprocessing is therefore measurable. [This selection](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FinitePorts.lean#L44) requires no topology on the slice algebra.

### F.51　Numerical check of a noncommuting instrument

Use the Pauli matrices $X,Y,Z$ with $8\pi G=1$ and $\kappa=1/2$. Take the sample and amplitude

$$
B=\operatorname{diag}(1+Z,X,0),\qquad D=(1+Y)/2 .
\tag{509}
$$

Take the first basis state. Equation (483) gives $T=1+Z+X$ and $Q=(27+6X+18Z)/5$, while $|T|=\sqrt2\,1+(X+Z)/\sqrt2$. The quadratic load and absolute trace do not commute. Choose $M=3,L=4$. The plot compares direct matrix iteration in (503) with an independent calculation using separate eigenvalues for the two layers.

![Figure 33　Left, five finite stages and the limit. Right, actual error after correction and the certificate in (506), on logarithmic scales.](figures/intrinsic-nested.svg)

*Figure 33　Left, five finite stages and the limit. Right, actual error after correction and the certificate in (506), on logarithmic scales.*

For $m=64$ the inner count is $3168$, giving $0.961103$ after correction. Independent square roots give $0.991406$. The gap $0.030303$ is below the certificate $8/66$. The first report is about $-0.49133$ and enters the integral as zero after clipping. This is a bounded matrix check. Theorems 145–149 establish convergence.

---

### F.52　From isolation tests to static quantum readings

**Theorem 150 (Complete quantum protocol).** In a common history representation specify marked log-length observables $\mathcal L_d(t,x)$, a positive real lapse $N$ and fixed rules obtaining the frame and $C,D$ from the full current length field. Assume norm differentiability of the six log lengths and the local ranges and measurability above. Choose distinguishable history preparations. Either route below suffices.

**Field dynamics.** Internal operations, response and isolation as in Theorem 111 give slice density and gain conservation. Apply (505)–(508) to strongly measurable polynomial settings. **Joint output.** The complete representation and outgoing tests at every time in Theorem 115 give identification and conservation. Apply (427) and use measurable finite-stage reports.

$$
\begin{aligned}
d_j^\top H d_j&=N^{-1}\partial_t\mathcal L_{d_j},\\
\mathcal L_d(s,x)&=\mathcal L_d(t,x)\ \ (\forall d,x,\ s,t\in J)
\ \Longrightarrow\ E_\kappa(s)=E_\kappa(t).
\end{aligned}
\tag{510}
$$

**Proof.** Linear inversion (244) gives the first line. Both routes transport a positive reference and provide [finite-stage readout](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Protocol.lean#L27) of (494). Fix one history state $\omega$. If all marked observables stay fixed on an open time interval $J$ then $H=0$, while $C,D$ and the integral stay fixed. [This step](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumFull.lean#L30) permits nontrivial matter evolution.

The result is rigorous in a bounded-operator model. Constructing the full data and verifying the experimental premises in a theory of quantum gravity remain physical questions.

### F.53　Comparison with gravitational mass in spherical symmetry

Return to classical spacetime. To test (450) independently, connect the same rulers to another instrument. It fixes a geometric sphere and measures spacetime sectional curvature in its tangent plane. Use a general local spherically symmetric metric.

$$
\begin{aligned}
ds^2&=-N^2dt^2+A^2dr^2+R^2d\Omega^2,\\
T&=N^{-1}\partial_t,\qquad X=A^{-1}\partial_r .
\end{aligned}
\tag{511}
$$

Here $N,A,R$ are smooth and positive and $R$ is the areal radius. Write $\alpha=X\log N$, $h=T\log A$, $u=T\log R$ and $b=X\log R$. As $[T,X]=\alpha T-hX$ we have $Tb-Xu=\alpha u-hb$.

**Theorem 151 (Angular and radial contributions to curvature).** Denote the Einstein tensor by $\mathcal G$. For the angular section $P$ and the radial section $W$ one has

$$
\begin{aligned}
P&=R^{-2}+u^2-b^2,\qquad W=hu-Xb-b^2,\\
B&=\operatorname{diag}(P,W,W),\\
m&=\mathcal G_{TT}=P+2W,\qquad v=\tfrac45(P-W)^2 .
\end{aligned}
\tag{512}
$$

**First step.** Use unit angular vectors $Y,Z$. The metric gives intrinsic block $\operatorname{diag}(R^{-2}-b^2,-Xb-b^2,-Xb-b^2)$. Substitute $H=\operatorname{diag}(h,u,u)$ in (403) and use (458). We check the contraction including the time components next.

---

### F.54　Curvature contraction with mixed entries retained

In the orthonormal frame of (511) we have $\nabla_T T=\alpha X$ and $\nabla_X T=hX$. For $D=Y,Z$ we have $\nabla_D T=uD$ and $\nabla_D X=bD$. The angular connection coefficient is $\cot\theta/R$. The remaining entries follow from metric compatibility, absence of torsion and the frame definitions.

$$
\begin{aligned}
D_0&=Th+h^2-X\alpha-\alpha^2,&D_1&=Tu+u^2-\alpha b,\\
J_T&=Tb+ub-\alpha u,&J_X&=Xu+bu-hb .
\end{aligned}
\tag{513}
$$

**Proof of Theorem 151 continued.** Apply $\mathcal R(i,j)k=\nabla_i\nabla_jk-\nabla_j\nabla_ik-\nabla_{[i,j]}k$ to each frame triple and contract the first and last indices. The scalar curvature is $2D_0+4D_1+4W+2P$, giving

$$
\begin{aligned}
\mathcal G_{TT}&=P+2W,&\mathcal G_{XX}&=-2D_1-P,\\
\mathcal G_{TX}&=-2J_T,&\mathcal G_{XT}&=-2J_X,\\
\mathcal G_{YY}&=\mathcal G_{ZZ}=-D_0-D_1-W .
\end{aligned}
\tag{514}
$$

Other entries vanish. For one radius field the commutator makes the two $J$ quantities equal. Keeping them separate until now tests each derivative sign individually. Lean checks the [frame contraction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Einstein.lean#L23) component by component. An independent symbolic calculation starts with the coordinate metric, constructs its connection and curvature, then returns to the frame.

### F.55　Calibrating a sphere with a dilute uniform source

Fix $R$. An instrument takes a signed angular curvature signal $s$ and returns $f_R(s)$. Stack two known signals and measure the slope in the dilute homogeneous source limit. Stacking occurs at the comparator and requires no superposition of spacetimes.

$$
\begin{aligned}
f_R(x+y)&=f_R(x)+f_R(y),\\
\left.\frac d{d\rho}f_R(8\pi G\rho/3)\right|_{\rho=0}
&=4\pi R^3/3 .
\end{aligned}
\tag{515}
$$

**Theorem 152 (Angular calibration and Misner–Sharp mass).** For $G>0$ the unique reading passing both tests is

$$
M=f_R(P)=\frac{R^3 P}{2G}=
\frac{R}{2G}(1+U^2-q^2),\qquad U=TR,\quad q=XR .
\tag{516}
$$

**Proof.** The slope test makes $f_R$ differentiable at zero with derivative $R^3/(2G)$. Additivity transports the same derivative to every point and gives $f_R(0)=0$. The mean value theorem fixes the [unique linear function](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallScale.lean#L41). Substitution of (512) identifies the standard spherical mass [12,13].

Recover the angular minor with the first seven offsets of Theorem 108 and add intrinsic angular curvature to get $P$. Opposite biases separately give $\mathcal G_{TT}$. [Both readings](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallRead.lean#L62) can start from one conserved reference. Uniqueness here depends on (515).

---

### F.56　Two mass derivatives without an asymptotic boundary

**Theorem 153 (Normal-frame invariance and local power).** At a fixed geometric sphere the mass is invariant under radial Lorentz frame changes and reversal of the spatial normal. Its two derivatives are

$$
\begin{aligned}
TM&=\tfrac{R^2}{2G}\big(q\mathcal G_{TX}-U\mathcal G_{XX}\big),\\
XM&=\tfrac{R^2}{2G}\big(q\mathcal G_{TT}-U\mathcal G_{XT}\big).
\end{aligned}
\tag{517}
$$

**Proof.** For $c^2-d^2=1$ the transformed derivatives are $(cU+dq,\pm(dU+cq))$. Their squared difference is [unchanged](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L36). Differentiate (516), using

$$
\begin{aligned}
TP&=-2u/R^2+2uTu-2bTb,\\
XP&=-2b/R^2+2uXu-2bXb .
\end{aligned}
\tag{518}
$$

Collect $3uP+TP$ and $3bP+XP$ using (514) to obtain (517). No mass balance law is assumed. With vanishing radial energy transport let $P_r$ be effective radial pressure by the Einstein equation. Then

$$
TM=-4\pi R^2 U P_r .
\tag{519}
$$

On a marked static interval $u=Tb=0$ and the [angular reading is constant](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L86). A momentarily stationary radius gives only $u=0$. With transport present this alone does not yield the static conclusion.

### F.57　When a shell integral matches its outer sphere

**Theorem 154 (Agreement of shells and sphere).** On a fixed slice use proper distance $\ell$ from a centre with $R(0)=0$ to $\ell=L>0$. Assume positive interior radius, the indicated derivatives and $\mathcal G_{XT}=0$. Require continuous mass through both endpoints with zero central limit and an integrable shell reading. Then

$$
\int_0^L 4\pi R^2 q\,\frac{\mathcal G_{TT}}{8\pi G}\,d\ell
=f_{R(L)}(P(L)),\qquad q=XR .
\tag{520}
$$

**Proof.** Recover the signed $\mathcal G_{TT}$ with the two unit biases in (438). Multiplication by the geometric weight yields the radial derivative in (517). Integrate and use (516). The [proof of agreement](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L61) allows singular frame coefficients at the centre.

**Theorem 155 (Unique shell weight on a round three-sphere).** Matching every angular radius on a round three-sphere forces any continuous weight depending only on $q$ to equal $q$ itself.

$$
\int_0^\alpha3\sin^2 x\,w(\cos x)\,dx=\sin^3\alpha
\quad (0\le\alpha\le\pi).
\tag{521}
$$

**Proof.** Differentiate on the interior and extend by continuity to get $w(q)=q$. Direct integration proves sufficiency. Beyond the equator the weight is negative. The entire sphere integrates to zero, distinguishing signed shell mass from a positive volume calibration.

---

### F.58　Two readings on the same static star

Take a uniform-density star of radius $R$. Put $c>0$, $x=cR^2\le3/4$, $m_0=cR^3/2$ and $s=\sqrt{1-x}$. Use areal coordinate $r$ and set $q=1/A$. Choose the interior and exterior metrics by

$$
\begin{aligned}
r\le R,\quad q&=\sqrt{1-cr^2},\qquad N=(3s-q)/2,\\
r\ge R,\quad q&=N=\sqrt{1-2m_0/r}.
\end{aligned}
\tag{522}
$$

**Theorem 156 (Exact static source and vacuum exterior).** The interior obeys the dominant energy condition and the exterior is Ricci flat. Every exterior sphere has calibrated mass $M=m_0/G$.

$$
\begin{aligned}
8\pi G\rho&=3c,\quad 8\pi G P_r=3c\frac{q-s}{3s-q},\quad B_{\mathrm{in}}=cI_3,\\
B_{\mathrm{out}}&=\frac{m_0}{r^3}\operatorname{diag}(2,-1,-1).
\end{aligned}
\tag{523}
$$

**Proof.** In each region compute $X=q\partial_r$, $\alpha=qN'/N$ and $b=q/r$ and substitute (522) in (514). All three interior pressures agree. The bounds $1/2\le s\le q\le1$ imply $0\le P_r\le\rho$. At the surface pressure vanishes and $q,N,\alpha$ [agree from both sides](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Star.lean#L58), matching the induced metric and extrinsic curvature. Equation (516) with the exterior $q$ gives the [stellar mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L91).

This uses the classical constant-density solution [49]. Density may jump at the surface. Equation (523) gives one-sided limits there.

### F.59　A strict obstruction from binding energy

**Theorem 157 (The interior already exceeds the exterior mass).** For the star of Theorem 156 any proper-volume additive assignment agreeing with the positive isotropic local standard and adding a nonnegative exterior exceeds $M$, regardless of how strongly it suppresses distant curvature.

$$
\begin{aligned}
E_{\mathrm{core}}&=\int_0^R\frac{3cr^2}{2Gq}\,dr
\ge (1+3x/10)M,\\
\int_0^R q\,\frac{3cr^2}{2Gq}\,dr&=M .
\end{aligned}
\tag{524}
$$

**Proof.** Since $B_{\mathrm{in}}=cI_3$ the local standard gives $3c/(8\pi G)$. Multiply by proper volume. For $0\le y<1$, squaring or convexity gives

$$
(1-y)^{-1/2}\ge1+y/2,\qquad y=cr^2 .
\tag{525}
$$

Integrating the $r^2$ and $r^4$ terms gives the [strict excess](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L78). In the other integral $q$ cancels the proper-volume factor. With $G=R=1$ and $c=1/2$ the sphere mass is $1/4$, while the interior reads at least $23/80$.

This compares proper energy with gravitational mass. It does not describe every microscopic binding process by a local negative density. Setting the entire vacuum contribution to zero still leaves a conflict between positive local addition and the spherical standard.

---

### F.60　What decay is needed at spatial infinity?

**Theorem 158 (Exact convergence criterion on arbitrary volume spaces).** For measurable geometric fields use the convention $\kappa=v=0$ implies $v/(\kappa+\sqrt v)=0$. Then (450) is finite precisely when

$$
\int |m|\,d\mu<\infty,\qquad
\int \frac{v}{\kappa+\sqrt v}\,d\mu<\infty .
\tag{526}
$$

**Proof.** Put $a=|m|$ and $b=v/(\kappa+\sqrt v)$, so that $0\le b\le\sqrt v$ and $v=(\kappa+\sqrt v)b$. The upper bound follows from (443) and $R_\kappa+a+2\kappa\ge\kappa+\sqrt v$. For the lower bound expand the squares to obtain

$$
\begin{aligned}
4((\kappa+a)^2+v)&-(2\kappa+a+b)^2\\
&=4\kappa a+2a^2+2b^2+(a-b)^2+4b(\sqrt v-b).
\end{aligned}
\tag{527}
$$

This proves the [pointwise comparison](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tail.lean#L32)

$$
\tfrac12(a+b)\le R_\kappa(m,v)\le a+b .
\tag{528}
$$

Integrate in the extended nonnegative reals. Bias changes the cost of weak trace-free fields. Zero bias requires $\sqrt v$ integrable. A fixed positive bias on $\sqrt v\le\kappa$ requires $v$ to be integrable. Preservation of distinguishability supplies no upper bound on these spatial integrals.

### F.61　Two tails on the same vacuum exterior

**Theorem 159 (Finiteness threshold outside a star).** For the star of Theorem 156 take $G>0$ and $\kappa\ge0$. Its exterior proper-volume calibration is finite if and only if $\kappa>0$.

$$
v=\frac{36m_0^2}{5r^6},\qquad
J_\kappa(r)=\frac{r^2}{2Gq}\left(\sqrt{\kappa^2+v}-\kappa\right).
\tag{529}
$$

**Proof.** The exterior trace vanishes. Equation (523) gives (529). Since $1/2\le q\le1$, taking the square root directly or rationalizing gives

$$
J_0(r)\ge\frac{m_0}{Gr},\qquad
0\le J_\kappa(r)\le\frac{36m_0^2}{5G\kappa r^4}\quad(\kappa>0).
\tag{530}
$$

From $R$ to infinity the first comparison integral diverges logarithmically. The second converges. This [result](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Infinity.lean#L56) uses only exterior curvature and assumes no finite total.

Take $m_0=1/4$, $\kappa=1$ and $G=R=1$. Equation (530) bounds the full exterior by $3/20$. Yet Theorem 157 rules out agreement with the sphere mass even with a zero exterior reading.

---

### F.62　Two independent tests on a star

![Figure 34　Left, accumulated proper energy and weighted shells compared with sphere mass inside the star. Right, cost per unit radius for the same vacuum exterior on logarithmic axes.](figures/intrinsic-star.svg)

*Figure 34　Left, accumulated proper energy and weighted shells compared with sphere mass inside the star. Right, cost per unit radius for the same vacuum exterior on logarithmic axes.*

Figure 34 uses the values in Theorem 157. The vertical gap at $r=R$ on the left is already determined inside the material. On the right a positive bias changes the weak-field response. Extending the range increases the discrepancy between the two calibrations.

**How to falsify a proposal.** Requiring every exterior sphere to give the same mass rules out any net excess from the vacuum by test (520). Another requirement might assign strictly positive volume weight to tides in every direction. Then nonzero vacuum sections add to the reading. The same original signals can discriminate between these requirements.

### F.63　Zero flux permits infinity or zero

**Theorem 160 (Product and flat spaces).** Let space be the static product $\mathbb R\times S^2(R)$ with $R>0$ and spacetime metric $-dt^2+dz^2+R^2d\Omega^2$. On each constant-time slice every scan passing the volume tests gives infinity. On a static flat three-torus the same calibration is identically zero.

$$
\mathcal G=R^{-2}\operatorname{diag}(1,-1,0,0),\qquad
H=0,\qquad B=R^{-2}\operatorname{diag}(1,0,0).
\tag{531}
$$

**Proof.** In (514) the sphere radius is constant and the flat two-dimensional factor has zero connection coefficients in this frame. Only the sphere section remains. The dominant energy condition holds, axial pressure equals minus the energy density and energy flux through each cross section is zero. The reading per unit proper length is

$$
\lambda_\kappa=4\pi R^2\,\frac{R_\kappa(R^{-2},4/(5R^4))}{8\pi G}>0 .
\tag{532}
$$

Integration over the line [diverges](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55). In a flat static space $B$ vanishes, giving the second result. Both cases allow the same nonzero reference. If an entire universe with no external input counts as isolated, conservation alone guarantees neither finiteness nor strict positivity here.

---

### F.64　Scanning a slice and changing the slice

Compactify the axis of (531) with period $2\pi$. Space is now closed. Change the time label and the events sampled by setting

$$
t=\tau+\tfrac12\sin\tau\sin z,\qquad
u=\partial_z t=\tfrac12\sin\tau\cos z .
\tag{533}
$$

**Theorem 161 (Two finite readings in one spacetime).** These graphs form a smooth spacelike foliation. Despite a constant reading per unit proper length, a complete scan of each leaf yields

$$
E_\kappa(\tau)=\lambda_\kappa\!\int_0^{2\pi}\!\sqrt{1-u^2}\,dz,\quad
0<E_\kappa(\pi/2)\le\tfrac{15}{16}E_\kappa(0).
\tag{534}
$$

**Proof.** We have $|u|\le1/2$, $\partial_\tau t\ge1/2$ and bounded $t-\tau$, so the time map at every axial coordinate is [bijective](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L58). The new normal is a boost in the flat factor. The sphere radius stays fixed. Only the axial rate can be nonzero, so all second minors vanish and (532) is unchanged.

Integrate using $1-u^2\le\sqrt{1-u^2}\le1-u^2/2$ and $\int_0^{2\pi}\cos^2z\,dz=\pi$. Theorem 123 compares samples of one geometric slice. Proper axial length changes in the new foliation, keeping (534) consistent with the static theorem.

### F.65　Ten balls rule out exact agreement in a closed universe

On a round three-sphere put $R=a\sin\alpha$. Then $q=\cos\alpha$ and $U=u\sin\alpha$. By (516) closed balls about any centre have the same target

$$
M_0=\frac{a(1+u^2)}{2G}>0,\qquad
M(\alpha)=M_0\sin^3\alpha,\quad 0<\alpha\le\pi/2 .
\tag{535}
$$

**Theorem 162 (A measurable test with ten closed balls).** If a finite nonnegative measure matches (535) within relative error $\delta$ on the following ten balls, then $\delta\ge5/59$.

**Proof.** Embed the unit three-sphere in Euclidean four-space with coordinates $x_j$. Centre eight caps on the signed axes and take $\pm x_j\ge\sqrt5/3$. The angular radii have sine $2/3$. The caps are disjoint since a squared coordinate of at least $5/9$ excludes another such coordinate. Opposite signs on the same axis also exclude one another.

Cover the space by two opposite closed hemispheres. No zero-mass assumption on the equator is needed. Combining the [bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L80) gives

$$
8(1-\delta)(2/3)^3 M_0\le\mu(S^3)\le 2(1+\delta)M_0 .
\tag{536}
$$

Rearrangement gives the bound. This finite list alone excludes an exactly additive positive assignment even with nonuniform weights.

---

### F.66　An angular law from four-dimensional volume

To find the least possible error divide masses by $M_0$ and let $\mu$ denote a competing measure in these units. Sample $w$ uniformly in the solid unit four-ball and denote the law of $w/\|w\|$ by $\sigma$. Assign any direction at the origin.

**Theorem 163 (Closed-ball volume fraction at every centre).** Write $C(x,\alpha)=\{y:x\cdot y\ge\cos\alpha\}$. For any unit vector $x$ and radius in (535),

$$
\sigma(C(x,\alpha))=F(\alpha)=\frac{\alpha-\sin\alpha\cos\alpha}{\pi} .
\tag{537}
$$

**Proof.** An orthogonal reflection preserves volume and moves the centre to the first axis. Slice along its coordinate $s$ and cancel the unit three-ball volume. The integral over the full ball is $3\pi/8$. The cone wall limits the first sections and the ball wall the remaining ones, giving numerator

$$
\int_0^{\cos\alpha}\!(s\tan\alpha)^3\,ds+
\int_{\cos\alpha}^1(1-s^2)^{3/2}\,ds
=\tfrac34\int_0^\alpha\sin^2 t\,dt .
\tag{538}
$$

At a hemisphere omit the first term. Put $s=\cos t$ in the second integral and integrate by parts to cancel the first term. Division gives the [formula](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L39) from Euclidean volume.

### F.67　Averaging over centres with arbitrary mass distributions

**Theorem 164 (Necessary constraint for every finite competitor).** Let $\mu$ be any finite nonnegative Borel measure. Suppose that for every centre and every radius in (535)

$$
\left|\frac{\mu(C(x,\alpha))}{\sin^3\alpha}-1\right|\le\delta .
\tag{539}
$$

Then the total $W=\mu(S^3)$ satisfies

$$
\tfrac{3\pi}{2}(1-\delta)\le W\le 2(1+\delta).
\tag{540}
$$

**Proof.** Integrate over centres against $\sigma$. The incidence set is closed, the indicator bounded and both measures finite, so integration order may be exchanged. By $x\cdot y=y\cdot x$ and (537),

$$
\int\mu(C(x,\alpha))\,d\sigma(x)=W F(\alpha).
\tag{541}
$$

Hemispheres give the upper bound. For small angles use $[0,\alpha]$ and $\cos\alpha\le\cos t\le1$ to bound the integral weighted by $\sin^2t$, giving

$$
\cos\alpha\, F(\alpha)\le\tfrac{2}{3\pi}\sin^3\alpha\le F(\alpha).
\tag{542}
$$

Sending the angular radius to zero yields the lower bound. No uniformity or density assumption on $\mu$ was used.

---

### F.68　The least possible worst-case error

**Theorem 165 (Sharp minimax value).** Among all finite nonnegative Borel measures the least tolerance in (539) and an attaining distribution are

$$
\delta_*=\frac{3\pi-4}{3\pi+4},\qquad
\mu_* = W_*\sigma,\qquad W_*=\frac{12\pi}{3\pi+4} .
\tag{543}
$$

**Proof.** Nonemptiness of (540) requires $\delta\ge\delta_*$. At equality its endpoints both equal $W_*$. Attainment requires ruling out larger errors at intermediate radii.

$$
\frac{2}{3\pi}\le\frac{F(\alpha)}{\sin^3\alpha}\le\frac12 .
\tag{544}
$$

For the lower bound use (542). For the upper put $g(\alpha)=\frac12\sin^3\alpha-F(\alpha)$. Its endpoint values vanish and its derivative is $\sin^2\alpha(3\cos\alpha/2-2/\pi)$. The parenthesis changes sign once from positive to negative, hence $g\ge0$. Multiplying (544) by $W_*$ gives endpoints $1-\delta_*$ and $1+\delta_*$, proving the [minimax claim](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60).

Optimality refers to the specified experiment. Absolute errors, a finite list of radii or weights that depend on the chosen centre lead to different problems.

### F.69　Why singular distributions cannot help

**Theorem 166 (Uniqueness and stability of the optimum).** Assume (539) with $\delta\le1$ and put $c_\delta=3\pi(1-\delta)/2$. Every Borel set $A$ then satisfies

$$
0\le \mu(A)-c_\delta\sigma(A)
 \le\tfrac{3\pi+4}{2}(\delta-\delta_*).
\tag{545}
$$

**Proof.** Let $U$ be open and $K$ a compact subset. All sufficiently small balls centred in $K$ lie in $U$. Restrict $\mu$ to $U$ and apply the average (541), retaining only these centres for the lower bound. Thus

$$
\mu(U) F(\alpha)\ge \sigma(K)(1-\delta)\sin^3\alpha .
\tag{546}
$$

By (542) let the radius decrease to zero to get $\mu(U)\ge c_\delta\sigma(K)$. Finite Borel measures on compact metric spaces are regular. Take the supremum over compact subsets, then the infimum over open supersets for the lower bound in (545).

Apply the lower bound to the complement and (540) to the whole space for the upper bound. In particular at $\delta=\delta_*$ the remainder vanishes everywhere and $c_\delta=W_*$, so the [optimal measure is unique](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86). Competitors with atoms or singular components were allowed.

---

### F.70　Three calibrations in a closed universe

![Figure 35　Signed relative errors for different total weights on the same round three-sphere. From the small-ball limit to the hemisphere, the optimum balances opposite endpoint errors.](figures/intrinsic-caps.svg)

*Figure 35　Signed relative errors for different total weights on the same round three-sphere. From the small-ball limit to the hemisphere, the optimum balances opposite endpoint errors.*

**Local density.** Equation (462) gives $W=3\pi/2$. The small-ball error vanishes in the limit and the hemisphere error is $3\pi/4-1$. **Hemisphere match.** Taking $W=2$ gives exact hemispheres but a limiting signed error $4/(3\pi)-1$ for small balls. **Minimax.** Theorem 165 gives the third curve.

Each distribution is proportional to $\sigma$ and each total varies as $a(1+u^2)$. All are constant when every directional scale is fixed. Their absolute values differ. The same closed universe thus tests whether conservation can select a unique energy.

### F.71　Do nonlinear data at a single point suffice?

Theorem 157 concerns local additive calibration. Change the experiment and use a small vacuum neighbourhood to estimate one spherical mass. Can the neighbourhood shrink to just the values of $C,H$ at a point?

**Theorem 167 (Exact degeneracy of static exteriors).** Set $G=1$. Even knowing that the star belongs to the constant-density family of Theorem 156, no function of the two point tensors returns the stellar mass in every vacuum exterior.

$$
\begin{aligned}
(c_1,R_1,r_1)&=(1/8,1,2),& M_1&=1/16,\\
(c_2,R_2,r_2)&=(1/8,2,4),& M_2&=1/2 .
\end{aligned}
\tag{547}
$$

**Proof.** The compactnesses are $1/8$ and $1/2$. At each specified vacuum point take the radial direction first in the orthonormal frame. Equation (523) gives

$$
H_1=H_2=0,\quad C_1=C_2=\tfrac1{128}\operatorname{diag}(2,-1,-1).
\tag{548}
$$

Thus repeated trials of (405) or (438) at any common settings with the same reference give identical data. Equal inputs cannot yield these two different masses, a [contradiction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42). One may still measure area, radial distance or derivatives separately.

---

### F.72　Areal radius from neighbouring gains

Assume the four components of $\mathcal G$ in the two-dimensional normal plane vanish at the measured sphere. Ricci flatness suffices. Use the angular plane of the symmetry orbits with signed sectional curvature $P$. Write $p_t=TP$ and $p_x=XP$. Here $R$ is the local areal radius.

**Theorem 168 (Spherical mass from three numbers).** For $P\ne0$ these data recover radius and mass, independently of radial boosts and orientation.

$$
D=P+\frac{p_x^2-p_t^2}{9P^2},\qquad
R=D^{-1/2},\qquad M=\frac{P}{2G D^{3/2}} .
\tag{549}
$$

**Proof.** From (512) we have $W=-P/2$ and $v=9P^2/5$. Substitute the remaining components of (514) and differentiate the angular curvature to get

$$
p_t=-3uP,\qquad p_x=-3bP,\qquad
D=P+b^2-u^2=R^{-2} .
\tag{550}
$$

Equation (516) now gives the mass. The signed difference of derivative squares is frame invariant. At $P=0$ return zero mass directly, without inferring a radius from (549). Neither staticity nor a vanishing mass derivative was assumed.

### F.73　From the conserved reference to three measurements

**Experiment.** At the event take local curves along $T$ and $X$, with proper time or proper radial distance as their parameters there. They meet at parameter zero. Nearby measurements need not all be in vacuum. Recover $P$ by (401), (407) and the independently measured intrinsic angular section. Take differences of the decoded sections.

**Theorem 169 (Derivative readout on local probes).** Let $\widehat P_\gamma(s)$ be the decoded value along a probe, referenced to a common pair of distinguishable preparations. Assume conservation of this positive reference, differentiability of the frame data at the intersection and derivatives aligned with the two frame directions. Then

$$
\widehat P_T(0)=P,\qquad
\widehat P_T'(0)=p_t,\qquad \widehat P_X'(0)=p_x .
\tag{551}
$$

**Proof.** Theorem 108 gives equality at every probe point, without differentiability of the individual gains. Along either probe write $R'=aR$. Differentiating (512) gives

$$
\widehat P_\gamma'=-2a/R^2+2u u'-2b b'.
\tag{552}
$$

Take $a=u,b$ in turn to get (551). Under Theorem 168 substitution into (549) [returns sphere mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sounding.lean#L93). Local mass measurements with curvature invariants have precedents [50]. Here the question is how the gain experiments supply the required data.

---

### F.74　Conservation along arbitrary paths in vacuum

**Theorem 170 (A mass identity across slices).** In a spherical region suppose every event satisfies the normal-plane field conditions of Theorem 168. Assume a path of the kind specified below connects any two events. Their readings (549) coincide with the zero-section convention of Theorem 168.

On a connected open parameter interval let the normal component of the tangent be $A T+B X$. Here $A,B$ are scalar coefficients unrelated to the earlier tensor notation. Angular motion leaves the scalars unchanged. Require only the kinematics of three geometric quantities

$$
R'=(Au+Bb)R,\qquad
u'=A Tu+B Xu,\qquad b'=A Tb+B Xb .
\tag{553}
$$

**Proof.** Split (552) by direction and apply (550). This gives $P'=-3(Au+Bb)P$ even at zero section. By the product rule

$$
\frac{d}{ds}\frac{R^3P}{2G}=
\frac{R^3}{2G}\big(3(Au+Bb)P+P'\big)=0 .
\tag{554}
$$

The mean value theorem gives [agreement between the events](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumPath.lean#L70). No division by radial speed, time speed or Lorentz norm of the gradient occurred. Zero or null gradients are allowed. With matter crossing the region the source terms in (517) must be checked.

### F.75　When even the survey weights can vary

**Theorem 171 (Gravitational mass by any probability survey in the region).** Assume the device hypotheses of Theorem 111, zero external forcing and a distinguishable pair of history preparations. In the region of Theorem 170 perform the experiment of Theorem 169 at each selected event. With visit label $y$, any probability law $\nu$ and local reading $\widehat M(y)$, equip an arbitrary reference sphere $x$ with a comparator passing (515). Then

$$
\int \widehat M(y)\,d\nu(y)=
f_{R(x)}(P(x))=\frac{R(x)^3 P(x)}{2G} .
\tag{555}
$$

**Proof.** Theorem 111 gives identification of history states. The reference step in Theorem 125 supplies one $i>0$ on every probe even with different acquisition times. Equation (551) and Theorem 168 give the local sphere mass. By Theorem 170 the integrand is constant. Probability integration preserves it. Theorem 152 [completes the chain](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71).

Every sample estimates one quantity. In contrast, (450) adds local contributions by volume. Even a point distribution works here, though the event still requires local probes. Outside the star of Theorem 156, (555) recovers its full gravitational mass. A general closed universe need not contain such a vacuum region.

---

### F.76　Choosing a reference curvature from the recovered radius

Theorems 122 and 159 leave a question. Can the stellar volume tail be controlled without an external fixed length? On this vacuum exterior it can. Use the three numbers in (549) to set the instrument.

**Theorem 172 (Covariance and integrability with local bias).** Fix dimensionless $d>0$ and choose $\kappa=dD$. Under a similarity of the sample the bias automatically scales as curvature. On the exterior of Theorem 156 the bias equals $d/r^2$ and

$$
0\le J_{d/r^2}(r)\le \frac{36m_0^2}{5Gd\,r^2},
\qquad
\int_R^\infty J_{d/r^2}(r)\,dr<\infty .
\tag{556}
$$

**Proof.** If lengths scale by $1/b$ with $b>0$, (549) gives

$$
D(b^2P,b^3p_t,b^3p_x)=b^2D(P,p_t,p_x) .
\tag{557}
$$

Equation (444) gives covariance of the response. Substitute the local bias at each radius into (530) and compare with an integrable function for [(556)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L63). This varies the bias with position, outside the fixed-bias hypothesis of Theorem 122.

The dimensionless factor remains a choice. This gives convergence for these exteriors and leaves the interior excess in Theorem 157 intact.

### F.77　Exactness and stability of three readings

**Theorem 173 (Unbounded mass at any positive absolute noise).** Give each of $P,p_t,p_x$ a positive absolute error allowance. In the absence of an independent distance or mass range a report of three zeros is compatible with arbitrarily large stellar mass. Every real estimator has unbounded worst-case absolute error.

**Proof.** In fixed numerical units choose $\varepsilon>0$ no larger than any tolerance. Set $G=1$. Take stellar radius $R$, choose $c=1/(2R^2)$ and measure at $r=2R$. Compactness stays one half. Equations (523) and (550) yield

$$
M=R/4,\qquad P=\frac{1}{16R^2},\qquad
p_t=0,\qquad p_x=-\frac{3q}{32R^3} .
\tag{558}
$$

For any desired lower bound $L$ choose $R>\max(1,4L,1/\varepsilon)$. Since $0<q\le1$, all absolute signals fall below tolerance while the true mass exceeds $L$. Taking the lower bound past the estimate at the zero report plus any proposed error gives the [claim](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distant.lean#L83).

The centres are regular and the observing distance grows with the stars. Fixing a star and a bounded observing region changes the problem.

---

### F.78　Optimal report for independent intervals

Consider a different instrument specification. It gives two closed intervals $P\in[p_-,p_+]$ and $D\in[d_-,d_+]$ with $0<p_-\le p_+$ and $2p_+\le d_-\le d_+$. Here the combination in (549) has been calibrated. Absolute tolerances in Theorem 173 do not directly imply this specification.

**Theorem 174 (Attainable error bounds on regular stars).** Given only those intervals, the smallest enclosing mass interval in the vacuum exteriors of Theorem 156 is

$$
M_-=\frac{p_-}{2G d_+^{3/2}},\qquad
M_+=\frac{p_+}{2G d_-^{3/2}} .
\tag{559}
$$

**Proof.** Equation (549) gives monotonicity. It remains to realize the corners physically. For any pair $P,D$ in the rectangle use observation radius, stellar radius and density parameter

$$
r=D^{-1/2},\qquad R=2r/3,\qquad c=27P/8 .
\tag{560}
$$

Since $cR^2=3P/(2D)\le3/4$ the star is regular. Equation (523) gives angular section $P$. Thus both endpoints are [attained](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/PriceBand.lean#L35). The midpoint uniquely minimizes absolute worst-case error with radius half the width. Any other report lies farther from one endpoint.

### F.79　Measurement precision and gravitational calibration

![Figure 36　Left, rising mass and falling angular section and gradient in Theorem 173. Right, independent intervals in Theorem 174. A regular star realizes every point of the rectangle.](figures/intrinsic-probes.svg)

*Figure 36　Left, rising mass and falling angular section and gradient in Theorem 173. Right, independent intervals in Theorem 174. A regular star realizes every point of the rectangle.*

With $G=1$, $P\in[0.08,0.12]$ and $D\in[0.25,1]$, (559) gives $M\in[0.04,0.48]$. The midpoint is $0.26$ with worst-case error $0.22$. Substituting the two separate midpoints into (549) gives about $0.1012$, with worst-case error about $0.3788$.

**Check.** Mass and section in the plot use fixed units. Construct stars at the two corners with (560), then insert the measured angular section and derivatives into (549). This tests source realization separately from receiver arithmetic.

---

### F.80　From a material centre to infinity

We now connect the finite shell experiment of Theorem 154 to the vacuum reading of Theorem 171. In the spherical metric (511) label spheres by $\xi\in(0,\infty)$. The radial spacing is $A\,d\xi$ and the lapse is $N$, both positive. Let $j$ denote the local frame data in (512)–(514). The slices can change with time.

**Theorem 175 (Two derivatives in the measured coordinates).** Write $u=T\log R$ and $b=X\log R$ for angular rate and radial logarithmic derivative. Put $\mathcal M=R^3P/(2G)$. Kinematic alignment of derivatives of the primitive data in the two frame directions gives

$$
\begin{aligned}
\partial_\xi\mathcal M&=
\frac{A R^3}{2G}(b\mathcal G_{TT}-u\mathcal G_{XT})=:J,\\
\partial_t\mathcal M&=
\frac{N R^3}{2G}(b\mathcal G_{TX}-u\mathcal G_{XX}) .
\end{aligned}
\tag{561}
$$

**Proof.** Use $\partial_\xi R=AbR$ and $\partial_t R=NuR$, differentiate $u,b$ along the corresponding frame directions and substitute (514). This gives the weighted version of (517). Both the [radial](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L50) and [temporal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L62) proofs retain the mixed entries.

Here $\mathcal M$ comes from the angular calibration. The whole-body instrument below adds local values of $J$ without a mass supplied at any sphere.

### F.81　Measuring one layer

**Theorem 176 (Two biases and a local momentum correction).** Let $D_\pm=i/S_{\pm1}-1$ be the two readings in (438) with a preserved positive reference. Also measure $Xu$ in a spatial neighbourhood. The independent shell readout is

$$
J=\frac{A R^3}{2G}
\left[b\,\frac{D_+-D_-}{4}+2u(Xu+bu-hb)\right].
\tag{562}
$$

Suppose $b\ge0$ and $\mathcal G_{TT}\ge0$ and pass either of the following tests at each point. Then $J\ge0$.

$$
\mathcal G_{XT}=0\quad\text{or}\quad
\left(|u|\le b,\quad|\mathcal G_{XT}|\le\mathcal G_{TT}\right).
\tag{563}
$$

**Proof.** Recover the signed trace using (438). Substituting the mixed component of (514) into (561) gives (562). On the second branch $u\mathcal G_{XT}\le |u|\,|\mathcal G_{XT}|\le b\mathcal G_{TT}$. The first needs no assumption that the sphere is untrapped and gives

$$
J=4\pi A R^2 (XR)\,\frac{\mathcal G_{TT}}{8\pi G} .
\tag{564}
$$

The weight comes from differentiating sphere mass and removes precisely the interior excess in (524). The sign conclusion depends on local source tests beyond isolation.

---

### F.82　Deriving spatial integrability

State the central limits on the rulers themselves. Put $R(0)=0$ and require

$$
R\longrightarrow0,\qquad Ru\longrightarrow0,\qquad Rb\longrightarrow1
\quad(\xi\downarrow0).
\tag{565}
$$

**Theorem 177 (Finite measurable gravitational mass on a noncompact slice).** Assume the radial conditions of Theorem 175 and the sign hypotheses around (563). Outside a finite label $L>0$ the Einstein tensor vanishes in the normal plane. Under (565), $J$ is integrable on the entire positive half-line. For any $x>L$ and instrument passing (515),

$$
E_{\mathrm{sph}}=\int_0^\infty J(\xi)\,d\xi
=\mathcal M(x)=f_{R(x)}(P(x))<\infty .
\tag{566}
$$

**Proof.** By (516) and (565) the mass extends continuously to zero at the centre. Outside, (561) vanishes. By the mean value theorem $\mathcal M$ is constant there with value $\mathcal M(x)$, giving a finite limit at infinity. The interior derivative is nonnegative. The fundamental theorem for improper integrals with nonnegative derivative gives [integrability](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136) and the [identity](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L142).

There is no assumption of asymptotic flatness, vanishing curvature at a boundary or a bounded integral. Confinement of the normal source components to a finite label range is substantive.

### F.83　Strict positivity and scan order

**Theorem 178 (Local criterion for positive mass).** Under Theorem 177 the entire positive half-line satisfies

$$
\begin{aligned}
0\le\mathcal M(\xi)&\le E_{\mathrm{sph}},\\
E_{\mathrm{sph}}>0 &\ \Longleftrightarrow\ \exists\,\xi>0,\quad J(\xi)>0 .
\end{aligned}
\tag{567}
$$

**Proof.** The nonnegative derivative and the central limit give a nondecreasing profile constant in the exterior. Zero total forces the profile to vanish throughout and hence its derivative to vanish everywhere. Conversely the absence of any positive layer gives zero integral. A positive value at a point was never assigned positive measure on its own.

**Survey.** The shell reading includes all volume and directional weights. Write $\lambda$ for Lebesgue measure on the positive half-line, $z$ for visits and $\nu$ for survey weights. Apply (445) to all measurable label sets and use a register satisfying (446). For a measurable shell signal and a preserved positive reference $i$,

$$
z_*\nu=\lambda\quad\Longrightarrow\quad
D_{\nu}((\widehat J_i)_+\circ z)=E_{\mathrm{sph}}<\infty .
\tag{568}
$$

Here $\widehat J_i$ uses (562). Nonnegativity makes clipping ineffective on measured layers. The [survey theorem](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L66) checks finiteness before conversion to real numbers to prevent a spurious zero.

---

### F.84　Conservation with a moving material edge

**Theorem 179 (Time conservation without one fixed outer shell).** On a connected open time interval impose the geometry and source tests of Theorems 175–177 at every time. For each $t$ assume a neighbourhood $U_t$ and a finite label $L_t>0$ such that

$$
\mathcal G_{ab}(s,\xi)=0\qquad
(s\in U_t,\ \xi>L_t,\ a,b\in\{T,X\}) .
\tag{569}
$$

Then $E_{\mathrm{sph}}$ is constant throughout. The internal directional rates may be nonzero.

**Proof.** Fix any $x>L_t$ in this neighbourhood. For every $s\in U_t$, Theorem 177 gives $E_{\mathrm{sph}}(s)=\mathcal M(s,x)$ by the radial equation. Independently the time equation in (561) gives

$$
E_{\mathrm{sph}}'(t)=\partial_t\mathcal M(t,x)
=\frac{NR^3}{2G}(b\mathcal G_{TX}-u\mathcal G_{XX})(t,x)=0 .
\tag{570}
$$

The neighbourhood may depend on time. By the mean value theorem the [total agrees throughout](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66). The edge need not be differentiable and internal pressure need not vanish. The proof specifies neither a timelike Killing vector nor a time unit at infinity.

### F.85　From the gain experiment to the mass of a body

**Theorem 180 (The complete argument with matter).** Use the region of Theorem 179 with measurable layer signals. Assume the internal response and generation hypotheses of Theorem 111 and zero external input. For two distinguishable history preparations store their measured gain sum $i$ once. At every subsequent time use it in (562) with any tested survey. The reports agree, are finite and match the weak-source calibration at any sphere outside the material range. One strictly positive layer at any time makes every total positive.

$$
D_{\nu_t}((\widehat J_{i,t})_+\circ z_t)
=E_{\mathrm{sph}}(t)=E_{\mathrm{sph}}(s)=f_{R(s,x)}(P(s,x)) .
\tag{571}
$$

**Proof.** Theorem 111 yields slice identification. The reference step of Theorem 125 gives $i>0$ and reuse across times, layers and settings. For the first equality apply Theorem 176 and (568), then Theorem 179 for the second and Theorem 177 for the last. Positivity follows from Theorem 178. [One formal statement](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57) combines these hypotheses.

This total includes gravitational effects measured through exterior curvature. A space without a centre or an exterior, or one filled with matter everywhere, needs a separate standard.

---

### F.86　One exterior symmetry reading suffices

Choose any exterior sphere in Theorem 180. The receiver knows $G$, areal radius $R$ and stored sum $i$. At local $C,H$ the sender sets $a=0$ in (437) and transmits only $S$.

**Theorem 181 (Single-gain formula for total mass).** For measurement time $t$ and any time $s$ in the same interval,

$$
E_{\mathrm{sph}}(s)=\frac{R(t,x)^3}{2G}
\sqrt{\frac59\left(\frac{i}{S(t,x)}-1\right)} .
\tag{572}
$$

**Proof.** By Theorem 168 the exterior has zero trace and $v=9P^2/5$. Equation (438) now gives

$$
i/S-1=\tfrac95 P^2,\qquad
\frac{R^3}{2G}\sqrt{\tfrac59(i/S-1)}=|\mathcal M| .
\tag{573}
$$

An isolated vacuum event determines only the absolute value here. With the regular centre and admissible sources Theorem 178 supplies the sign. Theorems 177 and 179 give [(572)](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/GainMass.lean#L65). Neither gradient estimates nor transmission of history labels are required.

Equation (549) infers a radius from derivatives. Equation (572) uses the measured radius directly. Each respects the limitation of Theorem 167.

### F.87　Is conservation of the sum needed here?

**Theorem 182 (Exact criterion for use of a stored reference).** Keep the physical conditions of Theorem 177 and suspend gain conservation. Take any present experiment with positive sum $I_t=S+O$. At any exterior sphere $S>0$ and

$$
R^6\frac{O}{S}=\frac{36}{5}\,G^2 E_{\mathrm{sph}}^2 .
\tag{574}
$$

Transmitting only $S$ and using a stored $i$ in place of the present sum gives the exact residual

$$
R^6(i/S-1)-\frac{36}{5}G^2E_{\mathrm{sph}}^2
=\frac{R^6}{S}(i-I_t) .
\tag{575}
$$

**Proof.** By (405), $S$ is positive and $O/S=I_t/S-1$. Apply (573) with the current reference and then (566) to get (574). Subtraction gives (575). Since $R,S$ are strictly positive, the left side vanishes [if and only if](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63) $i=I_t$.

Conservation lets the sender omit one current reading. With both readings the common reference cancels. Equality of physical masses at different times follows from the field equations and exterior conditions. Defining both conserved quantities through the same number would remove the independent check (575).

---

### F.88　An expanding dust ball

We test the whole construction on a Lemaître–Tolman–Bondi dust model [51–53]. Use $t>0$, $\xi>0$, unit lapse and angular scale $R$. Choose the dimensionless initial profile

$$
F(\xi)=\begin{cases}
\xi-\tfrac23\xi^3+\tfrac15\xi^5&0\le\xi\le1,\\
8/15 &\xi>1 .
\end{cases}
\tag{576}
$$

**Theorem 183 (Regular noncompact space).** The following geometry satisfies (565). On every positive-time slice $R$ increases strictly to infinity and $A>0$, so there are no shell crossings.

$$
\begin{aligned}
w&=(t+\xi^2)^{1/3},& u&=\frac{2}{3(t+\xi^2)},\\
R&=Fw^2,& A&=F'w^2+2\xi R u .
\end{aligned}
\tag{577}
$$

**Proof.** Inside $F'=(1-\xi^2)^2$ and the first two derivatives match zero at the edge. Thus $F>0$ and $F'\ge0$. Direct differentiation gives $\partial_\xi R=A>0$ and $\partial_t R=uR$. At the centre both $R$ and $uR$ approach zero and $XR=1$. Outside, $F$ is a positive constant so the [radius is unbounded](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L22). Each slice in the radial coordinate $R$ is Euclidean three-space.

### F.89　Time variation with shear

By (577) the radial and angular logarithmic rates generally differ. Put $h=\dot A/A$ and $b=1/R$. Dots are proper-time derivatives at fixed label. Primes denote label derivatives.

$$
u'=-3\xi u^2,\qquad
h=u-\frac{3\xi R u^2}{A},\qquad
Xu=(h-u)b,\qquad Xb=-b^2 .
\tag{578}
$$

**Theorem 184 (Curvature entirely from rate products).** At every positive time and radius,

$$
\begin{aligned}
\dot u&=-3u^2/2,&\dot h&=u^2/2-hu-h^2,&\dot b&=-ub,\\
C&=0,&H&=\operatorname{diag}(h,u,u),&
B&=\operatorname{diag}(u^2,hu,hu).
\end{aligned}
\tag{579}
$$

**Proof.** Differentiate $w^3=t+\xi^2$. Equation (577) gives $\dot A=u A-3\xi R u^2$. Substitution into $Xu=u'/A$ yields (578). For the derivative of $h$ eliminate $\dot A,\dot u,\dot R$ by the preceding identities. Thus (512) has $P=u^2$ and $W=hu$, and the two mixed entries vanish. The second-order match of (576) makes the radial rate differentiable even at the interface.

Outside, $h=-u/2$. Angular lengths increase, radial lengths decrease and the volume log rate is $3u/2>0$. The directional average alone loses these products.

---

### F.90　Checking the full field equations

**Theorem 185 (A pressureless gravitational source).** In this spacetime take $\Lambda=0$. In the orthonormal frame the Einstein tensor is exactly

$$
\mathcal G=\operatorname{diag}(8\pi G\rho,0,0,0),\qquad
8\pi G\rho=u^2+2hu=\frac{3u^2F'w^2}{A} .
\tag{580}
$$

**Proof.** Substitute (578) and (579) in (514). The time-radial plane gives $\dot h+h^2=u^2/2-hu$ and the time-angular planes give $\dot u+u^2=-u^2/2$. Their sum with $W$ vanishes. Radial pressure drops out by $-2(\dot u+u^2)-P=0$. Finally $A(h-u)=-3\xi Ru^2$ yields (580).

Density is strictly positive for $0<\xi<1$ and vanishes for $\xi\ge1$. In the exterior $P=u^2>0$ so gravitational curvature persists. Changing coordinates by $dR=A\,d\xi+uR\,dt$ gives

$$
ds^2=-dt^2+(dR-uR\,dt)^2+R^2d\Omega^2 .
\tag{581}
$$

Since $R$ is twice continuously differentiable in the label and $A>0$, the local inverse is also twice continuously differentiable at the edge. This explains why higher radial regularity of $A$ in comoving coordinates is unnecessary in the frame calculation.

### F.91　Mass on the entire noncompact slice

**Theorem 186 (Global reading for the dust ball).** Under the experimental assumptions of Theorem 180 use the solution just given. For any $G>0$, positive time, tested change of labels and admissible register, the report is finite, strictly positive and given by

$$
\mathcal M(t,\xi)=\frac{R^3u^2}{2G}=\frac{2F(\xi)^3}{9G},
\qquad E_{\mathrm{sph}}(t)=\frac{1024}{30375G} .
\tag{582}
$$

**Proof.** Use $XR=1$ and (577) for the first identity. Equation (580) then reduces the layer signal in (561) to

$$
J=\frac{A R^2}{2G}(u^2+2hu)
=\frac{2F^2F'}{3G}=\partial_\xi\mathcal M .
\tag{583}
$$

The function is measurable and vanishes at $\xi>1$. Integrate from the centre to any exterior sphere using (576) for the second part of (582). Theorem 180 identifies it with the [full experimental readout](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51). Finiteness here follows from the support in this solution. There is no artificial wall on the integration domain.

On the entire positive time axis, each fixed $\xi>1$ remains in vacuum. The same exterior shell witnesses the condition at every time. No translation of the history is used.

**Worked example.** Two orthogonal states give a reference of one half. At label 2, from time 4 to 60, the radius quadruples and the gain ratio falls by a factor of 4096. Both readings give (582). The probe has no backreaction. [Qubit and dust](https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/LABORATORY.en.md) · [24 Lean proofs](https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/Laboratory.lean) · [Run log](https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/LABORATORY.txt)

---

### F.92　Exchange of the two gains at fixed mass

**Theorem 187 (Strict monotonicity of the two gains).** Fix any exterior label $\xi>1$ and the setting of (572). If $i>0$ is the conserved sum, both angular lengths increase and the radial separation decreases throughout the positive time axis. Symmetry gain increases and order gain decreases, all strictly.

$$
h=-u/2,\qquad
S=\frac{i}{1+9u^4/5},\qquad O=i-S .
\tag{584}
$$

**Proof.** Outside $F'=0$. Equation (580) gives the first identity. Since $u>0$ and it decreases strictly with time, (578) fixes the signs of the length changes. Insert $P=u^2$ in (573) and use the gain sum for the remaining identities and the [strict inequalities](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57).

$$
\frac{O(t,\xi)}{S(t,\xi)}=
\frac{36}{5R(t,\xi)^6}\left(\frac{1024}{30375}\right)^2 .
\tag{585}
$$

This gives a testable prediction. When the areal radius of one exterior shell doubles, the ratio drops to $1/64$ of its earlier value. Transmitting symmetry alone and using the stored reference in (572) still recovers (582).

### F.93　Three checks on one value

![Figure 37　Exterior label 1.1. Left, two rulers relative to their initial values. Right, the two fractions of total gain. Time is logarithmic in both panels.](figures/intrinsic-dust.svg)

*Figure 37　Exterior label 1.1. Left, two rulers relative to their initial values. Right, the two fractions of total gain. Time is logarithmic in both panels.*

Set $G=1$ and compute the geometry from (577) and (579). For quadrature retain the left expression of (583) to avoid integrating the derivative of the known answer. Repeat with scan parameter $y$ and $\xi=y^3$. Independently differentiate the exterior radius in time at $\xi=2$.

$$
\int_0^1 J\,d\xi
=\int_0^1 3y^2 J(t,y^3)\,dy
=\left.\frac{R(\partial_t R)^2}{2}\right|_{\xi=2} .
\tag{586}
$$

At $t=0.1,1,10$ all nine evaluations give $0.0337119341563786$. The calculation uses 70 decimal working digits and checks against the fraction in (582) at tolerance $10^{-40}$. INTRINSIC.txt records the run. Sampling tests the implementation. Theorems 186 and 187 quantify over all positive real times.

---

### F.94　How to test each step from gains to energy

**Identify the preparations.** Equation (405) is measured in reduction of squared prediction loss. Symmetry and order give comparable gains for the same pair of preparations and the same discrimination task. A change of template, marking or reference pair may change either term. This does not assign a task-independent order to each state in isolation.

**Test isolation.** Specify phase variables, observations available on a slice and external ports. Test the instantaneous response and internal operations of Theorems 109 and 111, or the joint output of Theorem 115. Recording only mean power crossing a boundary cannot rule out the histories of Theorem 114 or diagnose the coherent leakage of Theorem 117.

**Test the stored reference separately.** Under Theorem 127 one standard of known calibration, nonzero volume and finite total suffices when tested with every orthogonal pair. A single pair cannot stand in for that family. A zero reported gain makes the division in (401) undefined.

**Choose a physical mass experiment.** The volume test prices local curvature. The sphere test uses a dilute homogeneous source. A vacuum survey repeatedly measures one mass. Compare them on a star using (524), (549) and (555). A fixed multiple of the gain sum would miss all these distinctions.

**Check reference reuse.** Outside a spherical body first transmit symmetry alone, then transmit both gains. Equation (575) assigns the exact discrepancy to reference drift. Even when the two methods agree, conservation needs an independent test of the source and field equations.

### F.95　Scope of the static and dynamical conclusions

**Static case.** With the same normal markings all directional lengths stay fixed everywhere on an open time interval. Theorems 125 and 150 give conservation of the specified readings under their respective hypotheses. Matter may keep moving, as in Theorem 132. A momentarily stationary volume, zero local mean expansion and fixed lengths only after ensemble averaging are all weaker.

**Dynamics.** Equation (458) uses three scales, their three normal logarithmic derivatives and intrinsic spatial curvature. For nonuniform data apply the signals pointwise in (450). Prediction needs evolution of the length field or additional observations that determine the desired quantity. Theorem 134 provides an example on a particular vacuum family. In a fluid check the work term (463). Theorems 180–187 give another prediction for spherical bodies with a vacuum exterior.

**Logical limits.** The readings use no action endpoint term, canonical energy zero, distant light scattering or net gravitational flux. Their values still depend on the standards. Theorems 114, 157, 160, 166 and 173 isolate the roles of branching, binding energy, spatial integrability, positive additivity and finite precision. Other nonlocal standards remain possible. The supplement in F.137 separates mass recovery from conservation along solutions.

---

### F.96　Start with two optimized gains

Each section below quotes a declaration or proof fragment and links to code and measured dependency paths. Compare the two feasible sets for the same task, then see how two shifts cancel the quadratic term.

```lean
theorem predictions (C H : Six ℝ) (a : ℝ) :
    let d := (trace3 (gauss C H)+a)^2+spread (gauss C H)
    sym P H (counter C a) = P.I/(1+d) ∧
    ord P H (counter C a) = d * P.I/(1+d) := by
```

[Sum of optimal cofactor gains in one experiment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32) ([15 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3080))

[Trace and directional spread in the nonlinear gains](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L40) ([23 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3097))

[Rate determinant on an arbitrary two-plane](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L22) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6343))

[A reflection ambiguity after any one pre-shift](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L48) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3122))

[Two pre-shifts recover an arbitrary signed rate tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73) ([24 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3129))

### F.97　Time needed for propagation

Two equal slice states must cross infinitely many scales to reach positive separation. Sum the lower bounds and check that they obstruct the passage in both time directions.

```lean
theorem isolated (r : Rates w) (long : ¬ Summable (step w))
    (test : Test w J F) (hx : Motion J F x p) (hy : Motion J F y q)
    (px : ∀ u ∈ J, p u = 0) (py : ∀ u ∈ J, q u = 0)
    (sub : [[s,t]] ⊆ J) (start : x s = y s) : x t = y t :=
```

[A finite-resolution prediction bound from successive crossings](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L80) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2878))

[Bidirectional uniqueness from local perturbations and closed ports](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L37) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2883))

[Uniform Lipschitz response passes the scale tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L46) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2891))

[Exact threshold for the scalar perturbation tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sharp.lean#L76) ([25 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2944))

---

### F.98　Does a slice identify the preparation?

Uniqueness of a trajectory, identification of all preparations and prediction from past data are distinct claims. Check the functions and probability laws quantified in each.

```lean
theorem faithful (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (pos : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past b s) (past c s) + O s (past b s) (past c s) <
    S c (past b c) (past c c) + O c (past b c) (past c c) := by
```

[Classical slices determine probability laws on histories](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L70) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2897))

[Closed operator dynamics identify full preparations](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2910))

[All past jets fail to predict the release time](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L40) ([13 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2971))

[A faithful causal discrimination score increases at branching](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46) ([15 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2986))

### F.99　Branching in the same closed space

Both branches share one scalar potential. Check its regularity, compare the experiments before and after release, and locate the failed perturbation test. The field equations are the same on both histories.

```lean
theorem obstruction (H K a d : Six ℝ) :
    let P := observe (Point.atPoint (past b s)) (Point.atPoint (past c s))
    let Q := observe (Point.atPoint (past b c)) (Point.atPoint (past c c))
    EinsteinScalar (scale b) (rate b) (field b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (field c) (speed c) ∧
    (∀ t ≤ s, past b t = past c t) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    3 * rate c c ^ 2 < 3 * rate b c ^ 2 ∧ gain P H a = 0 ∧ gain Q K d = 1/2 :=
```

[Smooth histories with one scalar potential and different gains](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L65) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3003))

[Global continuous differentiability of the common potential](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Potential.lean#L33) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3037))

[Failure of the divergence test on admissible phase points](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Phase.lean#L39) ([34 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3044))

---

### F.100　Cost of an environmental record

Coherently mixing two outgoing arms tests an off-diagonal entry. One nonvanishing overlap gives a lower bound on loss.

```lean
theorem loss_witness (h : ¬ P.Silent) :
    ∃ (u v : Ray E) (i j : I), ⟪(u:E),(v:E)⟫_ℂ = 0 ∧ 0 < ‖⟪P.K i u,P.K j v⟫_ℂ‖ ∧
    (observe (P.output (ray u)) (P.output (ray v))).I ≤
      (observe (ray u) (ray v)).I - ‖⟪P.K i u,P.K j v⟫_ℂ‖^2/2 := by
```

[Contraction of the optimal quadratic score with finite output ports](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Kraus.lean#L84) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3563))

[Simultaneous reconstruction for finitely many amplitudes](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Multiplex.lean#L35) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3576))

[Identification with a silent finite register](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RecoverCP.lean#L38) ([14 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3587))

[A silent register is equivalent to preservation of every optimum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L48) ([33 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3603))

[A quantitative loss witness for a nonsilent environment](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L60) ([29 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3638))

### F.101　Limits of statistical inversion

A random flip can identify the input through its output statistics while reducing the optimal discrimination gain. Trace the converse test from all orthogonal input pairs to the environment.

```lean
theorem reduced (H c : Six ℝ) :
    gain (observe (basisState 0) (basisState 1)) H c = 1/2 ∧
    gain (observe (channel (basisState 0)) (channel (basisState 1))) H c = 1/8 ∧
    ∀ p q : State M, (∀ y : selfAdjoint M, (channel p).ev y = (channel q).ev y) →
      ∀ y : selfAdjoint M, p.ev y = q.ev y := by
```

[Integrated finite-stage readout with finite output ports](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Relay.lean#L64) ([36 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3669))

[From single and coherent pair intensities to a gravitational readout](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Operational.lean#L65) ([45 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3707))

[An orthogonal-pair diagnostic for a finite output register](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L55) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4664))

[Necessity of the output intensity test at every time](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Operational.lean#L58) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4698))

[Injective qubit statistics with strict loss of the score](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Flip.lean#L67) ([23 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3754))

---

### F.102　An arbitrary number of arms

The square of the residual operator gives a positive cost difference. An arm-independent norm bound permits extension of the common operator from a linear span.

```lean
theorem defect (T : Op E) :
    (P.residual T).adjoint.comp (P.residual T) =
    P.view (star T*T)-star (P.view T)*P.view T := by
```

[A bounded estimator for arbitrarily many branches](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CompleteSpan.lean#L32) ([17 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3779))

[The cost defect of an isometric dilation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Compression.lean#L26) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3798))

[An operational isolation criterion for arbitrarily many output arms](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3803))

[From arbitrary arm tests to a total with noncommuting volume](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ChannelTotal.lean#L62) ([41 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3837))

### F.103　Agreement of two experiments

Solve the balance condition for a positive scale first. Then compare it with the result of gain division. The inputs are the comparator and the raw reports respectively.

```lean
theorem agreement {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k) {L : Bank}
    (h : Tests L) (C H : Six ℝ) (e : ℝ) :
    pass L G k (gauss C H) e ↔ e = screen P G k i C H := by
  rw [decode P hi law G hk,physical hg hk h]
```

[Uniqueness of the quadratic six-channel load](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Balance.lean#L86) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3155))

[Independent balancing agrees with gain inversion](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L64) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3161))

[A nonzero spatial curvature block gives a positive cell value](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L63) ([17 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3195))

[Orthogonal frame changes preserve the cell value](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L66) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3214))

---

### F.104　Freedom left by one standard

Isotropic calibration alone leaves a bias undetermined. Test separately the effect of a single anisotropic standard and of requiring scale covariance.

```lean
theorem nonunique {G k j : ℝ} (hg : 0 < G) (hj : 0 ≤ j) (hk : j < k)
    (B : Six ℝ) (h : 0 < spread B) :
    instrument square G j ∧ instrument square G k ∧
    (∀ m : ℝ, charge G j m 0 = charge G k m 0) ∧ density G k B < density G j B := by
```

[A nonisotropic calibration fixes the bias](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Pedestal.lean#L67) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3227))

[Volume and bias under a length rescaling](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L39) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3233))

[Different biases give different gravitational readings](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L47) ([24 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3236))

[The integral of a constant cell reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L46) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4957))

[Necessity of zero fixed bias for scale covariance](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L25) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4960))

### F.105　Coverage and static conservation

Test the instrument on indicators before approximating arbitrary nonnegative fields. Apply this to flat and corrugated scans. Compare rulers across time only after that test.

```lean
theorem two_scans {Z : Type*} [MeasurableSpace Z] {ζ : Measure Z}
    {u : Y → X} {v : Z → X} (hu : Measurable u) (hv : Measurable v)
    (a : covers ν u μ) (b : covers ζ v μ) {d : Register Y} {g : Register Z}
    (hd : Cells ν d) (hg : Cells ζ g) (hf : Measurable f) :
    d (f ∘ u) = g (f ∘ v) := (scan hu a hd hf).trans (scan hv b hg hf).symm
```

[A necessary and sufficient test for all positive scans](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L56) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3262))

[Agreement of two volume-calibrated surveys](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L70) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3267))

[From port tests to the total for fixed marked lengths](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3272))

[Parallel and corrugated scans agree for volume calibration](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Corrugated.lean#L77) ([17 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3318))

---

### F.106　The test at infinity

A static cylinder repeats one positive signal to infinity. Compare the flat example and the general integrability criterion, distinguishing real from extended nonnegative values.

```lean
theorem divergent {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k)
    {d : Register ℝ} (h : Cells volume d) :
    d (fun _ => ENNReal.ofReal (lineCost G k R)) = ⊤ := by
```

[Exact integrability criterion for the biased volume reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Convergence.lean#L52) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3306))

[Dominant source and zero momentum on a static cylinder](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L35) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4433))

[Divergence on a noncompact cylinder for every bias](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55) ([22 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4442))

[Zero readout on flat static data](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L61) ([18 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4466))

### F.107　Drift in a stored reference

Keep the specimen fixed and compare the local reading with the remote report. Even when both are positive or zero the error can accumulate without bound over volume.

```lean
theorem faithful (hi : 0 < i) (e : P.I ≤ i) :
    (0 < sym P H (counter C k) ∧
      screen P G k i C H = density G k (gauss C H)) ↔ P.I = i := by
```

[Equality at the sharp lower envelope](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distortion.lean#L49) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4969))

[Nonlinear propagation of a lost reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReferenceGap.lean#L46) ([28 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4974))

[Faithfulness at one point characterizes the reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReferenceGap.lean#L75) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5004))

[Accumulation of the error on infinite volume](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L42) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5038))

---

### F.108　Testing transmission on one specimen

Fixing one specimen still requires all orthogonal preparation pairs. Exclude port records on that specimen before transferring the conclusion to other geometries.

```lean
theorem transfer_all (passTest : P.agrees μ C H G k)
    (p q : State (Op E)) (sep : distinguish p q)
    {G' k' : ℝ} (hk' : 0 ≤ k') (D J : Six ℝ) :
    (∀ x y : State (Op E),
      (∀ Y : selfAdjoint (Op E), (P.output x).ev Y = (P.output y).ev Y) →
      ∀ X : selfAdjoint (Op E), x.ev X = y.ev X) ∧
    (∀ K c, gain (P.apparatus p q) K c = (observe p q).I) ∧
    screen (P.apparatus p q) G' k' (observe p q).I D J = density G' k' (gauss D J) := by
```

[Both directions of the finite standard test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L49) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5072))

[One fixed standard and all orthogonal probes test conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L65) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5106))

[From one standard to every input and all geometries](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L69) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5140))

### F.109　Where pressure work enters

Differentiate the volume product and curvature response separately. Pressure enters from the spatial field equation in the final substitution. This identifies the extra input needed for the work law.

```lean
theorem work (hg : 0 < G) (hk : 0 ≤ k)
    (a' : HasDerivAt a (N*u t) t) (u' : HasDerivAt u (N*g) t)
    (ha : 0 < a t) (q : ∀ᶠ s in 𝓝 t, 0 ≤ K+u s^2)
    (field : 2*a t*g+u t^2+K = -8*π*G*p*a t^2) :
    HasDerivAt (volume V a) (3*V*a t^2*N*u t) t ∧
    HasDerivAt (total G k V K a u) (-p * (3*V*a t^2*N*u t)) t := by
```

[Principal expansion with nondiagonal spatial curvature](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3337))

[Rationalized finite change between slices](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Variation.lean#L34) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3341))

[Scale and rate in a constant-curvature isotropic cell](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L63) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3345))

[The pressure work law from the spatial equation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3351))

[Whole-slice reading of the round three-sphere](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L54) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4736))

---

### F.110　Two meanings of fixed length

Compare an equal mixture of two flat fluid solutions with a single closed solution containing an electromagnetic field. The mixture fixes mean rulers only. The single solution fixes every direction.

```lean
theorem counter (hg : 0 < G) (hv : 0 < V) (hk : 0 ≤ k) :
    (∀ r t : ℝ, (r*scale 1 t + r*scale (-1) t)/2 = r) ∧
    (∀ t ∈ window, ∀ s : ℝ, s = 1 ∨ s = -1 →
      0 < density s t ∧ |pressure s t| ≤ density s t) ∧
    mix G k V 0 < mix G k V (1/2) ∧ mix G k V (1/2) = 81/64 * mix G k V 0 := by
```

[Fixed mean rulers with a changing mean total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/MeanLength.lean#L46) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3359))

[Both fluid solutions in the fixed-mean counterexample](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FluidPair.lean#L61) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4732))

[Full spatial curvature block in the biaxial closed universe](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Squashed.lean#L39) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3371))

[Two-scale law for the coupled Einstein–Maxwell–dust family](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CoupledClock.lean#L41) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3375))

[Constant total with a changing electric field in a closed universe](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ClosedClock.lean#L42) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3409))

### F.111　From one reading to another time

Check the vacuum marking, clock normalization and probe length. Inversion is within this family. Substitute the result into the formula on the target slice.

```lean
theorem record (s t : Time) (G k : ℝ) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (∀ H c, gain (apparatus.instrument p q t) H c = saved p q s) ∧
    Function.Injective (message p q t) ∧
    ∀ u : Sector, ∀ w : Time,
      forecast G k t (saved p q s) (message p q t u) w =
      spatialLaw G k ((2*π)^3) 1
        (scale (powers u).p w) (scale (powers u).q w) (scale (powers u).r w)
        (deriv (scale (powers u).p) w) (deriv (scale (powers u).q) w)
        (deriv (scale (powers u).r) w) 0 := by
```

[Three vacuum scale factors under the new calibration](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L73) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3443))

[One nonlinear gain identifies the marked triaxial history and predicts all times](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L53) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3456))

[Prediction at a second vacuum slice without the model label](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L43) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4923))

[Comparison of vacuum curves for arbitrary bias](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Decay.lean#L47) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3490))

[Logarithmic slope of the triaxial total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Slopes.lean#L43) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3496))

[Positive tidal amplitude on a nonflat torus](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L25) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6337))

---

### F.112　Including both limiting endpoints

For a closed noise interval check attainability of both endpoints and the geometric constraints there. This allows extrema in the next worst-case calculation.

```lean
theorem input {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)
    {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i) {x : ℝ}
    (s : ℝ) :
    sym P (field x s) (counter 0 0) / i = ratio s (strength x) := by
```

[Triaxial volume calibration including both endpoints](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L43) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4905))

[Vacuum constraints on the closed parameter interval](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L37) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4913))

[Volume evolution on the closed parameter interval](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L18) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4919))

[Physical solutions on the open parameter interval](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L29) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6334))

[Normalized input throughout the closed parameter sector](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L51) ([31 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3501))

### F.113　An optimal error radius

Find the two extremal states compatible with a report. They constrain every estimator. The midpoint attains the bound. Compare the orders at weak signal for two biases.

```lean
theorem minimax (k : ℝ) (good : lower s z ε ≤ upper z ε) :
    (∀ x, fits s z ε x →
      |mass G k t (strength x) - center G k s t z ε| ≤ radius G k s t z ε) ∧
    ∀ y r, (∀ x, fits s z ε x → |mass G k t (strength x)-y| ≤ r) →
      radius G k s t z ε ≤ r ∧
      (r = radius G k s t z ε → y = center G k s t z ε) := by
```

[Optimal forecast interval for one noisy reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Noise.lean#L44) ([14 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3534))

[Square-root radius near the flat unbiased signal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L39) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3550))

[First-order coefficient of the optimal positive-bias radius](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L62) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3556))

---

### F.114　Operator order and mixtures

Polarize operator products before taking state averages. Reversing the order discards fluctuations. Check the entries obtained with noncommuting Pauli matrices.

```lean
theorem intensity :
    Filtered.second state 1 (wires (minor K) 0) = 9/5 ∧
    Filtered.second state 1 (wires (minor H) 0) = 9/5 := by
  rw [example_pair.2.2.1,example_pair.2.2.2.1,sharp_signal,sharp_signal]
  norm_num [trace3,spread,Axes.frobenius,Axes.shear,Axes.theta]
```

[Mean-square inversion for noncommuting operators](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumSignals.lean#L49) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3880))

[Nonlinear intensity of noncommuting Pauli rates](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spin.lean#L61) ([17 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3914))

[Recovering six means from two shifts of the operator minors](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L84) ([33 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3933))

[Failure of the preparation mixture law for the RMS reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Mixing.lean#L75) ([26 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3968))

[Orthogonal covariance of the operator signals](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Invariance.lean#L69) ([31 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3996))

### F.115　Positivity of spectral calibration

Each balance condition has a positive solution. The polynomial bounds below are order inequalities and therefore apply in every state.

```lean
theorem bounds (b : k^2 • (1:A) ≤ z) (h : IsSelfAdjoint z) (hL : 0 < L)
    (t : ‖z‖ ≤ L^2) (n : ℕ) :
    k • (1:A) ≤ root z ∧ 0 ≤ root z - poly L z n ∧
    root z - poly L z n ≤ margin L n • (1:A) := by
```

[An explicit square-root approximation bound for positive operators](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Uniform.lean#L61) ([7 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4029))

[Two operator balances fix the positive scale](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullOperator.lean#L66) ([15 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4038))

[Scalar reduction of the operator calibration](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScalarLimit.lean#L43) ([15 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4744))

[Nonnegativity of the spectral standard](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spectral.lean#L63) ([13 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4795))

[Nonnegativity of the noncommuting scatter term](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumBank.lean#L51) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4820))

---

### F.116　Cross-check against sharp fields

Replace each operator by a real multiple of the identity. Check that the quadratic response, volume amplitude and limit give the corresponding classical quantities.

```lean
theorem converges :
    Tendsto (estimate ω P G i hk B L) atTop (𝓝 (density ω G k B)) := by
  have h := (Series.vanishes L).div_const (8*π*G)
  rw [zero_div] at h
  have e := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (fun n => (remainder ω P hk B hg hi law hL u n).1)
    (fun n => (remainder ω P hk B hg hi law hL u n).2)
  simpa only [sub_zero,sub_sub_cancel] using (tendsto_const_nhds
    (x := density ω G k B)).sub e
```

[Convergence of polynomial gain tests to the spectral calibration](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReadSpectral.lean#L53) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4055))

[Scalar operators reproduce the classical volume reading](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L44) ([15 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4089))

[Classical reduction when operator fluctuations vanish](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Doubles.lean#L54) ([33 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4826))

[Unit amplitude recovers the density](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L40) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6308))

### F.117　An accessible total on the slice

Density gives approximation. Require a measurable sequence of settings valid for all preparations, and check the effect of exhaustion after integration.

```lean
theorem integrate (hL : ∀ x, 0 < L x) (b : ∀ x, ‖load k (F x)‖ ≤ L x^2)
    (m : ∀ n, Measurable (wireAt ω P D F L G i hk n))
    {μ : Measure X} {ν : Measure Y} {u : Y → X} (hu : Measurable u) (v : covers ν u μ)
    {d : Register Y} (hd : Cells ν d) :
    (⨆ n, d (wireAt ω P D F L G i hk n ∘ u)) = quantumTotal ω D F μ G k := by
```

[Monotone recovery of a quantum total with local bounds](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Integrated.lean#L50) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4106))

[An error certificate for an accessible slice test](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceTest.lean#L40) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4140))

[Measurable choice on dense slices and the noncommuting total](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumFull.lean#L55) ([43 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4174))

[Monotone reconstruction at unit weight](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Exhaustion.lean#L65) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4761))

[Finite accuracy from a dense range](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceTest.lean#L29) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4810))

---

### F.118　Propagation of inner error

Determine the two polynomial ranges from the raw data. Choose the inner depth after allowing for amplification by the outer iteration.

```lean
theorem accuracy (m : ℕ) :
    ‖(polynomial D B k M L m:A) - (target D hk B L m:A)‖ ≤ margin 1 m / 2 := by
```

[Error propagation through noncommuting square tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Amplification.lean#L48) ([12 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5174))

[Bounding the outer load from raw ranges](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L58) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5188))

[Replacing the absolute trace by finitely many squares](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L81) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5196))

[Explicit accuracy for nested polynomials with volume](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nested.lean#L62) ([27 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5209))

[Existence of bounds on both spectral stages](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L31) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6305))

### F.119　Finite tests and their limit

Each stage uses finitely many algebraic operations. Check the order of downward correction and truncation and the norm control when the number of arms varies.

```lean
theorem finite_total (b : ∀ x, controlled k (M x) (L x) (F x))
    (m : ∀ n, Measurable (P.stream h p q ω D F M L G k i n))
    (hu : Measurable u) (v : covers ν u μ) (hd : Cells ν d) :
    Tendsto (fun n => d (P.stream h p q ω D F M L G k i n ∘ u)) atTop
      (𝓝 (quantumTotal ω D F μ G k)) := by
```

[Selection and integration using only finite targets](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FinitePorts.lean#L57) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5238))

[Finite-stage error certificate at resolved ports](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L34) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5272))

[Total limit of polynomial measurements on calibrated scans](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L58) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5306))

[From port intensities to two-bias polynomial measurements and static conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Protocol.lean#L27) ([46 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5340))

---

### F.120　A sphere with its own physical standard

Use the angular section, areal radius and weak-source standard to obtain the mass. Change the normal frame at the same sphere and compare.

```lean
theorem measured (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (hg : 0 < G) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    ∀ t, ∀ U : Jet, ∀ R > 0, U.l = 1/R^2 →
      ∀ f, Tests G R f →
        f (message (detector p q j t) i U) = Jet.mass G R (R*U.u) (R*U.b) ∧
        signed (detector p q j t) i U = U.einstein T T := by
```

[Spherical sectional readings and the Einstein tensor](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Einstein.lean#L52) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4219))

[From closed ports and nonlinear gains to a marked sphere mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallRead.lean#L62) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4225))

[Radial Lorentz invariance of a fixed sphere mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L36) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4259))

### F.121　Time dependence of a sphere

Check the signs of pressure and radial current separately. In the static case identify the fixed rulers before testing the derivative.

```lean
theorem moving (hg : 0 < G) {J : Set ℝ} (o : IsOpen J)
    (h : ∀ s ∈ J, P.temporal s) (f : ℝ → ℝ → ℝ)
    (test : ∀ s ∈ J, Tests G (P.R s) (f (P.R s))) {s : ℝ} (hs : s ∈ J) :
    HasDerivAt (P.angularReading A f i)
      (P.R s^3*((P.jet s).b*(P.jet s).einstein T X-
        (P.jet s).u*(P.jet s).einstein X X)/(2*G)) s := by
```

[A shell integral recovers the sphere mass without radial flow](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L61) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4262))

[Mass evolution with radial pressure and momentum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L74) ([36 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4296))

[Constancy at a static sphere](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L86) ([37 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4334))

[Radial pressure in the absence of flux](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L47) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4861))

---

### F.122　Crossing the equator

The sign of a layer weight can reverse. Under positive additivity even a few caps give a contradiction. Distinguish the finite sample bound from the optimum over all caps.

```lean
theorem impossible (μ : Measure X) [IsFiniteMeasure μ] {m : ℝ} (hm : 0 < m)
    (small : ∀ i, μ.real (cap S (√5/3) i) = (2/3)^3*m)
    (big : ∀ sign, μ.real (cap S 0 (0,sign)) = m) : False := by
  linarith only [hm,bound S μ _ _ (fun i => (small i).ge) (fun i => (big i).le)]
```

[Unique radial weight across the equator](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shell.lean#L36) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4373))

[Equatorial obstruction for a nonnegative shell rule](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shell.lean#L71) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4377))

[Finite obstruction from eight caps and two hemispheres](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L102) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4519))

[A relative error floor from finitely many caps](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L95) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4657))

### F.123　The stellar interface

Check derivatives on each side, the lapse and acceleration, then the interior energy condition and exterior vacuum. Density can jump at the surface.

```lean
theorem interior {r : ℝ} (h : r ∈ Ioc 0 B.R) (c : ℝ) :
    let j := B.insideJet r c
    j.einstein = Jet.block (3*B.c) 0 0 (B.pressure r) (B.pressure r) ∧
      gauss j.spatial j.speeds = diagonal B.c B.c B.c := by
```

[Dominant source in the constant-density star](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L25) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4382))

[Source and sectional curvature in the stellar interior](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L50) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4385))

[Vacuum Einstein tensor outside the star](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L81) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4395))

[Interior frame data and radial derivatives](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarJet.lean#L33) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4884))

[Exterior frame data and radial derivatives](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarJet.lean#L63) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4887))

[Metric and acceleration at the stellar surface](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Star.lean#L58) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6331))

---

### F.124　Binding deficit inside the star

With the radial weight the interior integral equals the exterior spherical mass. No nonnegative exterior addition can cancel the unweighted interior excess.

```lean
theorem weighted :
    (∫ r in (0:ℝ)..B.R, B.inner r * B.radial G r) = B.mass G := by
```

[Every exterior sphere reads the same stellar mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L91) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4403))

[The radially weighted interior integral equals the marked mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L62) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4407))

[Every nonnegative exterior addition retains the interior excess](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L95) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4410))

[Measured volume readout per unit interior radius](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L30) ([12 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4891))

### F.125　Different tails on one exterior

Hold the geometry fixed. Check zero bias, constant positive bias and a locally varying bias in turn. Convergence and scale covariance are separate tests.

```lean
theorem precise (hk : 0 ≤ k) :
    Tails.finite (volume.restrict (Ioi B.R)) (B.vacuumCost G k) ↔ 0 < k := by
```

[Exact convergence threshold in one vacuum exterior](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Infinity.lean#L56) ([14 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4417))

[Volume readout per unit exterior radius](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Exterior.lean#L37) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4873))

[Scaling with a local reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L23) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5501))

[Bias recovered from curvature and vacuum volume element](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L43) ([19 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5505))

[Integrable exterior with adaptive bias](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L63) ([12 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5526))

---

### F.126　Reordering versus changing slices

Both slices cover all spatial labels. Compare their induced volumes to see why a theorem on reordering a fixed slice cannot justify arbitrary changes of slicing.

```lean
theorem distinct {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k) :
    0 < total G k R (π/2) ∧ total G k R (π/2) ≤ (15/16)*total G k R 0 ∧
    total G k R (π/2) < total G k R 0 := by
```

[Global graph slicing of the compact product](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L58) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4486))

[Strict volume deficit on another slice of the same spacetime](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceCost.lean#L60) ([27 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4490))

[Cancellation of axial expansion on tilted slices](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L72) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4869))

### F.127　Uniqueness for the cap problem

The lower bound allows every finite positive measure. Average over centres and transfer the small-ball restriction to measurable sets. Uniqueness is for this error criterion.

```lean
theorem minimax :
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ] (δ : ℝ), roundSpace.error μ δ → optimum ≤ δ) ∧
    roundSpace.error roundSpace.best optimum ∧
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ], roundSpace.error μ optimum →
      μ.real univ = scale) :=
```

[Cap fraction on the three-sphere from sections of the four-ball](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L39) ([26 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4526))

[Sharp worst-case error of arbitrary finite positive measures](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60) ([33 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4554))

[Stability on each measurable set for near-optimal measures](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L53) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4589))

[Uniqueness of the uniform optimum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4623))

---

### F.128　Indistinguishable stellar samples

Compare point data and gradients on two complete solutions. Vary the scale to test the effect of nonzero errors, then find the optimum for bounded report intervals.

```lean
theorem minimax :
    (∀ B r, fits W B r → |B.mass G-center W G| ≤ error W G) ∧
    ∀ m e, (∀ B r, fits W B r → |B.mass G-m| ≤ e) →
      error W G ≤ e ∧ (e = error W G → m = center W G) := by
```

[The complete pair of point tensors fails to determine mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42) ([5 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5540))

[Angular-section derivatives separate two stars](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L59) ([20 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5547))

[Unbounded error of every estimator at weak signals](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distant.lean#L83) ([24 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5569))

[Attainable intervals and optimal mass estimate](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/PriceBand.lean#L59) ([27 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5595))

### F.129　Inferring length from nearby data

Two derivatives of the angular section give a combination invariant under radial frame changes. Infer a length on the nonzero-curvature branch and handle the flat case separately.

```lean
theorem exact_mass (G : ℝ) :
    weigh G p.round p.dT p.dX = Jet.mass G R (R*p.u) (R*p.b) := by
```

[Local gravitational readout under normal-frame changes](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L31) ([1 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5388))

[Trace and trace-free signals in vacuum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L55) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5391))

[Areal radius and mass from curvature gradients](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L77) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5402))

[Two derivatives of the measured angular signal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sounding.lean#L93) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5414))

---

### F.130　Repeated observations of one mass

All admissible paths in the connected vacuum region give one value. Every probability weighting then gives that mass. This integral averages repeated reports.

```lean
theorem recovered (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    {G : ℝ} (hg : 0 < G) (S : Survey D v) (x : X) (f : ℝ → ℝ)
    (test : Tests G (D.chart x).R f) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧
    (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∫ y, report S (detector p q j) G i y ∂ν) = f (D.chart x).j.round := by
```

[Agreement along arbitrary kinematic paths](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumPath.lean#L70) ([12 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5448))

[From slice identification to sphere mass in any probability survey](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71) ([37 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5462))

### F.131　The two source terms

Mixed source components have different coefficients in the two derivatives. Check how two balance settings give a layer reading corrected for momentum.

```lean
theorem decoded (B : Experiment V) {i : ℝ} (hi : 0 < i) (w : ∀ H c, gain B H c = i)
    (G A s : ℝ) : P.receive B i G A s = P.shell G A s := by
  simp only [receive,shell,volume B hi w,(P.J s).actual_values.2.2.1,Jet.momentum]
  ring
```

[Spherical source derivative at arbitrary radial spacing](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L50) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5624))

[Radial work and transport at arbitrary lapse](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L62) ([6 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5632))

[Shell sign from local matter and geometry tests](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L35) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5640))

[Two biases with the local momentum correction](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L59) ([36 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5644))

---

### F.132　Extending the integral to infinity

Finiteness is a conclusion here. Check how the centre, exterior and interior sign conditions control both limits of the integral and its positivity.

```lean
theorem total {x : ℝ} (a : L < x) :
    (∫ s in Ioi (0:ℝ), P.cost A G s) = P.value G x := by
  have d := integral_Ioi_of_hasDerivAt_of_tendsto (f' := P.cost A G) (P.origin h.1 G).2
    (fun s hs => P.radial (h.2.1 s hs) G)
    (P.integrable h v g) (P.at_infinity h v G a)
  rwa [(P.origin h.1 G).1,sub_zero] at d
```

[Spatial integrability from regular centre and exterior vacuum](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136) ([13 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5682))

[Whole source integral equals exterior sphere mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L142) ([14 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5697))

[Finite result of any calibrated shell scan](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L66) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5713))

[Whole integral agrees with an exterior weak-source standard](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L47) ([18 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5747))

[Strict positivity exactly when one layer has a positive signal](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L128) ([17 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5767))

### F.133　The full statement for a body

The type lists both geometric and experimental conditions. Compare dependencies for the physical mass and for the equality at the receiver.

```lean
theorem whole (X : Type*) [MeasurableSpace X]
    (O : Precision.Device j W I) (iso : ∀ t, O.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t)
    (m : ∀ t ∈ J, Measurable ((M.slice t).cost (M.A t) G)) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∀ t ∈ J, M.agreement (detector p q j) G i t X ∧
      IntegrableOn ((M.slice t).cost (M.A t) G) (Ioi 0) ∧ 0 ≤ M.energy G t ∧
      (0 < M.energy G t ↔ ∃ s > 0, 0 < (M.slice t).cost (M.A t) G s) ∧
      ∀ L, (M.slice t).surrounding L → ∀ x > L, ∀ f, Tests G (M.R t x) f →
        M.energy G t = f (M.J t x).round) ∧
    ∀ s ∈ J, ∀ t ∈ J, M.energy G s = M.energy G t := by
```

[Vacuum comparison worldline selected locally in time](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L46) ([19 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5786))

[Mass conservation for a dynamical material source](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66) ([20 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5807))

[Identification, gain reference, local fields and whole mass conservation](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57) ([53 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5829))

---

### F.134　What conservation saves

Fix the stored reference and transmit one component. Now allow both current readings. Compare the exact residuals of these experiments.

```lean
theorem one_gain (M : Model) (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (p q : State C) (e : distinguish p q) (r : ℝ) (l k : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t) :
    let i := Intrinsic.reference p q j r l k
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t H d, gain (detector p q j t) H d = i) ∧
    ∀ t ∈ J, ∀ s ∈ J, ∀ L, (M.slice t).surrounding L → ∀ x > L,
      meter G (M.R t x) i (send (detector p q j t) (M.J t x)) = M.energy G s := by
```

[Recovering the total at any time with one symmetry report](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/GainMass.lean#L65) ([44 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5884))

[Simultaneous ratio times the sixth power of radius](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L44) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5930))

[Converse experiment for an accurate stored reference](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5964))

### F.135　An expanding body

Start from the polynomial profile and check the interface, kinematics and matter source. Verify vacuum outside and positivity at every positive interior label.

```lean
theorem matter (c : ℝ) : (jet t x c).einstein = Jet.block (rho t x) 0 0 0 0 := by
```

[Matching the profile and proving both lengths positive](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustProfile.lean#L99) ([3 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5998))

[Time derivative of the radial strain](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustClock.lean#L88) ([9 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6003))

[Differentiability of radial strain at the interface](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSpace.lean#L54) ([10 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6014))

[Einstein tensor of the evolving dust body](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSpace.lean#L71) ([11 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6026))

[Positive matter at every interior label](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L24) ([4 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6321))

---

### F.136　Lengths and mass on one solution

Check both lengths and the enclosed mass before examining the total at unbounded radius. Both label and time range over the positive half-line.

```lean
theorem local_scales (G : ℝ) :
    let u := U t x
    (system.slice t).value G x = (R t x)^3 * u^2/(2*G) ∧
    HasDerivAt (fun s => R s x) (u*R t x) t ∧
    HasDerivAt (fun s => A s x) (H t x*A t x) t ∧
    HasDerivAt (fun s => H s x) (u^2/2-H t x*u-H t x^2) t := by
```

[Centre and complete temporal and spatial kinematics](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L37) ([27 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6039))

[Positive constant mass on noncompact slices](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L69) ([41 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6068))

[Marked lengths and mass of a sphere](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L35) ([12 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6111))

[Unbounded areal radius at fixed positive time](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L22) ([2 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6327))

### F.137　Checking the receiver

The integral report and one exterior reading each recover the same positive constant. Their common physical setting permits a separate check of the transmission assumptions.

```lean
theorem observed (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (a b : State C) (e : distinguish a b) (r : ℝ) (l w : Six ℝ)
    {G : ℝ} (g : 0 < G) {u : Y → ℝ} {ν : Measure Y} {d : Register Y}
    (hu : Measurable u) (f : covers ν u Body.Line.labels) (hd : Cells ν d) :
    let i := Intrinsic.reference a b j r l w
    (∀ s, determines (j s)) ∧ 0 < i ∧ (∀ s K z, gain (detector a b j s) K z = i) ∧
    ∀ t > 0, let E := system.registered (detector a b j) G i t u d
      E ≠ ⊤ ∧ E.toReal = 2*(8/15)^3/(9*G) ∧ 0 < E.toReal := by
```

[From gain signals to the measured dust integral](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51) ([87 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6125))

[Opposite strict gain changes at fixed mass](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57) ([32 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6214))

[Single-gain total mass of expanding dust](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L73) ([55 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6248))

[Exterior signs and curvature of dust](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L46) ([8 paths](https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6311))

**Absolute scale.** Extend F.71 to all relative radii. At fixed density parameter, the mass parameter in (523) scales as radius cubed. The curvature and rate profiles agree inside and out, as do both gains for the same experiment. The maximum mass is attained and the infimum is zero. The least worst-case absolute error is half the maximum. This compares distinct static solutions. [Implication and scale](https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/SCALE.en.md) · [32 Lean theorems](https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/ScaleTest.lean) · [Run log](https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/SCALE.txt)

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

\[21\] Lean proofs accompanying this article. [Archived sources and kernel replay driver](https://github.com/beiyu252/papers/tree/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal), revision 12e26e8b98e5, 27 December 2026.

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

Reference [35] gives background on extending linear functionals and on operator algebras. Equation (134) in Section 44 specifies the cone in a product space. The Lean proof of Theorem 36 leads to the [positive extension step](https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Margin.lean#L88).

### From volume to area

\[36\] R. Osserman. The isoperimetric inequality. [Bulletin of the American Mathematical Society 84, 1182–1238 (1978)](https://doi.org/10.1090/S0002-9904-1978-14553-4).

\[37\] J. M. Lee. *Introduction to Smooth Manifolds*. 2nd ed. [Graduate Texts in Mathematics 218, Springer (2013)](https://doi.org/10.1007/978-1-4419-9982-5).

Section 46 needs only an area bound sharp at half volume. Reference [36] surveys isoperimetric problems. The tubular neighborhood theorem in [37] supports the use of signed distance coordinates near a smooth boundary. The text computes the constant from random geodesics.

---

## References　Recovering histories

\[38\] A. S. Kechris. *Classical Descriptive Set Theory*. [Graduate Texts in Mathematics 156, Springer (1995)](https://doi.org/10.1007/978-1-4612-4190-4).

\[39\] B. Chilian, K. Fredenhagen. The time slice axiom in perturbative quantum field theory on globally hyperbolic spacetimes. [Communications in Mathematical Physics 287, 513–522 (2009)](https://doi.org/10.1007/s00220-008-0670-7).

\[40\] E. H. Lieb, D. W. Robinson. The finite group velocity of quantum spin systems. [Communications in Mathematical Physics 28, 251–257 (1972)](https://doi.org/10.1007/BF01645779).

### Three different recovery questions

For probability preparations the task is to recover events from the image of a measurable injection. Reference [38] gives background on measurable embeddings. Section 58.6 uses only an inverse on the image. Impossible slice data need no assigned history.

For operator fields the question concerns products across time in the algebra accessible at one instant. The time-slice condition in [31,39] concerns regions containing a Cauchy surface. Here (233) follows from specified fields and hierarchical coupling.

For local quantum systems [40] studies propagation in space. Section 57 bounds accumulated time across interaction levels. Level number need not be a distance. The threshold (226) is proved here.

---

## References　Directions and gravity

\[41\] P. Delsarte, J. M. Goethals, J. J. Seidel. Spherical codes and designs. [Geometriae Dedicata 6, 363–388 (1977)](https://doi.org/10.1007/BF03187604).

\[42\] A. H. Taub. Empty space-times admitting a three parameter group of motions. [Annals of Mathematics 53, 472–490 (1951)](https://doi.org/10.2307/1969567).

\[43\] I. Anderson, C. Torre. A new non-inheriting homogeneous solution of the Einstein-Maxwell equations with cosmological term. [General Relativity and Gravitation 54, 27 (2022)](https://doi.org/10.1007/s10714-022-02913-8).

\[44\] E. Kasner. Geometrical Theorems on Einstein’s Cosmological Equations. [American Journal of Mathematics 43, 217–221 (1921)](https://doi.org/10.2307/2370192).

### Directional designs and spacetime solutions

Antipodal vertices of an icosahedron give six unoriented lines. Reference [41] provides background on spherical designs. Section 59 sums fourth moments directly and uses the average on the traceless subspace to determine the best condition number.

Section 66 uses the homogeneous vacuum family of [42]. Equation (299) restricts the coordinate interval. Comparisons stay in the regular region. Reference [43] gives another spacetime in which an electromagnetic field fails to inherit a metric symmetry. Section 69 includes additional dust and checks the component equations of the solution directly.

Appendix E uses the power-law metric of [44]. The periodic identifications, axis labels, sweep and error model are specified here.

---

## References　Quantum output and uniqueness of evolution

\[45\] E. Knill, R. Laflamme. Theory of quantum error-correcting codes. [Physical Review A 55, 900–911 (1997)](https://doi.org/10.1103/PhysRevA.55.900).

\[46\] D. Kretschmann, D. Schlingemann, R. F. Werner. The information-disturbance tradeoff and the continuity of Stinespring’s representation. [IEEE Transactions on Information Theory 54, 1708–1717 (2008)](https://doi.org/10.1109/TIT.2008.917696).

\[47\] W. F. Osgood. Beweis der Existenz einer Lösung der Differentialgleichung dy/dx = f(x,y) ohne Hinzunahme der Cauchy-Lipschitz’schen Bedingung. [Monatshefte für Mathematik und Physik 9, 331–345 (1898)](https://doi.org/10.1007/BF01707876).

\[48\] D. Kretschmann, D. W. Kribs, R. W. Spekkens. Complementarity of private and correctable subsystems in quantum cryptography and error correction. [Physical Review A 78, 032330 (2008)](https://doi.org/10.1103/PhysRevA.78.032330).

### Use in this paper

References [45,46,48] give context for correction, disturbance and environmental records. Theorem 115 compares the squared discrimination gains used here and includes arbitrarily many arms in an isometric dilation.

Reference [47] gives historical context for uniqueness tests on differential equations. We time crossings of successive thresholds in a common phase space. The counterexample in Theorem 114 also checks the field equations, potential and complete preparation past.

---

## References　Spherical matter and curvature measurements

\[49\] H. Bondi. Massive spheres in general relativity. [Proceedings of the Royal Society of London A 282, 303–317 (1964)](https://doi.org/10.1098/rspa.1964.0234).

\[50\] M. Abdelqader, K. Lake. Invariant characterization of the Kerr spacetime. Locating the horizon and measuring the mass and spin of rotating black holes using curvature invariants. [Physical Review D 91, 084017 (2015)](https://doi.org/10.1103/PhysRevD.91.084017).

\[51\] R. C. Tolman. Effect of inhomogeneity on cosmological models. [Proceedings of the National Academy of Sciences 20, 169–176 (1934)](https://doi.org/10.1073/pnas.20.3.169).

\[52\] H. Bondi. Spherically symmetrical models in general relativity. [Monthly Notices of the Royal Astronomical Society 107, 410–425 (1947)](https://doi.org/10.1093/mnras/107.5-6.410).

\[53\] G. Lemaître. The expanding universe. [General Relativity and Gravitation 29, 641–680 (1997, English translation of the 1933 paper)](https://doi.org/10.1023/A:1018855621348).

### Mass and observation

Reference [49] discusses mass in relativistic bodies. Reference [50] uses curvature invariants to measure black-hole parameters. Here (549) uses a section and two directional derivatives in spherical vacuum.

References [51–53] give the background of inhomogeneous spherical cosmological models. We specify (576) directly, then check kinematics, the Einstein tensor components and the shell integral.
