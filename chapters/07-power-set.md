# Глава 7. Теорема на Кантор за степенното множество

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

**Теорема на Кантор за степенното множество.** Нека $A$ е множество. Тогава $`\overline{\overline{A}} < \overline{\overline{\mathcal{P}(A)}}`$.

**Доказателство.** От дефиницията за ненадминаваща мощност следва, че ако намерим инекция от $A$ към $\mathcal{P}(A)$ то $\overline{\overline{A}} \leqslant \overline{\overline{\mathcal{P}(A)}}$. Една такава инекция е функцията $g:A \rightarrow \mathcal{P}(A)$ дефинирана по следния начин $`g(x) = \{x\}`$ следователно $\overline{\overline{A}} \leqslant \overline{\overline{\mathcal{P}(A)}}$.

Да допуснем, че съществува функция $f$, която е сюрекция, понеже $f:A \rightarrow \mathcal{P}(A)$ следва, че ако $x \in A$ то $f(x) \subseteq A$. Ще разгледаме следното множество $`B_0 = \{x \mid x \in A \wedge x \notin f(x)\}`$ следователно $`B_0 \subseteq A, B_0 \in \mathcal{P}(A)`$ и понеже $f$ е сюрекция следва, че $\exists x(x \in A \wedge f(x) = B_0)$. Нека си вземем едно такова $`x_0 \in A \wedge f(x_0) = B_0`$ следователно имаме 2 случая:

1) $`x_0 \in B_0 \wedge f(x_0) = B_0 \wedge x_0 \in B_0 \rightarrow x_0 \notin f(x_0) \rightarrow x_0 \notin B_0`$ (противоречие)
2) $`x_0 \notin B_0 \rightarrow \neg (x_0 \in A \wedge x_0 \notin f(x_0)) \leftrightarrow x_0 \notin A`$ (не е вярно) или $`x_0 \in f(x_0) \rightarrow x_0 \in f(x_0) = B_0 \rightarrow x_0 \in B_0`$ (противоречие)

От $`\begin{cases} 1) \\ 2) \end{cases}`$ следва, че не съществува сюрекция от $A$ към $\mathcal{P}(A)$ следователно $`\overline{\overline{A}} < \overline{\overline{\mathcal{P}(A)}}`$ е вярно.

**Твърдение.** Ако $A$ е непразно множество, тогава $\neg \exists B(\forall x(x \in B \Leftrightarrow \overline{\overline{x}} = \overline{\overline{A}}))$.

**Доказателство.** Да допуснем, че такова множество $B$ съществува. Да разгледаме едно такова множество $`B_0 = \{x \mid x \in B \wedge \exists a(x = A \times \{a\})\}`$ тогава $\operatorname{Rel}(\cup B_0)$ и $\forall a(a \in \operatorname{Rng}(\cup B_0))$ понеже $`A \times \{a\} \sim A \wedge (A \times \{a\}) \in B_0 \wedge a \in \operatorname{Rng}(A \times \{a\}) \rightarrow a \in \operatorname{Rng}(\cup B_0)`$. Откъдето следва, че множеството $\operatorname{Rng}(\cup B_0)$ е множество на всички множества, което е противоречие.

Следващото твърдение, сме доказали по-рано, но сега ще изложим друго доказателство използващо Теоремата на Кантор.

**Твърдение.** Не съществува множество на всички множества: $\neg \exists V(\forall x(x \in V))$.

**Доказателство.** Да допуснем, че $V_0$ е множество на всички множества. Тогава $`\mathcal{P}(V_0) \subseteq V_0 \rightarrow \overline{\overline{\mathcal{P}(V_0)}} \leqslant \overline{\overline{V_0}}`$, но от Теоремата на Кантор имаме, че $`\overline{\overline{V_0}} < \overline{\overline{\mathcal{P}(V_0)}}`$ с което получаваме противоречие откъдето следва, че не съществува множество на всички множества.

---

[← Глава 6](06-cardinality.md) · [Съдържание](../README.md#съдържание) · [Глава 8 →](08-countability.md)
