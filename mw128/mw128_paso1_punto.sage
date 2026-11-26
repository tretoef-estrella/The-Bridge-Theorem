# STEP 1: rebuild minimal points from Elkies' file and check the arithmetic (height formula, automorphisms).
load("mw128_comun.sage")
T0 = time.time()
reps = read_reps("./mv128.txt")
print("reps:", len(reps), " x17=0:", sum(1 for r in reps if r[1] == 0), " S-sum check:", sum(QQ(1)/r[7] for r in reps))
P = {}
for idx in [0, 1, 2, 1600]:
    r = reps[idx]
    t1 = time.time()
    xc = reconstruct_x(*r[:7])
    yc = solve_y(xc)
    Q = point_from_coeffs(xc, yc)
    P[idx] = Q
    print("rep", idx, "S=%d" % r[7], "h =", h(Q), " deg x,y =", Q[0].numerator().degree(), Q[1].numerator().degree(), " %.1fs" % (time.time()-t1))
P0 = P[0]
print("x(P0) =", Pt(P0[0].numerator()))
print("h(-P0) =", h(-P0), " h(2P0) =", h(2*P0), " h(phi P0) =", h(phi(P0)), " h(phi^2 P0 + 2P0) =", h(phi(phi(P0)) + 2*P0))
a = g^63          # order 65
print("h(rho) =", h(rho(P0, a)), " h(tau) =", h(tau(P0, g^5)), " h(mulx) =", h(mulx(P0, OMEGA)), " h(q8) =", h(q8(P0, OMEGA)), " h(frob) =", h(frob(P0)))
t1 = time.time(); R = P0 + P[1600]; dt = time.time() - t1
print("one addition: %.4fs" % dt)
A, B, C = P0, P[1], rho(P[2], a)
print("<A,A> =", pair(A, A), " <A,B> =", pair(A, B), " <B,A> =", pair(B, A))
print("bilinear: <A,B+C> - <A,B> - <A,C> =", pair(A, B + C) - pair(A, B) - pair(A, C))
print("<phiA,phiB> - 2<A,B> =", pair(phi(A), phi(B)) - 2*pair(A, B))
print("TOTAL %.1fs" % (time.time() - T0))
