# Metaprogramming Introduction

# define_method

class Person

  define_method(:greet) do
    puts "Hello from dynamically created method"
  end


  define_method(:introduce) do |name|
    puts "My name is #{name}"
  end

end


person = Person.new

person.greet

person.introduce("Ruby")



# Creating Dynamic Methods

class Calculator

  [:add, :subtract].each do |operation|

    define_method(operation) do |a, b|

      if operation == :add
        a + b
      else
        a - b
      end

    end

  end

end


calculator = Calculator.new


puts calculator.add(10,5)

puts calculator.subtract(10,5)



# method_missing

class DynamicUser

  def method_missing(method_name, *arguments)

    puts "Method #{method_name} does not exist"

    puts "Arguments: #{arguments}"

  end

end


user = DynamicUser.new


user.login("Ruby")



# Handling Unknown Methods

class ApiClient

  def method_missing(method_name, *args)

    if method_name.to_s.start_with?("get_")

      puts "Fetching #{method_name}"

    else

      super

    end

  end

end


client = ApiClient.new


client.get_users



# respond_to_missing?

class Service

  def method_missing(method_name, *args)

    if method_name == :process

      puts "Processing data"

    else

      super

    end

  end


  def respond_to_missing?(method_name, include_private=false)

    method_name == :process || super

  end

end


service = Service.new


puts service.respond_to?(:process)


service.process



# send Method

class Employee

  def name

    "John"

  end


  private


  def salary

    50000

  end

end


employee = Employee.new


puts employee.send(:name)


puts employee.send(:salary)



# Calling Dynamic Methods using send

method_name = :name


puts employee.send(method_name)



# class_eval

class Person

end


Person.class_eval do

  attr_accessor :name


  def greet

    puts "Hello #{name}"

  end

end



person = Person.new


person.name = "Ruby"


person.greet



# instance_eval

class Company

  def self.info

    puts "Company Information"

  end

end


Company.instance_eval do

  def location

    puts "Hyderabad"

  end

end


Company.location



# Checking Methods Dynamically

puts String.instance_methods.include?(:upcase)


# Creating Class Dynamically

MyClass = Class.new do

  def hello

    puts "Hello from dynamic class"

  end

end


object = MyClass.new


object.hello