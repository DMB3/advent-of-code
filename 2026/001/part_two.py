import common

from collections import Counter

if __name__ == "__main__":
    for input_file in common.inputs:
        print(input_file)

        counts = Counter()
        for line in common.read_file(input_file):
            numeric = int(line)
            counts[int(line)] += 1

        result = 1
        for numeric, occurrences in counts.most_common()[-3:]:
            result *= numeric

        print(counts.most_common()[-3:], result)
