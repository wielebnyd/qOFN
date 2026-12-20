# Formalna teoria matematyczna schodkowych skierowanych liczb rozmytych (qOFN)

Dokument definiuje przestrzeń **schodkowych skierowanych liczb rozmytych (qOFN)** i dowodzi:

1. **Twierdzenia 1**: próbkowanie na siatce $`K`$ poziomów jest dokładnym homomorfizmem algebr;
2. **Twierdzenia 2**: $`(\mathbb{F}_K, \oplus)`$ jest grupą abelową, a szerokość różnicy nigdy nie przekracza szerokości przedziałowej;
3. **Twierdzenia 3**: próbkowanie zachowuje orientację, a dyskretna defuzzyfikacja jest zbieżna, z jawnym oszacowaniem błędu;
4. **Stwierdzenia 4**: błąd odtworzenia kształtu maleje wraz z zagęszczaniem siatki.
5. **Twierdzenia 5**: ograniczenie sprawdzone na siatce ogranicza przekroczenie w każdym wspólnym scenariuszu.

W systemie Rocq (dawniej Coq) sprawdzono maszynowo: zgodność działań z Twierdzenia 1 i Lemat 1, Twierdzenie 2, oszacowania z Twierdzenia 3 i Stwierdzenia 4, Twierdzenie 5 oraz kontrprzykłady z uwag. Tylko w tekście udowodniono: odwzorowanie „na" i postać jądra w Twierdzeniu 1, przypadek orientacji ujemnej oraz samo przejście do granicy $`\delta_K \to 0`$ w Twierdzeniu 3. Plik z dowodami: [`proofs/qOFN_check.v`](../../proofs/qOFN_check.v).

---

## 1. Definicje podstawowe

### Definicja 1 (Ciągła przestrzeń OFN Kosińskiego $`\mathcal{O}`$)

W teorii Kosińskiego, Prokopowicza i Ślęzaka [1] skierowana liczba rozmyta $`A \in \mathcal{O}`$ jest uporządkowaną parą funkcji ciągłych na przedziale $`[0,1]`$:

```math
A = (f_A, g_A) \in \mathcal{O} := C([0,1]) \times C([0,1])
```

Działania dla $`A, B \in \mathcal{O}`$ i $`c \in \mathbb{R}`$ są określone punktowo dla każdego $`\alpha \in [0,1]`$:

```math
(A \star_{\mathcal{O}} B)(\alpha) = \big( f_A(\alpha) \star f_B(\alpha), \; g_A(\alpha) \star g_B(\alpha) \big), \qquad \star \in \{+, -, \cdot\}
```

```math
(c \cdot_{\mathcal{O}} A)(\alpha) = \big( c\, f_A(\alpha), \; c\, g_A(\alpha) \big)
```

Liczbę ostrą $`c \in \mathbb{R}`$ utożsamiamy z parą funkcji stałych $`c^{\ddagger} = (c, c)`$.

### Definicja 2 (Orientacja i właściwa wypukła OFN)

Liczba $`A \in \mathcal{O}`$ ma **orientację dodatnią**, jeżeli $`f_A(\alpha) \le g_A(\alpha)`$ dla każdego $`\alpha \in [0,1]`$, a **ujemną**, jeżeli $`f_A(\alpha) \ge g_A(\alpha)`$ dla każdego $`\alpha`$.

Liczbę $`A`$ o orientacji dodatniej nazywamy **właściwą wypukłą**, jeżeli $`f_A`$ jest niemalejąca, a $`g_A`$ nierosnąca. Liczbę o orientacji ujemnej nazywamy właściwą wypukłą, jeżeli para $`(g_A, f_A)`$ spełnia ten warunek.

Ogólny element $`\mathcal{O}`$ nie musi mieć żadnej z tych orientacji ani odpowiadać klasycznej funkcji przynależności.

### Definicja 3 (Przestrzeń qOFN $`\mathbb{F}_K`$)

Niech $`G_K = \{\alpha_0, \dots, \alpha_{K-1}\}`$ będzie siatką $`K \ge 2`$ poziomów przynależności, $`0 \le \alpha_0 < \alpha_1 < \dots < \alpha_{K-1} = 1`$. **Schodkową skierowaną liczbą rozmytą (qOFN)** na siatce $`G_K`$ nazywamy parę wektorów

