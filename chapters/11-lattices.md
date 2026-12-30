# Глава 11. Полурешетки и решетки. Умножение на наредби. Добра наредба

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 11.1 Полурешетки и решетки

**Дефиниция.** Нека $\mathcal{A} = (A, \leqslant)$ и $\mathcal{B} = (B, \preccurlyeq)$ са частично наредени множества.

Казваме, че $f$ е изоморфизъм на $\mathcal{A}$ върху $\mathcal{B}$ ако $f:A \rightarrow B$ е биекция и $(\forall x \in A)(\forall y \in A)(x \leqslant y \Longleftrightarrow f(x) \preccurlyeq f(y))$. Казваме, че $f$ е изоморфно влагане на $\mathcal{A}$ в $\mathcal{B}$ ако $f$ е изоморфизъм на $\mathcal{A}$ върху индуцираното частично наредено множество $(f[A], \preccurlyeq \cap (f[A] \times f[A]))$.

Нека $\mathcal{A} = (A, \leqslant)$ е частично наредено множество и $a \in A$, ще дефинираме следното множество $`O_a = \{x \mid x \in A \wedge x \leqslant a\}`$. $O_a$ наричаме ляв отрез на $A$.

Имаме, че $`O_a \subseteq A \rightarrow O_a \in \mathcal{P}(A)`$. Нека дефинираме следната функция: за $a \in A$

$f(a) = O_a$. Ще покажем, че тя е инекция. Нека $`O_a = O_b`$, ще докажем, че $a = b$.

От дефиницията на $`O_a, O_b`$ имаме, че $a \in O_a$ и $b \in O_b$ понеже $`O_a = O_b \rightarrow a \in O_b`$

$\rightarrow a \leqslant b$ и $b \in O_a \rightarrow a \leqslant b \rightarrow a = b \rightarrow f:A \rightarrow \mathcal{P}(A)$ е инекция. Ще покажем, че $f$ запазва наредбата т.е. $a \leqslant b$ $`\longleftrightarrow O_a \subseteq O_b`$.

$(\rightarrow)$ Нека $a \leqslant b$ и $x \in O_a$ от дефиницията $\rightarrow x \leqslant a$ и от транзитивността $`\rightarrow x \leqslant a \leqslant b \rightarrow x \leqslant b \rightarrow x \in O_b \rightarrow O_a \subseteq O_b`$.

$(\leftarrow)$ Нека $`O_a \subseteq O_b`$. От дефиницията имаме $`a \in O_a \rightarrow a \in O_b \rightarrow a \leqslant b`$.

Следователно всяко частично наредено множество $(A, \leqslant)$ е изоморфно вложено в $(\mathcal{P}(A), \subseteq_{\mathcal{P}(A)})$.

**Дефиниция.** Нека $\mathcal{A} = (A, \leqslant)$ е частично наредено множество. Казваме, че $\mathcal{A}$ е горна полурешетка ако $`(\forall a \in A)(\forall b \in A)(\exists c(c = \sup \{a, b\}))`$. Горната полурешетка е с единица ако $\exists \sup A$. А за операцията $\sup$ трябва да са в сила следните свойства:

1) $`\sup \{a, a\} = a`$ (идемпотентност)
2) $`\sup \{a, b\} = \sup \{b, a\}`$ (комутативност)
3) $`\sup \{a, \sup \{b, c\}\} = \sup \{\sup \{a, b\}, c\}`$ (асоциативност)
4) $`\sup \{a, \sup A\} = \sup A = 1`$ (свойство на единицата)

Нека дефинираме следната операция $`\sup \{a, b\} = _{\mathrm{def}}a \sqcup b`$. Тогава горните свойства могат да се запишат по следния начин:

**Твърдение.** Нека за $(A, \sqcup), \sqcup:A \times A \rightarrow A$ са в сила свойствата 1, 2 и 3. Тогава $\mathcal{A} = (A, \leqslant)$, където $a \leqslant b \leftrightharpoons a \sqcup b = b$ е горна полурешетка.

1) $a \sqcup a = a$ (идемпотентност)
2) $a \sqcup b = b \sqcup a$ (комутативност)
3) $a \sqcup(b \sqcup c) = (a \sqcup b) \sqcup c$ (асоциативност)

Ако $(A, \sqcup)$ има неутрален елемент то той е единица за $\mathcal{A}$ и е в сила:

**4)** $a \sqcup 1 = 1$ (свойство на единицата — най-големия елемент)

**Доказателство.** Нека $a \in A$. Ще докажем, че $a \sqcup a = a \rightarrow a \leqslant a$, което е вярно от свойството рефлексивност. Нека $a, b \in A$ и $a \leqslant b \wedge b \leqslant a \rightarrow a = b$ от свойството антисиметричност. От дефиницията $a \sqcup b = b$ и $b \sqcup a = a$ имаме, че $b = a \sqcup b = b \sqcup a = a \rightarrow a = b$.

От свойството транзитивност имаме $a \leqslant b \wedge b \leqslant c \Rightarrow a \leqslant c$. От дефиницията

```math
a \sqcup b = b, b \sqcup c = c \rightarrow a \sqcup c = a \sqcup(b \sqcup c) = (a \sqcup b)
\sqcup c = b \sqcup c = c \rightarrow a \leqslant c.
```

**Дефиниция.** Нека $\mathcal{A} = (A, \leqslant)$ е частично наредено множество. Казваме, че $\mathcal{A}$ е долна полурешетка ако $`(\forall a \in A)(\forall b \in A)(\exists c(c = \inf \{a, b\}))`$. Долната полурешетка е с нула ако $\exists \inf A$. А за операцията $\inf$ трябва да са в сила следните свойства:

1) $`\inf \{a, a\} = a`$ (идемпотентност)
2) $`\inf \{a, b\} = \inf \{b, a\}`$ (комутативност)
3) $`\inf \{a, \inf \{b, c\}\} = \inf \{\inf \{a, b\}, c\}`$ (асоциативност)
4) $`\inf \{a, \inf A\} = \inf A = 0`$ (свойство на единицата)

**Твърдение.** Нека за $(A, \sqcap), \sqcap:A \times A \rightarrow A$ са в сила свойствата 1, 2 и 3. Тогава $\mathcal{A} = (A, \leqslant)$, където $a \leqslant b \leftrightharpoons a \sqcap b = a$ е горна полурешетка.

1) $a \sqcap a = a$ (идемпотентност)
2) $a \sqcap b = b \sqcap a$ (комутативност)
3) $a \sqcap(b \sqcap c) = (a \sqcap b) \sqcap c$ (асоциативност)

Ако $(A, \sqcap)$ има неутрален елемент то той е нула за $\mathcal{A}$ и е в сила:

**4)** $a \sqcap 0 = 0$ (свойство на нулата — най-малкия елемент)

**Дефиниция.** $\mathcal{A}$ е решетка, ако $\mathcal{A}$ е както горна така и долна полурешетка.

**Дефиниция.** Нека за $(A, \sqcup, \sqcap), \sqcap:A \times A \rightarrow A, \sqcup:A \times A \rightarrow A$ са в сила свойствата 1, 2, 3, 4, 5, 6, 7 и 8. Тогава $\mathcal{A} = (A, \leqslant)$, където $a \leqslant b \leftrightharpoons a \sqcup b = b$ и $a \leqslant b \leftrightharpoons a \sqcap b = a$ е решетка.

1) $a \sqcup a = a$ (идемпотентност)
2) $a \sqcup b = b \sqcup a$ (комутативност)
3) $a \sqcup(b \sqcup c) = (a \sqcup b) \sqcup c$ (асоциативност)
4) $a \sqcap a = a$ (идемпотентност)
5) $a \sqcap b = b \sqcap a$ (комутативност)
6) $a \sqcap(b \sqcap c) = (a \sqcap b) \sqcap c$ (асоциативност)
7) $a \sqcap(a \sqcup b) = a$ (закон за поглъщането)
8) $a \sqcup(a \sqcap b) = a$ (закон за поглъщането)

