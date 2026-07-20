# Range Creation

range = 1..5

puts range


# Inclusive Range (..)

numbers = (1..5)

numbers.each do |number|
  puts number
end


# Exclusive Range (...)

numbers = (1...5)

numbers.each do |number|
  puts number
end


# Range Conversion to Array

range = (1..5)

p range.to_a


# Checking Range Inclusion

numbers = 1..10

puts numbers.include?(5)

puts numbers.include?(15)


# Range Min and Max

range = 10..50

puts range.min

puts range.max


# String Range

letters = "a".."e"

letters.each do |letter|
  puts letter
end


####################################################
# Enumerable Methods
####################################################


numbers = [1, 2, 3, 4, 5]


# each

numbers.each do |number|
  puts number
end


# map

squares = numbers.map do |number|
  number * number
end

p squares


# collect (same as map)

result = numbers.collect do |number|
  number + 10
end

p result


# select

even_numbers = numbers.select do |number|
  number.even?
end

p even_numbers


# reject

odd_numbers = numbers.reject do |number|
  number.even?
end

p odd_numbers


# find

value = numbers.find do |number|
  number > 3
end

puts value


# find_all

values = numbers.find_all do |number|
  number > 2
end

p values


# any?

puts numbers.any? do |number|
  number > 4
end


# all?

puts numbers.all? do |number|
  number > 0
end


# none?

puts numbers.none? do |number|
  number < 0
end


# count

puts numbers.count


puts numbers.count do |number|
  number.even?
end


# reduce / inject

sum = numbers.reduce(0) do |total, number|
  total + number
end

puts sum


# reduce for multiplication

product = numbers.reduce(1) do |result, number|
  result * number
end

puts product


# each_with_object

result = numbers.each_with_object([]) do |number, array|
  array << number * 2
end

p result


# partition

even, odd = numbers.partition do |number|
  number.even?
end

p even
p odd


# group_by

students = [
  {name: "John", grade: "A"},
  {name: "Sam", grade: "B"},
  {name: "Alice", grade: "A"}
]

grouped = students.group_by do |student|
  student[:grade]
end

p grouped


# sort

values = [5, 2, 8, 1]

p values.sort


# sort_by

names = ["Ruby", "Java", "Python"]

p names.sort_by do |name|
  name.length
end


# max and min

numbers = [10, 20, 5, 30]

puts numbers.max

puts numbers.min


# sum

puts numbers.sum


####################################################
# Lazy Enumerators
####################################################


# Normal Enumerator

enumerator = [1, 2, 3].each

puts enumerator.next
puts enumerator.next


# Lazy Enumeration

result = (1..Float::INFINITY)
          .lazy
          .select { |number| number.even? }
          .first(5)

p result


# Lazy map

values = (1..Float::INFINITY)
          .lazy
          .map { |number| number * 2 }
          .first(5)

p values