# Глава 6. Сравняване на множества по мощност. Теорема на Кантор–Шрьодер–Бернщайн

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 6.1 Сравняване на множества по мощност

**Дефиниция.** Нека $A$ и $B$ са множества. Казваме, че мощността на $A$ не надминава мощността $B$ ($\overline{\overline{A}} \leqslant \overline{\overline{B}}$), ако съществува инекция $f:A \rightarrow B$.

**Свойства**

1) $\overline{\overline{A}} \leqslant \overline{\overline{A}}$
2) $\overline{\overline{A}} \leqslant \overline{\overline{B}} \wedge \overline{\overline{B}} \leqslant \overline{\overline{C}} \Rightarrow \overline{\overline{A}} \leqslant \overline{\overline{C}}$
3) $\overline{\overline{A}} \leqslant \overline{\overline{A'}} \wedge \overline{\overline{B}} \leqslant \overline{\overline{B'}} \wedge A \cap B = A' \cap B' = \varnothing \Rightarrow \overline{\overline{A \cup B}} \leqslant \overline{\overline{A' \cup B'}}$
4) $\overline{\overline{A}} \leqslant \overline{\overline{A'}} \wedge \overline{\overline{B}} \leqslant \overline{\overline{B'}} \Rightarrow \overline{\overline{A \times B}} \leqslant \overline{\overline{A' \times B'}}$
5) При $B' \neq \varnothing$ имаме $\overline{\overline{A}} \leqslant \overline{\overline{A'}} \wedge \overline{\overline{B}} \leqslant \overline{\overline{B'}} \Rightarrow \overline{\overline{{}^A B}} \leqslant \overline{\overline{{}^{A'}B'}}$

**Задача.** Да се докажат горните свойства.

**Дефиниция.** Нека $A$ и $B$ са множества. Казваме, че мощността на $A$ е строго по-малка от мощността на $`B(\overline{\overline{A}} < \overline{\overline{B}})`$ ако $\overline{\overline{A}} \leqslant \overline{\overline{B}} \wedge \overline{\overline{A}} \neq \overline{\overline{B}}$.

**Свойства**

1) $\overline{\overline{A}} \nless \overline{\overline{A}}$
2) $`\overline{\overline{A}} \leqslant \overline{\overline{B}} \Leftrightarrow \overline{\overline{A}} < \overline{\overline{B}} \vee \overline{\overline{A}} = \overline{\overline{B}}`$
3) $`\overline{\overline{A}} \leqslant \overline{\overline{B}} \wedge \overline{\overline{B}} < \overline{\overline{C}} \Rightarrow \overline{\overline{A}} < \overline{\overline{C}}`$

**Задача.** Да се докажат горните свойства.

## 6.2 Теорема на Кантор–Шрьодер–Бернщайн

**Теорема на Кантор–Шрьодер–Бернщайн.** Нека $A$ и $B$ са множества и $\overline{\overline{A}} \leqslant \overline{\overline{B}} \wedge \overline{\overline{B}} \leqslant \overline{\overline{A}}$. Тогава множествата $A$ и $B$ са равномощни $(\overline{\overline{A}} = \overline{\overline{B}})$.

**Доказателство.** От $\overline{\overline{A}} \leqslant \overline{\overline{B}}$ и $\overline{\overline{B}} \leqslant \overline{\overline{A}}$ следва, че съществуват инекции от $A$ към $B$ и от $B$ към $A$. Нека $f:A \rightarrow B$ и $g:B \rightarrow A$ са такива инекции.

Трябва да намерим такова множество $X$, за което са изпълнение следното:

$g[B \setminus f[X]] = A \setminus X$ и тогава търсената от нас биекция ще е $(f \upharpoonright X) \cup (g^{-1} \upharpoonright (A \setminus X))$. Търсим множеството $X$.

От $g[B \setminus f[X]] = A \setminus X$ имаме $X = A \setminus g[B \setminus f[X]]$.

Нека си изберем една функция $F:\mathcal{P}(A) \rightarrow \mathcal{P}(A)$ и я дефинираме по следния начин $F(X) = A \setminus g[B \setminus f[X]]$ за $X \in \mathcal{P}(A)$.

