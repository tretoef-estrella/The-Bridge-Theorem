# STEP 3: discriminant group of the constructed M, the length test l(A_M) <= 56, and the group-theoretic
# part of the gluing condition against A_Lambda.
BASE = "./"
from collections import Counter
GL = load(BASE + "mw128_gram_M.sobj")
print("rank", GL.nrows(), " symmetric", GL.is_symmetric(), " even", all(GL[i, i] % 2 == 0 for i in range(128)))
d = GL.det(); print("det =", factor(d))
# LLL sanity check (the minimum 22 itself is Elkies' theorem)
U = GL.LLL_gram()          # U with U^T * GL * U LLL-reduced (Sage's orientation)
R = U.transpose() * GL * U
print("LLL: min diagonal of reduced Gram =", min(R.diagonal()), " (Elkies: min norm 22)")
ed = GL.elementary_divisors()
cM = Counter(e for e in ed if e != 1)
print("A_M invariant factors:", sorted(cM.items()))
lM = sum(cM.values())
print("l(A_M) =", lM, " log2|A_M| =", sum(v * log(e, 2) for e, v in cM.items()))
print("LENGTH TEST l(A_M) <= 56 :", "PASSES" if lM <= 56 else "FAILS -> MW128 CANNOT embed primitively in Lambda")
# genus symbol (QuadraticForm on 2*GL reads every scale one step up; calibrated on A2 in test_small3.sage)
Q = QuadraticForm(ZZ, 2 * GL)
print("genus of 2*GL (shift scales down by one for GL):", Q.global_genus_symbol())
