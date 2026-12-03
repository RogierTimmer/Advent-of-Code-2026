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