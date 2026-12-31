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

def find_biggest_distance(current_colour, instruction_set, pattern):
    start_index = pattern.next_index_of(current_colour, 0)
    distances = []
    for colour in instruction_set:
        end_index = pattern.next_index_of(colour, start_index )
        if end_index < 0:
            end_index = len(pattern.repeating_pattern) + end_index
        distances.append((end_index - start_index, colour))

    distances.sort()
    # print("At", current_colour, "with", instruction_set, "distances to", pattern.repeating_pattern, "is", distances)
    best = distances[-1][1]

    return best, instruction_set.replace(best, "", 1)

def reorganize(repeating, instructions):
    result = ""
    instructions_left = instructions
    current_colour = "r"
    while len(instructions_left) > 0:
        current_colour, instructions_left = find_biggest_distance(current_colour, instructions_left, repeating)
        result += current_colour
    return result

if __name__ == "__main__":
    repeating_pattern = RepeatingPattern("roygbv")

    for input_file in common.inputs:
        for line in common.read_file(input_file):
            reorganized = reorganize(repeating_pattern, line)
            print(line, reorganized, "\n\tTotal travel distance was", get_travelled_distance(repeating_pattern, reorganized))
