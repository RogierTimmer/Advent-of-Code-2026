# Search for Squares in a forest of trees

data = read(joinpath(@__DIR__, "input.txt"), String)
data = split(strip(data), '\n')

N_trees = 0

for i in 1:length(data)
    for j in 1:length(data[i])

        if data[i][j] == '#'

            # Search for trees to the right
            for k in j+1:length(data[i])

                if data[i][k] == '#'

                    # Calculate square side length
                    x = k - j
                    y = x

                    # Check whether the square fits inside the grid
                    if i+y <= length(data) && j+x <= length(data[i])

                        # Check the other two corners
                        if data[i+y][j] == '#' && data[i+y][j+x] == '#'
                            global N_trees += 1
                        end

                    end
                end
            end
        end
    end
end

println("Total number of squares found: ", N_trees)

# First ⭐ earned


# Second part, also rotations are allowed

# Store all tree coordinates
trees = Set{Tuple{Int,Int}}()

for (i, row) in enumerate(data)
    for (j, char) in enumerate(row)
        if char == '#'
            push!(trees, (i, j))
        end
    end
end

# Store unique squares in a set representation such that if we find the same square in a different order, it is not counted twice
squares = Set{NTuple{4,Tuple{Int,Int}}}()

# Convert trees to a vector
tree_list = collect(trees)

# Consider every pair of trees
for a in 1:length(tree_list)
    for b in a+1:length(tree_list)

        r1, c1 = tree_list[a]
        r2, c2 = tree_list[b]

        dr = r2 - r1
        dc = c2 - c1

        # Try both 90-degree rotations
        for sign in (-1, 1)

            # Calculate the other two corners
            r3 = r1 - sign*dc
            c3 = c1 + sign*dr

            r4 = r2 - sign*dc
            c4 = c2 + sign*dr

            # Check whether both corners contain trees
            if (r3, c3) in trees && (r4, c4) in trees

                # Sort coordinates
                corners = sort([(r1,c1), (r2,c2), (r3,c3), (r4,c4)])

                push!(squares, Tuple(corners))
            end
        end
    end
end

println("Total number of squares found: ", length(squares))

# Second ⭐ earned
