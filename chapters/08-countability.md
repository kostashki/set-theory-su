# Глава 8. Изброими и неизброими множества

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 8.1 Изброими множества

**Дефиниция.** Дефинираме множеството на естествените числа по следния начин $`\omega = \{0,1,2,\ldots\}`$. Като вместо $\omega$ може да се бележи и с $\mathbb{N}$.

**Дефиниция.** Нека $A$ е множество. Казваме, че $A$ е крайно ако

```math
(\exists n \in \omega)(\overline{\overline{A}} = \overline{\overline{\{0,\ldots n-1\}}}).
```

**Дефиниция.** Нека $A$ е множество. Казваме, че $A$ е изброимо ако $\overline{\overline{A}} = \overline{\overline{\omega}}$.

**Дефиниция.** Нека $A$ е множество. Казваме, че $A$ е безкрайно ако $A$ не е крайно.

**Твърдение** (с аксиомата за избора): Ако $A$ е безкрайно множество, то съществува множество $A_1 \subseteq A$ такова, че $A_1$ е изброимо.

**Доказателство.** Фиксираме функция на избора за непразните подмножества на $A$ (вж. раздел 14.4). При всяка стъпка избираме следващия елемент чрез тази функция. Ако $A \neq \varnothing$ следва, че има поне един елемент $a_0 \in A$. Тогава $`A \setminus \{a_0\} \neq \varnothing`$, защото иначе $A$ е крайно, следователно има елемент $`a_1 \in (A \setminus \{a_0\}) \wedge a_1 \in A \wedge a_1 \neq a_0`$.

Нека за някое естествено число $`n:a_0, a_1, \ldots, a_n`$ са два по два различни елементи на множеството $A$. Тогава $`A \setminus \{a_0, a_1, \ldots, a_n\} \neq \varnothing`$, защото множеството $A$ би било крайно с $n+1$ елемента. Тогава има елемент $`a_{n+1} \in (A \setminus \{a_0, a_1, \ldots, a_n\}) \wedge a_{n+1} \in A \wedge a_{n+1} \notin \{a_0, a_1, \ldots, a_n\}`$. Съгласно Принципа на Математическата Индукция имаме редица $`a_0, a_1, \ldots a_n, \ldots`$. Дефинираме следната функция $f:\omega \rightarrow A, f(n) = a_n$ и $\operatorname{Dom}(f) = \omega, \operatorname{Rng}(f) \subseteq A$ и $f$ е инективна.

Множеството на рационалните числа може да се представи като декартово произведение на естествените, като първата координата на наредените двойки е числителя, а втората знаменателя. $\mathbb{Q} = \omega \times \omega$.

Ще докажем, че множеството на рационалните числа е изброимо $(\mathbb{Q} \sim \omega)$.

$Q \sim \omega \leftrightarrow \omega \times \omega \sim \omega$ за да докажем последното твърдение, трябва да намерим биекция $f:\omega \times \omega \rightarrow \omega$, не е трудно да се види, че една такава биекция е

```math
f(x, y) = 2^x(2y+1)-1.
```

От $\mathbb{Q} \sim \omega$ следва, че: Ако $A$ и $B$ са изброими множества то и $A \times B$ е изброимо.

Ако имаме $\omega^n$ то: $\omega^n = \omega \times (\omega^{n-1}) \sim \omega^{n-1} = \omega \times (\omega^{n-2}) \sim \omega^{n-2} \sim \ldots \sim \omega \times \omega \sim \omega$ следователно $\omega^n \sim \omega$.

Нека $\mathcal{I}$ е множество от отворени интервали от реални числа и нека за $\mathcal{I}$ е изпълнено следното $`(\forall I_1 \forall I_2((I_1 \neq I_2) \wedge (I_1 \in \mathcal{I}) \wedge (I_2 \in \mathcal{I})))(I_1 \cap I_2 = \varnothing)`$. Тогава $\mathcal{I}$ е най-много изброимо. Нека $I \in \mathcal{I}$ следователно $`I = (\alpha, \beta) \wedge \alpha < \beta`$. Тогава избираме рационално число $r_I \in (\alpha, \beta) = I$ примерно $r_I = \frac{\alpha +\beta}{2}$. Нека $f:\mathcal{I} \rightarrow \mathbb{Q}$ дефинирана по следния начин $`f(I) = r_I, I \in \mathcal{I}, r_I \in \mathbb{Q}`$. От това, че интервалите елементи на $\mathcal{I}$ са два по два непресичащи лесно се вижда, че $f$ е биективна функция, следователно $\mathcal{I} \sim \mathbb{Q} \sim \omega \rightarrow \mathcal{I} \sim \omega$.

**Твърдение.** Нека $A$ е безкрайно множество и $B$ е най-много изброимо. Тогава е вярно, че $A \cup B \sim A$.

**Доказателство.** $B_1 = (B \setminus A) \subseteq B$ където $B_1$ е най-много изброимо. Може да отделим едно изброимо множество $`A_1 = \{a_0, a_1, \ldots\} \subseteq A`$. Тогава $`A \cup B_1 = ((A \setminus A_1) \cup A_1) \cup B_1 = (A \setminus A_1) \cup (A_1 \cup B_1)`$ и е очевидно, че $`A \sim (A \setminus A_1) \cup A_1`$. Дефинираме следната функция:

```math
f(x) = \begin{cases}
  x, & x \in A \setminus A_1 \\
  a_{2n}, & a_n = x \in A_1 \\
  a_{2n+1}, & b_n = x \in B_1
\end{cases}
```

**Дефиниция.** Нека $A$ е множество. Казваме, че функцията $f:\omega \rightarrow A$ е изборима редица от тип $\omega$ от елементи на $A$.

**Дефиниция.** Нека $A$ е множество. Казваме, че функцията $`f:\{0,\ldots, n-1\} \rightarrow A`$ е крайна редица от елементи на $A$.

## 8.2 Неизброими множества

**Дефиниция.** Нека $A$ е множество. Казваме, че $A$ е неизброимо ако $A$ не е най-много изброимо или ако $A$ е безкрайно и не е изброимо.

**Твърдение.** Множеството от всички изброими редици от $0$ и $1$ е неизброимо.

**Доказателство.** Да допуснем, че $`\alpha_0, \alpha_1, \ldots`$ е редица, в която се срещат всички изброими редици от $0$ и $1$. Тогава имаме:

```math
\begin{array}{c|ccccc}
  \alpha_0 & \alpha_{00} & \alpha_{01} & \cdots & \alpha_{0n} & \cdots \\
  \alpha_1 & \alpha_{10} & \alpha_{11} & \cdots & \alpha_{1n} & \cdots \\
  \vdots   & \vdots      & \vdots      & \ddots & \vdots      &        \\
  \alpha_n & \alpha_{n0} & \alpha_{n1} & \cdots & \alpha_{nn} & \cdots \\
  \vdots   & \vdots      & \vdots      &        & \vdots      & \ddots
\end{array}
```

Нека образуваме следната редица от $0$ и $1$ с членове:

```math
\beta_0 = (1-\alpha_{00}) \in \{0,1\} \wedge \beta_0 \neq \alpha_{00}
```

```math
\beta_1 = (1-\alpha_{11}) \in \{0,1\} \wedge \beta_1 \neq \alpha_{11}
```

$\ldots$

```math
\beta_n = (1-\alpha_{nn}) \in \{0,1\} \wedge \beta_n \neq \alpha_{nn}
```

$\ldots$

Тогава за редицата $`\beta: \beta_0 \beta_1 \ldots \beta_n \ldots`$ $(\forall n(\beta \neq \alpha_n))$ не се среща никъде измежду $`\alpha_0 \alpha_1 \ldots \alpha_n \ldots`$ откъдето следва противоречие, доказващо неизброимостта.

За всеки два произволни интервала от реални числа $(a, b)$ и $(a', b')$ имаме, че:

$(a, b) \sim (a', b')$ като функцията $f(x) = \frac{x-a}{b-a}(b'-a')+a'$ е търсената биекция.

Множеството на реалните числа, ще бележим с $\mathbb{R}$ и за него имаме, че:

$\mathbb{R} \sim {}^{\omega}2(2^{\omega}) \sim \mathcal{P}(\omega)$ следователно $\mathbb{R} \sim \mathcal{P}(\omega)$.

Нека си зададем следния въпрос. $`\exists A \subseteq \mathbb{R} : \overline{\overline{\omega}} < \overline{\overline{A}} \wedge \overline{\overline{A}} < \overline{\overline{\mathbb{R}}}`$?

С **континуум хипотеза** означаваме твърдението, че няма такова множество.

```math
\neg \exists A (A \subseteq \mathbb{R} \wedge
  \overline{\overline{\omega}} < \overline{\overline{A}} \wedge \overline{\overline{A}} < \overline{\overline{\mathbb{R}}}).
```

С други думи, следващата мощност след мощността на естествените числа е мощността на реалните числа.

Дали $(0,1) \sim \mathbb{R}$? Не е трудно да се сетим, че функцията $\operatorname{tg}(x)$ представлява биекция между $(-\frac{\pi}{2}; \frac{\pi}{2})$ и $\mathbb{R}$ и не е трудно да намерим функция $f:(0,1) \rightarrow (-\frac{\pi}{2}; \frac{\pi}{2})$ която да е биекция. Една такава биекция е $f(x) = x \pi -\frac{\pi}{2}$. Тогава функцията $h(x):(0,1) \rightarrow \mathbb{R}$ ще дефинираме по следния начин: $h(x) = \operatorname{tg}(f(x)) = \operatorname{tg}(x \pi -\frac{\pi}{2})$ е търсената биекция, следователно $(0,1) \sim \mathbb{R}$.

Ще докажем също, че $(0,1) \times (0,1) \sim (0,1)$. Нека $`\alpha = 0{,}\alpha_0\alpha_1\ldots`$ и $`\beta = 0{,}\beta_0\beta_1\ldots`$. Избираме десетичните записи, които не завършват с безкрайна редица от деветки. Дефинираме

```math
f(\alpha,\beta) = 0{,}\alpha_0\beta_0\alpha_1\beta_1\ldots
```

Полученият запис също не завършва с безкрайна редица от деветки. Като разделим цифрите на нечетни и четни позиции, възстановяваме $\alpha$ и $\beta$. Следователно $f$ е инекция. В обратната посока имаме инекцията $x \mapsto (x,x)$. Сега прилагаме теоремата на Кантор–Шрьодер–Бернщайн.

По индукция $(0,1)^n \sim (0,1)$ за всяко цяло $n \geq 1$. От $(0,1) \sim \mathbb{R}$ следва, че $\mathbb{R} \times \mathbb{R} \sim \mathbb{R}$ и $\mathbb{R}^n \sim \mathbb{R}$.

**Задача.** Да се докаже, че ${}^C({}^B A) \sim {}^{C \times B}(A)$.

Имаме, че ${}^{\mathbb{R}} \mathbb{R} \sim (2^{\omega})^{2^{\omega}} \sim 2^{\omega \times 2^{\omega}} \sim 2^{2^{\omega}} \sim 2^{\mathbb{R}} \sim \mathcal{P}(\mathbb{R})$. Следователно $`\overline{\overline{\mathbb{R}}} < \overline{\overline{{}^{\mathbb{R}}\mathbb{R}}}`$.

**Задача.** Да се докаже, че ако $`A = \{f \mid f:\mathbb{R} \rightarrow \omega\}`$ то $A \sim \mathcal{P}(\mathbb{R})$.

---

[← Глава 7](07-power-set.md) · [Съдържание](../README.md#съдържание) · [Глава 9 →](09-orders.md)
