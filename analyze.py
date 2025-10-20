from collections import Counter
import sys

lines = sys.stdin.readlines()
addrs = [int(x, 16) for x in lines]
addrs = [((x >> 21) << 21) for x in addrs]
counts = Counter(addrs)

pthresh = 500
thresh = 15
plot_points = "tlb_misses.txt"
headerform = "addrs.txt"
if len(sys.argv) >= 3:
    thresh = int(sys.argv[1])
    plot_points = sys.argv[2]
if len(sys.argv) == 4:
    headerform = sys.argv[3]
if len(sys.argv) == 5:
    pthresh = sys.argv[4]

counts_ = counts.most_common(pthresh)
addrs = [x for x, count in counts_.items() if count > thresh]

with open("hugepages.txt", "w") as f, open(headerform, "w") as a:
    for addr in addrs:
        a.write(f"allocate_huge_page({addr});\n")
        f.write(f"{addr}\n")
        print(f"{addr}")
with open(plot_points, "w") as f:
    for addr, count in sorted(counts.items()):
        f.write(f"{addr} {count}\n")
