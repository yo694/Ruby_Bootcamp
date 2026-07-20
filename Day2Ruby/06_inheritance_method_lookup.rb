####################################################
# Basic Inheritance
####################################################

class Animal

  def sound
    puts "Animal Sound"
  end

end


class Dog < Animal

end


dog = Dog.new

dog.sound



####################################################
# Method Overriding
####################################################

class Vehicle

  def start
    puts "Vehicle Started"
  end

end


class Car < Vehicle

  def start
    puts "Car Started"
  end

end


car = Car.new

car.start



####################################################
# super Keyword
####################################################

class Parent

  def message
    puts "Parent Method"
  end

end


class Child < Parent

  def message
    super

    puts "Child Method"
  end

end


child = Child.new

child.message



####################################################
# initialize with super
####################################################

class Person

  def initialize(name)
    @name = name
  end

end


class Employee < Person

  def initialize(name, role)
    super(name)

    @role = role
  end

end



employee = Employee.new("John","Developer")


####################################################
# Method Lookup Chain
####################################################

class A

end


class B < A

end


class C < B

end


puts C.ancestors



####################################################
# Modules in Lookup Chain
####################################################

module Logger

  def log
    puts "Logging"
  end

end


class Application

  include Logger

end


app = Application.new

app.log


puts Application.ancestors



####################################################
# Access Control
####################################################

class BankAccount

  def initialize(balance)
    @balance = balance
  end


  def show_balance
    puts @balance
  end


  private


  def secret
    puts "Private Method"
  end


  protected


  def protected_method
    puts "Protected Method"
  end

end


account = BankAccount.new(5000)

account.show_balance