```math
A^{(K)} = (\mathbf{f}_A, \mathbf{g}_A) = \big( (f_{A,k})_{k=0}^{K-1}, \; (g_{A,k})_{k=0}^{K-1} \big) \in \mathbb{F}_K := \mathbb{R}^K \times \mathbb{R}^K
```

**Związek z wcześniejszymi pracami.** Kosiński i współautorzy wprowadzili *Step Ordered Fuzzy Numbers* (SOFN) o rozdzielczości $`K`$ [2, 3, 4]: pary funkcji schodkowych, utożsamiane z elementami $`\mathbb{R}^K \times \mathbb{R}^K`$, z działaniami wykonywanymi osobno na gałęziach. Jako przestrzeń z działaniami $`\mathbb{F}_K`$ jest więc tym samym obiektem co SOFN. Niniejszy dokument skupia się na operatorze próbkowania $`\Pi_K`$ wiążącym $`\mathbb{F}_K`$ z ciągłą przestrzenią $`\mathcal{O}`$, na oszacowaniach błędu dyskretyzacji i na podstawach do zastosowań kwantowych.

### Definicja 4 (Arytmetyka w $`\mathbb{F}_K`$)

Dla $`A^{(K)}, B^{(K)} \in \mathbb{F}_K`$ i $`c \in \mathbb{R}`$:

```math
A^{(K)} \oplus B^{(K)} = (\mathbf{f}_A + \mathbf{f}_B, \; \mathbf{g}_A + \mathbf{g}_B), \qquad A^{(K)} \ominus B^{(K)} = (\mathbf{f}_A - \mathbf{f}_B, \; \mathbf{g}_A - \mathbf{g}_B)
```

```math
A^{(K)} \otimes B^{(K)} = (\mathbf{f}_A \circ \mathbf{f}_B, \; \mathbf{g}_A \circ \mathbf{g}_B), \qquad c \odot A^{(K)} = (c\,\mathbf{f}_A, \; c\,\mathbf{g}_A)
```

gdzie $`\circ`$ oznacza iloczyn Hadamarda (po współrzędnych).

### Definicja 5 (Operator próbkowania $`\Pi_K`$)

```math
\Pi_K : \mathcal{O} \to \mathbb{F}_K, \qquad \Pi_K(A) := \big( (f_A(\alpha_k))_{k=0}^{K-1}, \; (g_A(\alpha_k))_{k=0}^{K-1} \big)
```

---

## 2. Homomorfizm algebr

> **Twierdzenie 1 (Zgodność algebraiczna qOFN z OFN).**
> Dla każdego $`K \ge 2`$ operator $`\Pi_K`$ jest homomorfizmem przemiennych algebr z jedynką nad $`\mathbb{R}`$. Dla dowolnych $`A, B \in \mathcal{O}`$ i $`c \in \mathbb{R}`$:
>
> ```math
> \Pi_K(A +_{\mathcal{O}} B) = \Pi_K(A) \oplus \Pi_K(B), \qquad \Pi_K(A -_{\mathcal{O}} B) = \Pi_K(A) \ominus \Pi_K(B)
> ```
>
> ```math
> \Pi_K(A \cdot_{\mathcal{O}} B) = \Pi_K(A) \otimes \Pi_K(B), \qquad \Pi_K(c \cdot_{\mathcal{O}} A) = c \odot \Pi_K(A)
> ```
>
> Ponadto $`\Pi_K`$ jest odwzorowaniem „na", a jego jądrem jest ideał par funkcji zerujących się na siatce:
>
> ```math
> \ker \Pi_K = \{ (f, g) \in \mathcal{O} : f(\alpha_k) = g(\alpha_k) = 0 \ \text{dla} \ k = 0, \dots, K-1 \}, \qquad \mathcal{O} / \ker \Pi_K \cong \mathbb{F}_K
> ```