Континуална индукция Нека $A \subseteq R$.

(1) $\exists a: (-\infty, a) \subseteq A$

(2) $`\forall x((-\infty, x) \subseteq A \Rightarrow \exists y(x < y \wedge (-\infty, y) \subseteq A))`$ тогава $A = R$.

## 11.2 Лексикографско, антилексикографско и канонично умножение на наредби. Добра наредба

**Дефиниция.** Нека $`(A_1, \leqslant_1)`$ и $`(A_2, \leqslant_2)`$ са частично наредени множества.

Дефинираме сума на тези частично наредени множества по следния начин:

нека $`A'_1 = A_1 \times \{1\}`$ и $`A'_2 = A_2 \times \{2\}`$ като $`(A_1', \leqslant_1'):(a, 1) \leqslant'_1(b, 1) \leftrightharpoons a \leqslant_1b`$ и $`(A_2', \leqslant_2'):(c, 2) \leqslant_2'(d, 2) \leftrightharpoons c \leqslant_2d`$. Като $`A_1' \cap A_2' = \varnothing`$ тогава $`(A_1, \leqslant_1) \oplus(A_2, \leqslant_2) \leftrightharpoons`$

```math
(A_1' \cup A_2', \leqslant) : (x, i) \leqslant (y, j) \leftrightharpoons \begin{cases}
  x \leqslant_1y, & i = j = 1 \\
  x \leqslant_2y, & i = j = 2 \\
  x = x, & i = 1,j = 2
\end{cases}.
```

Като се прави проверка, че

$`(A_1' \cup A_2', \leqslant)`$ е частично наредено множество.

**Дефиниция.** Нека $`\mathcal{A}_1 = (A_1, \leqslant_1)`$ и $`\mathcal{A}_2 = (A_2, \leqslant_2)`$ са частично наредени множества. Дефинираме $`\mathcal{A}_1 \odot_K \mathcal{A}_2 \leftrightharpoons (A_1 \times A_2, \leqslant_K)`$, където $`(x_1, y_1) \leqslant_K(x_2, y_2) \leftrightharpoons (x_1 \leqslant_1x_2) \wedge (y_1 \leqslant_2y_2)`$ се нарича по координатна наредба като $`\mathcal{A}_1 \odot_K \mathcal{A}_2`$ е частично наредено множество ($\odot_K$ наричаме по координатно произведение).

Ако $\mathcal{A}_1$ и $\mathcal{A}_2$ са линейно наредени множества то не винаги $`\mathcal{A}_1 \odot_K \mathcal{A}_2`$ е линейно наредено множество.

**Дефиниция.** Нека $`\mathcal{A}_1 = (A_1, \leqslant_1)`$ и $`\mathcal{A}_2 = (A_2, \leqslant 2)`$ са частично наредени множества. Дефинираме $`\mathcal{A}_1 \odot_l \mathcal{A}_2 \leftrightharpoons (A_1 \times A_2, \leqslant_l)`$, където $`(x_1, y_1) \leqslant_l(x_2, y_2) \leftrightharpoons (x_1 < _1x_2) \vee ((x_1 = x_2) \wedge (y_1 \leqslant_2y_2))`$ се нарича лексикографска наредба като $`\mathcal{A}_1 \odot_l \mathcal{A}_2`$ е частично наредено множество ($\odot_l$ наричаме лексикографско произведение).

Ако $\mathcal{A}_1$ и $\mathcal{A}_2$ са линейно наредени множества то $`\mathcal{A}_1 \odot_l \mathcal{A}_2`$ също е линейно наредено множество.

