# Variables
name = "Yogitha"
age = 22

puts name
puts age

# Reassigning Variables
name = "Ruby"
puts name

# Constants
PI = 3.14159
APP_NAME = "Ruby Bootcamp"

puts PI
puts APP_NAME

# Multiple Assignment
a, b, c = 10, 20, 30

puts a
puts b
puts c

# Swapping Variables
x = 5
y = 10

puts "Before Swap:"
puts x
puts y

x, y = y, x

puts "After Swap:"
puts x
puts y

# Parallel Assignment
first_name, last_name = "John", "Doe"

puts first_name
puts last_name

# Conditional Assignment (||=)
city ||= "Hyderabad"
puts city

city ||= "Bangalore"
puts city

language = nil
language ||= "Ruby"
puts language

# Safe Navigation Operator (&.)
person = nil

puts person&.upcase

person = "ruby"

puts person&.upcase

# Safe Navigation with Objects
class Student
  attr_accessor :name

  def initialize(name)
    @name = name
  end
end

student = Student.new("Rahul")
puts student&.name

student = nil
puts student&.name

# Checking Variable Types
number = 100
price = 99.99

puts number.class
puts price.class
puts name.class

# Variable Scope
global_var = "Ruby"

def display
  local_var = "Inside Method"
  puts local_var
end

display
puts global_var