Ще покажем, че функцията $F$ е монотонна. Нека си вземем две множества $`X_1 \subseteq X_2 \subseteq A`$.

Понеже функциите $f$ и $g$ са инективни, което ще означава, че всеки различен елемент се изобразява в различен следователно $`f[X_1] \subseteq f[X_2] \subseteq B`$. Следователно $`B \setminus f[X_2] \subseteq B \setminus f[X_1] \subseteq B \rightarrow g[B \setminus f[X_2]] \subseteq g[B \setminus f[X_1]] \subseteq A`$ следователно $`A \setminus g[B \setminus f[X_1]] \subseteq A \setminus g[B \setminus f[X_2]]`$ т.е. $`F(X_1) \subseteq F(X_2)`$ следователно $F$ е монотонна функция и от Лемата на Тарски за неподвижна точка следва, че $F$ има неподвижна точка и нека множеството $X_0$ е тази неподвижна точка. Тогава $X_0 \subseteq A$ и $`F(X_0) = X_0`$ т.е. $`X_0 = A \setminus g[B \setminus f[X_0]] \rightarrow A \setminus X_0 = g[B \setminus f[X_0]]`$. Нека дефинираме функцията $`h = (f \upharpoonright X_0) \cup (g^{-1} \upharpoonright (A \setminus X_0))`$.

Трябва да докажем, че $\operatorname{Func}(h)$. Имаме, че $\operatorname{Func}(h) \Leftrightarrow \forall x \forall y \forall y'((x, y) \in h \wedge (x, y') \in h \Rightarrow y = y')$. Ще разгледаме два случая:

1) $`x \in X_0 \rightarrow h(x) = (f \upharpoonright X_0)(x)`$ която е функция следователно $y = y'$.
2) $`x \in A \setminus X_0 \rightarrow h(x) = (g^{-1} \upharpoonright (A \setminus X_0))(x)`$ понеже $g$ е инекция следва, че $g^{-1}$ е функция, следователно $y = y'$.

От 1) и 2) следва $\operatorname{Func}(h)$.

Трябва да докажем, че $h$ е инективна. Нека си вземем произволно $a', a'' \in A$ и $a' \neq a''$ трябва да докажем, че $h(a') \neq h(a'')$. Ще разгледаме случаи:

1) Ако $a', a'' \in X_0 \rightarrow h(a') = f(a')$ и $h(a'') = f(a'')$ и $f$ е инекция, следователно $f(a') \neq f(a'') \rightarrow h(a') \neq h(a'')$.
2) Ако $`a', a'' \notin X_0 \rightarrow a', a'' \in (A \setminus X_0) \rightarrow h(a') = g^{-1}(a') \wedge h(a'') = g^{-1}(a'')`$ оттук следва, че $\exists b', b'': g(b') = a' \wedge g(b'') = a''$ понеже $g$ е инекция и $a' \neq a''$ следва, че $b' \neq b'' \rightarrow h(a') \neq h(a'')$.
3) Ако без ограничение на общността (БОО) $`a' \in X_0 \wedge a'' \in (A \setminus X_0)`$ следователно $h(a') = f(a') \in f[X_0]$ и $h(a'') = g^{-1}(a'') \in B \setminus f[X_0]$ откъдето следва, че $h(a') \neq h(a'')$.

Остана да докажем, че $h$ е сюрективна или, че $\operatorname{Rng}(h) = B$. Имаме, че

```math
\begin{aligned}
  \operatorname{Rng}(h)
    &= \operatorname{Rng}((f \upharpoonright X_0)
       \cup (g^{-1} \upharpoonright (A \setminus X_0))) \\
    &= \operatorname{Rng}(f \upharpoonright X_0)
       \cup \operatorname{Rng}(g^{-1} \upharpoonright (A \setminus X_0)) \\
    &= f[X_0] \cup (B \setminus f[X_0]) = B.
\end{aligned}
```

Следователно $h$ е сюрективна.

Доказахме, че $h$ е биекция между $A$ и $B$ откъдето следва, че $\overline{\overline{A}} = \overline{\overline{B}}$.

---

[← Глава 5](05-equinumerosity.md) · [Съдържание](../README.md#съдържание) · [Глава 7 →](07-power-set.md)
