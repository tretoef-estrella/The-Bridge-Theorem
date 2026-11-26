# THE MW128 TEST
### Elkies' record lattice is not a section of `V(4,4)-prim` — and every section has a discriminant group of 2-length between 30 and 56

**Rafael Amichis Luengo** · Madrid · [github.com/tretoef-estrella](https://github.com/tretoef-estrella)
*26 November 2026. Construction, computations and text by Claude (Anthropic) at the author's direction; cold-read by an independent Claude instance (status in §6). Computations: MacBook Air M2, 8 GB, SageMath 10.8, every run under a 1.2 GB memory watchdog.*

---

## Scope and honesty (read first)

The [Star Theorem](THE_STAR_THEOREM.md) §5.4 proposed one decisive test: does Elkies' record lattice `MW128` embed primitively as a rank-128 section of `Λ = V(4,4)-prim`? If it did, `Λ` would contain the record packing (`δ = 2^97.40`), with its minimum imported rather than searched.

This note answers the test: **no**.

It does **not** say that no section of `Λ` ties or beats the record. A section not isometric to `MW128` is untouched. The record problem stays exactly as open as [THE_OPEN_PROBLEM.md](THE_OPEN_PROBLEM.md) states. It also brings a correction to §5.4: `MW128`'s minimal norm is **22**, not 24 (Elkies, III, Thm (v)).

---

## 1. Statement

**Lemma (2-length of a section).** Let `S ⊆ Λ` be a primitive sublattice of rank 128. Then the minimal number of generators of its discriminant group satisfies

> **`30 ≤ l₂(A_S) ≤ 56`.**

The Lemma is a direct consequence of Nikulin's gluing theory. No novelty is claimed for the method (see Credits).

**Proposition.** `MW128` is not isometric to any primitive rank-128 sublattice of `Λ`, nor of any even lattice of rank 141 whose discriminant group has 2-length 43.

Reason: `A_{MW128} ≅ (Z/2)^72 ⊕ (Z/4)^24`, so `l₂(A_{MW128}) = 96 > 56`.

## 2. Proof of the Lemma

Let `K = S^⊥` in `Λ`; it has rank 13. Write `A_X = X*/X`.

1. `A_K` is a quotient of `K* ≅ Z^13`, so `l(A_K) ≤ 13`.
2. `H = Λ/(S ⊕ K) ⊂ A_S ⊕ A_K`. Since `S` and `K` are primitive, `H` is the graph of an anti-isometry between subgroups `H_S ⊂ A_S` and `H_K ⊂ A_K`, and `A_Λ ≅ H^⊥/H` (Nikulin, *Integral symmetric bilinear forms*: §1.4 for overlattices and isotropic subgroups; §1.15 for primitive embeddings).
3. The projection `H^⊥ → A_S` is onto. `S` is primitive, so `H` is a graph and `H_S ≅ H_K`; and the discriminant bilinear form of `K` is nondegenerate, so every functional on `H_K` is realised by an element of `A_K`.
4. Its image of `H` is `H_S`. Hence `A_Λ` maps onto `A_S/H_S`, and `l(A_S/H_S) ≤ l₂(A_Λ) = 43`.
5. With `l(H_S) = l(H_K) ≤ 13` and subadditivity of length in `0 → H_S → A_S → A_S/H_S → 0`, we get `l₂(A_S) ≤ 43 + 13 = 56`.
6. Lower bound: `43 = l₂(A_Λ) ≤ l(H^⊥) ≤ l(A_S) + l(A_K) ≤ l(A_S) + 13`. ∎

The number `l₂(A_Λ) = 43` is the count of non-unit elementary divisors of the saturated Gram `gram_L0sat_141_v1.txt` (det `2^128`). This is `corank_F2(G)` of the Star Theorem, Remark 2.2.

## 3. `MW128`, built from Elkies' own data

`MW128` is the Mordell–Weil lattice of `y² + y = x³ + t^65 + a₆` over `k(t)`, with `k = F_{2^12}` and `a₆` of trace 1. Its norm is the canonical height `ĥ(x, y) = deg x` (Elkies, III, Thm (ii)). Elkies proves rank 128, minimal norm 22 and discriminant `2^120`. He publishes the 2940 orbit representatives of the minimal vectors at [people.math.harvard.edu/~elkies/mv128.txt](https://people.math.harvard.edu/~elkies/mv128.txt). We found no published Gram matrix:
- the Nebe–Sloane table of densest packings lists `MW128` in dimension 128 without a page;
- D. Zack Garza's lattice database has no lattice of rank 128.

That is two searches, not a proof of absence.

**Construction** (scripts in [`mw128/`](mw128/)):

1. **Minimal points.** Each orbit representative `(x21, x17, x13, x9, x5, x1, x0)` is completed to `x(t)` of degree 22 by Elkies' conditions (III, eq. (14)), solved one unknown at a time over `F_{4096}`. Then `y(t)` of degree 33 is solved from the curve equation. Checks:
   - representative 0 reproduces Elkies' explicit point (III, eq. (26)–(27)) [^x1];
   - `ĥ = 22`, `ĥ(2P) = 88`, `ĥ(φP) = 44`, `φ²P + 2P = O`;
   - the pairing is symmetric and bilinear;
   - all listed automorphisms (`t ↦ at` with `a^65 = 1`, `t ↦ t + b`, `x ↦ ωx`, the `Q₈` moves, Frobenius) preserve `ĥ = 22`.
2. **The Gram matrix.**
   - 128 independent minimal vectors (images of 48 representatives under random automorphisms) span a sublattice with Gram determinant `2^124 · (odd)²`.
   - Adding one more minimal vector to the `Z`-span (exact coordinates, Hermite normal form) gives **determinant `2^120`**.
   - This span lies in `MW128` and has its discriminant, so **it is `MW128`**.
3. **Checks on the result.** Even, symmetric, determinant `2^120`, and an LLL basis whose vectors all have norm `≥ 22`, 52 of them exactly 22 (`mw128_paso3b_lll.sage`). This is a sanity check only; the minimum 22 is Elkies' theorem.

[^x1]: In Elkies' (26)–(27) the symbol `x₁` is the *square* of the coefficient of `t`: `x₁ = 047` for representative 0, whose file column `x1` is `046`. Equation (26) prints `x₁²t² + x₁²t`.

**The explicit Gram matrix** is in [`mw128/gram_MW128_v1.txt`](mw128/gram_MW128_v1.txt): first line `128`, then 128 rows.

## 4. The discriminant group of `MW128`

From the Smith form of that Gram matrix:

> **`A_{MW128} ≅ (Z/2)^72 ⊕ (Z/4)^24`**, of order `2^120` and 2-length **96**.

2-adic Jordan profile: scale 1, rank 32; scale 2, rank 72; scale 4, rank 24. This is consistent with `MW128 = Hom(Jac C, E₀)` being a module over the maximal order of the quaternion algebra ramified at 2 and ∞.

Since `96 > 56`, the Lemma forbids `MW128` as a section of `Λ`. ∎

**Two remarks from the cold reading.**
- The argument is not specific to `Λ`. `MW128` is not a primitive corank-13 sublattice of any nondegenerate rank-141 lattice whose discriminant group has 2-length at most 82.
- No integral rescaling of `MW128` is a section either, since its 2-length is 96 (odd factor) or 128 (even factor). So no lattice similar to `MW128`, of the same density, is a section of `Λ`.

## 5. A by-product: the full 2-adic Jordan profile of `Λ`

The Star Theorem, Theorem 2.1(iii), left the middle multiplicities of the 2-adic Jordan decomposition of `Λ` «not yet established». From the saturated Gram they are:

| scale | 1 | 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|---|
| rank | 98 | 2 | 5 | 30 | 4 | 2 |

So `A_Λ ≅ (Z/2)^2 ⊕ (Z/4)^5 ⊕ (Z/8)^30 ⊕ (Z/16)^4 ⊕ (Z/32)^2`. This was found by two routes: the genus symbol, and the Smith form. It agrees with every number the Star Theorem already stated:
- unit rank 98;
- non-unit total 43;
- `Σ k·r_k = 128`;
- deepest scale `2^5`.

## 6. Status
- **Construction and computations:** byte-exact, reproducible from [`mw128/`](mw128/).
- **Cold reading: HOLDS** (an independent Claude instance, 26 Nov 2026). The reader:
  - re-derived the Lemma from scratch, finding that primitivity is used in exactly the two places stated;
  - rebuilt ten rows of `mv128.txt` with its own pure-Python field arithmetic, each satisfying the curve equation exactly;
  - recomputed all 8128 off-diagonal entries and the diagonal of the frame Gram with its own chord-formula pairing, finding 0 mismatches;
  - confirmed the determinant, the Smith form and the LLL minimum.
  
  Its four editorial notes are applied in this text. It did not check that `gram_L0sat_141_v1.txt` is `V(4,4)-prim`: that file is taken as the project's frame, as in the Star Theorem's provenance section.
- **What changes for the record problem:**
  - The cheapest conceivable tie — importing `MW128` itself — is closed.
  - Every candidate section must satisfy `30 ≤ l₂(A_S) ≤ 56`: a free filter for any search.
  - Lattices with discriminant groups as wide as `MW128`'s cannot be sections of `Λ`.

## Credits — to each his own
- **N. D. Elkies.** Everything about MW128 itself:
  - the lattice, the curve and its construction;
  - the height formula `ĥ = deg x`;
  - rank 128, minimal norm 22, discriminant `2^120`, kissing number and automorphism group;
  - the conditions (14) used here to complete the points, and the explicit point (26)–(27);
  - the data file `mv128.txt` of orbit representatives.
  The Gram matrix below is computed from his data and his theorems; without them it would not exist.
- **V. V. Nikulin.** The theory of discriminant forms and primitive embeddings. The Lemma is an immediate consequence of his description of gluing (§1.5). Conditions of the same kind, bounding the length of a discriminant group by the rank of a complement, are part of his own embedding theorems (§1.12).
- **G. Nebe and N. J. A. Sloane.** The Catalogue of Lattices and its table of densest packings.
- **The SageMath developers.** All computations.
- **This project (Operación Glotón).** The lattice `V(4,4)-prim`, its saturated Gram `gram_L0sat_141_v1.txt`, and the test itself (Star Theorem §5.4).
- **What is new here, and only this:**
  - an explicit Gram matrix of MW128, computed from Elkies' data;
  - the structure `A_{MW128} ≅ (Z/2)^72 ⊕ (Z/4)^24` read from it. This may well be known already: Elkies I and N. Dummigan, *The determinants of certain Mordell–Weil lattices* (Amer. J. Math. 117 (1995), 1409–1429), study these discriminants, and neither was consulted;
  - the application of the length bound to `V(4,4)-prim`, which answers §5.4;
  - the completed 2-adic Jordan profile of `V(4,4)-prim`.

## References
1. N. D. Elkies, *Mordell–Weil lattices in characteristic 2. I: Construction and first properties*, Int. Math. Res. Not. 1994, no. 8, 343–361.
2. N. D. Elkies, *Mordell–Weil lattices in characteristic 2. III: A Mordell–Weil lattice of rank 128*, Exp. Math. 10 (2001), 467–473; arXiv:math/0011171. Data: `mv128.txt` (link above).
3. V. V. Nikulin, *Integral symmetric bilinear forms and some of their applications*, Math. USSR Izv. 14 (1980), 103–167.
4. G. Nebe, N. J. A. Sloane, *A Catalogue of Lattices*, table of densest packings.
5. N. Dummigan, *The determinants of certain Mordell–Weil lattices*, Amer. J. Math. 117 (1995), 1409–1429 (not consulted).
6. D. Zack Garza, *Lattice database*, github.com/dzackgarza/lattice-database (searched 26 Nov 2026).

*The record is not claimed; one route to it is closed, and closed by an invariant. PMC.*
