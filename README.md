# qOFN: Stepwise Ordered Fuzzy Numbers — Formal Theory

[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Formal%20Theory-yellow)]()
[![DOI](https://zenodo.org/badge/github/1495342743.svg)](https://doi.org/10.5281/zenodo.25165169)

---

## 🌐 Language / Język

**🇬🇧 [English Documentation](docs/en/README.md)** | **🇵🇱 [Polska Dokumentacja](docs/pl/README.md)**

---

## 📖 Formal Theory (Teoria Formalna)

This repository contains the **formal mathematical foundations of stepwise Ordered Fuzzy Numbers (qOFN)**. The qOFN approach builds on the *Step Ordered Fuzzy Numbers* (SOFN) of Witold Kosiński and co-authors [2]: it uses the same number space and the same operations, and complements them with a sampling operator $`\Pi_K`$ linking it to continuous OFN, discretization error bounds, and the groundwork for quantum computing applications. The algebraic operations are exact on a finite grid of membership levels.

Pełna teoria matematyczna znajduje się w pliku:  
📄 [`THEORY.md`](THEORY.md)

---

## 🔬 Core Theorems / Kluczowe Twierdzenia

| # | Theorem / Twierdzenie | Key Result / Kluczowy Wynik |
|---|------------------------|-----------------------------|
| **1** | **Ring Homomorphism / Homomorfizm pierścieni** | $`\Pi_K \colon \mathcal{O} \to \mathbb{F}_K`$ is an exact homomorphism of commutative rings with unity |
| **2** | **Abelian Group and Width of a Difference / Grupa abelowa i szerokość różnicy** | $`A^{(K)} \ominus A^{(K)} = \mathbf{0}_K`$; the width of a difference never exceeds the interval width |
| **3** | **Orientation and Defuzzification / Skierowanie i defuzzyfikacja** | Sampling preserves the sign of $`\boldsymbol{\Delta}_A`$; defuzzification converges when the weights are cell lengths of a partition whose mesh tends to 0 |
| **5** | **Grid Guarantee / Gwarancja siatki** | With a common risk factor, a constraint checked on the grid is exceeded elsewhere by at most $`\tfrac{\eta_K}{2}\sum_i x_i L_i`$, and never for profiles linear between levels |

---

## 🎯 Why qOFN? / Dlaczego qOFN?

| Aspect / Aspekt | $`K=2`$ (vOFN) | qOFN, $`K \ge 3`$ |
|-----------------|--------------|------------------|
| **Algebra on the grid / Algebra na siatce** | Exact homomorphism (Thm 1) | Exact homomorphism (Thm 1) |
| **$`A \ominus A = 0`$** | Yes (Thm 2) | Yes (Thm 2) |
| **Slopes / Zbocza** | Linear (trapezoid) | Piecewise linear, approximating curvature |
| **Reconstruction error / Błąd odtworzenia** | Fixed, zero for linear slopes | Tends to 0 as the grid is refined (Prop. 4) |
| **Defuzzification / Defuzzyfikacja** | Two-point quadrature | Converges with an error bound (Thm 3) |

---

## 🚀 Applications / Zastosowania

- **Quantum oracles** (qOFN-GAS, knapsack, portfolio optimization)
- **Fuzzy control systems** with exact algebraic structure
- **Decision making** with nonlinear risk profiles
- **Reversible computing** — in exact arithmetic, subtracting a term restores the previous value (Thm 2)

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
| **Rocq (Coq) Proofs / Dowody w Rocq (Coq)** | [proofs/qOFN_check.v](proofs/qOFN_check.v) |

---

## ✅ Checking the proofs

The proofs need Rocq/Coq and the Coquelicot library. They were checked with Coq 8.18.

```bash
opam repo add coq-released https://coq.inria.fr/opam/released
opam install coq.8.18.0 coq-coquelicot
# Ubuntu 24.04: sudo apt install coq libcoq-coquelicot

coqc proofs/qOFN_check.v
```

No errors means that every proof was accepted. The file contains no `Admitted` and adds no axioms of its own; the listing at the end shows the standard axioms of the real numbers and function extensionality. What was proved only in the text is stated at the beginning of the theory document.

---

## ✅ Sprawdzanie dowodów

Dowody wymagają systemu Rocq/Coq i biblioteki Coquelicot. Sprawdzono je w wersji Coq 8.18.

```bash
opam repo add coq-released https://coq.inria.fr/opam/released
opam install coq.8.18.0 coq-coquelicot
# Ubuntu 24.04: sudo apt install coq libcoq-coquelicot

coqc proofs/qOFN_check.v
```

Brak błędów oznacza, że każdy dowód został przyjęty. Plik nie zawiera `Admitted` ani własnych aksjomatów; lista na końcu pokazuje standardowe aksjomaty liczb rzeczywistych i ekstensjonalności funkcji. To, co udowodniono tylko w tekście, podano na początku dokumentu z teorią.

---

## 📋 Quick Reference / Szybka Referencja

### Definitions / Definicje

**Continuous OFN (Kosiński et al. 2002–2003):**

```math
A = (f_A, g_A) \in C([0,1]) \times C([0,1])
```

**Stepwise qOFN on grid $`G_K`$:**

```math
A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) \in \mathbb{R}^K \times \mathbb{R}^K
```

**Operations (coordinate-wise):**

```math
A^{(K)} \oplus B^{(K)} = (\mathbf{f}_A + \mathbf{f}_B, \mathbf{g}_A + \mathbf{g}_B)
```

```math
A^{(K)} \ominus B^{(K)} = (\mathbf{f}_A - \mathbf{f}_B, \mathbf{g}_A - \mathbf{g}_B)
```

```math
A^{(K)} \otimes B^{(K)} = (\mathbf{f}_A \circ \mathbf{f}_B, \mathbf{g}_A \circ \mathbf{g}_B)
```

**Projection operator $`\Pi_K`$:**

```math
\Pi_K(A) = \big((f_A(\alpha_k))_{k=0}^{K-1}, (g_A(\alpha_k))_{k=0}^{K-1}\big)
```

### Key Properties / Kluczowe Właściwości

| Property / Właściwość | Formula |
|----------------------|---------|
| **Exact homomorphism** | $`\Pi_K(A \star B) = \Pi_K(A) \star_{\mathbb{F}_K} \Pi_K(B)`$ |
| **Self-subtraction** | $`A^{(K)} \ominus A^{(K)} = \mathbf{0}_K`$ |
| **Width of a difference** | $`\mathrm{span}_k(A \ominus B) = \lvert\Delta_{A,k} - \Delta_{B,k}\rvert`$ |
| **Abelian group** | $`(\mathbb{F}_K, \oplus)`$ with inverse $`\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)`$ |
| **Orientation preserved** | $`f_A \le g_A`$ on $`[0,1]`$ gives $`\Delta_{A,k} = g_{A,k} - f_{A,k} \ge 0`$ |
| **Defuzzification error** | $`\lvert\Phi_K(\Pi_K(A)) - \Phi(A)\rvert \le \omega_h(\delta_K)`$ |

---

## 📌 Citation / Cytowanie

- All versions: [10.5281/zenodo.25165169](https://doi.org/10.5281/zenodo.25165169) (resolves to the latest version).
- Version 2.0.0: [10.5281/zenodo.25454598](https://doi.org/10.5281/zenodo.25454598)
- Version 1.0.0: [10.5281/zenodo.25165170](https://doi.org/10.5281/zenodo.25165170) (outdated, please do not cite)

Dawid Ewald, *qOFN: Stepwise Ordered Fuzzy Numbers — Formal Theory*, version 2.0.0 (2026). https://doi.org/10.5281/zenodo.25454598

```bibtex
@software{ewald_qofn_2026,
  author  = {Ewald, Dawid},
  title   = {{qOFN: Stepwise Ordered Fuzzy Numbers --- Formal Theory}},
  year    = {2026},
  version = {2.0.0},
  doi     = {10.5281/zenodo.25454598},
  url     = {https://github.com/wielebnyd/qOFN}
}
```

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

1. **Kosiński, W., Prokopowicz, P., Ślęzak, D.** (2003). *Ordered fuzzy numbers*. Bulletin of the Polish Academy of Sciences, Ser. Sci. Math., 51(3), 327–338.
2. **Kosiński, W.K., Kosiński, W., Kościeński, K.** (2013). *Ordered Fuzzy Numbers Approach to an Investment Project Evaluation*. Management and Production Engineering Review, 4(2), 50–62. [PDF](https://journals.pan.pl/Content/89368/PDF/5-kosinski.pdf) — SOFN definition.
3. **Zarzycki, H., Żak, A., Czerniak, J.M.** (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. **Applied Sciences, 15(13), 7427**. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427) — vOFN ($`K=2`$ linear baseline).
4. **Ewald, D.** (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS
