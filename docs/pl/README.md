# qOFN: Schodkowe Skierowane Liczby Rozmyte — Teoria Formalna

[![Python](https://img.shields.io/badge/Python-3.10%2B-blue)](https://www.python.org/)
[![Licencja](https://img.shields.io/badge/Licencja-MIT-green)](https://github.com/wielebnyd/qOFN/blob/main/LICENSE)
[![Status](https://img.shields.io/badge/Status-Teoria%20Formalna-yellow)]()
[![DOI](https://img.shields.io/badge/DOI-10.5281/zenodo.XXXXXXX-blue)]()

---

## 🌐 Language / Język

[🇬🇧 English](../en/README.md) | **🇵🇱 Polski**

---

## 📖 Teoria Formalna

To repozytorium zawiera **formalne fundamenty matematyczne** **schodkowych skierowanych liczb rozmytych (qOFN)** — dyskretyzacji ciągłych Skierowanych Liczb Rozmytych (OFN) Witolda Kosińskiego, która zachowuje pełną strukturę algebraiczną na skończonej siatce poziomów przynależności.

Pełna teoria w pliku:  
📄 [`theory.md`](theory.md) | [🇬🇧 English version](../en/theory.md)

---

## 🔬 Kluczowe Twierdzenia

| # | Twierdzenie | Kluczowy Wynik |
|---|-------------|----------------|
| **1** | **Homomorfizm pierścieni** | $\Pi_K \colon \mathcal{O} \to \mathbb{F}_K$ jest dokładnym homomorfizmem pierścieni przemiennych z jedynką |
| **2** | **Brak puchnięcia niepewności** | $(\mathbb{F}_K, \oplus)$ jest grupą abelową; $A^{(K)} \ominus A^{(K)} = \mathbf{0}_K$ |
| **3** | **Zachowanie skierowania** | $\boldsymbol{\Delta}_A = \mathbf{g}_A - \mathbf{f}_A$ zachowuje znak; defuzzyfikacja zbiega przy $K \to \infty$ |

---

## 🎯 Dlaczego qOFN?

| Aspekt | vOFN ($K=2$) | qOFN ($K \ge 3$) |
|--------|--------------|------------------|
| **Poziomy** | Tylko krańce $\alpha_0, \alpha_1$ | Pełna siatka $\alpha_0, \dots, \alpha_{K-1}$ |
| **Zbocza** | Linearyzowane (trapez) | Nieliniowe zachowane |
| **Struktura pierścienia** | Częściowa | Dokładny homomorfizm |
| **Puchnięcie niepewności** | Możliwe | Eliminowane (Tw. 2) |
| **Skierowanie** | Tylko krańce | Wszystkie pośrednie $\alpha$ |

---

## 🚀 Zastosowania

- **Wyrocznie kwantowe** (qOFN-GAS, problem plecakowy, optymalizacja portfela)
- **Systemy sterowania rozmytego** z dokładną strukturą algebraiczną
- **Wspomaganie decyzji** pod nieliniowym ryzykiem z dynamiką trendu
- **Obliczenia odwracalne** — brak puchnięcia niepewności pozwala na bezstratne uncomputation

---

## 📚 Dokumentacja

| Język | Link |
|-------|------|
| 🇬🇧 **English** | [../en/theory.md](../en/theory.md) |
| 🇵🇱 **Polski** | [theory.md](theory.md) |

---

## 📋 Szybka Referencja

### Definicje

**Ciągła OFN (Kosiński i wsp. 2002–2003):**
$$A = (f_A, g_A) \in C([0,1]) \times C([0,1])$$

**Schodkowa qOFN na siatce $G_K$:**
$$A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) \in \mathbb{R}^K \times \mathbb{R}^K$$

**Działania (po współrzędnych):**
$$A^{(K)} \oplus B^{(K)} = (\mathbf{f}_A + \mathbf{f}_B, \mathbf{g}_A + \mathbf{g}_B)$$
$$A^{(K)} \ominus B^{(K)} = (\mathbf{f}_A - \mathbf{f}_B, \mathbf{g}_A - \mathbf{g}_B)$$
$$A^{(K)} \otimes B^{(K)} = (\mathbf{f}_A \circ \mathbf{f}_B, \mathbf{g}_A \circ \mathbf{g}_B)$$

**Operator rzutowania $\Pi_K$:**
$$\Pi_K(A) = \big((f_A(\alpha_k))_{k=0}^{K-1}, (g_A(\alpha_k))_{k=0}^{K-1}\big)$$

### Kluczowe Właściwości

| Właściwość | Wzór |
|------------|------|
| **Dokładny homomorfizm** | $\Pi_K(A \star B) = \Pi_K(A) \star_{\mathbb{F}_K} \Pi_K(B)$ |
| **Brak puchnięcia** | $A^{(K)} \ominus A^{(K)} = \mathbf{0}_K$ |
| **Grupa abelowa** | $(\mathbb{F}_K, \oplus)$ z odwrotnością $\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)$ |
| **Skierowanie zachowane** | $\Delta_{A,k} = g_{A,k} - f_{A,k}$ zachowuje znak $g_A(\alpha) - f_A(\alpha)$ |
| **Defuzzyfikacja zbiega** | $\lim_{K \to \infty} \Phi_K(\Pi_K(A)) = \Phi(A)$ |

---

## 📜 Licencja

Licencja MIT — szczegóły w pliku [LICENSE](../../LICENSE).

---

## 👤 Autor

**Dr inż. Dawid Ewald** (PhD Eng.)  
prof. PBS — Wydział Telekomunikacji, Informatyki i Elektrotechniki  
Zakład Systemów Inteligentnych  
Bydgoska Szkoła Naukowa  
[wtiie.pbs.edu.pl](https://wtiie.pbs.edu.pl)

---

## 📖 Bibliografia

1. **Kosiński, W., Prokopowicz, P., Ślęzak, D.** (2002–2003). *Skierowane Liczby Rozmyte (OFN)*. Bulletin of the Polish Academy of Sciences.
2. **Zarzycki, H., Żak, A., Czerniak, J.M.** (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. **Applied Sciences, 15(13), 7427**. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427) — vOFN ($K=2$ liniowy baseline).
3. **Ewald, D.** (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS