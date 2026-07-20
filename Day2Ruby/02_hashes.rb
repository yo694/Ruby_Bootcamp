# Hash Creation

empty_hash = {}

puts empty_hash


student = {
  name: "John",
  age: 22,
  course: "Ruby"
}

puts student


# Hash with String Keys

employee = {
  "name" => "Alice",
  "role" => "Developer"
}

puts employee


# Accessing Hash Values

student = {
  name: "Yogitha",
  age: 22,
  city: "Hyderabad"
}

puts student[:name]
puts student[:age]


# Adding New Key-Value Pair

student[:company] = "Knoh"

puts student


# Updating Values

student[:age] = 23

puts student


# Removing Key

student.delete(:city)

puts student


# Hash Size

puts student.length
puts student.size


# Checking Keys and Values

puts student.key?(:name)

puts student.value?("Yogitha")


# Fetch Value

puts student.fetch(:name)


# Default Values

hash = Hash.new("Not Found")

puts hash[:name]


# Iterating Hash

employee = {
  name: "John",
  role: "Developer",
  experience: 2
}

employee.each do |key, value|
  puts "#{key}: #{value}"
end


# Each Key

employee.each_key do |key|
  puts key
end


# Each Value

employee.each_value do |value|
  puts value
end


# Transforming Hash

numbers = {
  a: 1,
  b: 2,
  c: 3
}

result = numbers.transform_values do |value|
  value * 10
end

puts result


# Transform Keys

data = {
  name: "Ruby",
  language: "Programming"
}

result = data.transform_keys do |key|
  key.to_s.upcase
end

puts result


# Merge Hashes

hash1 = {
  name: "John",
  age: 25
}

hash2 = {
  city: "Hyderabad",
  role: "Developer"
}

merged = hash1.merge(hash2)

puts merged


# Hash Deletion

numbers = {
  a: 10,
  b: 20,
  c: 30
}

numbers.delete_if do |key, value|
  value > 15
end

puts numbers


# Selecting Hash Values

scores = {
  ruby: 90,
  java: 70,
  python: 85
}

selected = scores.select do |language, score|
  score > 80
end

puts selected


# Rejecting Values

result = scores.reject do |language, score|
  score < 80
end

puts result


# Grouping Data

students = [
  {name: "John", grade: "A"},
  {name: "Alice", grade: "B"},
  {name: "Sam", grade: "A"}
]

grouped = students.group_by do |student|
  student[:grade]
end

puts grouped


# Counting Occurrences

languages = [
  "Ruby",
  "Java",
  "Ruby",
  "Python",
  "Ruby"
]

count = languages.tally

puts count


# Hash Keys and Values

details = {
  name: "Ruby",
  version: 3.3
}

puts details.keys

puts details.values


# Converting Hash to Array

hash = {
  a: 1,
  b: 2
}

p hash.to_a


# Symbol to String

symbol_hash = {
  name: "Ruby"
}

string_hash = symbol_hash.stringify_keys rescue nil