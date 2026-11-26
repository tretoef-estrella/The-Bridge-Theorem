# mw128_comun.sage — common definitions for building Elkies' MW128 (Grepy el Foliador, 26 Nov 2026).
# Curve E: y^2 + y = x^3 + t^65 + a6 over K = k(t), k = GF(2^12) with modulus g^12+g^6+g^4+g+1
# (the field representation of Elkies' file mv128.txt). Height: h(P) = degree of x(P) as a rational function
# (Elkies III, Thm (ii)); pairing <P,Q> = (h(P+Q) - h(P) - h(Q))/2.
import time

RX.<X> = GF(2)[]
k.<g> = GF(2^12, modulus=X^12 + X^6 + X^4 + X + 1)
assert g.multiplicative_order() == 4095
A6 = g^11
assert A6.trace() == 1          # Elkies: g^11 is a trace-1 element; any trace-1 a6 gives an isomorphic curve
Pt.<t> = PolynomialRing(k)
K = Pt.fraction_field()
E = EllipticCurve(K, [0, 0, 1, 0, t^65 + A6])

def hexk(s):
    return k.from_integer(int(s, 16))

def isqrt(z):                    # inverse Frobenius in GF(2^12)
    return z^(2^11)

def eta_coef(xc, j):
    """coefficient of t^j in x^3 + t^65 + a6, x given by coefficient list xc[0..22] (None = unknown -> error)"""
    s = k(0)
    for i2 in range(0, 23):
        i1 = j - 2*i2
        if 0 <= i1 <= 22:
            s += xc[i1] * xc[i2]^2
    if j == 65: s += 1
    if j == 0: s += A6
    return s

def chain_value(xc, j0):
    """Elkies (14): sum_m eta_{2^m j0}^(2^-m)"""
    v = k(0); m = 0; j = j0
    while j <= 66:
        z = eta_coef(xc, j)
        for _ in range(m): z = isqrt(z)
        v += z; m += 1; j *= 2
    return v

def chain_indices(j0):
    idx = set(); j = j0
    while j <= 66:
        for i2 in range(0, 23):
            i1 = j - 2*i2
            if 0 <= i1 <= 22:
                idx.add(i1); idx.add(i2)
        j *= 2
    return idx

KALL = list(k)

def reconstruct_x(x21, x17, x13, x9, x5, x1, x0):
    """Solve Elkies' conditions (14) for the unknown coefficients of x (degree 22), one unknown at a time."""
    xc = [None]*23
    for i, v in [(21, x21), (17, x17), (13, x13), (9, x9), (5, x5), (1, x1), (0, x0)]:
        xc[i] = v
    pending = [j0 for j0 in range(65, 0, -2)]
    progress = True
    while pending and progress:
        progress = False
        for j0 in list(pending):
            unk = sorted(i for i in chain_indices(j0) if xc[i] is None)
            if len(unk) == 0:
                pending.remove(j0); progress = True
            elif len(unk) == 1:
                u = unk[0]; sols = []
                for z in KALL:
                    xc[u] = z
                    if chain_value(xc, j0) == 0:
                        sols.append(z)
                xc[u] = None
                if len(sols) == 1:
                    xc[u] = sols[0]; pending.remove(j0); progress = True
                elif len(sols) == 0:
                    raise ValueError("no solution for x_%d at j0=%d" % (u, j0))
                # several solutions: leave for later
    if any(v is None for v in xc):
        raise ValueError("unresolved coefficients: %s" % [i for i, v in enumerate(xc) if v is None])
    bad = [j0 for j0 in range(1, 66, 2) if chain_value(xc, j0) != 0]
    if bad:
        raise ValueError("conditions (14) fail at j0 = %s" % bad)
    return xc

def solve_y(xc):
    """y with y^2 + y = x^3 + t^65 + a6, y in k[t]; bottom-up recursion, checks deg y <= 33."""
    eta = [eta_coef(xc, j) for j in range(67)]
    assert eta[0].trace() == 0
    y0 = [z for z in KALL if z^2 + z == eta[0]][0]
    yc = [k(0)]*67
    yc[0] = y0
    for j in range(1, 67):
        yc[j] = eta[j] + (yc[j//2]^2 if j % 2 == 0 else k(0))
    assert all(yc[j] == 0 for j in range(34, 67)), "y has degree > 33"
    return yc[:34]

def point_from_coeffs(xc, yc):
    return E(K(Pt(xc)), K(Pt(yc)))

def h(P):
    if P.is_zero(): return 0
    x = P[0]
    return max(x.numerator().degree(), x.denominator().degree())

def pair(P, Q):
    s = h(P + Q) - h(P) - h(Q)
    assert s % 2 == 0
    return s // 2

# ---- automorphisms (Elkies I, list in mv128.txt) ----
F4 = [z for z in KALL if z^4 == z]
OMEGA = [z for z in F4 if z not in (k(0), k(1))][0]

def subs_t(f, expr):
    f = K(f)
    return K(f.numerator()(expr)) / K(f.denominator()(expr))

def rho(P, a):                      # t -> a t, a^65 = 1
    assert a^65 == 1
    return E(subs_t(P[0], a*t), subs_t(P[1], a*t))

def tau(P, b):                      # t -> t + b, y -> y + s_b(t) + e
    s = sum(b^(64 * 2^i) * t^(2^i) for i in range(6))
    e = [z for z in KALL if z^2 + z == b^65][0]
    return E(subs_t(P[0], t + b), subs_t(P[1], t + b) + K(s) + e)

def mulx(P, w):                     # x -> w x, w^3 = 1
    return E(w * P[0], P[1])

def q8(P, c):                       # x -> x + c, y -> y + c^2 x + d  (c in F4*, d^2 + d = c^3)
    d = [z for z in KALL if z^2 + z == c^3][0]
    return E(P[0] + c, P[1] + c^2 * P[0] + d)

def frob(P):                        # Galois: coefficients z -> z^2, then y -> y + a6
    def fr(f):
        f = K(f)
        n = Pt([c^2 for c in f.numerator().list()]); dd = Pt([c^2 for c in f.denominator().list()])
        return K(n) / K(dd)
    return E(fr(P[0]), fr(P[1]) + A6)

def phi(P):                         # inseparable 2-isogeny, phi^2 = -2
    return E(P[0]^2, P[1]^2 + t^65 + A6)

def read_reps(path):
    reps = []
    sec = 0
    for line in open(path):
        if line.startswith("x21 x13"):
            sec += 1; continue
        parts = line.split()
        if len(parts) == 7 and all(len(p) == 3 for p in parts[:6]):
            x21, x13, x9, x5, x1, x0 = [hexk(p) for p in parts[:6]]
            x17 = k(0) if sec == 1 else g^11 * x21^7
            reps.append((x21, x17, x13, x9, x5, x1, x0, int(parts[6])))
    return reps
