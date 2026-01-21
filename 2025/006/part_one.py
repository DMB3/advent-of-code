import common
import math

if __name__ == "__main__":
    for input_file in common.inputs:
        lines = []
        for line in common.read_file(input_file):
            pieces = []
            for piece in line.split(" "):
                if not piece:
                    continue
                pieces.append(piece)
            lines.append(pieces)
        lines = [lines[-1]] + lines[:-1]

        operations = []
        for x in range(len(lines[0])):
            operations.append([lines[0][x]])
            for y in range(len(lines) - 1):
                operations[x].append(lines[y + 1][x])

        print(input_file)
        result = 0
        for operation in operations:
            if operation[0] == "+":
                result += sum(int(x) for x in operation[1:])
            elif operation[0] == "*":
                result += math.prod(int(x) for x in operation[1:])
            else:
                raise ValueError("Unknown operation", operation[0])

        print(result)
