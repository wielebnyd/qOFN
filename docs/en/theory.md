# Formal Mathematical Theory of Stepwise Ordered Fuzzy Numbers (qOFN)

This document defines the space of **stepwise Ordered Fuzzy Numbers (qOFN)** and proves:

1. **Theorem 1**: sampling on a grid of $`K`$ levels is an exact algebra homomorphism;
2. **Theorem 2**: $`(\mathbb{F}_K, \oplus)`$ is an abelian group, and the width of a difference never exceeds the interval-arithmetic width;
3. **Theorem 3**: sampling preserves orientation, and discrete defuzzification converges with an explicit error bound;
4. **Proposition 4**: the shape reconstruction error decreases as the grid is refined.
5. **Theorem 5**: a constraint checked on the grid bounds the excess in every common scenario.

The following were machine-checked in Rocq (formerly Coq): compatibility of the operations in Theorem 1 and Lemma 1, Theorem 2, the bounds of Theorem 3 and Proposition 4, Theorem 5, and the counterexamples from the remarks. Proved in the text only: surjectivity and the form of the kernel in Theorem 1, the case of negative orientation, and the passage to the limit $`\delta_K \to 0`$ in Theorem 3. Proof file: [`proofs/qOFN_check.v`](../../proofs/qOFN_check.v).

---

## 1. Basic Definitions

### Definition 1 (Kosiński's Continuous OFN Space $`\mathcal{O}`$)

In the theory of Kosiński, Prokopowicz and Ślęzak [1], an ordered fuzzy number $`A \in \mathcal{O}`$ is an ordered pair of continuous functions on $`[0,1]`$:

```math
A = (f_A, g_A) \in \mathcal{O} := C([0,1]) \times C([0,1])
```

For $`A, B \in \mathcal{O}`$ and $`c \in \mathbb{R}`$ the operations are defined pointwise for every $`\alpha \in [0,1]`$:

```math
(A \star_{\mathcal{O}} B)(\alpha) = \big( f_A(\alpha) \star f_B(\alpha), \; g_A(\alpha) \star g_B(\alpha) \big), \qquad \star \in \{+, -, \cdot\}
```

```math
(c \cdot_{\mathcal{O}} A)(\alpha) = \big( c\, f_A(\alpha), \; c\, g_A(\alpha) \big)
```

A crisp number $`c \in \mathbb{R}`$ is identified with the pair of constant functions $`c^{\ddagger} = (c, c)`$.

### Definition 2 (Orientation and Proper Convex OFN)

A number $`A \in \mathcal{O}`$ has **positive orientation** if $`f_A(\alpha) \le g_A(\alpha)`$ for every $`\alpha \in [0,1]`$, and **negative orientation** if $`f_A(\alpha) \ge g_A(\alpha)`$ for every $`\alpha`$.

A positively oriented $`A`$ is called **proper convex** if $`f_A`$ is nondecreasing and $`g_A`$ is nonincreasing. A negatively oriented number is proper convex if the pair $`(g_A, f_A)`$ satisfies this condition.

A general element of $`\mathcal{O}`$ need not have either orientation, nor correspond to a classical membership function.

### Definition 3 (The qOFN Space $`\mathbb{F}_K`$)

Let $`G_K = \{\alpha_0, \dots, \alpha_{K-1}\}`$ be a grid of $`K \ge 2`$ membership levels, $`0 \le \alpha_0 < \alpha_1 < \dots < \alpha_{K-1} = 1`$. A **stepwise Ordered Fuzzy Number (qOFN)** on $`G_K`$ is a pair of vectors

```math
A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) = \big( (f_{A,k})_{k=0}^{K-1}, \; (g_{A,k})_{k=0}^{K-1} \big) \in \mathbb{F}_K := \mathbb{R}^K \times \mathbb{R}^K
```

**Relation to earlier work.** Kosiński and co-authors introduced *Step Ordered Fuzzy Numbers* (SOFN) of resolution $`K`$ [2, 3, 4]: pairs of step functions, identified with elements of $`\mathbb{R}^K \times \mathbb{R}^K`$, with operations performed separately on each branch. As a space with operations, $`\mathbb{F}_K`$ is therefore the same object as SOFN. This document focuses on the sampling operator $`\Pi_K`$ linking $`\mathbb{F}_K`$ to the continuous space $`\mathcal{O}`$, on discretization error bounds, and on the groundwork for quantum applications.

### Definition 4 (Arithmetic in $`\mathbb{F}_K`$)

For $`A^{(K)}, B^{(K)} \in \mathbb{F}_K`$ and $`c \in \mathbb{R}`$:

```math
A^{(K)} \oplus B^{(K)} = (\mathbf{f}_A + \mathbf{f}_B, \; \mathbf{g}_A + \mathbf{g}_B), \qquad A^{(K)} \ominus B^{(K)} = (\mathbf{f}_A - \mathbf{f}_B, \; \mathbf{g}_A - \mathbf{g}_B)
```

```math
A^{(K)} \otimes B^{(K)} = (\mathbf{f}_A \circ \mathbf{f}_B, \; \mathbf{g}_A \circ \mathbf{g}_B), \qquad c \odot A^{(K)} = (c\,\mathbf{f}_A, \; c\,\mathbf{g}_A)
```

where $`\circ`$ is the Hadamard (coordinate-wise) product.

### Definition 5 (Sampling Operator $`\Pi_K`$)

```math
\Pi_K : \mathcal{O} \to \mathbb{F}_K, \qquad \Pi_K(A) := \big( (f_A(\alpha_k))_{k=0}^{K-1}, \; (g_A(\alpha_k))_{k=0}^{K-1} \big)
```

---

## 2. Algebra Homomorphism

> **Theorem 1 (Algebraic Compatibility of qOFN with OFN).**
> For every $`K \ge 2`$ the operator $`\Pi_K`$ is a homomorphism of commutative unital algebras over $`\mathbb{R}`$. For any $`A, B \in \mathcal{O}`$ and $`c \in \mathbb{R}`$:
>
> ```math
> \Pi_K(A +_{\mathcal{O}} B) = \Pi_K(A) \oplus \Pi_K(B), \qquad \Pi_K(A -_{\mathcal{O}} B) = \Pi_K(A) \ominus \Pi_K(B)
> ```
>
> ```math
> \Pi_K(A \cdot_{\mathcal{O}} B) = \Pi_K(A) \otimes \Pi_K(B), \qquad \Pi_K(c \cdot_{\mathcal{O}} A) = c \odot \Pi_K(A)
> ```
>
> Moreover, $`\Pi_K`$ is surjective, and its kernel is the ideal of pairs of functions vanishing on the grid:
>
> ```math
> \ker \Pi_K = \{ (f, g) \in \mathcal{O} : f(\alpha_k) = g(\alpha_k) = 0 \ \text{for} \ k = 0, \dots, K-1 \}, \qquad \mathcal{O} / \ker \Pi_K \cong \mathbb{F}_K
> ```

**Proof.**
Let $`\star \in \{+, -, \cdot\}`$. By Definition 1, the $`f`$ branch of $`A \star_{\mathcal{O}} B`$ takes the value $`f_A(\alpha_k) \star f_B(\alpha_k) = f_{A,k} \star f_{B,k}`$ at $`\alpha_k`$, which is the $`k`$-th coordinate of the result computed in $`\mathbb{F}_K`$ (Definition 4). The same holds for the $`g`$ branch and for scalar multiplication. The unit $`(1, 1)`$ maps to the unit $`(\mathbf{1}, \mathbf{1})`$, and zero maps to zero.

*Surjectivity.* Given $`(\mathbf{u}, \mathbf{v}) \in \mathbb{F}_K`$, the piecewise linear functions through the points $`(\alpha_k, u_k)`$ and $`(\alpha_k, v_k)`$, extended as constants on $`[0, \alpha_0]`$, are continuous and are mapped to $`(\mathbf{u}, \mathbf{v})`$. The form of the kernel is immediate from Definition 5, and the isomorphism follows from the first isomorphism theorem. $`\blacksquare`$

> **Lemma 1 (Nonlinear Functions on Steps).**
> For any continuous function $`\varphi : \mathbb{R} \to \mathbb{R}`$ we have $`\Pi_K(\varphi \circ A) = \varphi \circ \Pi_K(A)`$, where $`\varphi`$ acts on each branch and each coordinate.

**Proof.** The $`k`$-th coordinates of both sides are $`\varphi(f_A(\alpha_k))`$ and $`\varphi(g_A(\alpha_k))`$. $`\blacksquare`$

**Remarks.**

- Lemma 1 covers threshold functions such as $`\varphi(w) = \max(0, w - W_{\max})`$. These do not follow from Theorem 1 alone, because they are not polynomials.
- $`\Pi_K`$ is not injective. Exactness concerns the values on the grid; Proposition 4 addresses the values between levels.
- Theorem 1 also covers $`K = 2`$, so algebraic exactness does not distinguish $`K \ge 3`$ from $`K = 2`$.

---

## 3. Abelian Group Structure and the Width of a Difference

Write $`\Delta_{X,k} = g_{X,k} - f_{X,k}`$ and $`\mathrm{span}_k(X^{(K)}) = |\Delta_{X,k}|`$.

In Moore's interval arithmetic [5], applied to $`\alpha`$-cuts, $`[a^-, a^+] - [b^-, b^+] = [a^- - b^+, \; a^+ - b^-]`$. The width of a difference is always the sum of the widths, so for $`a^- < a^+`$ the difference $`[a^-, a^+] - [a^-, a^+]`$ is not zero.

> **Theorem 2 (Abelian Group and Width of a Difference).**
>
> 1. $`(\mathbb{F}_K, \oplus)`$ is an abelian group with neutral element $`\mathbf{0}_K = (\mathbf{0}, \mathbf{0})`$ and inverse $`\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)`$. In particular
>
> ```math
> A^{(K)} \ominus A^{(K)} = \mathbf{0}_K, \qquad (A^{(K)} \oplus B^{(K)}) \ominus B^{(K)} = A^{(K)}
> ```
>
> 2. For any $`A^{(K)}, B^{(K)}`$ and every $`k`$
>
> ```math
> \mathrm{span}_k\big(A^{(K)} \ominus B^{(K)}\big) = |\Delta_{A,k} - \Delta_{B,k}| \le \mathrm{span}_k(A^{(K)}) + \mathrm{span}_k(B^{(K)})
> ```
>
> The right-hand side is the interval-arithmetic width. Equality holds if and only if $`\Delta_{A,k}\,\Delta_{B,k} \le 0`$.

**Proof.**
1. The abelian group axioms carry over coordinate-wise from $`(\mathbb{R}, +)`$. Both identities follow from $`x - x = 0`$ and $`(x + y) - y = x`$ in $`\mathbb{R}`$.
2. By Definition 4, $`\Delta_{A \ominus B, k} = (g_{A,k} - g_{B,k}) - (f_{A,k} - f_{B,k}) = \Delta_{A,k} - \Delta_{B,k}`$. The bound $`|x - y| \le |x| + |y|`$ is the triangle inequality, with equality exactly when $`xy \le 0`$. $`\blacksquare`$

**Remarks.**

- Adding and then subtracting the same number leaves no trace. For **matching** orientations and nonzero spans the difference is strictly narrower than the interval one; for **opposite** orientations it is equally wide. It is therefore not true that qOFN subtraction never widens the result.
- The continuous space $`\mathcal{O}`$ has the same properties. Sampling does not destroy them.
- In reversible computation, ancilla registers are cleared by applying the inverse operator $`U^\dagger`$. Theorem 2 is not a necessary condition for this. What it does say is that, in exact arithmetic, subtracting a term restores the previous value.

---

## 4. Orientation and Defuzzification Convergence

> **Theorem 3 (Orientation and Defuzzification).**
> Let $`A = (f_A, g_A) \in \mathcal{O}`$ and $`A^{(K)} = \Pi_K(A)`$.
>
> 1. *(Sign of orientation)* If $`A`$ has positive orientation, then $`\Delta_{A,k} \ge 0`$ for every $`k`$; if negative, then $`\Delta_{A,k} \le 0`$ for every $`k`$.
> 2. *(Detectability of orientation)* If $`\alpha_0 = 0`$ and $`A`$ is proper convex, then $`\Delta_{A,0} = 0`$ if and only if $`A`$ is crisp. The sign of $`\Delta_{A,0}`$ therefore determines the orientation of every non-crisp proper convex number.
> 3. *(Defuzzification convergence)* Let $`w_f, w_g \in C([0,1])`$ and
>
> ```math
> \Phi(A) = \int_0^1 h(\alpha)\, d\alpha, \qquad h(\alpha) = w_f(\alpha) f_A(\alpha) + w_g(\alpha) g_A(\alpha)
> ```
>
> Let $`0 = x_0 \le x_1 \le \dots \le x_K = 1`$ be a partition with $`\alpha_k \in [x_k, x_{k+1}]`$, and let $`\gamma_k = x_{k+1} - x_k`$. For
>
> ```math
> \Phi_K(A^{(K)}) = \sum_{k=0}^{K-1} \gamma_k \big( w_f(\alpha_k) f_{A,k} + w_g(\alpha_k) g_{A,k} \big), \qquad \delta_K = \max_k \gamma_k
> ```
>
> we have
>
> ```math
> \big| \Phi_K(\Pi_K(A)) - \Phi(A) \big| \le \omega_h(\delta_K)
> ```
>
> where $`\omega_h(\delta) = \sup \{ |h(s) - h(t)| : s, t \in [0,1], \; |s - t| \le \delta \}`$ is the modulus of continuity. If $`\delta_K \to 0`$ as $`K \to \infty`$, then $`\Phi_K(\Pi_K(A)) \to \Phi(A)`$.

**Proof.**

1. $`\Delta_{A,k} = g_A(\alpha_k) - f_A(\alpha_k)`$, and an inequality that holds on all of $`[0,1]`$ holds at the grid points.
2. Let $`A`$ have positive orientation (for negative, swap the branches). By monotonicity $`f_A(0) \le f_A(\alpha) \le g_A(\alpha) \le g_A(0)`$ for every $`\alpha`$. If $`\Delta_{A,0} = g_A(0) - f_A(0) = 0`$, all these values are equal, so $`f_A = g_A`$ is constant. The converse is obvious.
3. Since $`\gamma_k = \int_{x_k}^{x_{k+1}} d\alpha`$,

```math
\Phi_K(\Pi_K(A)) - \Phi(A) = \sum_{k=0}^{K-1} \int_{x_k}^{x_{k+1}} \big( h(\alpha_k) - h(\alpha) \big)\, d\alpha
```

For $`\alpha \in [x_k, x_{k+1}]`$ we have $`|\alpha - \alpha_k| \le \gamma_k \le \delta_K`$, so the absolute value of the integrand is at most $`\omega_h(\delta_K)`$. The cell lengths sum to 1, which gives the bound. The function $`h`$ is continuous on a compact set, hence uniformly continuous, so $`\omega_h(\delta) \to 0`$ as $`\delta \to 0`$. $`\blacksquare`$

**Corollary (uniform grid).** For $`\alpha_k = k/(K-1)`$, cells bounded by the midpoints between neighbouring levels give the trapezoidal rule: $`\gamma_0 = \gamma_{K-1} = \frac{1}{2(K-1)}`$, and $`\gamma_k = \frac{1}{K-1}`$ otherwise. If $`h`$ is Lipschitz with constant $`L`$, the error is at most $`L/(K-1)`$. If $`h \in C^2`$, the classical trapezoidal bound gives an error of at most $`\max|h''| \,/\, \big(12 (K-1)^2\big)`$.

**Remarks.**

- **The weights must be cell lengths.** The conditions $`\sum_k \gamma_k = 1`$ and $`\max_k \gamma_k = O(1/K)`$ are not sufficient, even when the grid is refined. For $`f_A(\alpha) = \alpha`$, $`g_A(\alpha) = 2 - \alpha`$, $`w_f = 1`$, $`w_g = 0`$, $`\alpha_k = (k/(K-1))^2`$ and $`\gamma_k = 1/K`$ we get