**Dowód.**
Niech $`\star \in \{+, -, \cdot\}`$. Z Definicji 1 gałąź $`f`$ liczby $`A \star_{\mathcal{O}} B`$ ma w punkcie $`\alpha_k`$ wartość $`f_A(\alpha_k) \star f_B(\alpha_k) = f_{A,k} \star f_{B,k}`$, a to jest $`k`$-ta współrzędna wyniku działania w $`\mathbb{F}_K`$ (Definicja 4). Tak samo jest dla gałęzi $`g`$ i dla mnożenia przez skalar. Jedynka $`(1, 1)`$ przechodzi na jedynkę $`(\mathbf{1}, \mathbf{1})`$, a zero na zero.

*Odwzorowanie „na".* Dla danego $`(\mathbf{u}, \mathbf{v}) \in \mathbb{F}_K`$ łamane przechodzące przez punkty $`(\alpha_k, u_k)`$ i $`(\alpha_k, v_k)`$, przedłużone stale na $`[0, \alpha_0]`$, są funkcjami ciągłymi, a ich obrazem jest $`(\mathbf{u}, \mathbf{v})`$. Postać jądra wynika wprost z Definicji 5, a izomorfizm z pierwszego twierdzenia o izomorfizmie. $`\blacksquare`$

> **Lemat 1 (Funkcje nieliniowe na schodkach).**
> Dla dowolnej funkcji ciągłej $`\varphi : \mathbb{R} \to \mathbb{R}`$ zachodzi $`\Pi_K(\varphi \circ A) = \varphi \circ \Pi_K(A)`$, gdzie $`\varphi`$ działa na każdą gałąź i każdą współrzędną.

**Dowód.** Obie strony mają na $`k`$-tej współrzędnej wartości $`\varphi(f_A(\alpha_k))`$ i $`\varphi(g_A(\alpha_k))`$. $`\blacksquare`$

**Uwagi.**

- Lemat 1 obejmuje funkcje progowe, np. $`\varphi(w) = \max(0, w - W_{\max})`$. Nie wynikają one z samego Twierdzenia 1, bo nie są wielomianami.
- $`\Pi_K`$ nie jest różnowartościowe. Dokładność dotyczy wartości na siatce; o wartościach między poziomami mówi Stwierdzenie 4.
- Twierdzenie 1 obejmuje także $`K = 2`$, więc dokładność algebraiczna nie odróżnia $`K \ge 3`$ od $`K = 2`$.

---

## 3. Struktura grupy abelowej i szerokość różnicy

Oznaczmy $`\Delta_{X,k} = g_{X,k} - f_{X,k}`$ oraz $`\mathrm{span}_k(X^{(K)}) = |\Delta_{X,k}|`$.

W arytmetyce przedziałowej Moore'a [5], stosowanej do $`\alpha`$-przekrojów, $`[a^-, a^+] - [b^-, b^+] = [a^- - b^+, \; a^+ - b^-]`$. Szerokość różnicy jest zawsze sumą szerokości, więc dla $`a^- < a^+`$ różnica $`[a^-, a^+] - [a^-, a^+]`$ nie jest zerem.

> **Twierdzenie 2 (Grupa abelowa i szerokość różnicy).**
>
> 1. $`(\mathbb{F}_K, \oplus)`$ jest grupą abelową z elementem neutralnym $`\mathbf{0}_K = (\mathbf{0}, \mathbf{0})`$ i elementem przeciwnym $`\ominus A^{(K)} = (-\mathbf{f}_A, -\mathbf{g}_A)`$. W szczególności
>
> ```math
> A^{(K)} \ominus A^{(K)} = \mathbf{0}_K, \qquad (A^{(K)} \oplus B^{(K)}) \ominus B^{(K)} = A^{(K)}
> ```
>
> 2. Dla dowolnych $`A^{(K)}, B^{(K)}`$ i każdego $`k`$
>
> ```math
> \mathrm{span}_k\big(A^{(K)} \ominus B^{(K)}\big) = |\Delta_{A,k} - \Delta_{B,k}| \le \mathrm{span}_k(A^{(K)}) + \mathrm{span}_k(B^{(K)})
> ```
>
> Prawa strona jest szerokością przedziałową. Równość zachodzi wtedy i tylko wtedy, gdy $`\Delta_{A,k}\,\Delta_{B,k} \le 0`$.

