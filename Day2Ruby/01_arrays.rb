# Array Creation

empty_array = []

puts empty_array

numbers = [1, 2, 3, 4, 5]

puts numbers

mixed_array = [10, "Ruby", true, :symbol]

puts mixed_array


# Array.new

array = Array.new(3)

p array

array_with_value = Array.new(3, "Ruby")

p array_with_value


# Accessing Array Elements

languages = ["Ruby", "Java", "Python"]

puts languages[0]
puts languages[1]

puts languages.first
puts languages.last


# Negative Indexing

numbers = [10, 20, 30, 40]

puts numbers[-1]
puts numbers[-2]


# Array Size

items = ["Laptop", "Mobile", "Tablet"]

puts items.length
puts items.size


# Adding Elements

fruits = ["Apple", "Banana"]

fruits << "Orange"

p fruits


fruits.push("Mango")

p fruits


fruits.unshift("Grapes")

p fruits


# Removing Elements

numbers = [1, 2, 3, 4, 5]

numbers.pop

p numbers


numbers.shift

p numbers


numbers.delete(3)

p numbers


# Updating Array Values

colors = ["Red", "Blue", "Green"]

colors[1] = "Yellow"

p colors


# Array Mutation Methods

names = ["ruby", "java"]

names.map! do |name|
  name.upcase
end

p names


# Insert Element

numbers = [1, 2, 4]

numbers.insert(2, 3)

p numbers


# Combining Arrays

array1 = [1, 2, 3]

array2 = [4, 5, 6]

result = array1 + array2

p result


# Array Intersection

a = [1, 2, 3, 4]

b = [3, 4, 5, 6]

p a & b


# Array Union

p a | b


# Array Difference

p a - b


# Searching Elements

numbers = [10, 20, 30, 40]

puts numbers.include?(20)

puts numbers.index(30)


# Find Element

result = numbers.find do |number|
  number > 25
end

puts result


# Select Elements

even_numbers = numbers.select do |number|
  number.even?
end

p even_numbers


# Reject Elements

odd_removed = numbers.reject do |number|
  number.even?
end

p odd_removed


# Sorting Arrays

values = [5, 2, 8, 1, 3]

p values.sort


# Reverse Sorting

p values.sort.reverse


# Custom Sorting

names = ["Ruby", "Java", "Python", "Go"]

p names.sort_by { |name| name.length }


# Reverse Array

numbers = [1, 2, 3, 4]

p numbers.reverse


# Flatten Array

nested = [[1, 2], [3, 4], [5]]

p nested.flatten


# Joining Array

words = ["Ruby", "is", "awesome"]

puts words.join(" ")


# Iterating Array

languages = ["Ruby", "Rails", "PostgreSQL"]

languages.each do |language|
  puts language
end


# Each with Index

languages.each_with_index do |language, index|
  puts "#{index}: #{language}"
end