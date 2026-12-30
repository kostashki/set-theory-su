# Глава 5. Равномощни множества

[Съдържание](../README.md#съдържание) · [Задачи](../exercises.md) · [CC BY-SA 4.0](../LICENSE)

**Дефиниция.** Нека $A$ и $B$ са множества. Тогава казваме, че $A$ и $B$ са равномощни, ако съществува биекция между $A$ и $B$, $f:A \rightarrow B$. Бележим ги по следния начин $A \sim B$ или $\overline{\overline{A}} = \overline{\overline{B}}$.

```math
A \sim B: \exists f(\operatorname{Func}(f) \wedge \operatorname{Dom}(f) = A \wedge
\operatorname{Rng}(f) = B \wedge f \text{ е инекция}).
```

**Свойства**

1) $A \sim A$
2) $A \sim B \Rightarrow B \sim A$
3) $A \sim B \wedge B \sim C \Rightarrow A \sim C$
4) $A \sim \varnothing \Rightarrow A = \varnothing$
5) $`A \sim A \times \{\varnothing\}`$
6) $`A \sim A_1 \wedge B \sim B_1 \wedge A \cap B = A_1 \cap B_1 = \varnothing \Rightarrow A \cup B \sim A_1 \cup B_1`$
7) $`A \sim A_1 \wedge B \sim B_1 \Rightarrow A \times B \sim A_1 \times B_1`$

**Дефиниция.** Нека $A$ и $B$ са множества тогава $`{}^A B = \{f \mid f:A \rightarrow B\}`$.

**Задача.** Да се докаже:

1) $`A \sim A_1 \wedge B \sim B_1 \Rightarrow {}^A B \sim {}^{A_1}B_1`$.
2) $A \sim B \Rightarrow \mathcal{P}(A) \sim \mathcal{P}(B)$
3) $`{}^A\{0,1\} \sim \mathcal{P}(A)`$

---

[← Глава 4](04-functions.md) · [Съдържание](../README.md#съдържание) · [Глава 6 →](06-cardinality.md)
