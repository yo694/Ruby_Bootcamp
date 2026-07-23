#RVM
puts RUBY_VERSION
#Displays current Ruby version managed by RVM.

#Pry
#require 'pry'

a=10
b=20
#binding.pry
puts a+b
#Starts an interactive debugging session.

#Ruby Design Philosophy
class Dog
  def bark
    puts "Woof"
  end
end

class Cat
  def bark
    puts "Meow"
  end
end

def make_sound(animal)
  animal.bark
end

make_sound(Dog.new)
make_sound(Cat.new)
#Demonstrates duck typing.

#Integer Iteration
5.times do |i|
  puts i
end
#Iterates specified number of times.

1.upto(5) do |i|
  puts i
end
#Counts upward.

5.downto(1) do |i|
  puts i
end
#Counts downward.

num=255
puts num.to_s(16)
#Converts integer to hexadecimal.

#Bignum Rational Complex
big=123456789123456789123456789123456789
puts big
#Handles very large integers.

r=Rational(3,4)
puts r
#Creates rational number.

c=Complex(2,3)
puts c
#Creates complex number.

#String Methods
str="  Hello Ruby  "
puts str.upcase
puts str.downcase
puts str.strip

name="Ruby\n"
puts name.chomp

text="apple,banana,mango"
p text.split(",")

puts "Hello Ruby".gsub("Ruby","World")

puts "Ruby Language".start_with?("Ruby")
puts "Ruby Language".end_with?("Language")
puts "Ruby Language".include?("Lang")
#Common string operations.

#Heredoc
message=<<TEXT
Welcome
to
Ruby
TEXT

puts message
#Creates multiline strings.

#Frozen String Literal
# frozen_string_literal: true

str="Ruby"
puts str.frozen?
#Prevents string modification.

#Symbol to Proc
names=["ruby","rails","pry"]
p names.map(&:upcase)
#Converts symbol into a block.

#equal?
a="Ruby"
b=a
puts a.equal?(b)

c="Ruby"
d="Ruby"
puts c.equal?(d)
#Checks if both variables refer to the same object.

#eql?
puts 10.eql?(10)
puts 10.eql?(10.0)
#Checks value and type equality.

#==
puts 10==10
puts 10==10.0
puts "Ruby"=="Ruby"
#Checks value equality.

#freeze
str="Ruby"
str.freeze
puts str.frozen?
#Makes object immutable.

#Variable Sigils
$global_var="Global"

class Employee
  @@company="OpenAI"

  def initialize(name)
    @name=name
  end

  def display
    puts @name
    puts @@company
    puts $global_var
  end
end

emp=Employee.new("Rahul")
emp.display
#Shows global, class and instance variables.

#Splat Operator
arr=[10,20,30,40,50]
first,*rest=arr
puts first
p rest

a,b,*c=[1,2,3,4,5]
puts a
puts b
p c
#Collects remaining elements.

#Underscore Variable
_,second=[100,200]
puts second

first,_,third=[1,2,3]
puts first
puts third
#Ignores unwanted values.

#&&=
name=nil
name&&="Ruby"
p name

city="Hyderabad"
city&&="Vizag"
p city
#Assigns only if variable is not nil or false.



#if instead of unless else
marks=75

if marks>=90
  puts "Grade A"
elsif marks>=75
  puts "Grade B"
else
  puts "Grade C"
end
#Uses idiomatic if elsif else.

#case when
value=25

case value
when 1..10
  puts "Between 1 and 10"
when 11..30
  puts "Between 11 and 30"
else
  puts "Other"
end
#Matches using ranges.

obj="Ruby"

case obj
when String
  puts "It's a String"
when Integer
  puts "It's an Integer"
end
#Matches using classes.

text="ruby123"

case text
when /^[a-z]+\d+$/
  puts "Matched"
else
  puts "Not Matched"
end
#Matches using regular expressions.

#redo
i=1

while i<=3
  puts i
  if i==2
    i+=1
    redo
  end
  i+=1
end
#Repeats current iteration without checking loop condition.

#retry
attempt=0

begin
  attempt+=1
  puts "Attempt #{attempt}"
  raise "Error" if attempt<3
rescue
  retry if attempt<3
end
#Retries execution after an exception.

#Argument Forwarding
def greet(name)
  puts "Hello #{name}"
end

def caller(...)
  greet(...)
end

caller("Ruby")
#Forwards all arguments to another method.