```math
\Phi_K(\Pi_K(A)) = \frac{1}{3} + \frac{1}{6(K-1)} \longrightarrow \frac{1}{3} \ne \frac{1}{2} = \Phi(A)
```

- **The assumption $`\alpha_0 = 0`$ in part 2 is essential.** For $`f_A(\alpha) = \min(2\alpha, 1)`$, $`g_A = 2 - f_A`$ and the grid $`\{\tfrac12, 1\}`$, the image $`\Pi_K(A)`$ is the crisp number 1, although $`A`$ is non-crisp and positively oriented.
- **Orientation is preserved by sampling, not necessarily by arithmetic.** For example $`\Delta_{c \odot A, k} = c\,\Delta_{A,k}`$, so multiplication by $`c < 0`$ reverses it.
- **Scope.** Part 3 concerns linear functionals with continuous weights. The MOM functional, $`\frac{1}{2}(f_A(1) + g_A(1))`$, is not of this form, but it is exact on the grid because $`\alpha_{K-1} = 1`$. Nonlinear functionals, such as the centre of gravity, need a separate proof.
- **Normalization.** The condition $`\Phi(c^{\ddagger}) = c`$ means $`\int_0^1 (w_f + w_g)\, d\alpha = 1`$. For finite $`K`$ the functional $`\Phi_K`$ satisfies it exactly when the sum $`w_f + w_g`$ is constant, and in general only in the limit.

---

## 5. Accuracy of Shape Reconstruction

> **Proposition 4 (Interpolation Error).**
> Let $`\alpha_0 = 0`$, $`\eta_K = \max_k (\alpha_{k+1} - \alpha_k)`$, and let $`I_K f`$ be the piecewise linear function through the points $`(\alpha_k, f(\alpha_k))`$. For every branch $`f \in C([0,1])`$
>
> ```math
> \max_{\alpha \in [0,1]} |f(\alpha) - I_K f(\alpha)| \le \omega_f(\eta_K)
> ```

**Proof.** For $`\alpha \in [\alpha_k, \alpha_{k+1}]`$ the value $`I_K f(\alpha)`$ is a convex combination of $`f(\alpha_k)`$ and $`f(\alpha_{k+1})`$. Both differ from $`f(\alpha)`$ by at most $`\omega_f(\eta_K)`$, hence so does their convex combination. $`\blacksquare`$

For $`f \in C^2`$ the classical bound gives an error of at most $`\frac{1}{8} \max|f''| \, \eta_K^2`$.

---

## 6. Common risk factor: the grid guarantee

In a selection problem with uncertain weights $`A_i = (f_i, g_i)`$, let all weights depend on one scenario $`(\gamma, \alpha)`$: a branch $`\gamma \in \{f, g\}`$ and a level $`\alpha \in [\alpha_0, 1]`$. For $`x_i \ge 0`$ (e.g. $`x_i \in \{0,1\}`$) the total weight is

```math
W_\gamma(\mathbf{x}, \alpha) = \sum_i x_i\, \gamma_i(\alpha)
```

By Theorem 1 its values on the grid are exactly the coordinates of the stepwise sum $`\bigoplus_i x_i \odot \Pi_K(A_i)`$.

> **Theorem 5 (Grid guarantee).**
> Let $`W_\gamma(\mathbf{x}, \alpha_k) \le W_{\max}`$ for every $`k`$ and both branches, and let $`\eta_K = \max_k(\alpha_{k+1} - \alpha_k)`$.
>
> 1. If $`f_i`$ and $`g_i`$ are Lipschitz with constant $`L_i`$, then for every $`\alpha \in [\alpha_0, 1]`$
>
> ```math
> W_\gamma(\mathbf{x}, \alpha) \le W_{\max} + \frac{\eta_K}{2} \sum_i x_i L_i
> ```
>
> 2. If $`f_i`$ and $`g_i`$ are linear between neighbouring levels, then $`W_\gamma(\mathbf{x}, \alpha) \le W_{\max}`$ for every $`\alpha \in [\alpha_0, 1]`$.

**Proof.** 1. The function $`W_\gamma(\mathbf{x}, \cdot)`$ has Lipschitz constant $`\sum_i x_i L_i`$, and the nearest grid level is at most $`\eta_K/2`$ away. 2. A sum of linear functions is linear, and a linear function on an interval does not exceed the larger of its end values. $`\blacksquare`$

