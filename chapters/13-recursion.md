# Глава 13. Аксиомна схема за замяната и трансфинитна рекурсия

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 13.1 Аксиомна схема за замяната

Нека $\varphi(\overline{u}, x, y)$ е теоретико-множествено свойство. Тогава с $F(x)$ ще означаваме формулната операция $\forall x \exists! y \varphi(\overline{u}, x, y)$ и $y \leftrightharpoons F_{\varphi(\overline{u})}(x)$. Формулата за ограничението на $F$ до $A$ с празна стойност извън $A$ е

```math
\psi(\overline{u}, x, y) =
  (x \in A \wedge \varphi(\overline{u}, x, y))
  \vee (x \notin A \wedge y = \varnothing).
```

**Аксиома 6** (Аксиомна схема за замяната): Нека $\varphi(\overline{u}, x, y)$ е теоретико-множествено свойство и за някой избор на $\overline{u}$, $\varphi(\overline{u}, x, y)$ определя формулната операция $\forall x \exists! y \varphi(\overline{u}, x, y)$. Тогава съществува множество $B:\forall y(y \in B \Longleftrightarrow \exists x(x \in A \wedge \varphi(\overline{u}, x, y)))$.

От Аксиомната схема за замяната имаме:

$`F \upharpoonright A = \{(x, y) \mid x \in A \wedge \varphi(\overline{u}, x, y)\}`$ е функция.

$`F[A] = \{y \mid \exists x(x \in A \wedge \varphi(\overline{u}, x, y))\}`$ е множество (образ на $A$).

```math
\exists B \forall z(z \in B \Longleftrightarrow \exists x \exists y(z = (x, y) \wedge x \in A
\wedge y = F(x))).
```

## 13.2 Трансфинитна рекурсия

**Трансфинитна рекурсия.** Нека при някой набор от параметри $\overline{u}$, $\varphi(\overline{u}, x, y)$ определя формулна операция $G(\overline{u}, x)$. Тогава съществува формулна операция $F$, такава че $\forall \alpha(F(\alpha) = G(\overline{u}, F \upharpoonright \alpha))$, където $\operatorname{Ord}(\alpha)$. При това $F$ е единствена в следния смисъл: ако за $`i = 1,2 \forall \alpha(F_i(\alpha) = G(\overline{u}, F_i \upharpoonright \alpha))`$ то $`\forall \alpha(F_1(\alpha) = F_2(\alpha))`$.

**Пример.**

```math
F(0) = G(\overline{u}, F \upharpoonright 0) = G(\overline{u}, \varnothing)
```

```math
F(1) = G(\overline{u}, F \upharpoonright 1) = G(\overline{u}, \{(0,F(0))\})
```

```math
F(2) = G(\overline{u}, F \upharpoonright 2) = G(\overline{u}, \{(0,F(0)), (1,F(1))\})
```

$\ldots$

```math
F(n) = G(\overline{u}, F \upharpoonright n) = G(\overline{u}, \{(0,F(0)), \ldots,
(n-1,F(n-1))\})
```

$\ldots$ и т.н.

**Доказателство** (Трансфинитна рекурсия):

Единственост: Нека $i = 1,2$ и $`\forall \alpha(F_i(\alpha) = G(\overline{u}, F_i \upharpoonright \alpha))`$. Да допуснем, че $`\exists \alpha(F_1(\alpha) \neq F_2(\alpha))`$. Нека $`\alpha_0 = \mu \alpha [F_1(\alpha) \neq F_2(\alpha)]`$ и $F_1(\alpha)$ е определена от $\psi_1(\overline{u}, \alpha, z)$, а $F_2(\alpha)$ е определена от $\psi_2(\overline{u}, \alpha, z)$. Тогава $`\exists z_1 \exists z_2(z_1 \neq z_2 \wedge \psi_1(\overline{u}, \alpha, z_1) \wedge \psi_2(\overline{u}, \alpha, z_2))`$. Имаме $`(\forall \beta < \alpha_0) \neg (F_1(\beta) \neq F_2(\beta)) \rightarrow (\forall \beta < \alpha_0)(F_1(\beta) = F_2(\beta))`$

