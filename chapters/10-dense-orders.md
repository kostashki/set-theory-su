# Глава 10. Гъсти наредби. Теорема на Кантор за изброимите гъсти линейни наредби

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 10.1 Гъсти наредби

**Дефиниция.** Нека $A$ е множество и $R \subseteq A \times A \rightarrow \operatorname{Rel}(R)$. Казваме, че $(A, R)$ е гъсто линейно наредено множество ако $R$ е линейна наредба и

```math
\begin{aligned}
  &(\forall x \in A)(\forall y \in A)(x \neq y \wedge (x, y) \in R \\
  &\quad \Rightarrow \exists z((z \neq x) \wedge (z \neq y) \wedge (x, z) \in R \wedge (z, y) \in R)).
\end{aligned}
```

**Пример.** $(\mathbb{Q}, \leqslant)$ е гъсто линейно наредено множество.

**Дефиниция.** Нека $(A, R)$ и $(B, S)$ са частично наредени множества. Казваме, че те са изоморфни, ако съществува биекция $f:A \rightarrow B$ такава, че $(\forall x \in A)(\forall y \in A)((x, y) \in R \Leftrightarrow (f(x), f(y)) \in S)$. Всяка такава функция $f$ ще наричаме изоморфизъм от $(A, R)$ в $(B, S)$.

## 10.2 Теорема на Кантор за изброимите гъсти линейни наредби

**Теорема на Кантор за изброимите гъсти линейни наредби.**

Всеки две гъсто линейно наредени множества, които нямат най-малък нито най-голям елемент и са изброими са изоморфни.

**Доказателство.** Доказателството ще бъде изложено схематично.

Нека $(A, R)$ и $(B, S)$ са произволно избрани гъсто линейно наредени множества. Те са изброими, следователно може да бъдат записани в редица, чиито индекси са естествените числа.

```math
(A, R):a_0, a_1, a_2, \ldots
```

```math
(B, S):b_0, b_1, b_2, \ldots
```

За да покажем, че $(A, R)$ и $(B, S)$ са изоморфни трябва да намерим изоморфизъм между тях.

Нека $`f(a_0) = b_0`$.

1 стъпка) Първия член на редицата $`a_0, a_1, \ldots`$, който не е в $\operatorname{Dom}(f)$:

- $`(a_0, a_1) \in R`$, взимаме най-малкото $n_0$ такова, че $`(b_0, b_{n_0}) \in S`$, $`n_0 \notin \{0\}`$.
- $`(a_1, a_0) \in R`$, взимаме най-малкото $n_0$ такова, че $`(b_{n_0}, b_0) \in S, n_0 \notin \{0\}`$.

дефинираме $`f(a_1) = b_{n_0}`$.

2 стъпка) Взимаме първия член на редицата $`b_0, b_1, \ldots`$, който още не е разгледан. В случая $b_1$. Трябва да се разгледат следните случаи:

```math
\begin{aligned}
  b_0 < b_1 < b_{n_0}, &\qquad b_{n_0} < b_1 < b_0, \\
  b_1 < b_0 < b_{n_0}, &\qquad b_1 < b_{n_0} < b_0, \\
  b_0 < b_{n_0} < b_1, &\qquad b_{n_0} < b_0 < b_1.
\end{aligned}
```

Където $`b_{n_0}`$ е последния избран член на редицата $`b_0, b_1, \ldots`$ в стъпка 1.

При изпълняване на стъпка 1 и стъпка 2 изброимо много пъти ще построим функция $f$ която е биекция запазваща наредбата.

**Задача.** Нека $(A, \leqslant)$ е гъсто линейно наредено множество без пръв и последен елемент, $(B, \leqslant)$ е гъсто линейно наредено множество без пръв и последен елемент, $\overline{\overline{A}} = \overline{\overline{B}}$, $A$ и $B$ са неизброими. Вярно ли е, че $(A, \leqslant)$ и $(B, \leqslant)$ са изоморфни?

**Решение.** Трябва да намерим две такива наредби $\overline{\overline{A}} = \overline{\overline{B}} = \overline{\overline{\mathbb{R}}}$ такива, че да няма изоморфизъм между тях. Да вземем следните две наредени множества $(\mathbb{R}, \preccurlyeq)$ и $`(\mathbb{R} \setminus \{\sqrt{2}\}, \preccurlyeq) (\mathbb{R} \setminus \{\sqrt{2}\} \sim \mathbb{R})`$.

```math
\begin{aligned}
  (\mathbb{R}, \preccurlyeq) &\qquad
    \longleftarrow \underset{a}{\bullet}
    \text{—}\underset{\alpha}{\bullet}
    \text{—}\underset{b}{\bullet}\longrightarrow
    \qquad a \preccurlyeq b \\
  \mathbb{R} \setminus \{\sqrt{2}\} &\qquad
    \overset{A}{\longleftarrow}
    \underset{\sqrt{2}}{\circ}
    \overset{B}{\longrightarrow}
\end{aligned}
```

Тук $A = (-\infty, \sqrt{2})$ и $B = (\sqrt{2}, \infty)$ са два интервала, чието обединение е $`\mathbb{R} \setminus \{\sqrt{2}\}`$.

Да допуснем, че $f$ е изоморфизъм на $\mathbb{R}$ в $`\mathbb{R} \setminus \{\sqrt{2}\}`$. Тогава $f^{-1}[A]$ е множество ограничено отгоре, а $f^{-1}[B]$ е множество ограничено отдолу.

Също така $f^{-1}[A] \cap f^{-1}[B] = \varnothing$ и $f^{-1}[A] \cup f^{-1}[B] = \mathbb{R}$. Нека $\alpha = \sup_{\mathbb{R}}f^{-1}[A]$.

Следователно имаме следните два случая: $f(\alpha) \in A$ или $f(\alpha) \in B$.

**1)** $f(\alpha) \in A \rightarrow (\forall a \in f^{-1}[A])(\alpha \succcurlyeq a) \rightarrow f(\alpha) \succcurlyeq f(a)$, но точна горна граница на $A$ е $\sqrt{2}$, което не принадлежи на $A$ т.е. може да намерим число $\alpha'$:

$\alpha \prec \alpha' \prec \sqrt{2}$, с което получаваме противоречие показващо, че в този случай $f$ няма къде да изобрази супремума на $f^{-1}[A]$, които е $\alpha$.

**2)** $f(\alpha) \in B$, случая е аналогичен на първия.

Доказахме, че ако две наредени множества са равномощни но не са изброими то те не са изоморфни.

**Дефиниция.** Нека $(A, \leqslant)$ е частично наредено множество. Казваме, че $f$ е автоморфизъм за $(A, \leqslant)$ ако $f$ е изоморфизъм на $(A, \leqslant)$ в $(A, \leqslant)$.

**Задача.**

1. Колко са автоморфизмите за $(\mathbb{N}, \leqslant)$?
2. Колко са автоморфизмите за $(\mathbb{Z}, \leqslant)$?
3. Колко са автоморфизмите за $(\mathbb{Q}, \leqslant)$?

**Решение.**

1. $\operatorname{id}_{\mathbb{N}}$ е единствен автоморфизъм за $(\mathbb{N}, \leqslant)$.
2. Множеството на автоморфизмите за $(\mathbb{Z}, \leqslant)$ е с мощност $\overline{\overline{\mathbb{N}}}$.

**Твърдение.** Нека $f$ е автоморфизъм за $(\mathbb{Z}, \leqslant)$. Тогава съществува $n \in \mathbb{Z}$ такова, че $`f = f_n(f_n(x) = x+n)`$.

Подзадача: да се даде доказателство на горното твърдение.

**3.** Множеството на автоморфизмите за $(\mathbb{Q}, \leqslant)$ е с мощност $\overline{\overline{\mathcal{P}(\mathbb{N})}} = \overline{\overline{\mathbb{R}}}$.

Трябва да намерим изоморфизъм запазващ наредбата в $\mathbb{Q}$.

Нека

```math
f(x) = \begin{cases}
  a_x, & x \in \mathbb{N} \\
  f^k(x), & x \in (k-1,k)
\end{cases}.
```