**Dowód.**
1. Aksjomaty grupy abelowej przenoszą się po współrzędnych z $`(\mathbb{R}, +)`$. Obie równości wynikają z tego, że $`x - x = 0`$ i $`(x + y) - y = x`$ w $`\mathbb{R}`$.
2. Z Definicji 4 $`\Delta_{A \ominus B, k} = (g_{A,k} - g_{B,k}) - (f_{A,k} - f_{B,k}) = \Delta_{A,k} - \Delta_{B,k}`$. Nierówność $`|x - y| \le |x| + |y|`$ jest nierównością trójkąta, a równość zachodzi w niej dokładnie wtedy, gdy $`xy \le 0`$. $`\blacksquare`$

**Uwagi.**

- Dodanie, a następnie odjęcie tej samej liczby nie zostawia śladu. Przy **zgodnych** orientacjach i niezerowych rozpiętościach różnica jest ściśle węższa niż przedziałowa, a przy **przeciwnych** równie szeroka. Nie jest więc prawdą, że odejmowanie qOFN nigdy nie poszerza wyniku.
- Te same własności ma ciągła przestrzeń $`\mathcal{O}`$. Próbkowanie ich nie psuje.
- W obliczeniach odwracalnych rejestry pomocnicze czyści zastosowanie operatora odwrotnego $`U^\dagger`$. Twierdzenie 2 nie jest do tego warunkiem koniecznym. Mówi natomiast, że w dokładnej arytmetyce samo odjęcie składnika przywraca poprzednią wartość.

---

## 4. Orientacja i zbieżność defuzzyfikacji

> **Twierdzenie 3 (Orientacja i defuzzyfikacja).**
> Niech $`A = (f_A, g_A) \in \mathcal{O}`$ i $`A^{(K)} = \Pi_K(A)`$.
>
> 1. *(Znak orientacji)* Jeżeli $`A`$ ma orientację dodatnią, to $`\Delta_{A,k} \ge 0`$ dla każdego $`k`$, a jeżeli ujemną, to $`\Delta_{A,k} \le 0`$ dla każdego $`k`$.
> 2. *(Wykrywalność orientacji)* Jeżeli $`\alpha_0 = 0`$, a $`A`$ jest właściwa wypukła, to $`\Delta_{A,0} = 0`$ wtedy i tylko wtedy, gdy $`A`$ jest liczbą ostrą. Znak $`\Delta_{A,0}`$ wyznacza więc orientację każdej nieostrej liczby właściwej wypukłej.
> 3. *(Zbieżność defuzzyfikacji)* Niech $`w_f, w_g \in C([0,1])`$ oraz
>
> ```math
> \Phi(A) = \int_0^1 h(\alpha)\, d\alpha, \qquad h(\alpha) = w_f(\alpha) f_A(\alpha) + w_g(\alpha) g_A(\alpha)
> ```
>
> Niech $`0 = x_0 \le x_1 \le \dots \le x_K = 1`$ będzie podziałem, w którym $`\alpha_k \in [x_k, x_{k+1}]`$, i niech $`\gamma_k = x_{k+1} - x_k`$. Dla
>
> ```math
> \Phi_K(A^{(K)}) = \sum_{k=0}^{K-1} \gamma_k \big( w_f(\alpha_k) f_{A,k} + w_g(\alpha_k) g_{A,k} \big), \qquad \delta_K = \max_k \gamma_k
> ```
>
> zachodzi
>
> ```math
> \big| \Phi_K(\Pi_K(A)) - \Phi(A) \big| \le \omega_h(\delta_K)
> ```
>
> gdzie $`\omega_h(\delta) = \sup \{ |h(s) - h(t)| : s, t \in [0,1], \; |s - t| \le \delta \}`$ jest modułem ciągłości. Jeżeli $`\delta_K \to 0`$ przy $`K \to \infty`$, to $`\Phi_K(\Pi_K(A)) \to \Phi(A)`$.

**Dowód.**

1. $`\Delta_{A,k} = g_A(\alpha_k) - f_A(\alpha_k)`$, a nierówność prawdziwa na całym $`[0,1]`$ jest prawdziwa w punktach siatki.
2. Niech $`A`$ ma orientację dodatnią (dla ujemnej zamieniamy gałęzie). Z monotoniczności $`f_A(0) \le f_A(\alpha) \le g_A(\alpha) \le g_A(0)`$ dla każdego $`\alpha`$. Jeżeli $`\Delta_{A,0} = g_A(0) - f_A(0) = 0`$, to wszystkie te wartości są równe, czyli $`f_A = g_A`$ jest funkcją stałą. Odwrotna implikacja jest oczywista.
3. Ponieważ $`\gamma_k = \int_{x_k}^{x_{k+1}} d\alpha`$,

