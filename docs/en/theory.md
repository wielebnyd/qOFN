# Formal Mathematical Theory of Stepwise Ordered Fuzzy Numbers (qOFN)

This document defines the space of **stepwise Ordered Fuzzy Numbers (qOFN)** and presents rigorous proofs of three fundamental theorems:

1. **Ring Homomorphism Theorem** — exact homomorphism from continuous OFN algebra to stepwise qOFN
2. **No Uncertainty Swelling Theorem** — abelian group structure with exact additive inverse
3. **Orientation Preservation & Defuzzification Convergence** — orientation invariance and Riemann integral convergence

---

## 1. Basic Definitions

### Definition 1 (Continuous OFN Space $\mathcal{O}$)

In the theory of Witold Kosiński, Piotr Prokopowicz, and Dominik Ślęzak (2002–2003), a directed fuzzy number $A \in \mathcal{O}$ is an ordered pair of continuous functions on the unit interval $[0, 1]$:

$$
A = (f_A, g_A) \in C([0,1]) \times C([0,1])
$$

where $f_A : [0,1] \to \mathbb{R}$ describes the rising part (from base $f_A(0)$ to core $f_A(1)$), and $g_A : [0,1] \to \mathbb{R}$ describes the falling part (from core $g_A(1)$ to base $g_A(0)$). Algebraic operations in $\mathcal{O}$ for $A, B \in \mathcal{O}$ and scalar $c \in \mathbb{R}$ are defined pointwise for every $\alpha \in [0, 1]$:

$$
(A \star_{\mathcal{O}} B)(\alpha) = \big( f_A(\alpha) \star f_B(\alpha), \; g_A(\alpha) \star g_B(\alpha) \big), \qquad \star \in \{+, -, \cdot\}
$$

$$
(c \cdot_{\mathcal{O}} A)(\alpha) = \big( c \cdot f_A(\alpha), \; c \cdot g_A(\alpha) \big)
$$

### Definition 2 (Stepwise Ordered Fuzzy Number qOFN in $\mathbb{F}_K$)

Let $G_K = \{\alpha_0, \alpha_1, \dots, \alpha_{K-1}\} \subset [0, 1]$ be a fixed grid of $K \ge 2$ membership levels satisfying $0 \le \alpha_0 < \alpha_1 < \dots < \alpha_{K-1} = 1$. A **stepwise Ordered Fuzzy Number (qOFN)** on grid $G_K$ is an ordered pair of $K$-dimensional vectors:

$$
A^{(K)} = \big( \mathbf{f}_A, \, \mathbf{g}_A \big) = \Big( (f_{A,0}, f_{A,1}, \dots, f_{A,K-1}), \; (g_{A,0}, g_{A,1}, \dots, g_{A,K-1}) \Big) \in \mathbb{F}_K \subset \mathbb{R}^K \times \mathbb{R}^K
$$

### Definition 3 (Coordinate-wise Arithmetic in $\mathbb{F}_K$)

For any $A^{(K)}, B^{(K)} \in \mathbb{F}_K$ and $c \in \mathbb{R}$, addition ($\oplus$), subtraction ($\ominus$), Hadamard multiplication ($\otimes$), and scalar multiplication ($\odot$) are defined coordinate-wise for each step index $k \in \{0, 1, \dots, K-1\}$:

$$
A^{(K)} \oplus B^{(K)} = \big( \mathbf{f}_A + \mathbf{f}_B, \; \mathbf{g}_A + \mathbf{g}_B \big) = \Big( (f_{A,k} + f_{B,k})_{k=0}^{K-1}, \; (g_{A,k} + g_{B,k})_{k=0}^{K-1} \Big)
$$

$$
A^{(K)} \ominus B^{(K)} = \big( \mathbf{f}_A - \mathbf{f}_B, \; \mathbf{g}_A - \mathbf{g}_B \big) = \Big( (f_{A,k} - f_{B,k})_{k=0}^{K-1}, \; (g_{A,k} - g_{B,k})_{k=0}^{K-1} \Big)
$$

$$
A^{(K)} \otimes B^{(K)} = \big( \mathbf{f}_A \circ \mathbf{f}_B, \; \mathbf{g}_A \circ \mathbf{g}_B \big) = \Big( (f_{A,k} \cdot f_{B,k})_{k=0}^{K-1}, \; (g_{A,k} \cdot g_{B,k})_{k=0}^{K-1} \Big)
$$

$$
c \odot A^{(K)} = \big( c \mathbf{f}_A, \; c \mathbf{g}_A \big) = \Big( (c \cdot f_{A,k})_{k=0}^{K-1}, \; (c \cdot g_{A,k})_{k=0}^{K-1} \Big)
$$

### Definition 4 (Stepwise Sampling Operator $\Pi_K$)

The mapping $\Pi_K : \mathcal{O} \to \mathbb{F}_K$ projecting a continuous Kosiński number $A = (f_A, g_A)$ onto the grid $G_K$ is defined by:

$$
\Pi_K(A) := \Big( \big(f_A(\alpha_0), f_A(\alpha_1), \dots, f_A(\alpha_{K-1})\big), \; \big(g_A(\alpha_0), g_A(\alpha_1), \dots, g_A(\alpha_{K-1})\big) \Big)
$$

---

## 2. Ring Homomorphism Theorem

### Theorem 1 (Algebraic Compatibility of qOFN with Kosiński's OFN)

> **Theorem 1 (Ring Homomorphism).**  
> The sampling operator $\Pi_K : (\mathcal{O}, +_{\mathcal{O}}, -_{\mathcal{O}}, \cdot_{\mathcal{O}}, \cdot) \to (\mathbb{F}_K, \oplus, \ominus, \otimes, \odot)$ is an exact homomorphism of commutative rings with unity. For any $A, B \in \mathcal{O}$ and $c \in \mathbb{R}$ the following exact equalities hold:
>
> $$
> \Pi_K(A +_{\mathcal{O}} B) = \Pi_K(A) \oplus \Pi_K(B)
> $$
>
> $$
> \Pi_K(A -_{\mathcal{O}} B) = \Pi_K(A) \ominus \Pi_K(B)
> $$
>
> $$
> \Pi_K(A \cdot_{\mathcal{O}} B) = \Pi_K(A) \otimes \Pi_K(B)
> $$
>
> $$
> \Pi_K(c \cdot_{\mathcal{O}} A) = c \odot \Pi_K(A)
> $$

**Proof:**  
Let $\star \in \{+, -, \cdot\}$ denote an arbitrary arithmetic operation in $\mathbb{R}$, and $\star_{\mathbb{F}_K}$ its coordinate-wise counterpart in $\mathbb{F}_K$. By Definition 1 of Kosiński's pointwise arithmetic, for every level $\alpha_k \in G_K$ ($k = 0, \dots, K-1$):

$$
(A \star_{\mathcal{O}} B)(\alpha_k) = \big( f_A(\alpha_k) \star f_B(\alpha_k), \; g_A(\alpha_k) \star g_B(\alpha_k) \big)
$$

Applying the sampling operator $\Pi_K$ (Definition 4) to the result in the continuous space $\mathcal{O}$:

$$
\Pi_K(A \star_{\mathcal{O}} B) = \Big( \big(f_A(\alpha_k) \star f_B(\alpha_k)\big)_{k=0}^{K-1}, \; \big(g_A(\alpha_k) \star g_B(\alpha_k)\big)_{k=0}^{K-1} \Big)
$$

Conversely, discretizing both arguments separately first:

$$
\Pi_K(A) = (\mathbf{f}_A, \mathbf{g}_A), \quad f_{A,k} = f_A(\alpha_k), \; g_{A,k} = g_A(\alpha_k)
$$

$$
\Pi_K(B) = (\mathbf{f}_B, \mathbf{g}_B), \quad f_{B,k} = f_B(\alpha_k), \; g_{B,k} = g_B(\alpha_k)
$$

and performing $\star_{\mathbb{F}_K}$ directly in $\mathbb{F}_K$ (Definition 3) yields:

$$
\Pi_K(A) \star_{\mathbb{F}_K} \Pi_K(B) = \Big( \big(f_{A,k} \star f_{B,k}\big)_{k=0}^{K-1}, \; \big(g_{A,k} \star g_{B,k}\big)_{k=0}^{K-1} \Big)
$$

Substituting $f_{A,k} = f_A(\alpha_k)$ and $g_{A,k} = g_A(\alpha_k)$ shows both sides are identical on every coordinate $k \in \{0, \dots, K-1\}$. Analogously for scalar multiplication $c \in \mathbb{R}$:

$$
\Pi_K(c \cdot_{\mathcal{O}} A) = \Big( \big(c \cdot f_A(\alpha_k)\big)_{k=0}^{K-1}, \; \big(c \cdot g_A(\alpha_k)\big)_{k=0}^{K-1} \Big) = c \odot \Pi_K(A)
$$

Moreover, the image of the additive neutral element $0_{\mathcal{O}} = (0, 0)$ is $\Pi_K(0_{\mathcal{O}}) = (\mathbf{0}, \mathbf{0})$, and the image of unity $1_{\mathcal{O}} = (1, 1)$ is $\Pi_K(1_{\mathcal{O}}) = (\mathbf{1}, \mathbf{1})$. Thus $\Pi_K$ is a ring homomorphism of commutative rings with unity (and also of linear algebras over $\mathbb{R}$). $\blacksquare$

---

## 3. No Uncertainty Swelling Theorem

In classical Zadeh interval arithmetic (based on $\alpha$-cuts $[a_k^-, a_k^+]$), interval subtraction is defined as $[a_k^-, a_k^+] -_{\mathrm{int}} [b_k^-, b_k^+] = [a_k^- - b_k^+, \, a_k^+ - b_k^-]$, which leads to **uncertainty swelling**: for $B = A$ we obtain $[a_k^- - a_k^+, \, a_k^+ - a_k^-] \neq [0, 0]$.

### Theorem 2 (Elimination of Support Swelling in $\mathbb{F}_K$)

> **Theorem 2 (No Uncertainty Swelling).**  
> The structure $(\mathbb{F}_K, \oplus)$ is an abelian group in which for every element $A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) \in \mathbb{F}_K$ there exists a unique additive inverse $\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)$ such that:
>
> $$
> A^{(K)} \ominus A^{(K)} = \mathbf{0}_K = (\mathbf{0}, \mathbf{0})
> $$
>
> Consequently, the support width of the difference of two identical qOFN is zero at every level $k \in \{0, \dots, K-1\}$.

**Proof:**  
Associativity and commutativity of $\oplus$ follow directly from vector space $\mathbb{R}^K$. The neutral element is $\mathbf{0}_K = (\mathbf{0}, \mathbf{0})$, since $A^{(K)} \oplus \mathbf{0}_K = (\mathbf{f}_A + \mathbf{0}, \mathbf{g}_A + \mathbf{0}) = A^{(K)}$. For the additive inverse $\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)$ from Theorem 1 and Definition 3, on every coordinate $k$:

$$
\big(A^{(K)} \ominus A^{(K)}\big)_k = \big(f_{A,k} - f_{A,k}, \; g_{A,k} - g_{A,k}\big) = (0, 0)
$$

Defining the span (width) of a step at level $\alpha_k$ as $\mathrm{span}_k(X^{(K)}) = |g_{X,k} - f_{X,k}|$, we obtain:

$$
\mathrm{span}_k\big(A^{(K)} \ominus A^{(K)}\big) = |0 - 0| = 0 \quad \forall k \in \{0, \dots, K-1\}
$$

This proves that repeated addition and subtraction in $\mathbb{F}_K$ generates no artificial increase in uncertainty (a necessary condition for lossless uncomputation of ancilla registers in reversible computation). $\blacksquare$

---

## 4. Orientation Preservation & Defuzzification Convergence

### Theorem 3 (Orientation Invariance and Defuzzification Convergence)

> **Theorem 3 (Orientation Preservation and Defuzzification Convergence).**  
> Let $A = (f_A, g_A) \in \mathcal{O}$ be a proper convex Kosiński OFN, and $A^{(K)} = \Pi_K(A)$ its stepwise image on grid $G_K$. Then:
>
> 1. **(Orientation Preservation)** The difference vector $\boldsymbol{\Delta}_A = \mathbf{g}_A - \mathbf{f}_A$ preserves the sign of $A$'s orientation: for positive orientation ($f_A(\alpha) \le g_A(\alpha)$) we have $\Delta_{A,k} \ge 0$ for all $k$, and for negative orientation ($f_A(\alpha) \ge g_A(\alpha)$) we have $\Delta_{A,k} \le 0$.
>
> 2. **(Defuzzification Convergence)** For any continuous Kosiński defuzzification functional of integral form:
>
> $$
> \Phi(A) = \int_0^1 \big( w_f(\alpha) f_A(\alpha) + w_g(\alpha) g_A(\alpha) \big) \, d\alpha
> $$
>
> the discrete stepwise functional $\Phi_K(A^{(K)}) = \sum_{k=0}^{K-1} \gamma_k \big( w_f(\alpha_k) f_{A,k} + w_g(\alpha_k) g_{A,k} \big)$ with quadrature weights $\gamma_k$ ($\sum_{k=0}^{K-1} \gamma_k = 1$, $\max_k \gamma_k = O(1/K)$) converges to the exact value as the grid refines:
>
> $$
> \lim_{K \to \infty} \Phi_K\big(\Pi_K(A)\big) = \Phi(A)
> $$

**Proof:**  
1. By Definition 4, for each level $\alpha_k \in G_K$ we have $\Delta_{A,k} = g_{A,k} - f_{A,k} = g_A(\alpha_k) - f_A(\alpha_k)$. If $A$ has positive orientation, i.e., $g_A(\alpha) - f_A(\alpha) \ge 0$ for all $\alpha \in [0, 1]$, this inequality holds at the grid points $\alpha_k \in G_K$, giving $\Delta_{A,k} \ge 0$. Analogously for negative orientation $\Delta_{A,k} \le 0$.

2. The functions $f_A, g_A, w_f, w_g$ are continuous on the compact interval $[0, 1]$, so the integrand $h(\alpha) = w_f(\alpha) f_A(\alpha) + w_g(\alpha) g_A(\alpha)$ is Riemann integrable on $[0, 1]$. Since $\Phi_K(\Pi_K(A)) = \sum_{k=0}^{K-1} \gamma_k h(\alpha_k)$ constitutes a Riemann sum on grid $G_K$ with mesh diameter $\delta(G_K) \to 0$ as $K \to \infty$, by definition of the Riemann integral:

$$
\lim_{K \to \infty} \Phi_K\big(\Pi_K(A)\big) = \int_0^1 h(\alpha)\,d\alpha = \Phi(A)
$$

which completes the proof. $\blacksquare$

---

## 5. Summary and Algorithmic Implications

From Theorems 1–3 it follows that **qOFN ($K > 2$)** strictly supersedes both crisp numbers and vectorial **vOFN ($K = 2$)**:

- Unlike vOFN ($K=2$), which projects a number only onto the two boundary points $\alpha_0$ and $\alpha_1$ (linearizing slopes as a trapezoid and losing information about curvature of intermediate $\alpha$-cuts), the space $\mathbb{F}_K$ preserves the exact homomorphism with Kosiński's continuous algebra on all $K$ steps.
- This enables exact computation of nonlinear threshold functions (e.g., $\max(0, w_k - W_{\max})$ at each step separately) without uncertainty swelling — the foundation for its use in quantum oracles (e.g., **qOFN-GAS**).
- The constant qubit width $O(\log_2(n W_{\max}))$ independent of $K$ via work register recycling makes it scalable for quantum implementations.

---

## References

1. **Kosiński, W., Prokopowicz, P., Ślęzak, D.** (2002–2003). *Ordered Fuzzy Numbers*. Bulletin of the Polish Academy of Sciences.
2. **Zarzycki, H., Żak, A., Czerniak, J.M.** (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. **Applied Sciences, 15(13), 7427**. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427) — vOFN ($K=2$ linear baseline).
3. **Ewald, D.** (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS