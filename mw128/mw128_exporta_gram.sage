BASE = "./"
GL = load(BASE + "mw128_gram_M.sobj")
with open(BASE + "gram_MW128_v1.txt", "w") as f:
    f.write("128\n")
    for i in range(128):
        f.write(" ".join(str(GL[i, j]) for j in range(128)) + "\n")
print("written")