```math
\Phi_K(\Pi_K(A)) - \Phi(A) = \sum_{k=0}^{K-1} \int_{x_k}^{x_{k+1}} \big( h(\alpha_k) - h(\alpha) \big)\, d\alpha
```

Dla $`\alpha \in [x_k, x_{k+1}]`$ mamy $`|\alpha - \alpha_k| \le \gamma_k \le \delta_K`$, więc moduł funkcji podcałkowej nie przekracza $`\omega_h(\delta_K)`$. Długości komórek sumują się do 1, co daje oszacowanie. Funkcja $`h`$ jest ciągła na zbiorze zwartym, więc jednostajnie ciągła, skąd $`\omega_h(\delta) \to 0`$ przy $`\delta \to 0`$. $`\blacksquare`$

**Wniosek (siatka jednostajna).** Dla $`\alpha_k = k/(K-1)`$ komórki o granicach w środkach między sąsiednimi poziomami dają regułę trapezów: $`\gamma_0 = \gamma_{K-1} = \frac{1}{2(K-1)}`$, pozostałe $`\gamma_k = \frac{1}{K-1}`$. Jeżeli $`h`$ spełnia warunek Lipschitza ze stałą $`L`$, błąd nie przekracza $`L/(K-1)`$. Jeżeli $`h \in C^2`$, klasyczne oszacowanie reguły trapezów daje błąd nie większy niż $`\max|h''| \,/\, \big(12 (K-1)^2\big)`$.

**Uwagi.**

- **Wagi muszą być długościami komórek.** Warunki $`\sum_k \gamma_k = 1`$ i $`\max_k \gamma_k = O(1/K)`$ nie wystarczają, nawet gdy siatka się zagęszcza. Dla $`f_A(\alpha) = \alpha`$, $`g_A(\alpha) = 2 - \alpha`$, $`w_f = 1`$, $`w_g = 0`$, $`\alpha_k = (k/(K-1))^2`$ i $`\gamma_k = 1/K`$ otrzymujemy

```math
\Phi_K(\Pi_K(A)) = \frac{1}{3} + \frac{1}{6(K-1)} \longrightarrow \frac{1}{3} \ne \frac{1}{2} = \Phi(A)
```

- **Założenie $`\alpha_0 = 0`$ w punkcie 2 jest istotne.** Dla $`f_A(\alpha) = \min(2\alpha, 1)`$, $`g_A = 2 - f_A`$ i siatki $`\{\tfrac12, 1\}`$ obraz $`\Pi_K(A)`$ jest liczbą ostrą 1, choć $`A`$ jest nieostra i dodatnio skierowana.
- **Orientację zachowuje próbkowanie, a niekoniecznie arytmetyka.** Na przykład $`\Delta_{c \odot A, k} = c\,\Delta_{A,k}`$, więc mnożenie przez $`c < 0`$ ją odwraca.
- **Zakres.** Punkt 3 dotyczy funkcjonałów liniowych z ciągłymi wagami. Funkcjonał MOM, $`\frac{1}{2}(f_A(1) + g_A(1))`$, nie ma tej postaci, ale jest na siatce dokładny, bo $`\alpha_{K-1} = 1`$. Funkcjonały nieliniowe, np. środek ciężkości, wymagają osobnego dowodu.
- **Normalizacja.** Warunek $`\Phi(c^{\ddagger}) = c`$ oznacza $`\int_0^1 (w_f + w_g)\, d\alpha = 1`$. Dla skończonego $`K`$ funkcjonał $`\Phi_K`$ spełnia go dokładnie, gdy suma $`w_f + w_g`$ jest stała, a w ogólnym przypadku dopiero w granicy.

---

## 5. Dokładność odtworzenia kształtu

