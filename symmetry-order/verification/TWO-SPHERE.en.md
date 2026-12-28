# Testing the current gain and gravitational mass on two exterior spheres

[中文](TWO-SPHERE.md) · [Offline plot](two-sphere.html) · [Lean proofs](TwoSphere.lean) · [Receiver](two_sphere.py) · [Checks](check_two_sphere.py) · [Run log](TWO-SPHERE.txt)

**Question.** In Appendix F.86 the receiver uses one symmetry reading and an old sum. If the answer changes, did the mass change or did the reference fail? A second sphere at the same time lets the receiver estimate the two quantities separately. The old reference is used only for comparison afterwards.

## Physical hypotheses and two readings

Use the fixed units, spherical geometry, regular centre, radial differentiability and local source signs of Appendix F in version 5.2. The normal source components vanish beyond a finite label. Work on the same slice in one vacuum exterior with the same preparation pair. Use the zero pre-bias setting of (437) at two distinct areal radii. Both spheres use local geometric controls for the same experiment, so they share the present $I=S+O$. The value of $I$ may change between epochs. These physical conditions require separate checks. Curvature and rates enter through the controls. The receiver sees only radii and symmetry gains.

Let $G>0$, $X=R_1^6<Y=R_2^6$, $u=S_1$, $v=S_2$ and $k=36G^2 E_{\rm sph}^2/5$. Equations (405), (566) and (573) give

$$
u=\frac{IX}{X+k},\qquad v=\frac{IY}{Y+k}.
$$

The spherical mass calibration for $E_{\rm sph}$ includes gravitational effects. This step uses **spatial** agreement of the exterior mass on one slice. It requires no conservation across time. For positive readings, use $R^6$ as abscissa and $R^6/S$ as ordinate. The intercept is $k/I$ and the slope is $1/I$. Thus

$$
I=\frac{Y-X}{Y/v-X/u},\qquad k=X(I/u-1),\qquad E_{\rm sph}^2=\frac{5k}{36G^2}.
$$

- For $u,v>0$, a solution with $0<I\le 1/2$ and $k\ge0$ exists exactly when $u\le v$, $Xv<Yu$ and the recovered $I\le1/2$. The solution is unique. The source and centre conditions ensure nonnegative mass, so $u<v$ is equivalent to strictly positive mass. Without a sign condition only the absolute value can be recovered.
- Any third positive reading must lie on the line. Passing this test establishes compatibility with the signal model alone. It cannot certify all the Einstein equations. A mixture of dark and positive readings is impossible. If both vanish, $I=0$ and the mass is undetermined. Lean defines division by zero. The physical receiver handles dark data before division.
- At $X=1$, a single $u=1/4$ admits both $(I,k)=(1/4,0)$ and $(1/2,1)$. Repeating the same radius leaves the ambiguity. For a stored sum $i$, the one-sphere estimate of $k$ differs from the two-sphere value by exactly $X(i-I)/u$, as in (575).

