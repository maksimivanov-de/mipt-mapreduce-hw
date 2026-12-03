import random
import sys

ids = []

target_size = random.randint(1, 5)

for line in sys.stdin:
    key, value = line.strip().split("\t")
    ids.append(value)
    if len(ids) == target_size:
        print(",".join(ids))
        ids.clear()
        target_size = random.randint(1, 5)
if ids:
    print(",".join(ids))
