import sys

total = 0
unique_words = set()
current_key = None

for line in sys.stdin:
    key, word = line.strip().split("\t", 1)

    if current_key is not None and current_key != key:
        print(current_key, total, len(unique_words), sep="\t")
        total = 0
        unique_words.clear()

    current_key = key
    unique_words.add(word)
    total += 1

if current_key is not None:
    print(current_key, total, len(unique_words), sep="\t")
