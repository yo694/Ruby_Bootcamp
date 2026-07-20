# Basic Method

def greet
  puts "Hello Ruby"
end

greet


# Method with Argument

def greet_user(name)
  puts "Hello #{name}"
end

greet_user("Yogitha")


# Multiple Arguments

def add(a, b)
  puts a + b
end

add(10, 20)


# Default Arguments

def welcome(name = "Guest")
  puts "Welcome #{name}"
end

welcome
welcome("John")


# Multiple Default Arguments

def employee(name = "Unknown", role = "Developer")
  puts "#{name} - #{role}"
end

employee
employee("Alice", "Tester")


# Keyword Arguments

def user_details(name:, age:)
  puts "Name: #{name}"
  puts "Age: #{age}"
end

user_details(name: "Rahul", age: 25)


# Keyword Arguments with Default Values

def profile(name:, city: "Hyderabad")
  puts "#{name} lives in #{city}"
end

profile(name: "John")

profile(name: "Sam", city: "Bangalore")


# Splat Arguments (*args)

def total(*numbers)
  puts numbers
  puts numbers.sum
end

total(10, 20, 30)

total(1, 2, 3, 4, 5)


# Splat with Other Arguments

def student_details(name, *subjects)
  puts name
  puts subjects
end

student_details("Alice", "Ruby", "SQL", "Git")


# Double Splat Arguments (**kwargs)

def settings(**options)
  puts options
end

settings(language: "Ruby", level: "Beginner")


# Combining Arguments

def details(name, age = 20, *skills, role:)
  puts name
  puts age
  puts skills
  puts role
end

details(
  "John",
  25,
  "Ruby",
  "Rails",
  role: "Developer"
)


# Implicit Return

def square(number)
  number * number
end

result = square(5)

puts result


# Explicit Return

def check_age(age)
  return "Adult" if age >= 18

  "Minor"
end

puts check_age(20)
puts check_age(15)


# Multiple Return Values

def user_information
  name = "Alice"
  age = 25

  return name, age
end

user_name, user_age = user_information

puts user_name
puts user_age


# Method Calling Another Method

def first_name
  "Ruby"
end

def full_name
  first_name + " Programming"
end

puts full_name


# Method with Condition

def check_number(number)
  if number > 0
    "Positive"
  else
    "Negative"
  end
end

puts check_number(10)
puts check_number(-5)


# Alias Method

def welcome_message
  puts "Welcome to Ruby"
end

alias hello welcome_message

welcome_message

hello


# Alias with Existing Method

class String
  alias original_length length
end

text = "Ruby"

puts text.length
puts text.original_length


# Method Object

def multiply(a, b)
  a * b
end

method_object = method(:multiply)

puts method_object.call(5, 10)


# Predicate Method

def even_number?(number)
  number.even?
end

puts even_number?(4)
puts even_number?(7)