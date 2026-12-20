# qOFN: Schodkowe Skierowane Liczby Rozmyte — Teoria Formalna

[![Licencja](https://img.shields.io/badge/Licencja-MIT-green)](https://github.com/wielebnyd/qOFN/blob/main/LICENSE)
[![Status](https://img.shields.io/badge/Status-Teoria%20Formalna-yellow)]()
[![DOI](https://zenodo.org/badge/github/1495342743.svg)](https://doi.org/10.5281/zenodo.25165169)

---

## 🌐 Language / Język

[🇬🇧 English](../en/README.md) | **🇵🇱 Polski**

---

## 📖 Teoria Formalna

To repozytorium zawiera **formalne fundamenty matematyczne schodkowych skierowanych liczb rozmytych (qOFN)**. Podejście qOFN rozwija koncepcję *Step Ordered Fuzzy Numbers* (SOFN) Witolda Kosińskiego i współautorów [2]: korzysta z tej samej przestrzeni liczb i tych samych działań, a uzupełnia je o operator próbkowania $`\Pi_K`$ wiążący ją z ciągłymi OFN, oszacowania błędu dyskretyzacji oraz podstawy do zastosowań w obliczeniach kwantowych. Działania algebraiczne są dokładne na skończonej siatce poziomów przynależności.

Pełna teoria w pliku:  
📄 [`theory.md`](theory.md) | [🇬🇧 English version](../en/theory.md)

---

## 🔬 Kluczowe Twierdzenia

| # | Twierdzenie | Kluczowy Wynik |
|---|-------------|----------------|
| **1** | **Homomorfizm pierścieni** | $`\Pi_K \colon \mathcal{O} \to \mathbb{F}_K`$ jest dokładnym homomorfizmem pierścieni przemiennych z jedynką |
| **2** | **Grupa abelowa i szerokość różnicy** | $`A^{(K)} \ominus A^{(K)} = \mathbf{0}_K`$; szerokość różnicy nie przekracza przedziałowej |
| **3** | **Skierowanie i defuzzyfikacja** | Próbkowanie zachowuje znak $`\boldsymbol{\Delta}_A`$; defuzzyfikacja zbiega, gdy wagi są długościami komórek podziału o średnicy dążącej do 0 |
| **5** | **Gwarancja siatki** | Przy wspólnym czynniku ryzyka ograniczenie sprawdzone na siatce jest poza nią przekroczone najwyżej o $`\tfrac{\eta_K}{2}\sum_i x_i L_i`$, a dla profili liniowych między poziomami nigdy |

---

## 🎯 Dlaczego qOFN?

| Aspekt | $`K=2`$ (vOFN) | qOFN, $`K \ge 3`$ |
|--------|--------------|------------------|
| **Algebra na siatce** | Dokładny homomorfizm (Tw. 1) | Dokładny homomorfizm (Tw. 1) |
| **$`A \ominus A = 0`$** | Tak (Tw. 2) | Tak (Tw. 2) |
| **Zbocza** | Liniowe (trapez) | Odcinkami liniowe, przybliżają krzywiznę |
| **Błąd odtworzenia** | Stały, zerowy dla zboczy liniowych | Dąży do 0 przy zagęszczaniu siatki (Stw. 4) |
| **Defuzzyfikacja** | Kwadratura dwupunktowa | Zbieżna, z oszacowaniem błędu (Tw. 3) |

---

## 🚀 Zastosowania

- **Wyrocznie kwantowe** (qOFN-GAS, problem plecakowy, optymalizacja portfela)
- **Systemy sterowania rozmytego** z dokładną strukturą algebraiczną
- **Wspomaganie decyzji** przy nieliniowych profilach ryzyka
- **Obliczenia odwracalne** — w dokładnej arytmetyce odjęcie składnika przywraca poprzednią wartość (Tw. 2)

---

## 📚 Dokumentacja

| Język | Link |
|-------|------|
| 🇬🇧 **English** | [../en/theory.md](../en/theory.md) |
| 🇵🇱 **Polski** | [theory.md](theory.md) |
| **Dowody w Rocq (Coq)** | [proofs/qOFN_check.v](../../proofs/qOFN_check.v) |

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

## 📋 Szybka Referencja

### Definicje

**Ciągła OFN (Kosiński i wsp. 2002–2003):**

```math
A = (f_A, g_A) \in C([0,1]) \times C([0,1])
```

**Schodkowa qOFN na siatce $`G_K`$:**

```math
A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) \in \mathbb{R}^K \times \mathbb{R}^K
```

**Działania (po współrzędnych):**

```math
A^{(K)} \oplus B^{(K)} = (\mathbf{f}_A + \mathbf{f}_B, \mathbf{g}_A + \mathbf{g}_B)
```

```math
A^{(K)} \ominus B^{(K)} = (\mathbf{f}_A - \mathbf{f}_B, \mathbf{g}_A - \mathbf{g}_B)
```

```math
A^{(K)} \otimes B^{(K)} = (\mathbf{f}_A \circ \mathbf{f}_B, \mathbf{g}_A \circ \mathbf{g}_B)
```

**Operator rzutowania $`\Pi_K`$:**

```math
\Pi_K(A) = \big((f_A(\alpha_k))_{k=0}^{K-1}, (g_A(\alpha_k))_{k=0}^{K-1}\big)
```

### Kluczowe Właściwości

| Właściwość | Wzór |
|------------|------|
| **Dokładny homomorfizm** | $`\Pi_K(A \star B) = \Pi_K(A) \star_{\mathbb{F}_K} \Pi_K(B)`$ |
| **Samoodejmowanie** | $`A^{(K)} \ominus A^{(K)} = \mathbf{0}_K`$ |
| **Szerokość różnicy** | $`\mathrm{span}_k(A \ominus B) = \lvert\Delta_{A,k} - \Delta_{B,k}\rvert`$ |
| **Grupa abelowa** | $`(\mathbb{F}_K, \oplus)`$ z odwrotnością $`\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)`$ |
| **Skierowanie zachowane** | $`f_A \le g_A`$ na $`[0,1]`$ daje $`\Delta_{A,k} = g_{A,k} - f_{A,k} \ge 0`$ |
| **Błąd defuzzyfikacji** | $`\lvert\Phi_K(\Pi_K(A)) - \Phi(A)\rvert \le \omega_h(\delta_K)`$ |

---

## 📌 Cytowanie

- Wszystkie wersje: [10.5281/zenodo.25165169](https://doi.org/10.5281/zenodo.25165169) (prowadzi do najnowszej wersji).
- Wersja 2.0.0: [10.5281/zenodo.25454598](https://doi.org/10.5281/zenodo.25454598)
- Wersja 1.0.0: [10.5281/zenodo.25165170](https://doi.org/10.5281/zenodo.25165170) (nieaktualna, prosimy nie cytować)

Dawid Ewald, *qOFN: Stepwise Ordered Fuzzy Numbers — Formal Theory*, wersja 2.0.0 (2026). https://doi.org/10.5281/zenodo.25454598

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

## 📜 Licencja

Licencja MIT — szczegóły w pliku [LICENSE](../../LICENSE).

---

## 👤 Autor

**Dr inż. Dawid Ewald** (PhD Eng.)  
prof. PBS — Wydział Telekomunikacji, Informatyki i Elektrotechniki  
Zakład Systemów Inteligentnych  
Politechnika Bydgoska  
[wtiie.pbs.edu.pl](https://wtiie.pbs.edu.pl)

---

## 📖 Bibliografia

1. **Kosiński, W., Prokopowicz, P., Ślęzak, D.** (2003). *Ordered fuzzy numbers*. Bulletin of the Polish Academy of Sciences, Ser. Sci. Math., 51(3), 327–338.
2. **Kosiński, W.K., Kosiński, W., Kościeński, K.** (2013). *Ordered Fuzzy Numbers Approach to an Investment Project Evaluation*. Management and Production Engineering Review, 4(2), 50–62. [PDF](https://journals.pan.pl/Content/89368/PDF/5-kosinski.pdf) — definicja SOFN.
3. **Zarzycki, H., Żak, A., Czerniak, J.M.** (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. **Applied Sciences, 15(13), 7427**. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427) — vOFN ($`K=2`$ liniowy baseline).
4. **Ewald, D.** (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS
