# qOFN: Stepwise Ordered Fuzzy Numbers — Formal Theory

[![Python](https://img.shields.io/badge/Python-3.10%2B-blue)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Formal%20Theory-yellow)]()
[[![DOI](https://img.shields.io/badge///doi.org/10.5281/zenodo.25165169)]()](https://doi.org/10.5281/zenodo.25165170)

---

## 🌐 Language / Język

**🇬🇧 [English Documentation](docs/en/README.md)** | **🇵🇱 [Polska Dokumentacja](docs/pl/README.md)**

---

## 📖 Formal Theory (Teoria Formalna)

This repository contains the **formal mathematical foundations** of **stepwise Ordered Fuzzy Numbers (qOFN)** — a discretization of Witold Kosiński's continuous Ordered Fuzzy Numbers (OFN) that preserves the full algebraic structure on a finite grid of membership levels.

Pełna teoria matematyczna znajduje się w pliku:  
📄 [`THEORY.md`](THEORY.md)

---

## 🔬 Core Theorems / Kluczowe Twierdzenia

| # | Theorem / Twierdzenie | Key Result / Kluczowy Wynik |
|---|------------------------|-----------------------------|
| **1** | **Ring Homomorphism / Homomorfizm pierścieni** | $\Pi_K \colon \mathcal{O} \to \mathbb{F}_K$ is an exact homomorphism of commutative rings with unity |
| **2** | **No Uncertainty Swelling / Brak puchnięcia niepewności** | $(\mathbb{F}_K, \oplus)$ is an abelian group; $A^{(K)} \ominus A^{(K)} = \mathbf{0}_K$ |
| **3** | **Orientation Preservation / Zachowanie skierowania** | $\boldsymbol{\Delta}_A = \mathbf{g}_A - \mathbf{f}_A$ preserves sign; defuzzification converges as $K \to \infty$ |

---

## 🎯 Why qOFN? / Dlaczego qOFN?

| Aspect / Aspekt | vOFN ($K=2$) | qOFN ($K \ge 3$) |
|-----------------|--------------|------------------|
| **Levels / Poziomy** | Only boundaries $\alpha_0, \alpha_1$ | Full grid $\alpha_0, \dots, \alpha_{K-1}$ |
| **Slopes / Zbocza** | Linearized (trapezoid) | Nonlinear preserved |
| **Ring Structure** | Partial | Exact homomorphism |
| **Uncertainty Swelling** | Possible | Eliminated (Thm 2) |
| **Orientation** | Boundary only | All intermediate $\alpha$ |

---

## 🚀 Applications / Zastosowania

- **Quantum oracles** (qOFN-GAS, knapsack, portfolio optimization)
- **Fuzzy control systems** with exact algebraic structure
- **Decision making** under nonlinear risk with trend dynamics
- **Reversible computing** — no uncertainty swelling enables lossless uncomputation

---

## 📚 Documentation / Dokumentacja

| Language | Link |
|----------|------|
| 🇬🇧 **English** | [docs/en/README.md](docs/en/README.md) |
| 🇵🇱 **Polski** | [docs/pl/README.md](docs/pl/README.md) |

### Key Documents / Kluczowe Dokumenty

| Document / Dokument | Link |
|---------------------|------|
| **Formal Theory / Teoria Formalna** | [THEORY.md](THEORY.md) |
| **English Theory** | [docs/en/theory.md](docs/en/theory.md) |
| **Polska Teoria** | [docs/pl/theory.md](docs/pl/theory.md) |

---

## 📋 Quick Reference / Szybka Referencja

### Definitions / Definicje

**Continuous OFN (Kosiński et al. 2002–2003):**
$$A = (f_A, g_A) \in C([0,1]) \times C([0,1])$$

**Stepwise qOFN on grid $G_K$:**
$$A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) \in \mathbb{R}^K \times \mathbb{R}^K$$

**Operations (coordinate-wise):**
$$A^{(K)} \oplus B^{(K)} = (\mathbf{f}_A + \mathbf{f}_B, \mathbf{g}_A + \mathbf{g}_B)$$
$$A^{(K)} \ominus B^{(K)} = (\mathbf{f}_A - \mathbf{f}_B, \mathbf{g}_A - \mathbf{g}_B)$$
$$A^{(K)} \otimes B^{(K)} = (\mathbf{f}_A \circ \mathbf{f}_B, \mathbf{g}_A \circ \mathbf{g}_B)$$

**Projection operator $\Pi_K$:**
$$\Pi_K(A) = \big((f_A(\alpha_k))_{k=0}^{K-1}, (g_A(\alpha_k))_{k=0}^{K-1}\big)$$

### Key Properties / Kluczowe Właściwości

| Property / Właściwość | Formula |
|----------------------|---------|
| **Exact homomorphism** | $\Pi_K(A \star B) = \Pi_K(A) \star_{\mathbb{F}_K} \Pi_K(B)$ |
| **No swelling** | $A^{(K)} \ominus A^{(K)} = \mathbf{0}_K$ |
| **Abelian group** | $(\mathbb{F}_K, \oplus)$ with inverse $\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)$ |
| **Orientation preserved** | $\Delta_{A,k} = g_{A,k} - f_{A,k}$ keeps sign of $g_A(\alpha) - f_A(\alpha)$ |
| **Defuzzification converges** | $\lim_{K \to \infty} \Phi_K(\Pi_K(A)) = \Phi(A)$ |

---

## 📜 License / Licencja

MIT License — see [LICENSE](LICENSE) for details.

---

## 👤 Author / Autor

**Dr inż. Dawid Ewald** (PhD Eng.)  
prof. PBS — Faculty of Telecommunications, Computer Science and Electrical Engineering  
Department of Intelligent Systems  
Bydgoszcz University of Science and Technology  
[wtiie.pbs.edu.pl](https://wtiie.pbs.edu.pl)

---

## 📖 References / Bibliografia

1. **Kosiński, W., Prokopowicz, P., Ślęzak, D.** (2002–2003). *Ordered Fuzzy Numbers*. Bulletin of the Polish Academy of Sciences.
2. **Zarzycki, H., Żak, A., Czerniak, J.M.** (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. **Applied Sciences, 15(13), 7427**. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427) — vOFN ($K=2$ linear baseline).
3. **Ewald, D.** (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS
