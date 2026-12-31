import common

def run_through_map(the_map):
    map_size = len(the_map)
    print("New map with size", map_size)
    tree_locations = []
    for map_y, map_row in enumerate(the_map):
        for map_x, map_column in enumerate(map_row):
            if map_column == "#":
                tree_locations.append((map_x, map_y))

    total_trees_found = 0
    for tree_location in tree_locations:
        tree_x, tree_y = tree_location
        # print("\tThere is a tree at", tree_location)
        for addition in range(1, map_size):
            for expected_coordinates in [
                (tree_x + addition, tree_y),
                (tree_x, tree_y + addition),
                (tree_x + addition, tree_y + addition),
            ]:
                # print("\t\tChecking if there is a tree at", expected_coordinates)
                expected_x, expected_y = expected_coordinates
                trees_found = True
                if (expected_x, expected_y) not in tree_locations:
                    trees_found = False
                    # print("NO!")
                    break
            if trees_found:
                # print("\t\tTree found with", addition)
                total_trees_found += 1

    print(total_trees_found)

if __name__ == "__main__":
    for input_file in common.inputs:
        this_map = []
        for line in common.read_file(input_file):
            if line == "":
                run_through_map(this_map)
                this_map = []
            else:
                this_map.append(line)
