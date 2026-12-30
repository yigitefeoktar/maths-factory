# OpenAI review of arxiv-2612-29742

## 2026-12-30 — Round 1

Compared `Statement.lean` with sections 2, 4 and 6 of [Mira-Albanés, arXiv:2612.29742v1](https://arxiv.org/html/2612.29742v1).

- `SimpleGraph (Fin n)` covers every finite simple graph after choosing vertex indices. Adjacency is decidable on this finite set. Adding one to the labels in `Fin n` gives the paper's labels and preserves strict order.
- The non-edge and diagonal entries of `skewAdj` are zero. The entries on edges have the signs in (13) because distinct vertices have distinct labels. The paper indexes both rows and columns by labels, and Lean uses vertex indices. Applying the same permutation to rows and columns preserves the determinant.
- `matchingMatrix` specializes (13) at `w₁ = x` and `s = i`, so `w₂ = -1`. `abar` sums once per labelling and takes the reciprocal of `n!` in the complex numbers. For `n = 0` the single empty labelling gives determinant `1`.
- `Claim` ranges over all graphs and all complex roots, and zero imaginary part expresses exactly that a root is real.

The conjecture's mathematical content matches. The docstring presents a paraphrase in quotation marks. The repository requires the source's exact wording for a statement written without upstream Lean. Replace the quoted sentence with “For every graph $G$, the polynomial $\bar{A}(G;x,-1)$ has only real roots.” The definitions can stay as drafted.
