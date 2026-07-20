# while Loop

count = 1

while count <= 5
  puts "Count: #{count}"
  count += 1
end


# while Loop with Array

numbers = [10, 20, 30]

index = 0

while index < numbers.length
  puts numbers[index]
  index += 1
end


# until Loop

number = 1

until number > 5
  puts "Number: #{number}"
  number += 1
end


# until Loop with Condition

password = ""

until password == "ruby123"
  puts "Waiting for correct password..."
  password = "ruby123"
end

puts "Access Granted"


# loop do

i = 1

loop do
  puts "Loop value: #{i}"

  i += 1

  break if i > 5
end


# loop with next

i = 0

loop do
  i += 1

  next if i == 3

  puts i

  break if i == 5
end


# Integer Iterator - times

5.times do |number|
  puts "Times: #{number}"
end


# times with variable

3.times do
  puts "Ruby Programming"
end


# upto Iterator

1.upto(5) do |number|
  puts "Upto: #{number}"
end


# downto Iterator

5.downto(1) do |number|
  puts "Downto: #{number}"
end


# step Iterator

0.step(10, 2) do |number|
  puts "Step: #{number}"
end


# for-in Loop

names = ["Alice", "Bob", "John"]

for name in names
  puts name
end


# each Iterator

numbers = [1, 2, 3, 4, 5]

numbers.each do |number|
  puts number
end


# each with Index

languages = ["Ruby", "Java", "Python"]

languages.each_with_index do |language, index|
  puts "#{index}: #{language}"
end


# Nested Loop

for i in 1..3
  for j in 1..3
    puts "i=#{i}, j=#{j}"
  end
end


# Loop through Hash

employee = {
  name: "John",
  role: "Developer",
  experience: 2
}

employee.each do |key, value|
  puts "#{key}: #{value}"
end


# Filtering using each

numbers = [1, 2, 3, 4, 5, 6]

numbers.each do |number|
  if number.even?
    puts "#{number} is Even"
  end
end


# Collecting values using each

squares = []

(1..5).each do |number|
  squares << number * number
end

puts squares


# Range Iteration

(1..5).each do |number|
  puts "Range value: #{number}"
end


# Infinite Loop Example with Break

counter = 1

loop do
  puts counter

  counter += 1

  break if counter > 3
end