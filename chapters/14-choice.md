# Глава 14. Равномощност и операции с ординални числа. Аксиоми за безкрайността и за избора

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

## 14.1 Равномощност на ординали

За всеки ординал $\alpha$ съществува ли ординал $\beta$, за който $`\overline{\overline{\alpha}} < \overline{\overline{\beta}}`$? Ординалите с различни мощности могат да служат като представители на мощностите на добре наредимите множества.

**Твърдение.** За всяко множество $A$ съществува ординал $\alpha$, за който няма инекция от $\alpha$ в $A$.

```math
\forall A \exists \alpha \neg \exists f
(f \colon \alpha \rightarrow A \wedge f \text{ е инекция}).
```

**Доказателство.** Нека $A$ е произволно множество и $f:\alpha \rightarrow A, f$ е инекция.

Тогава $f:\alpha \rightarrow f[\alpha]$ е биекция, следователно едно такова ординално число $\alpha$ поражда добра наредба в подмножество на $A$.

Нека $`B = \{\alpha \mid \exists R(R \in \mathcal{P}(A \times A) \wedge (\alpha, \leqslant) \cong (\operatorname{Dom}(R), R))\}`$ и $`\mathcal{X} = \{R \mid R \in \mathcal{P}(A \times A) \wedge (\operatorname{Dom}(R), R)`$ е добре наредено множество $`\}`$.

Полагаме

```math
G(x) =
\begin{cases}
  \mu\alpha [(\alpha, \leqslant) \cong (\operatorname{Dom}(x), x)],
    & \text{при условие (1),} \\
  0, & \text{иначе.}
\end{cases}
```

Условие (1) е $\operatorname{Rel}(x)$, $(\operatorname{Dom}(x), x)$ да е добре наредено множество и да е изпълнено $\exists \alpha ((\alpha, \leqslant) \cong (\operatorname{Dom}(x), x))$.

Имаме $\forall x \operatorname{Ord}(G(x))$ и получаваме $(\forall x \in \mathcal{X})G(x) = \mu \alpha [(\alpha, \leqslant) \cong (\operatorname{Dom}(x), x)]$, то $\operatorname{Range}(G \upharpoonright \mathcal{X})$ е множество от ординали. Тогава съществува ординал $\alpha_0$:

$\alpha_0 \notin \operatorname{Range}(G \upharpoonright \mathcal{X})$. Ще покажем, че не съществува инекция $f, f:\alpha_0 \rightarrow A$.

Ако има такава инекция, то $`f[\alpha_0] \subseteq A, (f[\alpha_0], R) \cong (\alpha, \leqslant)`$ и $R \in \mathcal{X} \rightarrow G(R) = \alpha_0$ — абсурд.

Дефинираме следната формулна операция:

$\mathcal{H}(A) \leftrightharpoons \mu \alpha [\neg \exists f (f \colon \alpha \rightarrow A \wedge f \text{ е инекция})]$ и $\operatorname{Ord}(\mathcal{H}(A))$. Следователно $\overline{\overline{\mathcal{H}(A)}} \nleqslant \overline{\overline{A}}$ тогава $\overline{\overline{\mathcal{H}(\alpha)}} \nleqslant \alpha$ и $`\operatorname{Ord}(\alpha) \rightarrow \overline{\overline{\alpha}} < \overline{\overline{\mathcal{H}(\alpha)}}`$ и $`\alpha < \mathcal{H}(\alpha) \rightarrow \forall \alpha \exists \beta(\alpha < \beta \wedge \overline{\overline{\alpha}} < \overline{\overline{\beta}})`$.

Ще докажем, че не съществува множество на всички неравномощни ординали.

Нека $A$ е множество и $(\forall x \in A) \operatorname{Ord}(x)$ удовлетворяващо следните свойства:

$`\forall \alpha \forall \beta(\alpha < \beta \wedge \beta \in A \Rightarrow \overline{\overline{\alpha}} < \overline{\overline{\beta}})`$ и $`\forall \alpha(\forall \beta(\beta < \alpha \Rightarrow \overline{\overline{\beta}} < \overline{\overline{\alpha}}) \Rightarrow \alpha \in A)`$.

Тогава имаме $\forall \alpha(\alpha \in \cup A)$ — абсурд.

Свойство: $`(\alpha < \beta \wedge \beta < \mathcal{H}(\alpha) \Rightarrow \overline{\overline{\alpha}} = \overline{\overline{\beta}})`$.

Имаме $\overline{\overline{\alpha}} \leqslant \overline{\overline{\beta}}$, следователно или $\overline{\overline{\alpha}} = \overline{\overline{\beta}}$ или $`\overline{\overline{\alpha}} < \overline{\overline{\beta}}`$.

Ако $`\overline{\overline{\alpha}} < \overline{\overline{\beta}}`$ то няма инекция от $\beta$ в $\alpha \rightarrow \mathcal{H}(\alpha) \leqslant \beta$ — абсурд, следователно

```math
\overline{\overline{\alpha}} = \overline{\overline{\beta}}.
```

**Дефиниция.** Кардинално число наричаме такъв ординал, който не е равномощен с никой по-малък от него: $`\operatorname{Card}(\lambda) \leftrightharpoons \operatorname{Ord}(\lambda) \wedge \forall \alpha(\alpha < \lambda \Rightarrow \overline{\overline{\alpha}} < \overline{\overline{\lambda}})`$.

Имаме, че $\forall \alpha \mathcal{H}(a)$ е кардинално число, следователно най-малкото кардинално число, което е по-голямо от $\alpha$.

$\forall A(\exists \lambda(\operatorname{Card}(\lambda) \wedge \overline{\overline{\lambda}} = \overline{\overline{A}}))$ е еквивалентно на $\exists R((A, R)$ е добре наредено множество).

**Дефиниция.** Мощност на едно множество наричаме това кардинално число, което е равномощно с него.

## 14.2 Операции с ординални числа

Ще дефинираме операциите чрез трансфинитна рекурсия.

**1)** $\alpha +\beta$

```math
\begin{cases}
  \bullet \alpha +0 \leftrightharpoons \alpha \\
  \bullet \alpha +S(\beta) \leftrightharpoons S(\alpha +\beta) \\
  \bullet \operatorname{Lim}(\beta) \Rightarrow \alpha +\beta = \cup \{\alpha +\gamma \mid
\gamma < \beta\}
\end{cases}
```

В общия случай може да имаме $\alpha +\beta \neq \beta +\alpha$.

```math
\alpha +(\beta +\gamma) = (\alpha +\beta)+\gamma
```

**2)** Свойства на ординалните числа като добри наредби.

$\bullet(\alpha \oplus \beta, \preccurlyeq) \cong (\alpha +\beta, \leqslant)$

$`\bullet \alpha_1 < \alpha_2 \Longleftrightarrow \beta +\alpha_1 < \beta +\alpha_2`$

$`\bullet \alpha_1 < \alpha_2 \Rightarrow \alpha_1+\beta \leqslant \alpha_2+\beta`$

**3)** $\alpha \cdot \beta$

```math
\begin{cases}
  \bullet \alpha \cdot 0 \leftrightharpoons 0 \\
  \bullet \alpha \cdot S(\beta) \leftrightharpoons (\alpha \cdot \beta)+\alpha \\
  \operatorname{Lim}(\beta) \Rightarrow \alpha \cdot \beta \leftrightharpoons \cup \{\alpha
\cdot \gamma \mid \gamma < \beta\}
\end{cases}
```

В общия случай може да имаме $\alpha \cdot \beta \neq \beta \cdot \alpha$.

```math
\alpha \cdot (\beta \cdot \gamma) = (\alpha \cdot \beta) \cdot \gamma
```

**4)** $\alpha^{\gamma}$

```math
\begin{cases}
  \bullet \alpha^0 \leftrightharpoons 1 \\
  \bullet \alpha^{S(\beta)} \leftrightharpoons \alpha^{\beta} \cdot \alpha \\
  \bullet \operatorname{Lim}(\beta) \Rightarrow \alpha^{\beta} \leftrightharpoons \cup
\{\alpha^{\gamma} \mid \gamma < \beta\}
\end{cases}
```

**5)** $`(\alpha \odot_{al} \beta, \preccurlyeq_{al}) \cong (\alpha \cdot \beta, \leqslant)`$

## 14.3 Аксиома за безкрайността

**Аксиома 7** (Аксиома за безкрайността): $\exists \alpha \operatorname{Lim}(\alpha)$.

Тогава $\omega$ дефинираме така: $\omega \leftrightharpoons \mu \alpha [\operatorname{Lim}(\alpha)]$ и имаме следното свойство:

```math
\forall \beta \forall \gamma(\beta < \omega \wedge \gamma < \omega \Rightarrow \beta +\gamma <
\omega \wedge \beta \cdot \gamma < \omega \wedge \beta^{\gamma} < \omega).
```

**Дефиниция.** Едно множество $x$ се нарича естествено число ако $x \in \omega$.

## 14.4 Аксиома за избора

**Дефиниция.** Нека $A$ е множество. Казваме, че $f$ е функция на избора за $A$ ако $`f:\mathcal{P}(A) \setminus \{\varnothing\} \rightarrow A`$ и $(\forall x \in \operatorname{Dom}(f))(f(x) \in x)$. Бележим това, че $f$ е функция на избора за множеството $A$ с $\operatorname{Cf}(A, f)$.

**Аксиома 8** (Аксиома за избора $(\mathrm{AC})$): $\forall A \exists f \operatorname{Cf}(A, f)$.

**Теорема на Цермело.** $(\mathrm{AC}) \Longleftrightarrow \forall A \exists R((A, R)$ е добре наредено множество $)$.

**Доказателство.** $(\Leftarrow)$ Нека за $A$ изберем такова $R$, че $(A, R)$ е добре наредено множество.

Тогава търсената функция е:

```math
f \leftrightharpoons \{(x, y) \mid x \in \mathcal{P}(A) \setminus \{\varnothing\} \wedge y \in
x \wedge \forall z(z \in x \Rightarrow (y, z) \in R)\}.
```

$(\Rightarrow)$ Нека $A$ е множество, $\operatorname{Cf}(A, f)$ и $\infty \notin A$.

Дефинираме

```math
F(\alpha) = \begin{cases}
  f(A \setminus \operatorname{Range}(F \upharpoonright \alpha)), & \text{ако } A \setminus
\operatorname{Range}(F \upharpoonright \alpha) \neq \varnothing \\
  \infty, & \text{иначе}
\end{cases}.
```

Тогава имаме следните свойства:

```math
(\bullet) \alpha_1 < \alpha_2 \wedge F(\alpha_2) \neq \infty \Rightarrow F(\alpha_1) \neq
\infty
```

```math
(\bullet) \alpha_1 < \alpha_2 \wedge F(\alpha_2) \neq \infty \Rightarrow F(\alpha_1) \neq
F(\alpha_2)
```

```math
(\bullet) \exists \alpha(F(\alpha) = \infty)
```

и нека $\mu \alpha [F(\alpha) = \infty] = \alpha_0$. Тогава $F \upharpoonright \alpha_0$ е функция и $`\operatorname{Dom}(F \upharpoonright \alpha_0) = \alpha_0`$, $\operatorname{Range}(F \upharpoonright \alpha_0) = A$ и $F \upharpoonright \alpha_0$ е инекция $\rightarrow$ $F \upharpoonright \alpha_0$ е биекция на $\alpha_0$ върху $A$.

Пренасяме наредбата на $\alpha_0$ върху $A$ чрез тази биекция. Полагаме

```math
R = \{(F(\alpha_1), F(\alpha_2)) \mid
      \alpha_1 \leqslant \alpha_2 < \alpha_0\}.
```

Тогава $(A,R)$ е добре наредено множество.

**Твърдение.** $(\mathrm{AC}) \Longleftrightarrow \forall A \exists \alpha(A \sim \alpha)$.

**Твърдение.** $(\mathrm{AC}) \Longleftrightarrow \forall R(\operatorname{Rel}(R) \Rightarrow \exists f(\operatorname{Func}(f) \wedge f \subseteq R \wedge \operatorname{Dom}(R) = \operatorname{Dom}(f)))$.

$(\mathrm{AC}) \Longleftrightarrow \forall f(\operatorname{Func}(f) \Rightarrow \exists A(A \subseteq \operatorname{Dom}(f) \wedge f \upharpoonright A$ е инекция $\wedge \operatorname{Range}(f \upharpoonright A) = \operatorname{Range}(f)))$.

Нека $(A, R)$ е наредено множество и $R$ е релация на еквивалентност.

Тогава за $x \in A$ дефинираме $`[x]_R \leftrightharpoons \{y \mid x R y\}`$ — клас на еквивалентност и $`A/_R \leftrightharpoons \{[x]_R \mid x \in A\}`$ — фактор множество на $A$ от $R$. Имаме, че:

$\forall A \forall R(R$ е релация на еквивалентност в $`A \Rightarrow \exists A_0(A_0 \subseteq A \wedge (\forall x \in A)([x]_R \cap A_0`$ е синглетон $)))$ или $\forall A \forall R(R$ е релация на еквивалентност в $`A \Rightarrow \exists f(f:A/_R \rightarrow A \wedge (\forall x \in A/_R)(f(x) \in x)))`$.

**Твърдение.** $\forall X((\forall x \in X)(x \neq \varnothing) \wedge (\forall x \in X)(\forall y \in X)(x \neq y \Rightarrow x \cap y = \varnothing) \Rightarrow \exists Y(\forall x \in X)(Y \cap x$ е синглетон $))$.

**Лема на Цорн.** Нека е в сила $(\mathrm{AC})$, $\mathcal{X} = (X, R)$ е частично наредено множество и всяка верига в $\mathcal{X}$ има горна граница. Тогава в $\mathcal{X}$ има поне един максимален елемент.

**Твърдение.** $(\mathrm{AC}) \Longleftrightarrow$ Нека $\mathcal{X} = (X, R)$ е частично наредено множество и всяка верига в $\mathcal{X}$ има горна граница. Тогава за всяко $a \in X$ съществува максимален елемент $b: (a, b) \in R$.

**Лема на Куратовски.** Нека $\mathcal{X} = (X, R)$ е частично наредено множество. Тогава в $(C(x), \subseteq)$ (верига) има максимален елемент тогава и само тогава, когато $\mathcal{X} = (X, R)$ е частично наредено множество, $Y$ е верига в $\mathcal{X}$ и съществува максимална верига $`Y_0:Y \subseteq Y_0`$.

**Твърдение.** $(\mathrm{AC}) \Longleftrightarrow \forall A \forall B(\overline{\overline{A}} \leqslant \overline{\overline{B}} \vee \overline{\overline{B}} \leqslant \overline{\overline{A}})$.

**Дефиниция.** Казваме, че $\varphi$ е междинно твърдение ако $\mathrm{ZF} \vdash(\mathrm{AC}) \Rightarrow \varphi, \mathrm{ZF} \vdash \varphi \Rightarrow (\mathrm{AC}), \mathrm{ZF} \nvdash \varphi$ и $\mathrm{ZF} \nvdash \neg \varphi$ ($\mathrm{ZF}$ — аксиоматична система на Цермело–Френкел, а $\vdash$ — синтактично следване).

---

[← Глава 13](13-recursion.md) · [Съдържание](../README.md#съдържание) · [Задачи →](../exercises.md)
