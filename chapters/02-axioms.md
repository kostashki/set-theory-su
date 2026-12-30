# Глава 2. Аксиоматика на Цермело–Френкел

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

**Аксиома 0** (Аксиома за съществуване): Има поне едно множество.

```math
\exists x(x = x)
```

**Аксиома 1** (Аксиома за обема): Ако две множества имат едни и същи елементи, то те са равни.

```math
\forall A \forall B(\forall z(z \in A \Leftrightarrow z \in B) \Rightarrow A = B)
```

**Логически аксиоми**

1) $x = x$
2) $x = y \Rightarrow y = x$
3) $x = y \wedge y = z \Rightarrow x = z$
4) $((x = x') \wedge (x \in y)) \Rightarrow (x' \in y)$
5) $((x \in y) \wedge (y = y')) \Rightarrow (x \in y')$

Следва една по-специална аксиома, която всъщност е аксиомна схема съдържаща безброй много аксиоми в себе си:

**Аксиома 2** (Аксиомна схема за отделянето-ограничената абстракция):

Нека $`\varphi(x; u_1, u_2, \ldots, u_n) = \varphi(x; \overline{u}), (\overline{u} = (u_1, u_2, \ldots, u_n))`$ е теоретико-множествено свойство. Нека $A$ е множество. Тогава съществува множеството сред чиито елементи са точно онези елементи на $A$ за които е изпълнено $\varphi(x; \overline{u})$.

След като изложихме дефиницията на Аксиома 2 е редно да докажем следната:

**Теорема за единственост.** При фиксирани $A, \varphi$ и $\overline{u}$ има единствено множество $B$, такова че: $\forall z(z \in B \Leftrightarrow (z \in A \wedge \varphi(z; \overline{u})))$.

**Доказателство.** По условие имаме фиксирани: множеството $A$, теоретико-множествено свойство $\varphi(x; \overline{u})$ и фиксирани променливи $`\overline{u} = (u_1, u_2, \ldots, u_n)`$.

Нека $B_1$ и $B_2$ са множества, за които е изпълнено следното:

```math
(1) \forall z(z \in B_1 \Leftrightarrow (z \in A \wedge \varphi(z; \overline{u})))
```

```math
(2) \forall z(z \in B_2 \Leftrightarrow (z \in A \wedge \varphi(z; \overline{u})))
```

От (1) и (2) за произволно $z$ получаваме

```math
z \in B_1 \Leftrightarrow (z \in A \wedge \varphi(z; \overline{u}))
  \Leftrightarrow z \in B_2.
```

Следователно $`\forall z(z \in B_1 \Leftrightarrow z \in B_2)`$. По Аксиома 1 имаме $`B_1 = B_2`$.

Ще изложим един пример за дефиниране на теоретико-множествено свойство:

Нека дефинираме $\varphi(x, y) = \forall z(z \in x \Rightarrow z \in y)$.

С $P_{\varphi(x, y)}$ бележим свойството, което се определя от формулата $\varphi$.

Може да се въвежда съкратен запис на дадено свойство определено от дадена формула $\varphi$.

Пример при горната формула $\varphi(x, y) = \forall z(z \in x \Rightarrow z \in y)$ общоприето е в математиката $P_{\varphi(x, y)}$ да се бележи с $\subseteq$.

Ще разгледаме следното важно за Теория на Множествата:

**Твърдение** (за съществуване и единственост на празното множество): Съществува единствено множество, което не съдържа нито един елемент.

```math
\exists! A \forall x(x \notin A)
```

**Доказателство.** (Съществуване)

Съгласно Аксиома 0 има поне едно множество. Нека вземем едно такова множество $B$. Да разгледаме следното свойство $\varphi(x) = (x \neq x)$.

Съгласно Теоремата за единственост на Аксиома 2, следва че има единствено множество $A$, за което е изпълнено $\forall z(z \in A \Leftrightarrow (z \in B \wedge \varphi(x))) \equiv \forall z(z \in A \Leftrightarrow (z \in B \wedge x \neq x))$. Следователно имаме следната дефиниция за множеството $A$:

```math
A = \{x \mid x \in B \wedge x \neq x\}.
```

Ще докажем, че $\forall x(x \notin A)$.

Да допуснем противното, като предположим, че има някакво произволно избрано множество $x$, за което е изпълнено $x \in A$. От дефиницията на множеството $A$ имаме, че ако $x \in A$ следва $x \in B \wedge x \neq x$. Съгласно Логическата аксиома $1( x = x)$ получаваме противоречие, от което следва че $\forall x(x \notin A)$.

(Единственост)

Ще докажем следното твърдение с което ще покажем, че празното множество е единствено:

```math
\forall A_1 \forall A_2((\forall x(x \notin A_1) \wedge \forall x(x \notin A_2)) \Rightarrow
A_1 = A_2)
```

Нека вземем две произволни множества $A_1$ и $A_2$, за които е изпълнено:

1) $\forall x(x \notin A_1)$
2) $\forall x(x \notin A_2)$

