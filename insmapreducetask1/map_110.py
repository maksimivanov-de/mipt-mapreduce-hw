import random
import sys

for line in sys.stdin:
    id = line.strip()
    key = random.random()
    print(f"{key:.9f}\t{id}")
