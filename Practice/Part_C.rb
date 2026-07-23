#Module Constants
module Company
  NAME="OpenAI"
  LOCATION="Hyderabad"
end

puts Company::NAME
puts Company::LOCATION
#Accesses constants using scope resolution.

#raise
def divide(a,b)
  raise "Cannot divide by zero" if b==0
  a/b
end

begin
  puts divide(10,2)
  puts divide(10,0)
rescue=>e
  puts e.message
end
#Raises an exception manually.

#Bare raise
begin
  begin
    raise "Something went wrong"
  rescue
    puts "Handling exception..."
    raise
  end
rescue=>e
  puts e.message
end
#Re-raises the current exception.

#Custom Exception
class InvalidAgeError<StandardError
  attr_reader :age

  def initialize(age)
    @age=age
    super("Invalid age: #{age}")
  end
end

begin
  age=15
  raise InvalidAgeError.new(age) if age<18
rescue InvalidAgeError=>e
  puts e.message
  puts e.age
end
#Creates custom exception with additional attributes.

#Inline Rescue
num=Integer("100") rescue 0
puts num

num=Integer("abc") rescue 0
puts num
#Handles exceptions in a single line.

#File.foreach
File.write("sample.txt","Ruby\nRails\nPry")

File.foreach("sample.txt") do |line|
  puts line.chomp
end
#Reads a file line by line.

#File Path Methods
path="folder/sample.txt"

puts File.extname(path)
puts File.basename(path)
puts File.dirname(path)

puts File.join("Ruby","Files","demo.txt")

puts File.expand_path(path)
#Useful file path helper methods.

#Pathname
require "pathname"

path=Pathname.new("sample.txt")

puts path.basename
puts path.dirname
puts path.extname
puts path.exist?
#Provides object-oriented path manipulation.

#Tempfile
require "tempfile"

temp=Tempfile.new("ruby_demo")
temp.puts "Temporary File"
temp.rewind

puts temp.read

temp.close
temp.unlink
#Creates and removes temporary files safely.

#__FILE__
puts __FILE__
#Returns the current file name.

#__dir__
puts __dir__
#Returns the directory of the current file.

#JSON
require "json"

person={
  name:"Rahul",
  age:25,
  city:"Hyderabad"
}

puts JSON.pretty_generate(person)
#Converts Ruby object into formatted JSON.

#JSON Parse Error
begin
  JSON.parse("{name:Ruby}")
rescue JSON::ParserError=>e
  puts e.message
end
#Handles invalid JSON.

#CSV.read
require "csv"

CSV.open("students.csv","w") do |csv|
  csv<<["Name","Age"]
  csv<<["Rahul",25]
  csv<<["Neha",22]
end

p CSV.read("students.csv")
#Reads data from a CSV file.

#CSV.generate
csv_data=CSV.generate do |csv|
  csv<<["Language","Version"]
  csv<<["Ruby","3.4"]
end

puts csv_data
#Generates CSV content.

#require
require "json"
puts "JSON loaded"
#Loads a library only once.

#require_relative
begin
  require_relative "helper"
rescue LoadError
  puts "helper.rb not found"
end
#Loads a file relative to the current file.

#load
begin
  load "helper.rb"
rescue LoadError
  puts "helper.rb not found"
end
#Loads and executes a file every time.

#$LOAD_PATH
p $LOAD_PATH.first(5)
#Shows directories Ruby searches for required files.

#format
name="Ruby"
version=3.4

puts format("Language: %s Version: %.1f",name,version)
#Formats strings similar to printf.

#Regex Flags
text="ruby"

puts text.match?(/RUBY/i)
#i makes matching case-insensitive.

message="Ruby\nRails"

puts message.match?(/Ruby.*Rails/m)
#m allows . to match newlines.

regex=/
  Ruby
  \s+
  Rails
/x

puts "Ruby Rails".match?(regex)
#x ignores whitespace for readable regex.

#Non-Greedy Quantifiers
text="<h1>Ruby</h1><h1>Rails</h1>"

p text.scan(/<h1>.*<\/h1>/)
p text.scan(/<h1>.*?<\/h1>/)
#*? and +? perform non-greedy matching.

#Regexp.new
word="Ruby"

regex=Regexp.new(word)
puts "Learning Ruby".match?(regex)

text="C++"

escaped=Regexp.new(Regexp.escape(text))
puts "I like C++".match?(escaped)
#Creates dynamic regular expressions safely.

#MatchData
text="Rahul-25"

match=text.match(/(\w+)-(\d+)/)

puts match.pre_match
puts match.post_match
p match.captures

named="Ruby 3.4".match(/(?<language>\w+)\s(?<version>[\d.]+)/)
p named.named_captures
#Provides detailed match information.

#Global Match Variables
text="Ruby 2026"

text.match(/(\w+)\s(\d+)/)

puts $~
puts $&
puts $`
puts $'
puts $1
puts $2
#Accesses global match information.

#public_send
class Student
  def greet
    puts "Hello"
  end

  private

  def secret
    puts "Secret"
  end
end

student=Student.new

student.public_send(:greet)

begin
  student.public_send(:secret)
rescue NoMethodError=>e
  puts e.message
end
#Calls only public methods.

#send
student.send(:greet)
student.send(:secret)
#Can call public and private methods.

#Monkey Patching
class Integer
  def square
    self*self
  end
end

puts 8.square
#Adds a new method to Integer.

#Refinements
module StringExtension
  refine String do
    def greet
      "Hello #{self}"
    end
  end
end

using StringExtension

puts "Ruby".greet
#Applies changes only within the current scope.

#instance_exec
class Calculator
  def initialize(value)
    @value=value
  end
end

calc=Calculator.new(10)

result=calc.instance_exec(5) do |num|
  @value+num
end

puts result
#Executes a block in an object's context with arguments.

#Find Pattern Matching
arr=[10,20,30,40,50]

case arr
in [*,30,*]
  puts "30 Found"
else
  puts "Not Found"
end
#Matches an element anywhere in an array.

#Pin Operator
target=20
arr=[10,20,30]

case arr
in [10,^target,30]
  puts "Matched"
else
  puts "Not Matched"
end
#Pins an existing variable value during pattern matching.

#One-line Pattern Matching
person={name:"Ruby",age:30}

person=>{name:,age:}

puts name
puts age
#Extracts values using one-line pattern matching.

#Pattern Matching with in
value=[1,2,3]

case value
in [a,b,c]
  puts a
  puts b
  puts c
end
#Destructures an array using pattern matching.

#deconstruct
class Point
  def initialize(x,y)
    @x=x
    @y=y
  end

  def deconstruct
    [@x,@y]
  end
end

point=Point.new(10,20)

case point
in x,y
  puts x
  puts y
end
#Allows custom objects to participate in array pattern matching.

#deconstruct_keys
class Employee
  def initialize(name,age)
    @name=name
    @age=age
  end

  def deconstruct_keys(keys)
    {name:@name,age:@age}
  end
end

employee=Employee.new("Rahul",25)

case employee
in {name:,age:}
  puts name
  puts age
end
#Allows custom objects to participate in hash pattern matching.

#Numbered Block Parameters
numbers=[10,20,30,40]

p numbers.map{_1*2}
p numbers.select{_1>20}
#Uses implicit block parameters.

#Endless Method
def square(num)=num*num

puts square(8)
#Defines a method in a single line.

#Data.define
Person=Data.define(:name,:age)

person=Person.new("Ruby",30)

puts person.name
puts person.age
p person
#Creates an immutable data object.