# Глава 12. Ординални числа, основни свойства и трансфинитна индукция

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 12.1 Ординални числа

Нека $x$ е множество дефинираме $(x, \varepsilon_x)$ като наредено спрямо следната наредба, $`\varepsilon_x \leftrightharpoons \{(y, z) \mid (y \in x \wedge z \in x) \wedge y \in z\}`$.

**Дефиниция** (епсилонова добра наредба).

```math
\begin{aligned}
  \operatorname{EWO}(x) \leftrightharpoons{}&
    \forall y \forall z(y \in x \wedge z \in x
      \Rightarrow y \in z \vee y = z \vee z \in y) \\
    &\wedge \forall u(u \neq \varnothing \wedge u \subseteq x
      \Rightarrow \exists y(y \in u \wedge y \cap u = \varnothing)).
\end{aligned}
```

**Дефиниция.** Казваме, че $x$ е ординално число ($\operatorname{Ord}(x)$) ако са в сила следните свойства $\operatorname{Trans}(x) \wedge \operatorname{EWO}(x)$.

## 12.2 Основни свойства

Свойства на ординалните числа:

$\alpha$ и $\beta$ са ординални числа, а $x$ и $y$ са множества.

```math
(\#) \alpha < \beta \leftrightharpoons \alpha \in \beta; \alpha \leqslant \beta
\leftrightharpoons \alpha < \beta \vee \alpha = \beta
```

1. $\alpha \notin \alpha; (\forall x) \neg (x \in \alpha \wedge \alpha \in x); (\forall x \in \alpha)(\forall y \in \alpha) \neg (x \in y \wedge y \in x)$
2. $`\alpha < \beta \wedge \beta < \gamma \Rightarrow \alpha < \gamma`$
3. $`\neg (\alpha < \alpha); \alpha < \beta \Rightarrow \neg (\beta < \alpha)`$
4. $`\operatorname{Ord}(S(\alpha)); \alpha < S(\alpha); \neg \exists \beta(\alpha < \beta \wedge \beta < S(\alpha))`$
5. $x \in \alpha \Rightarrow \operatorname{Ord}(x)$
6. $x \subseteq \alpha \wedge \operatorname{Trans}(x) \Rightarrow x = \alpha \vee x \in \alpha$
7. $\alpha \leqslant \beta \Longleftrightarrow \alpha \subseteq \beta$
8. $`\alpha < \beta \vee \alpha = \beta \vee \beta < \alpha`$
9. $`\alpha < \beta \Longleftrightarrow S(\alpha) \leqslant \beta`$
10. $(\forall y \in x) \operatorname{Ord}(y) \Rightarrow \operatorname{EWO}(x) \wedge \operatorname{Ord}(\cup x)$
11. $(\forall y \in x) \operatorname{Ord}(y) \Rightarrow$ „$(x, \varepsilon_x)$ е добре наредено множество“
12. $(\forall y \in x) \operatorname{Ord}(y) \Rightarrow (\cup x \leqslant \beta \Longleftrightarrow (\forall \alpha \in x)(\alpha \leqslant \beta))$

**Доказателство.**

**1)**

**1.1)** $\alpha \notin \alpha$

Да допуснем, че $\alpha \in \alpha$. Тогава $`\{\alpha\} \subseteq \alpha`$ и $`\{\alpha\} \neq \varnothing`$. Тогава $`\exists y(y \in \{\alpha\} \wedge y \cap \{\alpha\} = \varnothing)`$. Нека разгледаме едно такова $`y \in \{\alpha\} : y \cap \{\alpha\} = \varnothing`$. От $`y \in \{\alpha\} \Rightarrow y = \alpha`$ следователно $\alpha \in y$ и $`\alpha \in \{\alpha\}`$ откъдето следва $`\alpha \in y \cap \{\alpha\}`$, което е в противоречие с $`y \cap \{\alpha\} = \varnothing`$.

**1.2)** $(\forall x) \neg (x \in \alpha \wedge \alpha \in x)$

Нека $\operatorname{Ord}(\alpha)$ и $x \in \alpha$. Да допуснем, че $\alpha \in x$. $\alpha \in x$, $x \in \alpha$ и $\operatorname{Ord}(\alpha) \rightarrow \operatorname{Trans}(\alpha) \rightarrow$ $\alpha \in \alpha$, което е противоречие.