> **Stwierdzenie 4 (Błąd interpolacji).**
> Niech $`\alpha_0 = 0`$, $`\eta_K = \max_k (\alpha_{k+1} - \alpha_k)`$ i niech $`I_K f`$ będzie łamaną przechodzącą przez punkty $`(\alpha_k, f(\alpha_k))`$. Dla każdej gałęzi $`f \in C([0,1])`$
>
> ```math
> \max_{\alpha \in [0,1]} |f(\alpha) - I_K f(\alpha)| \le \omega_f(\eta_K)
> ```

**Dowód.** Dla $`\alpha \in [\alpha_k, \alpha_{k+1}]`$ wartość $`I_K f(\alpha)`$ jest kombinacją wypukłą $`f(\alpha_k)`$ i $`f(\alpha_{k+1})`$. Obie różnią się od $`f(\alpha)`$ najwyżej o $`\omega_f(\eta_K)`$, więc ich kombinacja wypukła też. $`\blacksquare`$

Dla $`f \in C^2`$ klasyczne oszacowanie daje błąd nie większy niż $`\frac{1}{8} \max|f''| \, \eta_K^2`$.

---

## 6. Wspólny czynnik ryzyka: gwarancja siatki

W zadaniu wyboru przedmiotów o niepewnych wagach $`A_i = (f_i, g_i)`$ niech wszystkie wagi zależą od jednego scenariusza $`(\gamma, \alpha)`$: gałęzi $`\gamma \in \{f, g\}`$ i poziomu $`\alpha \in [\alpha_0, 1]`$. Dla $`x_i \ge 0`$ (np. $`x_i \in \{0,1\}`$) łączna waga wynosi

```math
W_\gamma(\mathbf{x}, \alpha) = \sum_i x_i\, \gamma_i(\alpha)
```

Z Twierdzenia 1 jej wartości na siatce są dokładnie współrzędnymi sumy schodkowej $`\bigoplus_i x_i \odot \Pi_K(A_i)`$.

> **Twierdzenie 5 (Gwarancja siatki).**
> Niech $`W_\gamma(\mathbf{x}, \alpha_k) \le W_{\max}`$ dla każdego $`k`$ i obu gałęzi, a $`\eta_K = \max_k(\alpha_{k+1} - \alpha_k)`$.
>
> 1. Jeżeli $`f_i`$ i $`g_i`$ spełniają warunek Lipschitza ze stałą $`L_i`$, to dla każdego $`\alpha \in [\alpha_0, 1]`$
>
> ```math
> W_\gamma(\mathbf{x}, \alpha) \le W_{\max} + \frac{\eta_K}{2} \sum_i x_i L_i
> ```
>
> 2. Jeżeli $`f_i`$ i $`g_i`$ są liniowe między sąsiednimi poziomami, to $`W_\gamma(\mathbf{x}, \alpha) \le W_{\max}`$ dla każdego $`\alpha \in [\alpha_0, 1]`$.

**Dowód.** 1. Funkcja $`W_\gamma(\mathbf{x}, \cdot)`$ ma stałą Lipschitza $`\sum_i x_i L_i`$, a najbliższy poziom siatki leży w odległości najwyżej $`\eta_K/2`$. 2. Suma funkcji liniowych jest liniowa, a funkcja liniowa na przedziale nie przekracza większej z wartości na jego końcach. $`\blacksquare`$

**Uwagi.**

- **Potrzebna gęstość siatki.** Przekroczenie nie większe niż $`\varepsilon`$ gwarantuje $`\eta_K \le 2\varepsilon / \sum_i x_i L_i`$.
- **Stałej $`\tfrac12`$ nie można zmniejszyć.** Funkcja „daszek" zerująca się w dwóch sąsiednich poziomach osiąga między nimi dokładnie $`L\eta_K/2`$.
- **Wspólny czynnik jest istotny.** Profile $`\alpha`$ i $`1-\alpha`$ sumują się zawsze do 1, ale gdy każdy przedmiot ma własny poziom, suma może wynieść 2.
- Dowód jest elementarny. Znaczenie twierdzenia polega na tym, że warunek sprawdzany w wyroczni tylko na siatce ogranicza przekroczenie w każdym scenariuszu. Zastosowanie opisuje qOFN-GAS [7].

---

## 7. Podsumowanie i wnioski dla zastosowań