**Дефиниция.** Нека $`\mathcal{A}_1 = (A_1, \leqslant_1)`$ и $`\mathcal{A}_2 = (A_2, \leqslant 2)`$ са частично наредени множества. Дефинираме $`\mathcal{A}_1 \odot_{al} \mathcal{A}_2 \leftrightharpoons (A_1 \times A_2, \leqslant_{al})`$, където $`(x_1, y_1) \leqslant_{al}(x_2, y_2) \leftrightharpoons (y_1 < _2y_2) \vee ((y_1 = y_2) \wedge (x_1 \leqslant_1x_2))`$ се нарича антилексикографска наредба като $`\mathcal{A}_1 \odot_{al} \mathcal{A}_2`$ е частично наредено множество ($\odot_{al}$ наричаме антилексикографско произведение).

Лесно се вижда, че $`\mathcal{A}_1 \odot_l \mathcal{A}_2 \cong \mathcal{A}_2 \odot_{al} \mathcal{A}_1`$.

**Дефиниция.** Нека $\mathcal{A} = (A, \leqslant)$ е частично наредено множество. Казваме, че $\mathcal{A}$ е добре наредено множество ако $\forall B(B \neq \varnothing \wedge B \subseteq A) : B$ има най-малък елемент.

**Твърдение.** Ако $\mathcal{A}$ е добре наредено множество то $\mathcal{A}$ е линейно наредено.

**Твърдение.** Нека $(A, \leqslant)$ е добре наредено множество. Тогава $(A \times A, \leqslant_C)$ е добре наредено множество, където

```math
\begin{aligned}
  &(x_1, y_1) \leqslant_C (x_2, y_2) \leftrightharpoons \\
  &\quad (\max(x_1, y_1) < \max(x_2, y_2)) \\
  &\quad \vee (\max(x_1, y_1) = \max(x_2, y_2) \wedge x_1 < x_2) \\
  &\quad \vee (\max(x_1, y_1) = \max(x_2, y_2) \wedge x_1 = x_2
        \wedge y_1 \leqslant y_2).
\end{aligned}
```

Наричаме $\leqslant_C$ канонична наредба.

**Дефиниция** (Индукция по Пеано): Нека $A \subseteq \mathbb{N}$. Ако

1) $0 \in A$
2) $\forall x(x \in A \Rightarrow S(x) \in A)$.

Тогава $A = \mathbb{N}$.

**Дефиниция** (Обобщена Индукция): Нека $A \subseteq \mathbb{N}$. Тогава ако $`\forall x(\forall y(y < x \Rightarrow y \in A) \Rightarrow x \in A)`$, то $A = \mathbb{N}$.

**Твърдение.** Нека $`\mathcal{A} = (A, <)`$ е добре наредено множество и $B \subseteq A$ удовлетворява свойството $`(\forall x \in A)((\forall y \in A)(y < x \Rightarrow y \in B) \Rightarrow x \in B)`$. Тогава $B = A$.

(твърдението показва, че във всяко добро наредено множество може да се прилага принципа на математическата индукция)

**Доказателство.** Нека $B$ удовлетворява горното свойство. Да допуснем, че $B \neq A$ т.е. $A \setminus B \neq \varnothing$. Понеже $\mathcal{A}$ е добре наредено множество, следователно съществува най-малък елемент $x_0$ (спрямо наредбата $`<`$) в множеството $A \setminus B$. Допускаме, че съществува елемент $x'$, такъв че $`x' < x_0 \wedge x' \notin B`$. Но тогава $`x' \in A \setminus B \wedge x' < x_0`$, което противоречи на това, че $x_0$ е най-малкия елемент на $A \setminus B$. Тогава според удовлетвореното от $B$ свойство, имаме щом всички елементи по-малки от $x_0$ принадлежат на $B$ следва, че $x_0 \in B$, което показва, че $x_0 \notin A \setminus B$, което е в противоречие с допуснатото следователно $A \setminus B = \varnothing \rightarrow$ $A = B$.

---

[← Глава 10](10-dense-orders.md) · [Съдържание](../README.md#съдържание) · [Глава 12 →](12-ordinals.md)