**Direction of inference.** The experiment can be repeated at any epoch in this region. Theorem 179 obtains equality of masses at different times from the field equations and exterior conditions. The recovered sums agree exactly when the two current gain benchmarks agree. In [`two_epochs`](TwoSphere.lean#L255) the two benchmarks may differ while the masses still agree. Under the boundedness hypothesis on the history observable algebra, agreement with the full history benchmark for *every* preparation pair is equivalent to the slice distinguishing history states, by [`identifies`](TwoSphere.lean#L235). A finite sample cannot certify this universal quantifier. A closed universe without an exterior lacks the measurement region used here.

## What finite precision can establish

Take exact areal radii and closed positive gain intervals $[L_j,U_j]\subset(0,1/2]$ with $X_j=R_j^6$. For a candidate $k\ge0$, sphere $j$ allows

$$
A_j(k)=L_j+(L_j/X_j)k\le I\le U_j+(U_j/X_j)k=B_j(k).
$$

These intervals have a common point below or at the cap exactly when every $A_j(k)\le1/2$ and every $A_j(k)\le B_m(k)$. The supremum of the lower endpoints is a witness. The proof in [`project`](TwoSphere.lean#L377) applies to any nonempty index set. For a finite input the program intersects the half-lines and checks constant inequalities given by

$$
k\le X_j(1/(2L_j)-1),\qquad
(L_j/X_j-U_m/X_m)k\le U_m-L_j .
$$

The result is a closed interval $[k_-,k_+]$ or rejection. All endpoint functions are increasing. The minimum of $I$ is $\max_j A_j(k_-)$ and the maximum is $\min(1/2,\min_j B_j(k_+))$. The program substitutes both endpoint pairs into all inequalities. Linear inequalities also admit the line segment joining the two witnesses. The reported intervals are separate projections. Arbitrarily combining a sum and a signal from those intervals may fail. For feasible data, zero mass is possible exactly when all raw gain intervals share a point, by [`zero_test`](TwoSphere.lean#L413).

Rational arithmetic gives exact squared-mass bounds. A rational square root is returned exactly. Other mass endpoints are rounded outwards to binary fractions within $2^{-b}$ per endpoint and checked by squaring. The bounds take no account of radius error and assume no probability distribution. The receiver rejects a band with zero lower bound and positive upper bound. Such data can leave mass unbounded.

## Reproduction

Run in this directory. The first two examples require only the Python 3.10+ standard library.

~~~sh
python two_sphere.py --sphere 1 1/4 --sphere 2 32/65 --sphere 3 729/1460 --stored 1/3
python two_sphere.py --band 1 .249 .251 --band 2 .491 .494 --stored .49
python check_two_sphere.py
(cd formal && lake build SymmetryOrder)
python check_two_sphere.py --lean
~~~

| Data | Current sum | Squared mass for $G=1$ | Stored sum |
| --- | --- | --- | --- |
| Three exact inputs | $1/2$ | $5/36$ | $1/3$ incompatible |
| Two bands | $[2588061/5191000,1/2]$ | $[6400/46719,1255/8964]$ | $49/100$ incompatible |

The first row is consistent with the exterior of a uniform-density star of radius $4\sqrt5/9$ and compactness $2GM/R_*=3/4$. Changing the third gain to $1/4$ fails the test. In the expanding dust ball [`available`](TwoSphere.lean#L455) and [`expanding`](TwoSphere.lean#L444) prove that another exterior sphere is available at every positive time and the result is $1024/(30375G)$. The independent tests generate gains directly from the rate in (577) and compare 512 three-sphere interval configurations with a separate enumeration of line intersections.

Download and open [two-sphere.html](two-sphere.html) in a browser. The horizontal axis is signal and the vertical axis is the gain sum. With interval inputs the dark overlap is the feasible set. The page uses arbitrary-precision integers for rational decisions and rounds irrational endpoints outwards to 64 binary places. Plots and summaries are approximate. Run `node check_spheres.mjs` here to [compare the page with Python](check_spheres.mjs) on 1,296 inputs, including 504 rejections.

## Scope of verification

The [36 Lean theorems](TwoSphere.lean) import the library separately. Each axiom report is checked. The proof [`straight`](TwoSphere.lean#L187) derives the observation equation from the exterior, [`succeeds`](TwoSphere.lean#L205) recovers the mass with its justified sign, [`normalized`](TwoSphere.lean#L307) characterizes normalized data and [`stale`](TwoSphere.lean#L321) tests a stored reference. The mathematical steps for intervals are covered by [`bounds_raw`](TwoSphere.lean#L353), [`sharp_bound`](TwoSphere.lean#L361), [`cross`](TwoSphere.lean#L397), [`cut`](TwoSphere.lean#L403), [`endpoint`](TwoSphere.lean#L418) and [`enclose`](TwoSphere.lean#L334). The 13 program tests are separate from Lean. No claim is made that the Python interpreter, sensors or satisfaction of the physical hypotheses by our universe have been formalized. These 36 theorems are outside the library replay count.
