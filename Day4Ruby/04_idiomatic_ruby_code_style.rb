# Idiomatic Ruby & Code Style

# Snake Case Naming

student_name = "John"

puts student_name



# Constant Naming

MAX_STUDENTS = 100

puts MAX_STUDENTS



# Predicate Method

def even_number?(number)

  number.even?

end


puts even_number?(10)



# Bang Method

text = "ruby"


text.upcase!

puts text



# Unless

logged_in = false


unless logged_in

  puts "Please Login"

end



# Guard Clause

def divide(a, b)

  return "Cannot divide by zero" if b == 0

  a / b

end


puts divide(10, 2)

puts divide(10, 0)



# Each instead of For

numbers = [1,2,3]

numbers.each do |number|

  puts number

end



# Symbol to Proc

names = ["ruby","rails","git"]

puts names.map(&:capitalize)



# Freeze Objects

company = "Knoh"

company.freeze

puts company.frozen?



# RuboCop

# Install:
# gem install rubocop

# Check code style:
# rubocop

# Auto-correct:
# rubocop -A



# OO Design Pattern - Composition

class Engine

  def start

    puts "Engine Started"

  end

end


class Car

  def initialize

    @engine = Engine.new

  end


  def start

    @engine.start

  end

end


car = Car.new

car.start



# OO Design Pattern - Inheritance

class Animal

  def speak

    puts "Animal Sound"

  end

end


class Dog < Animal

end


dog = Dog.new

dog.speak