# STEP 2: build the Gram matrix of MW128 from minimal vectors (Elkies' orbit representatives + automorphisms).
# Phase A: greedy 128 independent minimal vectors (the frame), Gram G0 (det = 2^120 * index^2).
# Phase B: add more minimal vectors; enlarge the Z-span (rational coordinates in the frame, HNF) until det = 2^120,
#          which by Elkies III Thm (iv) means the span IS M.  Checkpoints to disk.
load("mw128_comun.sage")
import random
BASE = "./"
T0 = time.time()
random.seed(int(1205)); set_random_seed(int(1205))
reps = read_reps(BASE + "mv128.txt")
NREP = 48
chosen = sorted(set([int(i * len(reps) / NREP) for i in range(NREP)]))
base_pts = []
for i in chosen:
    xc = reconstruct_x(*reps[i][:7]); yc = solve_y(xc)
    base_pts.append((i, point_from_coeffs(xc, yc)))
print("reconstructed %d reps in %.0fs" % (len(base_pts), time.time() - T0), flush=True)

A65 = [g^(63*i) for i in range(65)]
F4s = [z for z in F4 if z != 0]
def random_image():
    i, P = random.choice(base_pts)
    word = []
    for _ in range(random.randint(int(0), int(11))):
        P = frob(P)
    word.append("frob")
    c = random.choice([None] + F4s)
    if c is not None: P = q8(P, c); word.append("q8")
    if random.random() < 0.67: P = mulx(P, random.choice([OMEGA, OMEGA^2])); word.append("mulx")
    a = random.choice(A65); P = rho(P, a)
    b = k.random_element(); P = tau(P, b)
    if random.random() < 0.5: P = -P
    assert h(P) == 22
    return (i, P)

# ---- Phase A ----
frame = []; G0 = []
cand = 0
while len(frame) < 128:
    cand += 1
    i, v = random_image()
    p = [pair(b, v) for b in frame]
    n = len(frame)
    M = matrix(ZZ, n + 1, n + 1)
    for r in range(n):
        for s in range(n): M[r, s] = G0[r][s]
        M[r, n] = p[r]; M[n, r] = p[r]
    M[n, n] = 22
    if M.rank() == n + 1:
        frame.append(v); G0 = [list(M.row(r)) for r in range(n + 1)]
    if cand % 50 == 0:
        print("  phase A: candidates %d, frame %d, %.0fs" % (cand, len(frame), time.time() - T0), flush=True)
G0 = matrix(ZZ, G0)
d0 = G0.det()
print("PHASE A done: candidates %d, det G0 = %s, %.0fs" % (cand, factor(d0), time.time() - T0), flush=True)
save((G0, [(P[0], P[1]) for P in frame]), BASE + "mw128_frame.sobj")

# ---- Phase B ----
G0inv = G0.inverse()
T = identity_matrix(QQ, 128)
TARGET = 2^120
def detL(T): return T.det()^2 * d0
added = 0; tested = 0
while detL(T) != TARGET and time.time() - T0 < 1050:
    tested += 1
    i, v = random_image()
    p = vector(QQ, [pair(b, v) for b in frame])
    c = G0inv * p
    z = c * T.inverse()
    if all(zz.denominator() == 1 for zz in z):
        continue
    D = lcm([e.denominator() for e in list(T.list()) + list(c)])
    Mi = (D * T.stack(matrix(QQ, c))).change_ring(ZZ)
    H = Mi.echelon_form()
    H = H.matrix_from_rows([r for r in range(H.nrows()) if not H.row(r).is_zero()])
    T = H.change_ring(QQ) / D
    added += 1
    print("  phase B: tested %d, enlarged %d times, det L = %s, %.0fs" % (tested, added, factor(detL(T)), time.time() - T0), flush=True)
GL = T * G0 * T.transpose()
ok = GL.denominator() == 1
print("PHASE B end: tested %d, det L = %s, Gram integral: %s, %.0fs" % (tested, factor(detL(T)), ok, time.time() - T0), flush=True)
save((G0, T), BASE + "mw128_lattice.sobj")
if detL(T) == TARGET and ok:
    GL = GL.change_ring(ZZ)
    save(GL, BASE + "mw128_gram_M.sobj")
    print("GRAM OF M SAVED. even:", all(GL[i, i] % 2 == 0 for i in range(128)), " min diag:", min(GL.diagonal()))
print("TOTAL %.0fs" % (time.time() - T0))
