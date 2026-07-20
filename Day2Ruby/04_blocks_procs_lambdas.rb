####################################################
# Blocks
####################################################

# Basic Block

[1, 2, 3].each do |number|
  puts number
end


# Block with Parameters

names = ["Ruby", "Rails", "Python"]

names.each do |name|
  puts "Language: #{name}"
end


# Block using curly braces

[1, 2, 3].each { |number| puts number }


####################################################
# yield
####################################################

def greet
  puts "Before Block"

  yield

  puts "After Block"
end

greet do
  puts "Inside Block"
end


# Yield with Arguments

def employee
  name = "John"

  yield(name)
end

employee do |name|
  puts "Employee Name: #{name}"
end


# Multiple Yields

def process
  yield("Ruby")
  yield("Rails")
end

process do |technology|
  puts technology
end


####################################################
# Blocks are Closures
####################################################

def counter
  count = 0

  return Proc.new do
    count += 1
  end
end

increment = counter

puts increment.call
puts increment.call
puts increment.call


####################################################
# Proc
####################################################

square = Proc.new do |number|
  number * number
end

puts square.call(5)


# Proc using lambda syntax

cube = proc do |number|
  number * number * number
end

puts cube.call(3)


####################################################
# Lambda
####################################################

multiply = lambda do |a, b|
  a * b
end

puts multiply.call(5, 10)


# Lambda using -> syntax

add = ->(a, b) {
  a + b
}

puts add.call(20, 30)


####################################################
# Proc vs Lambda Arity
####################################################

proc_example = Proc.new do |a, b|
  puts a
  puts b
end

proc_example.call(10)


lambda_example = lambda do |a, b|
  puts a
  puts b
end

# lambda_example.call(10)
# Gives ArgumentError because lambda checks arguments


####################################################
# Checking Arity
####################################################

example_proc = Proc.new { |a, b| }

example_lambda = lambda { |a, b| }


puts example_proc.arity

puts example_lambda.arity


####################################################
# Passing Blocks to Methods
####################################################

def calculate(number)
  yield(number)
end

result = calculate(5) do |num|
  num * 10
end

puts result


####################################################
# Custom Each Method using yield
####################################################

def custom_each(array)
  index = 0

  while index < array.length
    yield(array[index])
    index += 1
  end
end


custom_each([10,20,30]) do |value|
  puts value
end