**1.3)** $(\forall x \in \alpha)(\forall y \in \alpha) \neg (x \in y \wedge y \in x)$

Нека $x \in \alpha, y \in \alpha$ тогава $`\{x, y\} \subseteq \alpha, \{x, y\} \neq \varnothing`$. Тогава $`\exists z(z \in \{x, y\} \wedge z \cap \{x, y\} = \varnothing)`$.

Нека $z$ е такова, че $`z \in \{x, y\}, z \cap \{x, y\} = \varnothing`$.

$\bullet z = x$ тогава $`x \cap \{x, y\} = \varnothing \rightarrow y \notin x`$

$\bullet z = y$ тогава $`y \cap \{x, y\} = \varnothing \rightarrow x \notin y`$

**2)** се доказва чрез свойствата 1

**3)**

**3.1)** $`\neg (\alpha < \alpha)`$ следва от $\alpha \notin \alpha$ (св. 1.1)

**3.2)** $`\alpha < \beta \Rightarrow \neg (\beta < \alpha)`$ от св. 1

**4)**

**4.1)** $\operatorname{Ord}(S(\alpha))$

Нека $\operatorname{Ord}(\alpha)$ и $`S(\alpha) = \alpha \cup \{\alpha\}`$ и $\operatorname{Trans}(\alpha) \rightarrow \operatorname{Trans}(S(\alpha))$ (доказано в темата за транзитивни множества). Нека $x, y \in S(\alpha)$ са произволно избрани. Трябва да проверим $x \in y \vee x = y \vee y \in x$? От $x, y \in S(\alpha)$ следват 4 случая:

$`\bullet x, y \in \{\alpha\} \rightarrow x = y = \alpha`$

$\bullet x \in \alpha, y \in \alpha$. В този случай твърдението вярно защото $\operatorname{Ord}(\alpha)$

$`\bullet x \in \alpha, y \in \{\alpha\} \rightarrow y = \alpha \rightarrow x \in y`$

$`\bullet y \in \alpha, x \in \{\alpha\} \rightarrow x = \alpha \rightarrow y \in x`$

Нека $u \neq \varnothing: u \subseteq S(\alpha)$ е произволно избрано. Нека $`u' = u \setminus \{\alpha\}`$.

$\bullet u' = \varnothing$. Тогава $`u = \{\alpha\}, \alpha \in u`$ и $`\alpha \cap u = \alpha \cap \{\alpha\} = \varnothing`$, защото $\alpha \notin \alpha$.

$\bullet u' \neq \varnothing$. Тогава $u' \subseteq \alpha$ и имаме, че $\operatorname{Ord}(\alpha)$. Нека $y \in u'$ и $y \cap u' = \varnothing$. От $y \in u'$

$\rightarrow y \in u$. Ще докажем, че $y \cap u = \varnothing$. $`y \cap u \subseteq y \cap (u' \cup \{\alpha\}) = (y \cap u') \cup (y \cap \{\alpha\}) =`$ $`= y \cap \{\alpha\} = \varnothing \rightarrow y \cap u \subseteq \varnothing \rightarrow y \cap u = \varnothing`$. От $y \in u', u' \subseteq u \rightarrow y \in u$.

**4.2)** $`\alpha < S(\alpha)`$

Нека $\operatorname{Ord}(\alpha)$. От св. 4.1 имаме, че $\operatorname{Ord}(S(\alpha))$ и $\alpha \in S(\alpha)$ от дефиницията $`(\#) \rightarrow \alpha < S(\alpha)`$.

**4.3)** $`\neg \exists \beta(\alpha < \beta \wedge \beta < S(\alpha))`$

Да допуснем противното, че $`\exists \beta(\alpha < \beta \wedge \beta < S(\alpha)) \rightarrow \alpha \in \beta \wedge \beta \in S(\alpha)`$.

$`S(\alpha) = \alpha \cup \{\alpha\} \rightarrow \beta \in \alpha`$, което противоречи на $\alpha \in \beta$ или $\beta = \alpha$, което противоречи на $\alpha \in \beta$.

**5)** $x \in \alpha \Rightarrow \operatorname{Ord}(x)$

