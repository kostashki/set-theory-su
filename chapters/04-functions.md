# Глава 4. Функции. Лема на Тарски за неподвижната точка

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 4.1 Функции

**Дефиниция.** Нека $A$ е бинарна релация. Казваме, че $A$ е функция, ако удовлетворява следното условие:

```math
\forall x \forall y \forall y'((x, y) \in A \wedge (x, y') \in A \Rightarrow y = y')
```

Когато $A$ е функция бележим това с $\operatorname{Func}(A)$.

Ако $\operatorname{Dom}(A) = B$ и $\operatorname{Rng}(A) \subseteq C$ то казваме, че $A$ е функция от $B$ към $C$. Бележим с $A:B \rightarrow C$.

**Дефиниция.** Ако $A$ е функция и $\operatorname{Dom}(A) \subseteq B$ и $\operatorname{Rng}(A) \subseteq C$. Тогава функцията $A$ наричаме частична функция от $B$ към $C$.

**Дефиниция.** Нека $A:B \rightarrow C$ е функция и $\operatorname{Rng}(A) = C$ казваме, че $A$ е сюрективна.

**Дефиниция.** Нека $A:B \rightarrow C$ е функция. Казваме, че $A$ е инективна функция ако е изпълнено следното условие:

```math
((x \neq x') \wedge (x, y) \in A) \Rightarrow ((x', y) \notin A)
```

Еквивалентно на последното условие е следното:

```math
\forall x \forall x' \forall y((x, y) \in A \wedge (x', y) \in A \Rightarrow x = x').
```

**Дефиниция.** Всяка функция, която е едновременно инекция и сюрекция се нарича биекция.

**Дефиниция.** Нека $A:B \rightarrow C$ е функция и $B_1 \subseteq B$. Множеството $`A[B_1] = \{y \mid (\exists x \in B_1)(A(x) = y)\}`$ наричаме образ на множеството $B_1$ при $A$.

**Дефиниция.** Рестрикция на функцията $A:B \rightarrow C$ до множеството $B_1 \subseteq B$ наричаме функцията $`P = A \upharpoonright B_1 = A \cap (B_1 \times \operatorname{Rng}(A))`$.

Ако $f:A \rightarrow B$ е функция и $A_1 \subseteq A$ то образа на $A_1$ при $f$ може да се дефинира и по следния начин: $`f[A_1] = \operatorname{Rng}(f \upharpoonright A_1)`$.

**Дефиниция.** Нека $f:A \rightarrow B$ е функция и $B_1 \subseteq \operatorname{Rng}(f)$. Тогава дефинираме праобраз на множеството $B_1$ при $f^{-1}$: $`f^{-1}[B_1] = \{x \mid f(x) \in B_1\} = \operatorname{Rng}(f^{-1} \cap (B_1 \times A))`$.

**Дефиниция.** Нека $f$ и $g$ са функции. Казваме, че $f$ и $g$ са съвместими функции ако $f \cup g$ е функция.

**Твърдение.** Нека $\operatorname{Func}(f)$ и $\operatorname{Func}(g)$. Тогава $f$ и $g$ са съвместими тогава и само тогава, когато

```math
f \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)) = g \upharpoonright
(\operatorname{Dom}(f) \cap \operatorname{Dom}(g)).
```

или еквивалентно на горното условие е следното:

```math
(\forall x \in (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)))(f(x) = g(x)).
```

**Доказателство.** $(\Rightarrow)$ Нека $f$ и $g$ са съвместими. Нека си изберем произволно $z = (a, b)$ и $z \in f \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)) \rightarrow a \in (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)) \wedge b \in \operatorname{Rng}(f)$. Следователно $a \in \operatorname{Dom}(g) \rightarrow (a, g(a)) \in g$ и $(a, b = f(a)) \in f$ оттук следва, че $(a, f(a)), (a, g(a)) \in f \cup g$ и понеже функциите $f$ и $g$ са съвместими от Дефиницията следва, че $f \cup g$ е функция, а от Дефиницията за функция следва, че $f(a) = g(a)$. Следователно $(a, f(a) = b) \in g \rightarrow (a, b) \in (g \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)))$.

$(\Leftarrow)$ Нека е в сила равенството $f \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)) = g \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g))$. Нека си изберем произволно две наредени двойки $(a, b), (a, b') \in f \cup g$.

Ще разгледаме следните случаи:

1) $(a, b), (a, b') \in f$ и понеже $f$ е функция от Дефиницията за функция следва $b = b'$.
2) $(a, b), (a, b') \in g$ и понеже $g$ е функция от Деф. за функция следва $b = b'$.
3) БОО $(a, b) \in f, (a, b') \in g$ следователно $a \in \operatorname{Dom}(f) \wedge a \in \operatorname{Dom}(g)$ откъдето следва, че $(a, b) \in (f \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g))) = (g \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)))$ и $(a, b') \in (f \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g))) = (g \upharpoonright (\operatorname{Dom}(f) \cap \operatorname{Dom}(g)))$ и понеже $f$ и $g$ са функции следва, че $b = b' \rightarrow (a, b) = (a, b') \rightarrow f \cup g$ е функция.

**Твърдение.** Нека $F$ е множество от функции всеки две, от които са съвместими. Тогава $\cup F$ е функция.

```math
\operatorname{Dom}(\cup F) = \cup \{\operatorname{Dom}(f) \mid f \in F\}.
```

**Задача.** Да се докаже горното твърдение.

**Задача.** Нека $f \colon A \rightarrow B$ и $X \subseteq \mathcal{P}(A)$.

1) Докажете, че $`f[\bigcup X] = \bigcup \{f[x] \mid x \in X\}`$.
2) Вярно ли е, че $`f[\bigcap X] = \bigcap \{f[x] \mid x \in X\}`$?
3) Докажете, че $\operatorname{Func}(f^{-1})$ тогава и само тогава, когато $f$ е инекция.
4) Нека $Y \subseteq \mathcal{P}(\operatorname{Rng}(f))$. Докажете, че

```math
\begin{aligned}
  f^{-1}[\bigcup Y] &= \bigcup \{f^{-1}[y] \mid y \in Y\}, \\
  f^{-1}[\bigcap Y] &= \bigcap \{f^{-1}[y] \mid y \in Y\}.
\end{aligned}
```

## 4.2 Лема на Тарски за неподвижната точка

Преди да изложим лемата на Тарски, ще въведем две понятия.

**Дефиниция.** Нека $A$ е множество и $f \colon \mathcal{P}(A) \rightarrow \mathcal{P}(A)$ е функция. Казваме, че $f$ е монотонна, ако

```math
\forall X_1 \forall X_2
(X_1 \subseteq X_2 \subseteq A \Rightarrow f(X_1) \subseteq f(X_2)).
```

**Дефиниция.** Нека $f \colon X \rightarrow Y$ е функция. Казваме, че $x_0 \in X$ е неподвижна точка за $f$, ако $`f(x_0) = x_0`$.

**Лема на Тарски за неподвижната точка.** Нека $f \colon \mathcal{P}(A) \rightarrow \mathcal{P}(A)$ е монотонна функция. Тогава $f$ има най-малка неподвижна точка $X_1$ и най-голяма неподвижна точка $X_2$. За всяко $X \subseteq A$ е изпълнено

```math
f(X) = X \Rightarrow X_1 \subseteq X \subseteq X_2.
```

**Доказателство.** Нека

```math
\mathcal{X} = \{X \in \mathcal{P}(A) \mid f(X) \subseteq X\},
\qquad X_1 = \bigcap \mathcal{X}.
```

Имаме $A \in \mathcal{X}$, понеже $f(A) \subseteq A$. За всяко $X \in \mathcal{X}$ от $X_1 \subseteq X$ и монотонността на $f$ следва $f(X_1) \subseteq f(X) \subseteq X$. Следователно $`f(X_1) \subseteq X_1`$. Прилагаме $f$ още веднъж и получаваме $`f(f(X_1)) \subseteq f(X_1)`$. Значи $f(X_1) \in \mathcal{X}$ и от определението на сечението следва $`X_1 \subseteq f(X_1)`$. Така $`f(X_1) = X_1`$.

Аналогично полагаме

```math
\mathcal{Y} = \{Y \in \mathcal{P}(A) \mid Y \subseteq f(Y)\},
\qquad X_2 = \bigcup \mathcal{Y}.
```

За всяко $Y \in \mathcal{Y}$ имаме $Y \subseteq f(Y) \subseteq f(X_2)$. Следователно $`X_2 \subseteq f(X_2)`$, откъдето $`f(X_2) \subseteq f(f(X_2))`$. Значи $f(X_2) \in \mathcal{Y}$ и $`f(X_2) \subseteq X_2`$. Получихме $`f(X_2) = X_2`$.

Всяка неподвижна точка $X$ принадлежи едновременно на $\mathcal{X}$ и на $\mathcal{Y}$. Ето защо $`X_1 \subseteq X \subseteq X_2`$.

---

[← Глава 3](03-relations.md) · [Съдържание](../README.md#съдържание) · [Глава 5 →](05-equinumerosity.md)
