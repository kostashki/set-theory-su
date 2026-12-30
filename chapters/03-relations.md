# Глава 3. Наредена двойка. Релации

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 3.1 Наредена двойка

**Дефиниция.** Наредена двойка $(x, y)$ наричаме множеството $`\{\{x, \varnothing\}, \{y, \{\varnothing\}\}\}`$.

**Дефиниция** (Дефиниция на Куратовски): Наредена двойка $(x, y)$ наричаме множеството $`\{\{x\}, \{x, y\}\}`$.

Условието две наредени двойки $(x, y)$ и $(x', y')$ да са равни е:

```math
(x, y) = (x', y') \Leftrightarrow ((x = x') \wedge (y = y')).
```

**Твърдение.** Дефиницията на Куратовски удовлетворява условието $(x, y) = (x', y') \Leftrightarrow ((x = x') \wedge (y = y'))$.

**Доказателство.** ($\Leftarrow$) Нека $x = x' \wedge y = y'$. Трябва да докажем, че $`\{\{x\}, \{x, y\}\} = \{\{x'\}, \{x', y'\}\}`$.

От $`x = x' \rightarrow \{x\} = \{x'\}`$ и $`\{x, y\} = \{x', y\}`$ и $y = y'$ следва $`\{x', y\} = \{x', y'\} \rightarrow \{x, y\} = \{x', y'\}`$ следователно $`\{\{x\}, \{x, y\}\} = \{\{x'\}, \{x', y'\}\}`$ следователно $(x, y) = (x', y')$.

($\Rightarrow$) Нека $(x, y) = (x', y')$. Трябва да докажем, че $x = x' \wedge y = y'$.

От $`(x, y) = (x', y') \rightarrow \{\{x\}, \{x, y\}\} = \{\{x'\}, \{x', y'\}\}`$.

Имаме, че $`\{x\} \in \{\{x\}, \{x, y\}\} = (x, y) \rightarrow \{x\} \in \{\{x'\}, \{x', y'\}\}`$.

Разглеждаме следните случаи:

1) $`\{x\} = \{x'\} \rightarrow x = x' \rightarrow \{x, y\} = \{x', y\} \rightarrow \{\{x\}, \{x, y\}\} = \{\{x'\}, \{x', y\}\}`$ и от $`\{\{x\}, \{x, y\}\} = \{\{x'\}, \{x', y'\}\} \rightarrow \{\{x'\}, \{x', y\}\} = \{\{x'\}, \{x', y'\}\} \rightarrow y = y'`$ следователно $x = x' \wedge y = y'$.
2) $`\{x\} = \{x', y'\}`$. От $`x' \in \{x', y'\} \wedge \{x\} = \{x', y'\} \rightarrow x' \in \{x\} \rightarrow x' = x \rightarrow \{x\} = \{x'\}`$.

От $`y' \in \{x', y'\} \wedge \{x\} = \{x', y'\} \rightarrow y' \in \{x\} \rightarrow y' = x \rightarrow \{\{x\}, \{x, y\}\} = \{\{x'\}, \{x', y'\}\} \rightarrow x = x' \wedge y = y'`$.

Нека разгледаме следните изрази:

1) $`\cup (x, y) = \cup \{\{x\}, \{x, y\}\} = \{x\} \cup \{x, y\} = \{x, y\}`$
2) $`\cup \cup (x, y) = \cup \{x, y\} = x \cup y`$
3) $`(x, y) \in \mathcal{P}(\mathcal{P}(\{x, y\}))`$

Доказателство на $3)$:

От дефиницията на Куратовски имаме, че $`(x, y) = \{\{x\}, \{x, y\}\}`$.

```math
\begin{aligned}
  &(x \in \{x, y\}) \wedge (y \in \{x, y\}) \wedge (\{x\} \in \mathcal{P}(\{x, y\})) \\
  &\quad \wedge (\{x, y\} \in \mathcal{P}(\{x, y\})) \rightarrow \{\{x\}, \{x, y\}\} \in \mathcal{P}(\mathcal{P}(\{x, y\})).
\end{aligned}
```

**3)** може да се докаже и чрез директно разписване на $`\mathcal{P}(\mathcal{P}(\{x, y\}))`$.

Прието е наредена двойка да се означава с $\operatorname{OrdPr}(u)$. Следните дефиниции са еквивалентни с дефиниция на Куратовски.

```math
\operatorname{OrdPr}(u) \leftrightharpoons \exists x \exists y(u = (x, y)) \equiv
\operatorname{OrdPr}(u) \leftrightharpoons \exists x \exists y(u = \{\{x\}, \{x, y\}\}).
```

**Дефиниция** (Дефиниция на декартово произведени):

```math
A \times B = \{u \mid u \in \mathcal{P}(\mathcal{P}(A \cup B)) \wedge \exists x \exists y(u =
(x, y) \wedge x \in A \wedge y \in B)\}
```

Както се вижда дефиницията на декартово произведени е направено с помощта на Аксиома 2 където свойството е $\varphi(u, A, B) = (\exists x \exists y(u = (x, y) \wedge x \in A \wedge y \in B))$.

Свойства на декартовото произведени:

1) $A \times (B \cup C) = (A \times B) \cup (A \times C)$
2) $A \times (B \cap C) = (A \times B) \cap (A \times C)$
3) $A \times (B \setminus C) = (A \times B) \setminus (A \times C)$

**Задача.** Да се докажат горните свойства.

## 3.2 Релации

**Дефиниция.** Казваме, че едно множество е бинарна релация ако всеки негов елемент е наредена двойка.

```math
\operatorname{Rel}(A) \leftrightharpoons \forall x(x \in A \Rightarrow \operatorname{OrdPr}(x))
```

**Дефиниция.** Нека $\operatorname{Rel}(A)$. Дефиниционната област на $A$ наричаме множеството от елементи $x$, такива че за някои $y$, $(x, y) \in A$.

```math
\operatorname{Dom}(A) \leftrightharpoons \{x \mid \exists y((x, y) \in A)\} = \{x \mid x \in
\cup \cup A \wedge \exists y((x, y) \in A)\}
```

**Дефиниция.** Нека $\operatorname{Rel}(A)$. Област от стойности на $A$ наричаме множеството от елементи $y$, такива че за някои $x$, $(x, y) \in A$.

```math
\operatorname{Rng}(A) \leftrightharpoons \{y \mid \exists x((x, y) \in A)\} = \{y \mid y \in
\cup \cup A \wedge \exists x((x, y) \in A)\}
```

Нека $A$ е бинарна релация. Тогава $A \subseteq \operatorname{Dom}(A) \times \operatorname{Rng}(A)$.

**Дефиниция.** Множеството $\operatorname{Dom}(A) \cup \operatorname{Rng}(A)$ се нарича поле (не в алгебричен смисъл) на релацията $A$.

**Твърдение.** Ако $A_1$ и $A_2$ са бинарни релации то $`A_1 \cup A_2, A_1 \cap A_2`$ и $`A_1 \setminus A_2`$ са също бинарни релации.

**Дефиниция.** Нека $C$ е множество. Релацията $A = C \times C$ наричаме универсална или пълна бинарна релация на множеството $C$.

**Дефиниция.** Нека $C$ е множество. Идемпотент $\operatorname{id}_C$ на множеството $C$ наричаме следната релация $`\operatorname{id}_C = \{y \mid \exists x(x \in C \wedge y = (x, x))\}`$.

**Дефиниция.** Нека $\operatorname{Rel}(A)$. Обръщане на релацията $A$ наричаме следната релация $`A^{-1} = \{(x, y) \mid (y, x) \in A\}`$.

Свойства на обръщането на релация:

1) $(A^{-1})^{-1} = A$
2) $`(A_1 \cup A_2)^{-1} = A_1^{-1} \cup A_2^{-1}`$
3) $`(A_1 \cap A_2)^{-1} = A_1^{-1} \cap A_2^{-1}`$
4) $`(A_1 \setminus A_2)^{-1} = A_1^{-1} \setminus A_2^{-1}`$

**Задача.** Да се докажат горните свойства.

**Дефиниция.** Нека $A$ и $B$ са бинарни релации. Тогава дефинираме операцията $\circ$ наречена композиция по следния начин:

```math
A \circ B \leftrightharpoons \{(x, y) \mid \exists z((x, z) \in A \wedge (z, y) \in B)\}
```

**Задача.** Да се докажат следните свойства на операцията $\circ$:

1) $`A_1 \circ A_2 \neq A_2 \circ A_1`$ ($\circ$ не е комутативна)
2) $`A_1 \circ(A_2 \circ A_3) = (A_1 \circ A_2) \circ A_3`$ (асоциативност на $\circ$)
3) Вярно ли е: $`A \circ(B_1 \cup B_2) = (A \circ B_1) \cup (A \circ B_2)`$?
4) Вярно ли е: $`A \circ(B_1 \cap B_2) = (A \circ B_1) \cap (A \circ B_2)`$?
5) Вярно ли е: $`A \circ(B_1 \setminus B_2) = (A \circ B_1) \setminus (A \circ B_2)`$?
6) Вярно ли е: $`(B_1 \setminus B_2) \circ A = (B_1 \circ A) \setminus (B_2 \circ A)`$?

---

[← Глава 2](02-axioms.md) · [Съдържание](../README.md#съдържание) · [Глава 4 →](04-functions.md)
