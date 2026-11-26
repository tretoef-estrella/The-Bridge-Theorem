from collections import Counter
with open("gram_L0sat_141_v1.txt") as f:
    n = int(f.readline())
    rows = [[int(x) for x in f.readline().split()] for _ in range(n)]
G = matrix(ZZ, n, n, rows)
ed = G.elementary_divisors()
c = Counter(d for d in ed if d != 1)
print("unit divisors:", sum(1 for d in ed if d == 1))
print("non-unit elementary divisors:", sorted(c.items()))
print("length l(A) =", sum(c.values()), " log2|A| =", sum(v*log(k,2) for k,v in c.items()))