Нека $x \in \alpha$. Трябва да покажем, че $\operatorname{Trans}(x)$. Нека $z \in y$ и $y \in x$ са произволно избрани и трябва да докажем, че $z \in x$. Имаме, че $x \in \alpha$ и $\operatorname{Trans}(\alpha) \rightarrow x \subseteq \alpha \rightarrow$ $y \in \alpha \rightarrow y \subseteq \alpha \rightarrow z \in \alpha \rightarrow x, y, z \in \alpha$. Следователно имаме $x \in z \vee x = z \vee z \in x$.

- $x = z$ тогава имаме $x \in y \wedge y \in x$ и $x, y \in \alpha$ което е противоречие със св. 1.
- $x \in z$ тогава $`\varnothing \neq \{x, y, z\} \subseteq \alpha \rightarrow \exists v(v \in \{x, y, z\} \wedge v \cap \{x, y, z\} = \varnothing)`$.

$\bullet v = x$ имаме $y \in x = v$ и $`y \in \{x, y, z\} \rightarrow y \in v \cap \{x, y, z\} = \varnothing`$ — абсурд

$\bullet v = y$ имаме $z \in y = v$ и $`z \in \{x, y, z\} \rightarrow z \in v \cap \{x, y, z\} = \varnothing`$ — абсурд

$\bullet v = z$ имаме $x \in z = v$ и $`x \in \{x, y, z\} \rightarrow x \in v \cap \{x, y, z\} = \varnothing`$ — абсурд $\rightarrow z \in x \rightarrow \operatorname{Trans}(x)$.

Нека $y, z \in x$ трябва да покажем, че $y \in z \vee y = z \vee z \in y$? Имаме $x \in \alpha \rightarrow x \subseteq \alpha$ и $y, z \in x \rightarrow y, z \in \alpha \rightarrow y \in z \vee y = z \vee z \in y$.

Нека $u \neq \varnothing: u \subseteq x$ е произволно избрано. Трябва да покажем, че $\exists y(y \in u \wedge y \cap u = \varnothing)$. От $x \in \alpha \rightarrow x \subseteq \alpha$ и $u \subseteq x \rightarrow u \subseteq \alpha \rightarrow$ твърдението е изпълнено.

**6)** $x \subseteq \alpha \wedge \operatorname{Trans}(x) \Rightarrow x \in \alpha \vee x = \alpha$

Нека $u = \alpha \setminus x$.

$\bullet u = \varnothing$ тогава $x = \alpha$

$\bullet u \neq \varnothing$ и $u \subseteq \alpha$. Тогава вземаме $y: y \in u$ и $y \cap u = \varnothing$. Твърдим, че $x = y$.

(1) $z \in x \rightarrow z \in \alpha$ и $y \in \alpha \rightarrow y \in z \vee y = z \vee z \in y$

$\bullet y = z \rightarrow y \in x \rightarrow y \notin u$ — противоречие

$\bullet y \in z$ и $z \in x, \operatorname{Trans}(x) \rightarrow y \in x \Rightarrow y \notin u$ — абсурд $\rightarrow z \in y \rightarrow x \subseteq y$

(2) $z \in y, y \in \alpha \rightarrow z \in \alpha$. Допускаме, че $z \notin x$. Тогава $z \in u$ (от $z \in \alpha$ и $z \notin x$)

$\rightarrow z \in y \cap u = \varnothing$ — абсурд $\rightarrow z \in x \rightarrow y \subseteq x \rightarrow y = x$.

От $x = y, y \in u, u \subseteq \alpha \rightarrow x \in \alpha$.

**7)** $\alpha \leqslant \beta \Longleftrightarrow \alpha \subseteq \beta$

($\Rightarrow$) Нека $\alpha \leqslant \beta$. От $`(\#)`$ имаме $`\alpha < \beta \vee \alpha = \beta \longleftrightarrow \alpha \in \beta \vee \alpha = \beta`$. От $\alpha \in \beta \rightarrow \alpha \subset \beta$ и от $\alpha = \beta \rightarrow \alpha \subseteq \beta$.

($\Leftarrow$) Нека $\alpha \subseteq \beta$ и от $`\operatorname{Trans}(\beta) \rightarrow \alpha \in \beta \vee \alpha = \beta \rightarrow \alpha < \beta \vee \alpha = \beta \rightarrow \alpha \leqslant \beta`$.

**8)** $`\alpha < \beta \vee \alpha = \beta \vee \beta < \alpha`$

Нека $\operatorname{Ord}(\alpha)$ и $\operatorname{Ord}(\beta)$ и $x = \alpha \cap \beta$. От $`\begin{cases} \operatorname{Trans}(x) \\ x \subseteq \alpha \end{cases} \rightarrow x = \alpha \vee x \in \alpha`$ и $`\begin{cases} \operatorname{Trans}(x) \\ x \subseteq \beta \end{cases} \rightarrow`$

```math
x = \beta \vee x \in \beta.
```

- $x = \alpha$ и $x = \beta \rightarrow$ $\alpha = \beta$
- $x = \alpha$ и $`x \in \beta \rightarrow \alpha \in \beta \rightarrow \alpha < \beta`$
- $x \in \alpha$ и $`x = \beta \rightarrow \beta \in \alpha \rightarrow \beta < \alpha`$
- $x \in \alpha$ и $x \in \beta \rightarrow x \in \alpha \cap \beta \rightarrow x \notin x$ и $\operatorname{Ord}(x)$ — абсурд.

**9)** $`\alpha < \beta \Longleftrightarrow S(\alpha) \leqslant \beta`$

($\Rightarrow$) Нека $`\alpha < \beta \rightarrow \alpha \in \beta`$. Имаме $`S(\alpha) = \alpha \cup \{\alpha\}`$.

```math
x \in S(\alpha)
```

е произволно избрано $`\rightarrow \begin{cases} x \in \alpha \rightarrow x \in \beta \\ x = \alpha \rightarrow x \in \beta \end{cases} \rightarrow S(\alpha) \subseteq \beta \rightarrow S(\alpha) \leqslant \beta`$.

($\Leftarrow$) Нека $S(\alpha) \leqslant \beta \rightarrow S(\alpha) \subseteq \beta$ т.е. $`\alpha \cup \{\alpha\} \subseteq \beta`$. Имаме $`\alpha \in \alpha \cup \{\alpha\} \rightarrow \alpha \in \beta \rightarrow`$ $`\alpha < \beta`$.

**10)** $(\forall y \in x) \operatorname{Ord}(y) \Rightarrow \operatorname{EWO}(x) \wedge \operatorname{Ord}(\cup x)$

Нека $(\forall y \in x) \operatorname{Ord}(y)$.

$\operatorname{EWO}(x)$: Нека $y', y'' \in x$ произволно избрани. Тогава $\operatorname{Ord}(y')$ и $\operatorname{Ord}(y'') \rightarrow$

```math
y' < y'' \vee y' = y'' \vee y'' < y' \longleftrightarrow y' \in y'' \vee y' = y'' \vee y'' \in
y'.
```

Нека $u \neq \varnothing:u \subseteq x$ произволно избрано. Избираме произволно $\alpha \in u$. Нека $u' = \alpha \cap u$:

$\bullet u' = \varnothing$ тогава $\alpha \in u$ и $\alpha \cap u = \varnothing$

$\bullet u' \neq \varnothing \rightarrow u' \subseteq \alpha$. Избираме $y \in u' \wedge y \cap u' = \varnothing$. Имаме $y \in u', u' \subset u \rightarrow y \in u$.

Твърдим, че $y \cap u = \varnothing$. Да допуснем, че $y \cap u \neq \varnothing$. Нека $z \in y \cap u \rightarrow z \in u \subseteq x \rightarrow$ $z \in x \rightarrow \operatorname{Ord}(z)$ или $`z \in y \rightarrow z \in u' \rightarrow z \in u \rightarrow z \notin \alpha \rightarrow \neg (z < \alpha) \rightarrow z = \alpha \vee \alpha < z \rightarrow`$

```math
z = \alpha \vee \alpha \in z.
```

$\bullet z = \alpha \rightarrow \alpha \in y \cap u$ и $y \in u' = u \cap \alpha \rightarrow y \in \alpha$ — абсурд

$\bullet \alpha \in z \rightarrow \alpha \in y$ (защото $z \in y \cap u$) $\rightarrow \alpha \in y$ и $y \in u' = u \cap \alpha \rightarrow y \in \alpha \rightarrow$ противоречие със св. 1

```math
\operatorname{Ord}(\cup x) :
```

$(\forall y \in x) \operatorname{Trans}(y) \Rightarrow \operatorname{Trans}(\cup x)$: Нека $`z_1 \in z_2, z_2 \in \cup x`$ са произволно избрани.

Избираме $y \in x: z_2 \in y \rightarrow$ $`\operatorname{Ord}(y) \rightarrow \operatorname{Trans}(y) \rightarrow z_1 \in y \rightarrow z_1 \in \cup x`$.

$\operatorname{EWO}(\cup x)$: Нека $`Z = \{z \mid z \in y \wedge y \in x\} = \cup x`$. Имаме $(\forall z \in Z) \operatorname{Ord}(z) \rightarrow (\forall z \in Z) \operatorname{EWO}(z) \rightarrow \operatorname{EWO}(\cup x)$.

$\rightarrow \operatorname{Ord}(\cup x)$.

**11)** $(\forall y \in x) \operatorname{Ord}(y) \Rightarrow$ „$(x, \varepsilon_x)$ е добре наредено множество“

Иррефлексивността на $\varepsilon_x$ следва от св. 1.1, асиметричността от св. 1.2 и транзитивността от св. 2 $\rightarrow \varepsilon_x$ е строга наредба.

Нека $u \neq \varnothing: u \subseteq x$ е произволно избрано. Тогава $u$ има най-малък елемент относно $\varepsilon_x$. Има $y: y \in u, y \cap u = \varnothing$. Твърдим, че $(\forall z \in u)(y \varepsilon_x z \vee y = z)$. Имаме $`z \in u \rightarrow \operatorname{Ord}(z), \operatorname{Ord}(y) \rightarrow z < y \vee z = y \vee y < z \rightarrow z \varepsilon_x y \vee z = y \vee y \varepsilon_x z`$, където $z \varepsilon_x y$ е невъзможно.

**Твърдение.** Нека $x$ е множество от ординали. Тогава съществува ординал $\beta$ такъв, че $`(\forall \alpha \in x)(\alpha < \beta)`$ и в частност $\beta \notin x$: $\beta = S(\cup x)$.

## 12.3 Трансфинитна индукция

I форма: Нека $\varphi(\overline{u}, \alpha)$ е теоретико-множествено свойство и $\operatorname{Ord}(\alpha), \operatorname{Ord}(\beta)$.

Тогава $`\exists \alpha \varphi(\overline{u}, \alpha) \Rightarrow \exists \alpha'(\varphi(\overline{u}, \alpha') \wedge \forall \beta(\beta < \alpha'\Rightarrow \neg \varphi(\overline{u}, \beta)))`$.

Единственото $\alpha'$: $`\varphi(\overline{u}, \alpha') \wedge \forall \beta(\beta < \alpha'\Rightarrow \neg \varphi(\overline{u}, \beta))`$ ще означаваме с

```math
\mu \alpha [\varphi(\overline{u}, \alpha)].
```

**Доказателство.** Нека $\exists \alpha \varphi(\overline{u}, \alpha)$ и фиксираме $\overline{u}$. Избираме $`\alpha_0:\varphi(\overline{u}, \alpha_0)`$.

Нека $`A = \{\alpha \mid \alpha < S(\alpha_0) \wedge \varphi(\overline{u}, \alpha)\}`$. Имаме $\alpha_0 \in A \rightarrow A \neq \varnothing$ (непразно множество от ординали). Нека $`(A, < _A), < _A \leftrightharpoons \{(\gamma_1, \gamma_2) \mid \gamma_1 \in A \wedge \gamma_2 \in A \wedge \gamma_1 < \gamma_2\}`$, $\alpha'$ е най-малкия елемент на $A$ съгласно св. 11 и $`\alpha' < S(\alpha_0), \varphi(\overline{u}, \alpha')`$. Нека $`\beta < \alpha'`$. Тогава $`\beta < S(\alpha_0)`$. Ако $\varphi(\overline{u}, \beta) \rightarrow \beta \in A \rightarrow \alpha' \leqslant \beta$ — абсурд $\rightarrow \neg \varphi(\overline{u}, \beta)$.

II форма: $`\forall \alpha'((\forall \beta < \alpha') \psi(\overline{u}, \beta) \Rightarrow \psi(\overline{u}, \alpha')) \Rightarrow \forall \alpha \psi(\overline{u}, \alpha)`$.

**Доказателство.** Прилагаме правилото от Математическата Логика за Контрапозиция ($(A \Rightarrow B) \Longleftrightarrow (\neg B \Rightarrow \neg A)$).

---

[← Глава 11](11-lattices.md) · [Съдържание](../README.md#съдържание) · [Глава 13 →](13-recursion.md)