$`\rightarrow F_1 \upharpoonright \alpha_0 = F_2 \upharpoonright \alpha_0 \rightarrow F_1(\alpha_0) = G(\overline{u}, F_1 \upharpoonright \alpha_0) = G(\overline{u}, F_2 \upharpoonright \alpha_0) = F_2(\alpha_0) \rightarrow`$ $`F_1(\alpha_0) = F_2(\alpha_0)`$, което е в противоречие с $`\alpha_0 = \mu \alpha [F_1(\alpha) \neq F_2(\alpha)]`$.

**Дефиниция.** Нека $\operatorname{Comp}(\overline{u}, \alpha, f) \leftrightharpoons \operatorname{Func}(f) \wedge (\operatorname{Dom}(f) = S(\alpha)) \wedge (\forall \beta \leqslant \alpha)(f(\beta) = G(\overline{u}, f \upharpoonright \beta))$. Ако е вярно $\operatorname{Comp}(\overline{u}, \alpha, f)$ за някое $f$, то $f$ наричаме $\alpha$-пресмятане.

**Свойства**

**1.** $\operatorname{Comp}(\overline{u}, \alpha, f) \Rightarrow (\forall \beta \leqslant \alpha) \operatorname{Comp}(\overline{u}, \beta, f \upharpoonright S(\beta))$

**Доказателство.** Нека $\operatorname{Comp}(\overline{u}, \alpha, f) \rightarrow \operatorname{Func}(f) \wedge (\operatorname{Dom}(f) = S(\alpha)) \wedge (\forall \beta \leqslant \alpha)(f(\beta) = G(\overline{u}, f \upharpoonright \beta))$ и $\operatorname{Ord}(\beta) : \beta \leqslant \alpha \rightarrow S(\beta) \leqslant S(\alpha) \rightarrow S(\beta) \subseteq S(\alpha) \rightarrow f \upharpoonright S(\beta)$ е функция и $\operatorname{Dom}(f \upharpoonright S(\beta)) = S(\beta)$. Трябва да докажем, че $(\forall \gamma \leqslant \beta)((f \upharpoonright S(\beta))(\gamma) = G(\overline{u}, (f \upharpoonright S(\beta)) \upharpoonright \gamma))$. Нека $\gamma \leqslant \beta, \beta \leqslant \alpha$. Тогава $(f \upharpoonright S(\beta))(\gamma) = f(\gamma)$ и $(f \upharpoonright S(\beta)) \upharpoonright \gamma = f \upharpoonright \gamma$

$\rightarrow (f \upharpoonright S(\beta))(\gamma) = f(\gamma) = G(\overline{u}, f \upharpoonright \gamma) = G(\overline{u}, (f \upharpoonright S(\beta)) \upharpoonright \gamma)$.

**2.** $\operatorname{Comp}(\overline{u}, \alpha, f) \wedge \operatorname{Comp}(\overline{u}, \alpha, g) \Rightarrow f = g$

**Доказателство.** Нека $\operatorname{Comp}(\overline{u}, \alpha, f) \wedge \operatorname{Comp}(\overline{u}, \alpha, g) \rightarrow \operatorname{Func}(f), \operatorname{Func}(g)$ и $\operatorname{Dom}(f) = S(\alpha) = \operatorname{Dom}(g)$. Да допуснем, че $f \neq g \rightarrow \exists \alpha'(f(\alpha') \neq g(\alpha') \wedge \alpha' \leqslant \alpha)$.

Нека $`\alpha_0 = \mu \alpha [f(\alpha) \neq g(\alpha)] \rightarrow f(\alpha_0) \neq g(\alpha_0)`$, $\alpha_0 \in \operatorname{Dom}(f) = \operatorname{Dom}(g) = S(\alpha) \rightarrow$ $\alpha_0 \leqslant \alpha$ и ако $`\beta < \alpha_0 \rightarrow f(\beta) = g(\beta) \rightarrow f \upharpoonright \alpha_0 = g \upharpoonright \alpha_0`$. Тогава при $\beta = \alpha_0$ имаме $`f(\alpha_0) = G(\overline{u}, f \upharpoonright \alpha_0) = G(\overline{u}, g \upharpoonright \alpha_0) = g(\alpha_0) \rightarrow f(\alpha_0) = g(\alpha_0)`$ — противоречие.

**3.** $\operatorname{Comp}(\overline{u}, \alpha, f) \wedge \operatorname{Comp}(\overline{u}, \alpha', g) \Rightarrow f \subseteq g \vee g \subseteq f$

**Доказателство.**

$\bullet \alpha = \alpha'$ — в този случай твърдението следва от св. 2

$`\bullet \alpha < \alpha'`$ — ще докажем твърдението в този случай

$`\bullet \alpha' < \alpha`$ — в този случай е аналогичен на случай 2

Нека $`\alpha < \alpha' \rightarrow S(\alpha) \leqslant \alpha' \rightarrow g \upharpoonright S(\alpha)`$ е $\alpha$-пресмятане и $f$ е $\alpha$-пресмятане и от св. 2 следва, че $g \upharpoonright S(\alpha) = f$, а $g \upharpoonright S(\alpha) \subseteq g \rightarrow f \subseteq g$.

**4.** $\forall \alpha \exists f \operatorname{Comp}(\overline{u}, \alpha, f)$

**Доказателство.** Чрез трансфинитна индукция.

Нека $\operatorname{Ord}(\alpha)$ и $`(\forall \beta < \alpha)(\exists f \operatorname{Comp}(\overline{u}, \beta, f))`$. Нека

```math
\begin{aligned}
  \theta(\overline{u}, x, y) \leftrightharpoons{}&
    (\operatorname{Ord}(x) \wedge \exists z \operatorname{Comp}(\overline{u}, x, z)
    \wedge \operatorname{Comp}(\overline{u}, x, y)) \\
    &\vee (\operatorname{Ord}(x) \wedge \neg \exists z
    \operatorname{Comp}(\overline{u}, x, z) \wedge y = \varnothing) \\
    &\vee (\neg \operatorname{Ord}(x) \wedge y = \varnothing).
\end{aligned}
```

Ще покажем, че $`\forall x \exists! y\,\theta(\overline{u}, x, y)`$.

Единственост: Нека $\theta(\overline{u}, x, y_1)$ и $\theta(\overline{u}, x, y_2)$.

1. ако $`\neg \operatorname{Ord}(x) \rightarrow y_1 = y_2 = \varnothing`$
2. ако $`\operatorname{Ord}(x) \wedge \neg \exists z \operatorname{Comp}(\overline{u}, x, z) \rightarrow y_1 = y_2 = \varnothing`$
3. ако $`\operatorname{Ord}(x) \wedge \exists z \operatorname{Comp}(\overline{u}, x, z) \wedge \operatorname{Comp}(\overline{u}, x, y_1) \wedge \operatorname{Comp}(\overline{u}, x, y_2)`$, от св. 2 $\rightarrow$ $`y_1 = y_2`$

Съществуване: Нека $`B = \{y \mid \exists x(x \in \alpha \wedge \theta(\overline{u}, x, y))\}`$. Тогава имаме:

```math
\begin{cases}
  (\forall y \in B)(\exists \beta < \alpha) \operatorname{Comp}(\overline{u}, \beta, y) \\
  (\forall \beta < \alpha)(\forall f)(\operatorname{Comp}(\overline{u}, \beta, f)
    \Rightarrow f \in B)
\end{cases}
```

и $B = \theta(\overline{u}, x, y)[\alpha]$.

От $(\forall y \in B) \operatorname{Func}(y)$ и от св. 3 $`\rightarrow (\forall y_1 \in B)(\forall y_2 \in B)(y_1 \subseteq y_2 \vee y_2 \subseteq y_1)`$ $\rightarrow \operatorname{Func}(\cup B)$ и ще покажем, че $`\operatorname{Dom}(\cup B) = \cup \{\operatorname{Dom}(y) \mid y \in B\} = \cup \{S(\beta) \mid \beta < \alpha\} = \alpha`$.

Нека $`\gamma \in \cup \{S(\beta) \mid \beta < \alpha\}`$ $\rightarrow$ избираме $`\beta_0:\beta_0 < \alpha`$ и $`\gamma \in S(\beta_0) \rightarrow S(\beta_0) \leqslant \alpha \rightarrow S(\beta_0) \subseteq \alpha \rightarrow \gamma \in \alpha \rightarrow \cup \{S(\beta) \mid \beta < \alpha\} \subseteq \alpha`$.

Нека $`\gamma \in \alpha \rightarrow \gamma < \alpha`$ и $`\gamma < S(\gamma) \rightarrow \gamma \in S(\gamma) \rightarrow \gamma \in \cup \{S(\beta) \mid \beta < \alpha\}`$ при $\beta = \gamma \rightarrow$

```math
\alpha \subseteq \cup \{S(\beta) \mid \beta < \alpha\} \rightarrow \operatorname{Dom}(\cup B) =
\alpha.
```

Нека $`g = \cup B \cup \{(\alpha, G(\overline{u}, \cup B))\}`$. Имаме $\alpha \notin \operatorname{Dom}(\cup B) \rightarrow \operatorname{Func}(g)$ и $`\operatorname{Dom}(g) = \operatorname{Dom}(\cup B) \cup \{\alpha\} = \alpha \cup \{\alpha\} = S(\alpha)`$.

Нека $\beta \leqslant \alpha$

$\bullet \beta = \alpha$: $g(\beta) = g(\alpha) = G(\overline{u}, \cup B) = G(\overline{u}, g \upharpoonright \alpha) = G(\overline{u}, g \upharpoonright \beta)$

$`\bullet \beta < \alpha`$: $g(\beta) = (\cup B)(\beta)$ избираме $`f_0:\operatorname{Comp}(\overline{u}, \beta, f_0) \rightarrow (\cup B)(\beta) = f_0(\beta) = G(\overline{u}, f_0 \upharpoonright \beta) = G(\overline{u}, g \upharpoonright \beta)`$

$\rightarrow \operatorname{Comp}(\overline{u}, \alpha, g) \rightarrow \exists f \operatorname{Comp}(\overline{u}, \alpha, f)$.

**5.** Нека $\chi(\overline{u}, x, y) \leftrightharpoons \operatorname{Ord}(x) \wedge \exists f(\operatorname{Comp}(\overline{u}, x, f) \wedge y = f(x)) \vee (\neg \operatorname{Ord}(x) \wedge y = \varnothing)$.

Тогава $\forall x \exists! y \chi(\overline{u}, x, y)$.

**Доказателство.** Ще докажем, че $\forall x \exists y \chi(\overline{u}, x, y)$ — съществуване:

$\bullet$ ако $\neg \operatorname{Ord}(x) \rightarrow y = \varnothing$

$\bullet$ ако $\operatorname{Ord}(x)$: съгласно св. 4 може да вземем $f:\operatorname{Comp}(\overline{u}, x, f)$ и $\operatorname{Dom}(f) = S(x) \ni x$ и $y \leftrightharpoons f(x)$

Ще докажем, че $`\chi(\overline{u}, x, y_1) \wedge \chi(\overline{u}, x, y_2) \Rightarrow y_1 = y_2`$ — единственост:

$\bullet$ ако $\neg \operatorname{Ord}(x) \rightarrow y_1 = \varnothing$ и $`y_2 = \varnothing \rightarrow y_1 = y_2`$

$\bullet$ ако $\operatorname{Ord}(x) \rightarrow \exists f(\operatorname{Comp}(\overline{u}, x, f) \wedge y_1 = f(x))$ и $\exists f(\operatorname{Comp}(\overline{u}, x, f) \wedge y_2 = f(x))$. Нека $`f_1:\operatorname{Comp}(\overline{u}, x, f_1) \wedge y_1 = f_1(x)`$ и $`f_2:\operatorname{Comp}(\overline{u}, x, f_2) \wedge y_2 = f_2(x)`$. От св. 2 $`\rightarrow f_1 = f_2`$ и $`y_1 = f_1(x) = f_2(x) = y_2 \rightarrow y_1 = y_2`$.

Нека $F$ е формула зададена с $\chi$ и $\alpha$ е ординал. Тогава $F(\alpha) = G(\overline{u}, F \upharpoonright \alpha)$.

**Доказателство.** Избираме $f:\operatorname{Comp}(\overline{u}, \alpha, f) \Rightarrow F(\alpha) = f(\alpha)$. Нека $`\beta < \alpha`$. Тогава $S(\beta) \leqslant \alpha$ и $\operatorname{Comp}(\overline{u}, \beta, f \upharpoonright S(\beta)) \rightarrow F(\beta) = (f \upharpoonright S(\beta))(\beta) = f(\beta) \rightarrow F \upharpoonright \alpha = f \upharpoonright \alpha$.

```math
F(\alpha) = f(\alpha) = G(\overline{u}, f \upharpoonright \alpha) = G(\overline{u}, F
\upharpoonright \alpha).
```

**Дефиниция.** $\operatorname{Suc}(\alpha) \leftrightharpoons \exists \beta(\alpha = S(\beta))$ — $\alpha$ е непосредствен наследник (има непосредствен предшественик).

**Дефиниция.** $\operatorname{Lim}(\alpha) \leftrightharpoons \alpha \neq 0 \wedge \neg \operatorname{Suc}(\alpha)$ — $\alpha$ е граничен ординал (няма непосредствен предшественик).

От горните дефиниции имаме: $\forall \alpha \operatorname{Ord}(\alpha) \Rightarrow \alpha = 0 \vee \operatorname{Suc}(\alpha) \vee \operatorname{Lim}(\alpha)$.

Трансфинитна индукция (III форма): Нека $\varphi(\overline{u}, x)$ е теоретико-множествено свойство и $\overline{u}$ са набор от параметри. Ако следните три условия се удовлетворяват:

- $\varphi(\overline{u}, 0)$
- $\forall \alpha(\varphi(\overline{u}, \alpha) \Rightarrow \varphi(\overline{u}, S(\alpha)))$
- $`\forall \alpha(\operatorname{Lim}(\alpha) \wedge (\forall \beta < \alpha) \varphi(\overline{u}, \beta) \Rightarrow \varphi(\overline{u}, \alpha))`$

Тогава $\forall \alpha \varphi(\overline{u}, \alpha)$.

**Задача.** Да се докаже, че е в сила III форма на трансфинитната индукция.

Трансфинитна рекурсия (II форма): Нека за някои параметри $\overline{u}$: $G_1(\overline{u}, x)$ и $G_2(\overline{u}, x)$ са формули и $A$ е множество. Тогава съществува единствена формулна операция $F$:

- $F(0) = A$
- $\forall \alpha(F(S(\alpha)) = G_1(\overline{u}, F(\alpha)))$
- $\forall \alpha(\operatorname{Lim}(\alpha) \Rightarrow F(\alpha) = G_2(\overline{u}, F \upharpoonright \alpha))$

**Теорема.** Нека $(A, \leqslant)$ е добре наредено множество. Тогава съществува единствени ординал $\alpha$ и изоморфизъм $f:\alpha \rightarrow A, (A \leqslant) \cong (\alpha, \leqslant_{\alpha})$.

---

[← Глава 12](12-ordinals.md) · [Съдържание](../README.md#съдържание) · [Глава 14 →](14-choice.md)