За всяко $z$ от 1) и 2) следва, че и двете твърдения $z \in A_1$ и $z \in A_2$ са неверни. Следователно $`\forall z(z \in A_1 \Leftrightarrow z \in A_2)`$. По Аксиома 1 получаваме $`A_1 = A_2`$.

Следователно $\exists! A \forall x(x \notin A)$ и обикновено бележим $A = \varnothing$.

**Аксиома 3** (Аксиома за чифта): За всеки две множества $a$ и $b$ съществува множество $A$ измежду чиито елементи са $a$ и $b$.

```math
\forall a \forall b \exists A(a \in A \wedge b \in A)
```

**Теорема за съществуване и единственост на чифт.** Съществува единствено множество $A$ такова, че: $\forall x(x \in A \Leftrightarrow x = a \vee x = b)$.

**Доказателство.** (Съществуване)

От Аксиома 3 следва, че съществува множество $B$ за което $a \in B \wedge b \in B$.

Нека $\varphi(z, a, b) = ((z = a) \vee (z = b))$. От Аксиома 2 и Теоремата за единственост следва, че съществува множество $`C = \{u \mid u \in B \wedge \varphi(u, a, b)\}`$. Ще докажем, че:

```math
\forall x(x \in C \Leftrightarrow x = a \vee x = b).
```

Нека $x$ е произволно множество.

1. Нека $x \in C$ от дефиницията на $C$ следва, че $x \in B \wedge \varphi(x, a, b) \equiv x \in B \wedge (x = a \vee x = b)$ следователно имаме: $x \in C \Rightarrow (x = a \vee x = b)$.
2. Нека $\varphi(x, a, b) = (x = a \vee x = b)$.

**2.1)** Нека $x = a$ понеже $a \in B$ следва, че $x \in B \wedge \varphi(x, a, b)$ откъдето следва:

```math
(x = a \Rightarrow x \in C).
```

**2.2)** Нека $x = b$ понеже $b \in B$ следва, че $x \in B \wedge \varphi(x, a, b)$ откъдето следва:

```math
(x = b \Rightarrow x \in C).
```

```math
\begin{cases}
  2.1 \\
  2.2
\end{cases} \Rightarrow (x \in C \Leftrightarrow x = a \vee x = b).
```

От $`\begin{cases} 1. \\ 2. \end{cases}`$ и произволността на избора на $x$ следва $\forall x(x \in C \Leftrightarrow x = a \vee x = b)$.

Откъдето следва, че $`C = \{a, b\}`$, което наричаме чифт. Когато $a = b$, $`C = \{a\}`$ наричаме синглетон на $a$.

Пример за запис на синглетон в Теория на Множествата:

```math
\exists a(x = \{a\}) \equiv \exists a \exists A(\forall z(z \in A \Leftrightarrow z = a) \wedge
x = A) \equiv \exists a \forall z(z \in x \Leftrightarrow z = a).
```

```math
\varnothing, \{\varnothing\}, \{\{\varnothing\}\}, \{\{\{\varnothing\}\}\}, \ldots
```

**Твърдение.** $`\varnothing \neq \{\varnothing\}`$.

**Доказателство.** Синглетонът $`\{\varnothing\}`$ има един елемент, а именно $\varnothing$. Празното множество няма елементи, така че двете множества са различни.

Цермело представя естествените числа чрез последователно образуване на синглетони. Полагаме $0 = \varnothing$ и $`n = \{n-1\}`$ при $n \geq 1$. Така получаваме

```math
1 = \{0\} = \{\varnothing\}, \qquad
2 = \{1\} = \{\{\varnothing\}\}, \qquad
3 = \{2\} = \{\{\{\varnothing\}\}\}, \quad \ldots
```

Има и друг начин за представяне на естествени числа, който е бил предложен от фон Нойман.

$`0 = \varnothing, 1 = \{0\} = \{\varnothing\}, 2 = \{0,1\} = \{\varnothing, \{\varnothing\}\}, \ldots`$ по-нататък не можем да продължим понеже сме въвели множество което е чифт, затова ще бъде изложена следната:

**Аксиома 4** (Аксиома за обединението): За всяко множество $A$ съществува множество $B$, такова че всички елементи на елементите на $A$ са елементи на $B$.

```math
\forall A \exists B(\forall x \forall y(x \in y \wedge y \in A \Rightarrow x \in B)).
```

Както се вижда и от предните аксиоми, за всяка аксиома чрез която се образува ново множество доказахме неговата единственост и за тази аксиома традицията няма да бъде развалена.

**Теорема за единственост.** За всяко множество $A$ съществува единствено множество $B$, чиито елементи са точно елементите на множествата от $A$.

```math
\forall A \exists! B(\forall x(x \in B \Leftrightarrow \exists y(x \in y \wedge y \in A))).
```

**Доказателство.** Множеството $A$ е фиксирано и целта ни е да докажем, че при него се получава единствено множество $B$ с гореспоменатите свойства.

От Аксиома 4 получаваме множество, съдържащо всички елементи на множествата от $A$. Чрез Аксиома 2 отделяме от него точно търсените елементи и получаваме $`B \leftrightharpoons \{x \mid \exists y(x \in y \wedge y \in A)\}`$.

Нека допуснем, че за множествата $B_1$ и $B_2$, които са произволно избрани е изпълнено:

```math
(i)B_1 = \{x \mid \exists y(x \in y \wedge y \in A)\}.
```

```math
(ii)B_2 = \{x \mid \exists y(x \in y \wedge y \in A)\}.
```

Ще покажем, че $`B_1 = B_2`$.

1) Нека $x$ е произволно множество, за което имаме $x \in B_1$. От $(i)$ следва, че $\exists y(x \in y \wedge y \in A)$, нека $y_0$ е едно такова значи: $`x \in y_0 \wedge y_0 \in A`$ да но от $(ii)$ следва, че $x \in B_2$ следователно: $`x \in B_1 \Rightarrow x \in B_2`$.
2) В обратната посока е аналогично.

От $`\begin{cases} 1) \\ 2) \end{cases} \Rightarrow B_1 = B_2`$. С което твърдението е доказано.

Множеството $B$ означаваме с $\cup A$.

Вече може да дефинираме естествено число 3 според дефиницията на фон Нойман. Нека $`A = \{\{0\}, \{1,2\}\}`$ тогава според Аксиома 4 и Теоремата за единственост следва, че съществува множество $`B = \cup A = \cup \{\{0\}, \{1,2\}\} = \{0,1,2\} = \{\varnothing, \{\varnothing\}, \{\varnothing, \{\varnothing\}\}\} = 3`$.

**Задача.** Да се докаже, че празното множество е подмножество на всяко множество.

**Доказателство.** Трябва да покажем, че $\forall z(\varnothing \subseteq z)$ което е еквивалентно на $\forall z(\forall x(x \in \varnothing \Rightarrow x \in z))$.

Да допуснем, че за някое $z$ имаме $\varnothing \nsubseteq z$. Тогава съществува $x_0$, за което $`x_0 \in \varnothing \wedge x_0 \notin z`$. Това противоречи на определението за празно множество. Следователно $\forall z(\varnothing \subseteq z)$.

Ще разгледаме следната дефиниция на обединение на две множества.

**Дефиниция.** $`A \cup B \leftrightharpoons \cup \{A, B\}`$.

Израза от дефиницията е еквивалентен на следния:

```math
\forall x(x \in \cup \{A, B\} \Leftrightarrow x \in A \vee x \in B).
```

Свойства на обединението:

1) $\varnothing \cup A = A$
2) $A \cup A = A$ (идемпотентност на обединението)
3) $A \cup B = B \cup A$ (комутативност на обединението)
4) $A \cup (B \cup C) = (A \cup B) \cup C$ (асоциативност на обединението)
5) $`((A \subseteq A_1) \wedge (B \subseteq B_1) \Rightarrow (A \cup B) \subseteq (A_1 \cup B_1))`$ (монотонност на обединението по отношение на включване).
6) $\forall x(x \in A \Rightarrow \exists y(y \in B \wedge x \subseteq y)) \Rightarrow (\cup A \subseteq \cup B)$

Ще докажем свойство 6:

Вижда се, че $(\cup A \subseteq \cup B) \equiv \forall x(\exists y(y \in A \wedge x \in y) \Rightarrow \exists z(z \in B \wedge x \in z))$.

Нека си изберем произволно множество $x$. Нека $\exists y(y \in A \wedge x \in y)$. Ще докажем, че $\exists z(z \in B \wedge x \in z)$. Нека фиксираме едно $`y_0:y_0 \in A \wedge x \in y_0`$ от лявата част на свойство 6 следва, че щом има $`y_0 \in A \Rightarrow \exists t(t \in B \wedge y_0 \subseteq t)`$. Нека си фиксираме едно $`t_0:((t_0 \in B) \wedge (y_0 \subseteq t_0))`$. От $`(x \in y_0) \wedge (y_0 \subseteq t_0)`$ следва $x \in t_0$. Следователно имаме за $`t_0:t_0 \in B \wedge x \in t_0`$ откъдето следва, че $\exists z(z \in B \wedge x \in z)$ в случая $z = t_0$. Следователно $\forall x(\exists y(y \in A \wedge x \in y) \Rightarrow \exists z(z \in B \wedge x \in z))$ е вярно значи и $\cup A \subseteq \cup B$ е вярно.

**Задача.** Да се докажат свойствата от $1$ до $5$.

**Дефиниция** (сечение): $`A \cap B \leftrightharpoons \cap \{A, B\} \equiv \forall x(x \in A \cap B \Leftrightarrow x \in A \wedge x \in B)`$.

Чрез Аксиома 2 може да дефинираме множеството $`C = \cap \{A, B\}`$.

$\forall x(x \in C \Leftrightarrow x \in A \wedge \varphi(x, B))$ където $\varphi(x, B) = (x \in B)$.

**Дефиниция** (разлика): $A \setminus B \leftrightharpoons \forall x(x \in A \setminus B \Leftrightarrow x \in A \wedge x \notin B)$.

Нека да дефинираме следното множество: $\cap \varnothing \leftrightharpoons \varnothing$.

Ще разгледаме следното:

**Твърдение.** Не съществува множество на всички множества.

```math
\neg \exists B(\forall x(x \in B))
```

**Доказателство.** В това доказателство ще сведем нещата до конструкция повтаряща Ръселовия парадокс.

Да допуснем, че $\exists B(\forall x(x \in B))$. Нека разгледаме едно конкретно множество $B_0$ за което е изпълнено $\forall x(x \in B_0)$.

```math
R = \{x \mid x \in B_0 \wedge x \notin x\}.
```

Понеже $B_0$ съдържа всички множества, имаме $R \in B_0$. От определението на $R$ при $x = R$ следва

```math
R \in R \Leftrightarrow (R \in B_0 \wedge R \notin R)
\Leftrightarrow R \notin R.
```

И в двата случая получаваме противоречие. Следователно не съществува множество на всички множества.

**Аксиома 5** (Аксиома за степенното множество): За всяко множество $A$ съществува множество $B$ сред чиито елементи са всички подмножества на $A$.

```math
\forall A \exists B(\forall x(x \subseteq A \Rightarrow x \in B))
```

**Теорема за единственост на степенното множество.**

```math
\forall A \exists! B(\forall x(x \in B \Leftrightarrow x \subseteq A)).
```

Доказателството е аналогично на доказателствата на предните теореми за единственост.

Ще бележим степенното множество по следния начин: $`\mathcal{P}(A) \leftrightharpoons \{x \mid x \subseteq A\}`$.

Свойства на степенното множество:

1) Понеже $A$ е множество следва, че $\varnothing \subseteq A$ откъдето следва $\varnothing \in \mathcal{P}(A)$.
2) Също имаме, че $\forall A(A \subseteq A)$ следователно $A \in \mathcal{P}(A)$.
3) $(A \subseteq B) \Rightarrow (\mathcal{P}(A) \subseteq \mathcal{P}(B))$
4) $\forall A(\cap \mathcal{P}(A) = \varnothing)$
5) $\forall A(\cup \mathcal{P}(A) = A)$

**Задача.** Да се докажат горните свойства.

**Дефиниция.** Казваме, че $z$ е транзитивно множество, ако $z \subseteq \mathcal{P}(z)$.

Аналогични дефиниции са:

```math
\forall y(y \in z \Rightarrow y \subseteq z) \equiv \forall y(y \in z \Rightarrow \forall x(x
\in y \Rightarrow x \in z))
```

```math
\forall x \forall y(x \in y \wedge y \in z \Rightarrow x \in z)
```

Втората аналогична форма на дефиницията показва най-явно от къде произлиза термина „транзитивно множество“.

Бележим транзитивните множества по следния начин: $\operatorname{Trans}(x):\forall z(z \in x \Rightarrow z \subseteq x)$.

Свойства на транзитивните множества:

**1)** $\operatorname{Trans}(x) \Rightarrow \operatorname{Trans}(\cup x)$

**Доказателство.** Нека $x$ е транзитивно множество и $y \in \cup x$ е произволно избрано, следователно $\exists z(y \in z \wedge z \in x)$. Значи $z \in x$ и $\operatorname{Trans}(x)$ следва, че $z \subseteq x$. Понеже $y \in z$ и $\operatorname{Trans}(x)$ следва, че $y \in x$. Тогава при обединение на елементите от $x$, множеството $y$ ще стане подмножество следователно $y \subseteq \cup x$, с което доказахме, че за произволно $(y \in \cup x \Rightarrow y \subseteq \cup x) \Rightarrow \operatorname{Trans}(\cup x)$.

**2)** $\operatorname{Trans}(x) \Rightarrow \operatorname{Trans}(\cap x)$

**Доказателство.**

Случай 1: $x = \varnothing$, вижда се че свойството е изпълнено.

Случай 2: $x \neq \varnothing$ и $\operatorname{Trans}(x)$.

Нека изберем произволно $y \in \cap x \leftrightarrow \forall z(z \in x \wedge y \in z)$. От $z \in x \wedge \operatorname{Trans}(x) \rightarrow z \subseteq x$

От $y \in z \wedge z \subseteq x \rightarrow \forall z(z \in x \wedge y \in z \wedge y \in x) \rightarrow y \subseteq \cap x \rightarrow (\operatorname{Trans}(x) \Rightarrow \operatorname{Trans}(\cap x))$.

**3)** $\forall y(y \in x \Rightarrow \operatorname{Trans}(y)) \Rightarrow \operatorname{Trans}(\cap x)$.

**Доказателство.**

Случай 1: $x = \varnothing \rightarrow \operatorname{Trans}(\cap x)$.

Случай 2: $x \neq \varnothing$

Нека $`y_0 \in x \Rightarrow \operatorname{Trans}(y_0)`$ и $z \in \cap x \rightarrow \forall y(y \in x \wedge z \in y)$ следователно $`z \in y_0 \wedge \operatorname{Trans}(y_0) \rightarrow z \subseteq y_0`$ имаме също $z \in \cap x \wedge (\forall y(y \in x \wedge z \subseteq y)) \rightarrow z \subseteq \cap x$.

**Дефиниция.** $`S(x) \leftrightharpoons x \cup \{x\}`$.

**Твърдение.** Ако $x$ е транзитивно множество то $S(x)$ също е транзитивно множество.

**Доказателство.** Ще разгледаме два случая, при които $y \in S(x)$

1) $y \in x \wedge \operatorname{Trans}(x) \rightarrow y \subseteq x$ следователно $`y \subseteq x \cup \{x\} = S(x)`$.
2) Ако $`y \in \{x\}`$, то $y = x$ и следователно $`y = x \subseteq x \cup \{x\} = S(x)`$.

От $`\begin{cases} 1) \\ 2) \end{cases} \rightarrow (\operatorname{Trans}(x) \Rightarrow \operatorname{Trans}(S(x)))`$.

---

[← Глава 1](01-russell.md) · [Съдържание](../README.md#съдържание) · [Глава 3 →](03-relations.md)
