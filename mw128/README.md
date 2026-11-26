# mw128/ — data and scripts for [THE MW128 TEST](../THE_MW128_TEST.md)

| File | What it is |
|---|---|
| `gram_MW128_v1.txt` | **An explicit Gram matrix of Elkies' MW128.** First line `128`, then 128 rows. Even, determinant `2^120`. md5 `122ffb9c638f34717b4ebad7563d3977` |
| `gram_L0sat_141_v1.txt` | The saturated Gram matrix of `V(4,4)-prim`. First line `141`. Determinant `2^128`. md5 `a1a1258e75f3a207b1b6a2b887eacd82` |
| `mw128_comun.sage` | Common code: the curve `y² + y = x³ + t^65 + a₆` over `F_{2^12}(t)`, the height `ĥ = deg x`, the pairing, the automorphisms, and the completion of Elkies' orbit representatives to full points |
| `mw128_paso1_punto.sage` | Step 1: rebuild minimal points and check the arithmetic |
| `mw128_paso2_gram.sage` | Step 2: build the Gram matrix of MW128. It stops when the determinant equals Elkies' `2^120` |
| `mw128_paso3_discriminante.sage` | Step 3: Smith form, discriminant group, and the length test of the Lemma |
| `mw128_paso3b_lll.sage` | LLL check: every reduced basis vector has norm `≥ 22` |
| `mw128_exporta_gram.sage` | Writes `gram_MW128_v1.txt` |
| `smith_lambda.sage` | Elementary divisors of `V(4,4)-prim`, which give `l₂(A_Λ) = 43` |

## How to reproduce
1. Download Elkies' data file [`mv128.txt`](https://people.math.harvard.edu/~elkies/mv128.txt) into this folder. It is his work and is not redistributed here.
2. Run, with SageMath (tested on 10.8):
   - `sage mw128_paso1_punto.sage`
   - `sage mw128_paso2_gram.sage` (about 2 minutes, under 300 MB)
   - `sage mw128_paso3_discriminante.sage`
   - `sage mw128_paso3b_lll.sage`
   - `sage smith_lambda.sage`
3. To check the published Gram directly, without rebuilding: load `gram_MW128_v1.txt` into any CAS and check symmetry, evenness, `det = 2^120`, and the elementary divisors `1^32, 2^72, 4^24`.

The step-2 run uses a fixed random seed, `1205`.

**Credit.** The lattice MW128, its construction, its minimal norm 22, its discriminant `2^120` and the data file `mv128.txt` are N. D. Elkies' (Mordell–Weil lattices in characteristic 2, I and III). What this folder adds is an explicit Gram matrix computed from his data, and the test of [THE MW128 TEST](../THE_MW128_TEST.md).