**Remarks.**

- **Grid density needed.** An excess of at most $`\varepsilon`$ is guaranteed by $`\eta_K \le 2\varepsilon / \sum_i x_i L_i`$.
- **The constant $`\tfrac12`$ cannot be reduced.** A tent function that vanishes at two neighbouring levels reaches exactly $`L\eta_K/2`$ between them.
- **The common factor matters.** The profiles $`\alpha`$ and $`1-\alpha`$ always sum to 1, but if every item has its own level the sum can reach 2.
- The proof is elementary. The point of the theorem is that a condition checked by the oracle only on the grid bounds the excess in every scenario. qOFN-GAS [7] describes the application.

---

## 7. Summary and Implications for Applications

- **What Theorems 1 and 2 give.** The exact homomorphism and the identity $`A \ominus A = 0`$ hold for every $`K \ge 2`$, and therefore also for the trapezoidal representation $`K = 2`$, corresponding to vOFN [6].
- **What $`K \ge 3`$ gives.** Additional levels describe the curvature of the branches more accurately (Proposition 4) and allow more accurate defuzzification (Theorem 3). If the branches are linear, $`K = 2`$ with $`\alpha_0 = 0`$ describes them without loss.
- **Threshold functions** are computed exactly at the grid levels (Lemma 1). For any fixed grid, a threshold violation between levels may go undetected, but under a common factor Theorem 5 bounds its size.
- **Quantum applications.** In qOFN-GAS [7], recycling makes the width of the work register, $`O(\log_2(n W_{\max}))`$, independent of $`K`$. The cost register, and with it the total qubit count $`O(n + \log_2(K \cdot n W_{\max}))`$, grows logarithmically with $`K`$. The assumptions and proof are in the qOFN-GAS documentation.

---

## 8. Changes

### After version 2.0.0

- **Added** Theorem 5 (grid guarantee) with its verification in Rocq.
- **Clarified** the scope of machine verification.

### Version 2.0.0 relative to 1.0.0

- **Corrected** defuzzification convergence: the earlier assumptions on the weights $`\gamma_k`$ were not sufficient (counterexample in Section 4). An error bound was added.
- **Clarified** orientation preservation: added a definition of proper convex numbers and the condition $`\alpha_0 = 0`$.
- **Narrowed** the no-swelling claim to the formula for the width of a difference in Theorem 2.
- **Withdrew** the claims that qOFN with $`K > 2`$ generally supersedes vOFN and that the qubit width is independent of $`K`$.
- **Added** Lemma 1, Proposition 4, the description of the kernel of $`\Pi_K`$, the reference to SOFN, and the Coq verification.

---

## References

1. Kosiński, W., Prokopowicz, P., Ślęzak, D. (2003). *Ordered fuzzy numbers*. Bulletin of the Polish Academy of Sciences, Ser. Sci. Math., 51(3), 327–338.
2. Kosiński, W., Węgrzyn-Wolska, K. (2011). *Neural Networks In Determination Of Defuzzification Functionals*. 25th European Conference on Modelling and Simulation (ECMS), Kraków.
3. Kosiński, W., Węgrzyn-Wolska, K. (2012). *Step Fuzzy Numbers and Neural Networks in Defuzzification Functional Approximation*. In: Advances in Intelligent Modelling and Simulation, Springer, 25–41. [DOI:10.1007/978-3-642-30154-4_2](https://doi.org/10.1007/978-3-642-30154-4_2)
4. Kosiński, W.K., Kosiński, W., Kościeński, K. (2013). *Ordered Fuzzy Numbers Approach to an Investment Project Evaluation*. Management and Production Engineering Review, 4(2), 50–62. [PDF](https://journals.pan.pl/Content/89368/PDF/5-kosinski.pdf)
5. Moore, R.E. (1966). *Interval Analysis*. Prentice-Hall.
6. Zarzycki, H., Żak, A., Czerniak, J.M. (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. Applied Sciences, 15(13), 7427. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427)
7. Ewald, D. (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS
