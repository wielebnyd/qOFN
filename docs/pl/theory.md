# Formalna teoria matematyczna schodkowych skierowanych liczb rozmytych (qOFN)

Niniejszy dokument definiuje przestrzeń **schodkowych skierowanych liczb rozmytych (qOFN)** oraz przedstawia ścisłe dowody trzech fundamentalnych twierdzeń:

1. **Twierdzenie o homomorfizmie pierścieniowym** — dokładny homomorfizm z ciągłej algebry OFN na schodkową qOFN
2. **Twierdzenie o braku puchnięcia niepewności** — struktura grupy abelowej z dokładnym elementem przeciwnym
3. **Twierdzenie o zachowaniu skierowania i zbieżności defuzzyfikacji** — niezmienniczość orientacji i zbieżność całki Riemanna

---

## 1. Definicje podstawowe

### Definicja 1 (Ciągła przestrzeń OFN Kosińskiego $\mathcal{O}$)

W teorii Witolda Kosińskiego, Piotra Prokopowicza i Dominika Ślęzaka (2002–2003) skierowana liczba rozmyta $A \in \mathcal{O}$ jest uporządkowaną parą funkcji ciągłych na przedziale jednostkowym $[0, 1]$:

$$
A = (f_A, g_A) \in C([0,1]) \times C([0,1])
$$

gdzie $f_A : [0,1] \to \mathbb{R}$ opisuje część wznoszącą (od podstawy $f_A(0)$ do rdzenia $f_A(1)$), a $g_A : [0,1] \to \mathbb{R}$ opisuje część opadającą (od rdzenia $g_A(1)$ do podstawy $g_A(0)$). Działania algebraiczne w przestrzeni $\mathcal{O}$ dla $A, B \in \mathcal{O}$ oraz skalara $c \in \mathbb{R}$ zdefiniowane są punktowo dla każdego $\alpha \in [0, 1]$:

$$
(A \star_{\mathcal{O}} B)(\alpha) = \big( f_A(\alpha) \star f_B(\alpha), \; g_A(\alpha) \star g_B(\alpha) \big), \qquad \star \in \{+, -, \cdot\}
$$

$$
(c \cdot_{\mathcal{O}} A)(\alpha) = \big( c \cdot f_A(\alpha), \; c \cdot g_A(\alpha) \big)
$$

### Definicja 2 (Schodkowa skierowana liczba rozmyta qOFN w przestrzeni $\mathbb{F}_K$)

Niech $G_K = \{\alpha_0, \alpha_1, \dots, \alpha_{K-1}\} \subset [0, 1]$ będzie ustaloną siatką $K \ge 2$ poziomów przynależności spełniającą warunek $0 \le \alpha_0 < \alpha_1 < \dots < \alpha_{K-1} = 1$. **Schodkową skierowaną liczbą rozmytą (qOFN)** na siatce $G_K$ nazywamy uporządkowaną parę wektorów $K$-wymiarowych:

$$
A^{(K)} = \big( \mathbf{f}_A, \, \mathbf{g}_A \big) = \Big( (f_{A,0}, f_{A,1}, \dots, f_{A,K-1}), \; (g_{A,0}, g_{A,1}, \dots, g_{A,K-1}) \Big) \in \mathbb{F}_K \subset \mathbb{R}^K \times \mathbb{R}^K
$$

### Definicja 3 (Arytmetyka po współrzędnych w $\mathbb{F}_K$)

Dla dowolnych $A^{(K)}, B^{(K)} \in \mathbb{F}_K$ oraz $c \in \mathbb{R}$ dodawanie ($\oplus$), odejmowanie ($\ominus$), mnożenie Hadamarda ($\otimes$) oraz mnożenie przez skalar ($\odot$) definiujemy po współrzędnych dla każdego indeksu schodka $k \in \{0, 1, \dots, K-1\}$:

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

### Definicja 4 (Operator rzutowania schodkowego $\Pi_K$)

Odwzorowanie $\Pi_K : \mathcal{O} \to \mathbb{F}_K$, przekształcające ciągłą liczbę Kosińskiego $A = (f_A, g_A)$ w reprezentację schodkową qOFN na siatce $G_K$, określamy wzorem:

$$
\Pi_K(A) := \Big( \big(f_A(\alpha_0), f_A(\alpha_1), \dots, f_A(\alpha_{K-1})\big), \; \big(g_A(\alpha_0), g_A(\alpha_1), \dots, g_A(\alpha_{K-1})\big) \Big)
$$

---

## 2. Twierdzenie o homomorfizmie pierścieniowym

### Twierdzenie 1 (Zgodność algebraiczna qOFN z OFN Kosińskiego)

> **Twierdzenie 1 (Homomorfizm pierścieni).**  
> Operator próbkowania $\Pi_K : (\mathcal{O}, +_{\mathcal{O}}, -_{\mathcal{O}}, \cdot_{\mathcal{O}}, \cdot) \to (\mathbb{F}_K, \oplus, \ominus, \otimes, \odot)$ jest dokładnym homomorfizmem pierścieni przemiennych z jedynką. Dla dowolnych $A, B \in \mathcal{O}$ oraz $c \in \mathbb{R}$ zachodzą ścisłe równości:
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

**Dowód:**  
Niech $\star \in \{+, -, \cdot\}$ oznacza dowolne z trzech podstawowych działań arytmetycznych w ciele liczb rzeczywistych $\mathbb{R}$, a $\star_{\mathbb{F}_K}$ odpowiada mu po współrzędnych w $\mathbb{F}_K$. Z Definicji 1 arytmetyki punktowej Kosińskiego dla każdego poziomu $\alpha_k \in G_K$ ($k = 0, \dots, K-1$) zachodzi:

$$
(A \star_{\mathcal{O}} B)(\alpha_k) = \big( f_A(\alpha_k) \star f_B(\alpha_k), \; g_A(\alpha_k) \star g_B(\alpha_k) \big)
$$

Aplikując operator rzutowania $\Pi_K$ (Definicja 4) do wyniku działania w przestrzeni ciągłej $\mathcal{O}$, otrzymujemy:

$$
\Pi_K(A \star_{\mathcal{O}} B) = \Big( \big(f_A(\alpha_k) \star f_B(\alpha_k)\big)_{k=0}^{K-1}, \; \big(g_A(\alpha_k) \star g_B(\alpha_k)\big)_{k=0}^{K-1} \Big)
$$

Z drugiej strony, dyskretyzując najpierw oba argumenty osobno:

$$
\Pi_K(A) = (\mathbf{f}_A, \mathbf{g}_A), \quad \text{gdzie } f_{A,k} = f_A(\alpha_k), \; g_{A,k} = g_A(\alpha_k)
$$

$$
\Pi_K(B) = (\mathbf{f}_B, \mathbf{g}_B), \quad \text{gdzie } f_{B,k} = f_B(\alpha_k), \; g_{B,k} = g_B(\alpha_k)
$$

i wykonując działanie $\star_{\mathbb{F}_K}$ bezpośrednio w przestrzeni $\mathbb{F}_K$ (Definicja 3), dostajemy:

$$
\Pi_K(A) \star_{\mathbb{F}_K} \Pi_K(B) = \Big( \big(f_{A,k} \star f_{B,k}\big)_{k=0}^{K-1}, \; \big(g_{A,k} \star g_{B,k}\big)_{k=0}^{K-1} \Big)
$$

Podstawiając definicyjne równości $f_{A,k} = f_A(\alpha_k)$ oraz $g_{A,k} = g_A(\alpha_k)$, stwierdzamy, że obie strony są identyczne na każdej współrzędnej $k \in \{0, \dots, K-1\}$. Analogicznie dla mnożenia przez skalar $c \in \mathbb{R}$:

$$
\Pi_K(c \cdot_{\mathcal{O}} A) = \Big( \big(c \cdot f_A(\alpha_k)\big)_{k=0}^{K-1}, \; \big(c \cdot g_A(\alpha_k)\big)_{k=0}^{K-1} \Big) = c \odot \Pi_K(A)
$$

Ponadto obrazem elementu neutralnego dodawania $0_{\mathcal{O}} = (0, 0)$ jest $\Pi_K(0_{\mathcal{O}}) = (\mathbf{0}, \mathbf{0})$, a obrazem jedynki $1_{\mathcal{O}} = (1, 1)$ jest $\Pi_K(1_{\mathcal{O}}) = (\mathbf{1}, \mathbf{1})$. Zatem $\Pi_K$ jest homomorfizmem pierścieni przemiennych z jedynką (a także algebr liniowych nad $\mathbb{R}$). $\blacksquare$

---

## 3. Twierdzenie o braku puchnięcia niepewności

W klasycznej arytmetyce przedziałowej Zadeha (opartej na $\alpha$-przekrojach $[a_k^-, a_k^+]$) odejmowanie przedziałów zdefiniowane jest jako $[a_k^-, a_k^+] -_{\mathrm{int}} [b_k^-, b_k^+] = [a_k^- - b_k^+, \, a_k^+ - b_k^-]$, co prowadzi do rozszerzania nośnika niepewności (*uncertainty swelling*): dla $B = A$ otrzymujemy $[a_k^- - a_k^+, \, a_k^+ - a_k^-] \neq [0, 0]$.

### Twierdzenie 2 (Eliminacja efektu puchnięcia nośnika w $\mathbb{F}_K$)

> **Twierdzenie 2 (Brak puchnięcia niepewności).**  
> Struktura $(\mathbb{F}_K, \oplus)$ jest grupą abelową, w której dla każdego elementu $A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) \in \mathbb{F}_K$ istnieje jednoznaczny element przeciwny $\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)$ taki, że:
>
> $$
> A^{(K)} \ominus A^{(K)} = \mathbf{0}_K = (\mathbf{0}, \mathbf{0})
> $$
>
> W konsekwencji szerokość nośnika różnicy dwóch identycznych qOFN jest równa zeru na każdym poziomie $k \in \{0, \dots, K-1\}$.

**Dowód:**  
Łączność i przemienność działania $\oplus$ wynikają bezpośrednio z łączności i przemienności dodawania w przestrzeni wektorowej $\mathbb{R}^K$. Elementem neutralnym jest $\mathbf{0}_K = (\mathbf{0}, \mathbf{0})$, gdyż $A^{(K)} \oplus \mathbf{0}_K = (\mathbf{f}_A + \mathbf{0}, \mathbf{g}_A + \mathbf{0}) = A^{(K)}$. Dla elementu przeciwnego $\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)$ z Twierdzenia 1 oraz Definicji 3 otrzymujemy na każdej współrzędnej $k$:

$$
\big(A^{(K)} \ominus A^{(K)}\big)_k = \big(f_{A,k} - f_{A,k}, \; g_{A,k} - g_{A,k}\big) = (0, 0)
$$

Definiując rozpiętość (szerokość) schodka na poziomie $\alpha_k$ jako $\mathrm{span}_k(X^{(K)}) = |g_{X,k} - f_{X,k}|$, otrzymujemy:

$$
\mathrm{span}_k\big(A^{(K)} \ominus A^{(K)}\big) = |0 - 0| = 0 \quad \forall k \in \{0, \dots, K-1\}
$$

Dowodzi to, że wielokrotne dodawanie i odejmowanie w $\mathbb{F}_K$ nie generuje sztucznego przyrostu niepewności (co jest warunkiem koniecznym m.in. dla bezstratnego wyczyszczenia rejestrów pomocniczych w obliczeniach odwracalnych). $\blacksquare$

---

## 4. Twierdzenie o zachowaniu skierowania i zbieżności defuzzyfikacji

### Twierdzenie 3 (Niezmienniczość orientacji i kwadratura funkcjonałów defuzzyfikacji)

> **Twierdzenie 3 (Zachowanie orientacji i zbieżność defuzzyfikacji).**  
> Niech $A = (f_A, g_A) \in \mathcal{O}$ będzie właściwą wypukłą skierowaną liczbą rozmyta Kosińskiego, a $A^{(K)} = \Pi_K(A)$ jej obrazem schodkowym na siatce $G_K$. Wówczas:
>
> 1. *(Zachowanie orientacji)* Wektor różnic $\boldsymbol{\Delta}_A = \mathbf{g}_A - \mathbf{f}_A$ zachowuje znak orientacji liczby $A$: dla orientacji dodatniej ($f_A(\alpha) \le g_A(\alpha)$) zachodzi $\Delta_{A,k} \ge 0$ dla każdego $k$, a dla orientacji ujemnej ($f_A(\alpha) \ge g_A(\alpha)$) zachodzi $\Delta_{A,k} \le 0$.
> 2. *(Zbieżność defuzzyfikacji)* Dla dowolnego ciągłego funkcjonału defuzzyfikacji Kosińskiego postaci całkowej:
>
> $$
> \Phi(A) = \int_0^1 \big( w_f(\alpha) f_A(\alpha) + w_g(\alpha) g_A(\alpha) \big) \, d\alpha
> $$
>
> dyskretny funkcjonał schodkowy $\Phi_K(A^{(K)}) = \sum_{k=0}^{K-1} \gamma_k \big( w_f(\alpha_k) f_{A,k} + w_g(\alpha_k) g_{A,k} \big)$ z wagami kwadratury $\gamma_k$ ($\sum_{k=0}^{K-1} \gamma_k = 1$, $\max_k \gamma_k = O(1/K)$) jest zbieżny do wartości dokładnej przy zagęszczaniu siatki:
>
> $$
> \lim_{K \to \infty} \Phi_K\big(\Pi_K(A)\big) = \Phi(A)
> $$

**Dowód:**  
1. Z Definicji 4 dla każdego poziomu $\alpha_k \in G_K$ mamy $\Delta_{A,k} = g_{A,k} - f_{A,k} = g_A(\alpha_k) - f_A(\alpha_k)$. Jeżeli $A$ ma orientację dodatnią, czyli $g_A(\alpha) - f_A(\alpha) \ge 0$ dla każdego $\alpha \in [0, 1]$, to nierówność ta zachodzi w szczególności w punktach siatki $\alpha_k \in G_K$, skąd $\Delta_{A,k} \ge 0$. Analogicznie dla orientacji ujemnej $\Delta_{A,k} \le 0$.

2. Funkcje $f_A, g_A, w_f, w_g$ są ciągłe na zwartym przedziale $[0, 1]$, zatem funkcja podcałkowa $h(\alpha) = w_f(\alpha) f_A(\alpha) + w_g(\alpha) g_A(\alpha)$ jest całkowalna w sensie Riemanna na $[0, 1]$. Ponieważ $\Phi_K(\Pi_K(A)) = \sum_{k=0}^{K-1} \gamma_k h(\alpha_k)$ stanowi sumę całkową Riemanna na siatce $G_K$ o średnicy podziału $\delta(G_K) \to 0$ przy $K \to \infty$, z definicji całki oznaczonej zachodzi:

$$
\lim_{K \to \infty} \Phi_K\big(\Pi_K(A)\big) = \int_0^1 h(\alpha)\,d\alpha = \Phi(A)
$$

co kończy dowód. $\blacksquare$

---

## 5. Podsumowanie i wniosek dla zastosowań algorytmicznych

Z Twierdzeń 1–3 wynika, że **qOFN ($K > 2$)** przewyższa zarówno liczby ostre, jak i wektorowe **vOFN ($K = 2$)**:

- W odróżnieniu od vOFN ($K=2$), które rzutują liczbę wyłącznie na dwa punkty krańcowe $\alpha_0$ i $\alpha_1$ (linearyzując zbocza jak trapez i tracąc informację o krzywiźnie pośrednich $\alpha$-przekrojów), przestrzeń $\mathbb{F}_K$ zachowuje pełny homomorfizm z ciągłą algebrą Kosińskiego na wszystkich $K$ schodkach.
- Pozwala to na dokładne obliczanie nieliniowych funkcji progowych (np. $\max(0, w_k - W_{\max})$ na każdym schodku osobno) bez efektu puchnięcia nośnika, co jest fundamentem jego zastosowania w wyroczniach kwantowych (np. **qOFN-GAS**).
- Stała szerokość kubitowa $O(\log_2(n W_{\max}))$ niezależna od $K$ dzięki recyklingowi rejestru roboczego czyni ją skalowalną dla implementacji kwantowych.

---

## Bibliografia

1. **Kosiński, W., Prokopowicz, P., Ślęzak, D.** (2002–2003). *Skierowane Liczby Rozmyte (OFN)*. Bulletin of the Polish Academy of Sciences.
2. **Zarzycki, H., Żak, A., Czerniak, J.M.** (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. **Applied Sciences, 15(13), 7427**. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427) — vOFN ($K=2$ liniowy baseline).
3. **Ewald, D.** (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS