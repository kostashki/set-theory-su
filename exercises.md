# Задачи по теория на множествата

[Съдържание](README.md#съдържание) · [Оригинал в PDF](zad.pdf) · [CC BY-SA 4.0](LICENSE)

1. [Допълнение на множества](#задача-1)
2. [Декартови произведения](#задача-2)
3. [Горна и долна граница на редица от множества](#задача-3)
4. [Равномощност](#задача-4)
5. [Сравняване на редици](#задача-5)
6. [Неравенство в решетка](#задача-6)
7. [Автоморфизми на наредена сума](#задача-7)
8. [Суми на биекции](#задача-8)
9. [Гранични ординали](#задача-9)
10. [Трансфинитна рекурсия](#задача-10)
11. [Аксиома за избора](#задача-11)
12. [Неподвижна точка](#задача-12)

## Задача 1

Нека $A$, $B$ и $C$ са множества, $B \neq \varnothing$, $B \subseteq \mathcal{P}(A)$ и

```math
\forall x \bigl(x \in C \Longleftrightarrow (\exists y \in B)(x = A \setminus y)\bigr).
```

Докажете, че $A \setminus \bigcup B = \bigcap C$ и $A \setminus \bigcap B = \bigcup C$.

## Задача 2

Нека $A$ и $B$ са непразни множества. Докажете следните две твърдения.

**а)** Ако $A \times B = C \times D$, то $A = C$ и $B = D$.

**б)** Ако $(A \times B) \cup (B \times A) = C \times C$, то $A = B = C$.

## Задача 3

Нека за всяко естествено число $n$ е дадено множество $F_n$. Дефинираме

```math
\limsup_{n \to \infty} F_n = \bigcap_{n=0}^{\infty}\bigcup_{k=0}^{\infty} F_{n+k},
\qquad
\liminf_{n \to \infty} F_n = \bigcup_{n=0}^{\infty}\bigcap_{k=0}^{\infty} F_{n+k}.
```

Докажете, че са изпълнени включванията

```math
\bigcap_{n=0}^{\infty} F_n
  \subseteq \liminf_{n \to \infty} F_n
  \subseteq \limsup_{n \to \infty} F_n
  \subseteq \bigcup_{n=0}^{\infty} F_n.
```

Дайте пример за редица $`F_0, F_1, \ldots, F_n, \ldots`$, при която и трите включвания са строги.

## Задача 4

Нека $C \subseteq A$ и $B \subseteq D$. Докажете, че ако $C \cup D \sim C$, то $A \cup B \sim A$.

## Задача 5

Разглеждаме редици от цели положителни числа. Нека $`\{a_n\}_{n=0}^{\infty}`$ и $`\{b_n\}_{n=0}^{\infty}`$ са две такива редици. Казваме, че редицата $`\{b_n\}_{n=0}^{\infty}`$ е по-бърза от редицата $`\{a_n\}_{n=0}^{\infty}`$, ако

```math
\lim_{n \to \infty} \frac{a_n}{b_n} = 0.
```

**а)** Докажете, че за всяка редица съществува по-бърза от нея редица.

**б)** Нека $H$ е множество от редици от цели положителни числа. За всяка редица $\alpha$ съществува редица $\beta$ от $H$, която е по-бърза от $\alpha$. Докажете, че $H$ е неизброимо множество.

## Задача 6

Нека $\langle A, \leqslant \rangle$ е решетка, т.е. частично наредено множество, в което за произволни $x$ и $y$ съществуват $`\inf\{x,y\}`$ и $`\sup\{x,y\}`$. Докажете, че

```math
a \leqslant c \Rightarrow
\sup\{a,\inf\{b,c\}\} \leqslant \inf\{\sup\{a,b\},c\}.
```

## Задача 7

Докажете, че автоморфизмите в $\langle \mathbb{Z}, \leqslant \rangle \oplus \langle \mathbb{Z}, \leqslant \rangle$ са изброимо много.

## Задача 8

Нека $`f, g_1, \ldots, g_k \in \mathbb{Q}^{\omega}`$. Казваме, че $f$ е сума на $`g_1, \ldots, g_k`$, ако за всяко естествено число $n$ е в сила равенството $`f(n) = g_1(n) + \ldots + g_k(n)`$.

**а)** Докажете, че за всяка $f \in \mathbb{Q}^{\omega}$ съществуват три биекции $`g_1, g_2, g_3 \in \mathbb{Q}^{\omega}`$, такива че $f$ е сума на $`g_1, g_2, g_3`$.

**б)** Дайте пример за $f \in \mathbb{Q}^{\omega}$, която не е сума на две биекции $`g_1, g_2 \in \mathbb{Q}^{\omega}`$.

## Задача 9

Нека $\alpha$ е ненулев ординал. Докажете, че

```math
\operatorname{Lim}(\alpha) \Longleftrightarrow
\alpha = \bigcup \{\beta \mid \beta < \alpha\}.
```

## Задача 10

С трансфинитна рекурсия дефинираме $V(\alpha)$ чрез равенствата

```math
\begin{aligned}
  V(0) &= \varnothing, \\
  V(S(\alpha)) &= \mathcal{P}(V(\alpha)), \\
  V(\alpha) &= \bigcup \{V(\beta) \mid \beta < \alpha\}
    \qquad \text{при } \operatorname{Lim}(\alpha).
\end{aligned}
```

Докажете следните свойства.

**а)** $\operatorname{Trans}(V(\alpha))$.

**б)** $`\alpha < \beta \Rightarrow V(\alpha) \subseteq V(\beta)`$.

**в)** $\alpha \in V(S(\alpha))$.

**г)** $\alpha \notin V(\alpha)$.

## Задача 11

Докажете, че всяко от следващите две твърдения е еквивалентно на аксиомата за избора.

```math
\begin{aligned}
  \text{(i)}\quad
    &\forall R(\operatorname{Rel}(R) \Rightarrow
      \exists f(\operatorname{Func}(f) \wedge f \subseteq R \\
    &\qquad \wedge \operatorname{Dom}(f) = \operatorname{Dom}(R))). \\[4pt]
  \text{(ii)}\quad
    &\forall f(\operatorname{Func}(f) \Rightarrow
      \exists g(\operatorname{Range}(f) = \operatorname{Range}(g)
        \wedge g \subseteq f \\
    &\qquad \wedge (\forall x \in \operatorname{Dom}(g))(\forall y \in \operatorname{Dom}(g))
      (x \neq y \Rightarrow g(x) \neq g(y)))).
\end{aligned}
```

## Задача 12

Нека $\langle A, \leqslant \rangle$ е частично наредено множество, в което всяка верига има горна граница. Нека $f \colon A \rightarrow A$ е монотонна, т.е.

```math
(\forall x \in A)(\forall y \in A)
(x \leqslant y \Rightarrow f(x) \leqslant f(y)).
```

Да се докаже, че $f$ има неподвижна точка.

---

[← Глава 14](chapters/14-choice.md) · [Съдържание](README.md#съдържание) · [Към списъка със задачи ↑](#задачи-по-теория-на-множествата)