Броя на редиците получен от $f^k$ е $\mathbb{Q} \times \ldots \times \mathbb{Q} =$

```math
= \mathbb{Q}^w \sim R \sim \mathcal{P}(\mathbb{N}).
```

Следното твърдение е било установено от Серпински.

**Твърдение.** Нека $\mathcal{A} = (\mathcal{P}(\mathbb{N}), \subseteq)$ е частично наредено множество. В $\mathcal{A}$ има верига с мощност $\overline{\overline{\mathcal{P}(\mathbb{N})}} = \overline{\overline{\mathbb{R}}}$.

**Доказателство.** Фиксираме една наредба на $`\mathbb{Q}:r_0, r_1, \ldots`$

Нека $\alpha \in R$. Дефинираме $`x_{\alpha} = \{n \mid r_n \leqslant \alpha\} \rightarrow`$ $x_{\alpha} \in \mathcal{P}(\mathbb{N})$. Ще покажем, че за всяко $`\alpha < \beta`$, $`x_{\alpha} \subset x_{\beta}`$. Нека $r \in \mathbb{Q}$ и $`\alpha < r < \beta`$ то $`r = r_{n_0}`$ за някое $n_0 \in N$. Тогава $`n_0 \notin x_{\alpha}`$ и $`n_0 \in x_{\beta} \rightarrow x_{\alpha} \neq x_{\beta}`$. Остава да видим, че $`x_{\alpha} \subseteq x_{\beta}`$. Нека $n \in x_{\alpha} \rightarrow$ $`r_n \leqslant \alpha < \beta \rightarrow r_n < \beta \rightarrow n \in x_{\beta} \rightarrow x_{\alpha} \subseteq x_{\beta}`$. От $`x_{\alpha} \subseteq x_{\beta} \wedge x_{\alpha} \neq x_{\beta} \rightarrow x_{\alpha} \subset x_{\beta}`$. Тогава дефинираме следното множество $`C = \{x_{\alpha} \mid \alpha \in \mathbb{R}\} \rightarrow C \sim \mathbb{R} \rightarrow x \in C \rightarrow x \in \mathcal{P}(\mathbb{N})`$.

Избираме $\alpha$ и $\beta$, то $`x = x_{\alpha}, y = x_{\beta}`$:

$`\bullet \alpha = \beta \rightarrow x_{\alpha} = x_{\beta}`$

$`\bullet \alpha < \beta \rightarrow x_{\alpha} \subset x_{\beta}`$

$`\bullet \beta < \alpha \rightarrow x_{\beta} \subset x_{\alpha}`$

Следователно имаме $x \subset y \vee x = y \vee y \subset x$ т.е. $C$ е верига в $\mathcal{A}$.

**Твърдение.** Нека $A \subseteq \mathbb{R}$ е отворен интервал. Тогава $A$ може да се представи като обединение на изброимо много непресичащи се отворени интервали.

**Доказателство.** Нека $A \subseteq \mathbb{R}$.

Нека дефинираме следните множества: $x \in A$.

$`L_x = \{y \in R \mid y < x \wedge y \notin A\}`$ и $`R_x = \{y \in R \mid x < y \wedge y \notin A\}`$.

$`\bullet L_x = R_x = \varnothing \rightarrow A = \mathbb{R}`$

$`\bullet L_x = \varnothing \wedge R_x \neq \varnothing \rightarrow R_x`$ е ограничено отдолу и $\beta = \inf R_x$. Тогава $(-\infty, \beta) \subseteq A$, $`\beta > x \wedge \beta \notin A`$. Ако $\beta \in A$ то съществува околност на $\beta$ в множеството $A$, следователно ще има по-голям елемент от $\beta$ в $A \rightarrow \beta \notin A$.

$`\bullet L_x \neq \varnothing \wedge R_x = \varnothing \rightarrow L_x`$ е ограничено отгоре и $\alpha = \sup L_x \rightarrow (\beta, +\infty) \subseteq A, \alpha \notin A$.

$`\bullet L_x \neq \varnothing \wedge R_x \neq \varnothing \rightarrow \alpha = \sup L_x \wedge \beta = \inf R_x`$. Тогава $x \in (\alpha, \beta) \subseteq A$ и $\alpha, \beta \notin A$.

На всяко $`x \mapsto(\alpha_x, \beta_x)`$. Дефинираме множеството $`B = \{(\alpha_x, \beta_x) \mid x \in A\}`$.

Ще докажем, че ако $`I_1, I_2 \in B \rightarrow I_1 = I_2 \vee (I_1 \cap I_2 = \varnothing)`$. Нека $`I_1, I_2 \in B`$ и $`I_1 \neq I_2`$.

Да допуснем, че $`I_1 \cap I_2 \neq \varnothing`$. Нека изберем $`x_0 \in (I_1 \cap I_2), x_0 \mapsto(\alpha_{x_0}, \beta_{x_0})`$, но това е максималният интервал, на който принадлежи $x_0$ и $`x_0 \in I_1 \cap I_2 \rightarrow I_1 = I_2`$.

Следователно $B$ е най-много изброимо защото е множество от непресичащи се интервали, и във всеки интервал има рационално число което му се съпоставя. Така се получава биекция $f:B \rightarrow \mathbb{Q}$, следователно $B \sim \mathbb{N}$.

Ще покажем, че $A = \cup B$.

1. Нека $`x \in A \rightarrow x \in (\alpha_x, \beta_x) \in B \rightarrow x \in \cup B \rightarrow A \subseteq \cup B`$.
2. Нека $x \in \cup B \rightarrow$ съществува единствен интервал $`(\alpha_x, \beta_x): x \in (\alpha_x, \beta_x) \subseteq A \rightarrow`$ $x \in A \rightarrow \cup B \subseteq A$. От 1 и 2 следва, че $A = \cup B$.

**Дефиниция.** Нека $A \subseteq R$ и $\alpha \in R$. Казваме, че $\alpha$ е точка на натрупване за $A$, ако $`(\forall \varepsilon > 0)(O^{\varepsilon}(\alpha) \cap A)`$ има неизброимо много точки ($O^{\varepsilon}(\alpha)$ — околност с радиус $\varepsilon$ на точката $\alpha$).

**Дефиниция.** $x$ е изолирана точка за множеството $A$ ако съществува околност на $x$, $O^{\varepsilon}$ такава, че $`O^{\varepsilon}(x) \cap A = \{x\}`$.

**Дефиниция.** $A$ е съвършено множество ако е затворено без изолирани точки множество.

**Твърдение.** Нека $A$ е затворено множество от реални числа. Тогава съществува единствена двойка от множества $C, B$ такива, че:

1. $A = C \cup B$.
2. $C$ е съвършено множество.
3. $B$ е най-много изброимо и $B \cap C = \varnothing$.

Задача1: Нека $A^C$ е множество от точки на натрупване за $A$. Да се докаже, че $A^C$ е затворено и няма изолирани точки (е съвършено).

Задача2: Всяко неизброимо множество има поне една точка на натрупваме.

Задача3: Ако $A$ е затворено множество и $A^C \subseteq A$ то $A \setminus A^C$ е най-много изброимо.

Обединеното на решенията на горните 3 задачи представлява доказателството на твърдението.

Нека разгледаме следния интервал $C_0 = [0,1]$.

Дефинираме $C_1 = [0,\frac{1}{3}] \cup [\frac{2}{3}, 1]$ (махаме средната $\frac{1}{3}$ от интервала $C_0$).

Дефинираме $C_2 = [0,\frac{1}{9}] \cup [\frac{2}{9}, \frac{1}{3}] \cup [\frac{2}{3}, \frac{7}{9}] \cup [\frac{8}{9}, 1]$ (махаме средната $\frac{1}{3}$ от двата интервала образуващи $C_1$).

... т.н.

$`C = \bigcap_{n = 0}^{\infty}C_n`$ е неизброимо множество и $C$ е „празно“ отвътре. Това се нарича Канторов прах.

---

[← Глава 9](09-orders.md) · [Съдържание](../README.md#съдържание) · [Глава 11 →](11-lattices.md)
