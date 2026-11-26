# STEP 3b: LLL sanity check of the constructed Gram (orientation fixed: U^T G U).
BASE = "./"
GL = load(BASE + "mw128_gram_M.sobj")
U = GL.LLL_gram()
R = U.transpose() * GL * U
print("U unimodular:", abs(U.det()) == 1, " reduced Gram det:", factor(R.det()))
dg = sorted(R.diagonal())
print("LLL reduced diagonal: min", dg[0], " first ten", dg[:10], " (Elkies: min norm 22; no vector may be shorter)")
print("all diagonal >= 22:", dg[0] >= 22)
