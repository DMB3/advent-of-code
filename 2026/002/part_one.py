import common

class RepeatingPattern(object):
    def __init__(self, pattern):
        self.repeating_pattern = pattern

    def __getitem__(self, item):
        index = int(item)
        while index >= len(self.repeating_pattern):
            index -= len(self.repeating_pattern)

        return self.repeating_pattern[index]

    def next_index_of(self, item, current_index):
        the_index = current_index + 1
        while True:
            if self[the_index] == item:
                return the_index

            the_index += 1

def get_travelled_distance(repeating, instructions):
    current_location = 0
    travelled_distance = 0
    for instruction in instructions:
        # print("Instruction is", instruction)
        next_location = repeating.next_index_of(instruction, current_location)
        # print("Next location is", next_location)
        travelled_distance += (next_location - current_location)
        current_location = next_location

    return travelled_distance

if __name__ == "__main__":
    repeating_pattern = RepeatingPattern("roygbv")

    for input_file in common.inputs:
        for line in common.read_file(input_file):
            print(line, "\n\tTotal travel distance was", get_travelled_distance(repeating_pattern, line))