- **Co dają Twierdzenia 1 i 2.** Dokładny homomorfizm i równość $`A \ominus A = 0`$ zachodzą dla każdego $`K \ge 2`$, a więc także dla reprezentacji trapezowej $`K = 2`$, odpowiadającej vOFN [6].
- **Co daje $`K \ge 3`$.** Dodatkowe poziomy pozwalają dokładniej opisać krzywiznę gałęzi (Stwierdzenie 4) i dokładniej defuzzyfikować (Twierdzenie 3). Jeżeli gałęzie są liniowe, $`K = 2`$ z $`\alpha_0 = 0`$ opisuje je bez straty.
- **Funkcje progowe** liczone są na poziomach siatki dokładnie (Lemat 1). Przekroczenie progu między poziomami może pozostać niewykryte dla każdej ustalonej siatki, ale przy wspólnym czynniku jego wielkość ogranicza Twierdzenie 5.
- **Zastosowania kwantowe.** W qOFN-GAS [7] dzięki recyklingowi szerokość rejestru roboczego $`O(\log_2(n W_{\max}))`$ nie zależy od $`K`$. Rejestr kosztu, a z nim całkowita liczba kubitów $`O(n + \log_2(K \cdot n W_{\max}))`$, rośnie logarytmicznie z $`K`$. Założenia i dowód znajdują się w dokumentacji qOFN-GAS.

---

## 8. Zmiany

### Po wersji 2.0.0

- **Dodano** Twierdzenie 5 (gwarancja siatki) wraz z weryfikacją w Rocq.
- **Doprecyzowano** zakres weryfikacji maszynowej.

### Wersja 2.0.0 względem 1.0.0

- **Poprawiono** zbieżność defuzzyfikacji: wcześniejsze założenia o wagach $`\gamma_k`$ nie wystarczały (kontrprzykład w sekcji 4). Dodano oszacowanie błędu.
- **Doprecyzowano** zachowanie orientacji: dodano definicję liczby właściwej wypukłej i warunek $`\alpha_0 = 0`$.
- **Zawężono** tezę o braku puchnięcia do wzoru na szerokość różnicy z Twierdzenia 2.
- **Wycofano** tezy, że qOFN dla $`K > 2`$ ogólnie przewyższa vOFN i że szerokość kubitowa nie zależy od $`K`$.
- **Dodano** Lemat 1, Stwierdzenie 4, opis jądra $`\Pi_K`$, odniesienie do SOFN oraz weryfikację w Coq.

---

## Bibliografia

1. Kosiński, W., Prokopowicz, P., Ślęzak, D. (2003). *Ordered fuzzy numbers*. Bulletin of the Polish Academy of Sciences, Ser. Sci. Math., 51(3), 327–338.
2. Kosiński, W., Węgrzyn-Wolska, K. (2011). *Neural Networks In Determination Of Defuzzification Functionals*. 25th European Conference on Modelling and Simulation (ECMS), Kraków.
3. Kosiński, W., Węgrzyn-Wolska, K. (2012). *Step Fuzzy Numbers and Neural Networks in Defuzzification Functional Approximation*. W: Advances in Intelligent Modelling and Simulation, Springer, 25–41. [DOI:10.1007/978-3-642-30154-4_2](https://doi.org/10.1007/978-3-642-30154-4_2)
4. Kosiński, W.K., Kosiński, W., Kościeński, K. (2013). *Ordered Fuzzy Numbers Approach to an Investment Project Evaluation*. Management and Production Engineering Review, 4(2), 50–62. [PDF](https://journals.pan.pl/Content/89368/PDF/5-kosinski.pdf)
5. Moore, R.E. (1966). *Interval Analysis*. Prentice-Hall.
6. Zarzycki, H., Żak, A., Czerniak, J.M. (2025). *A Novel Approach to the Vectorial Redefinition of Ordered Fuzzy Numbers for Improved Arithmetic and Directional Representation*. Applied Sciences, 15(13), 7427. [DOI:10.3390/app15137427](https://doi.org/10.3390/app15137427)
7. Ewald, D. (2026). *qOFN-GAS: Quantum Grover Adaptive Search with Stepwise Ordered Fuzzy Numbers*. GitHub. https://github.com/wielebnyd/qOFN-GAS
