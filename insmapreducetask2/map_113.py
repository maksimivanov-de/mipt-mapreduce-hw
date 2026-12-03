import re
import sys

for line in sys.stdin:
    article_id, text = line.split("\t", 1)
    clean_text = re.sub(r"[^A-Za-z\s]", "", text).lower()
    for word in clean_text.split():
        if len(word) >= 3:
            new_word = sorted(word)
            key = "".join(new_word)
            print(key, word, sep="\t")
