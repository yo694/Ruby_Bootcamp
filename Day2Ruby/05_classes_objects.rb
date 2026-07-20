####################################################
# Creating Class and Object
####################################################

class Student

end

student1 = Student.new

puts student1.class


####################################################
# initialize Method
####################################################

class Employee

  def initialize(name, role)
    @name = name
    @role = role
  end

end

employee = Employee.new("John", "Developer")

puts employee


####################################################
# Instance Variables
####################################################

class Person

  def initialize(name)
    @name = name
  end


  def display
    puts @name
  end

end


person = Person.new("Alice")

person.display


####################################################
# attr_accessor
####################################################

class User

  attr_accessor :name, :age

end


user = User.new

user.name = "Ruby"

user.age = 10


puts user.name

puts user.age


####################################################
# attr_reader and attr_writer
####################################################

class Product

  attr_reader :name

  attr_writer :price


  def initialize(name)
    @name = name
  end

end


product = Product.new("Laptop")

puts product.name


product.price = 50000


####################################################
# self Keyword
####################################################

class Account

  def initialize(balance)
    @balance = balance
  end


  def show_balance
    puts self
    puts @balance
  end

end


account = Account.new(1000)

account.show_balance


####################################################
# Class Methods

class Calculator

  def self.add(a,b)
    a+b
  end

end


puts Calculator.add(10,20)


####################################################
# Comparable Module

class Student

  include Comparable

  attr_accessor :marks


  def initialize(marks)
    @marks = marks
  end


  def <=>(other)
    marks <=> other.marks
  end

end


s1 = Student.new(80)

s2 = Student.new(90)


puts s1 < s2

puts s2 > s1


students = [s2,s1]

p students.sort.map(&:marks)