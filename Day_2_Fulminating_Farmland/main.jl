# Identify how far the machine has traveled based on a input program


function main()
    prg = "roygbv"

    data = read(joinpath(@__DIR__, "input.txt"), String)
    data = strip(data)

    dist = 0
    position = 1

    for c in data
        letter = 1

        # Find the position of the requested color
        for color in prg
            if c == color
                break
            end
            letter += 1
        end

        # Calculate the distance to the next waypoint
        if letter > position
            dist += letter - position
        else
            dist += 6 - position + letter
        end

        position = letter
    end

    println("The machine has traveled a distance of: ", dist)
end

main()

function main2()
    prg = "roygbv"

    data = read(joinpath(@__DIR__, "input.txt"), String)
    data = strip(data)

    # Count how many instructions of each color remain
    counts = zeros(Int, 6)

    for c in data
        for i in 1:6
            if c == prg[i]
                counts[i] += 1
            end
        end
    end

    dist = 0
    position = 1

    # Keep choosing the best available instruction
    for j in 1:length(data)

        best_distance = 0
        best_position = 0

        for i in 1:6
            if counts[i] > 0

                # Calculate distance to this color
                steps = i - position

                if steps <= 0
                    steps += 6
                end

                # Keep the instruction giving the largest distance
                if steps > best_distance
                    best_distance = steps
                    best_position = i
                end
            end
        end

        # Execute the chosen instruction
        dist += best_distance
        position = best_position
        counts[best_position] -= 1
    end

    println("The maximum distance is: ", dist)
end

main2()