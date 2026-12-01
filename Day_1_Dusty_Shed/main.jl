# Identify the three most common IDs in the list

using CSV
using DataFrames
using StatsBase


# Read the data from a CSV file
input = open(joinpath(@__DIR__, "input.txt"), "r")
data = CSV.read(input, DataFrame, header=false)
close(input)

# Count the occurrences of each ID
id_counts = countmap(data[!, 1])

# Get the three most common IDs
most_common_ids = sort(collect(id_counts), by = x -> x[2], rev = true)[1:3]

print("The three most common IDs are: ", most_common_ids, "\n")

# Multiply the three most common IDs together and print the result
result = prod(first.(most_common_ids))

println("Product of the three most common IDs: ", result)

# First ⭐ earned


# Do the same, but this time, find the three least common IDs in the list
least_common_ids = sort(collect(id_counts), by = x -> x[2], rev = false)[1:3]

print("The three least common IDs are: ", least_common_ids, "\n")

# Multiply the three least common IDs together and print the result
result = prod(first.(least_common_ids))

println("Product of the three least common IDs: ", result)

# Second ⭐ earned, end of the day 1 challenge