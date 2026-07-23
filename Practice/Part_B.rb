#Array Literals
words=%w[Java Ruby Python]
p words
#Creates an array of strings.

symbols=%i[red green blue]
p symbols
#Creates an array of symbols.

#Array.new
arr=Array.new(5){|i| i*10}
p arr
#Creates an array using a block.

#Range Slicing
arr=[10,20,30,40,50,60]
p arr[1..3]
#Returns elements within the given range.

#compact
arr=[1,nil,2,nil,3]
p arr.compact
#Removes nil values.

#uniq
arr=[1,2,2,3,3,4]
p arr.uniq
#Removes duplicate elements.

#concat
a=[1,2]
b=[3,4]
a.concat(b)
p a
#Appends elements by modifying the original array.

#+
a=[1,2]
b=[3,4]
c=a+b
p a
p c
#Creates a new combined array.

#zip
a=[1,2,3]
b=["A","B","C"]
p a.zip(b)
#Combines arrays element by element.

#product
a=[1,2]
b=["A","B"]
p a.product(b)
#Returns Cartesian product.

#combination
arr=[1,2,3]
arr.combination(2){|x| p x}
#Generates combinations.

#permutation
arr=[1,2,3]
arr.permutation(2){|x| p x}
#Generates permutations.

#tally
arr=["Ruby","Java","Ruby","Python","Java","Ruby"]
p arr.tally
#Counts occurrences of elements.

#min_by
people=[
{name:"Rahul",age:28},
{name:"Amit",age:22},
{name:"Neha",age:25}
]

p people.min_by{|x| x[:age]}
#Returns minimum based on block.

#max_by
p people.max_by{|x| x[:age]}
#Returns maximum based on block.

#minmax
arr=[45,12,89,33,7]
p arr.minmax
#Returns minimum and maximum together.

#dig
student={
  name:"Rahul",
  address:{
    city:"Hyderabad",
    pincode:500001
  }
}

puts student.dig(:address,:city)
puts student.dig(:address,:pincode)
#Accesses nested hash values safely.

#store
person={}
person.store(:name,"Ruby")
person.store(:age,30)
p person
#Stores key-value pairs in a hash.

#merge!
hash1={a:10,b:20}
hash2={b:50,c:30}

hash1.merge!(hash2){|key,old,new| old+new}
p hash1
#Merges hashes and resolves duplicate keys.

#to_a
hash={name:"Rahul",age:25}
p hash.to_a
#Converts hash into an array.

#to_h
arr=[[:name,"Ruby"],[:version,3.4]]
p arr.to_h
#Converts array into a hash.

#any?
marks={Math:95,Science:88,English:76}
puts marks.any?{|subject,mark| mark>90}
#Returns true if at least one element matches.

#all?
puts marks.all?{|subject,mark| mark>=35}
#Returns true if all elements match.

#none?
puts marks.none?{|subject,mark| mark<35}
#Returns true if no element matches.

#min_by
prices={
  Pen=>10,
  Book=>100,
  Bag=>500
} rescue prices={"Pen"=>10,"Book"=>100,"Bag"=>500}

p prices.min_by{|item,price| price}
#Returns the pair having minimum value.

#max_by
p prices.max_by{|item,price| price}
#Returns the pair having maximum value.

#sort_by
p prices.sort_by{|item,price| price}
#Sorts hash based on values.

#each_with_object
names=["ruby","rails","pry"]

result=names.each_with_object({}) do |name,hash|
  hash[name]=name.length
end

p result
#Builds a hash while iterating.

#Range cover?
range=1..10

puts range.cover?(5)
puts range.cover?(15)
#Checks whether a value falls within the range.

#include?
puts range.include?(5)
puts range.include?(15)
#Checks whether the range includes a value.

#Endless Range
numbers=[10,20,30,40,50,60]
p numbers[(2..)]
#Selects from an index to the end.

#Beginless Range
numbers=[10,20,30,40,50,60]
p numbers[(..3)]
#Selects from the beginning up to an index.

#take
arr=[10,20,30,40,50]
p arr.take(3)
#Returns the first n elements.

#take_while
arr=[2,4,6,7,8,10]
p arr.take_while{|n| n.even?}
#Returns elements while the condition is true.

#drop
arr=[10,20,30,40,50]
p arr.drop(2)
#Drops the first n elements.

#drop_while
arr=[2,4,6,7,8,10]
p arr.drop_while{|n| n.even?}
#Drops elements while the condition is true.

#flat_map
arr=[[1,2],[3,4],[5,6]]
p arr.flat_map{|x| x}
#Flattens one level after mapping.

#collect_concat
arr=[[1,2],[3,4]]
p arr.collect_concat{|x| x}
#Maps and concatenates the results.

#zip
names=["Rahul","Amit","Neha"]
ages=[25,28,23]

p names.zip(ages)
#Combines multiple enumerables element by element.

#block_given?
def greet
  if block_given?
    yield
  else
    puts "No block given"
  end
end

greet
greet{puts "Hello Ruby"}
#Checks whether a block was passed.

#&block
def welcome(name,&block)
  puts "Welcome #{name}"
  block.call if block
end

welcome("Ruby"){puts "Enjoy Learning"}
#Captures a block as an object.

#&method
def square(n)
  n*n
end

numbers=[1,2,3,4,5]
p numbers.map(&method(:square))
#Passes a method as a block.

#Proc vs Lambda
def proc_demo
  p=Proc.new{return "Returned from Proc"}
  p.call
  "After Proc"
end

puts proc_demo
#Return inside Proc exits the enclosing method.

def lambda_demo
  l=lambda{return "Returned from Lambda"}
  puts l.call
  "After Lambda"
end

puts lambda_demo
#Return inside Lambda exits only the lambda.

#Operator Overloading
class Box
  attr_reader :value

  def initialize(value)
    @value=value
  end

  def +(other)
    Box.new(@value+other.value)
  end

  def [](index)
    @value.to_s[index]
  end

  def []=(index,char)
    str=@value.to_s
    str[index]=char
    @value=str.to_i
  end
end

box1=Box.new(123)
box2=Box.new(456)

box3=box1+box2
puts box3.value

puts box1[1]

box1[0]="9"
puts box1.value
#Overloads operators.

#is_a?
puts "Ruby".is_a?(String)
puts 100.is_a?(Integer)
#Checks object type.

#instance_of?
puts "Ruby".instance_of?(String)
puts "Ruby".instance_of?(Object)
#Checks exact class only.

#private
class Person
  def greet
    puts "Hello"
    secret
  end

  private

  def secret
    puts "This is a private method"
  end
end

person=Person.new
person.greet

begin
  person.secret
rescue NoMethodError=>e
  puts e.message
end
#Private methods cannot be called with an explicit receiver.

#protected
class Employee
  attr_reader :salary

  def initialize(salary)
    @salary=salary
  end

  def higher_salary?(other)
    salary>other.salary
  end

  protected

  attr_reader :salary
end

emp1=Employee.new(50000)
emp2=Employee.new(40000)

puts emp1.higher_salary?(emp2)
#Protected methods can be accessed by objects of the same class.

#method_defined?
module Vehicle
  def start
    puts "Vehicle Started"
  end
end

puts Vehicle.method_defined?(:start)
puts Vehicle.method_defined?(:stop)
#Checks whether a module defines a method.

#instance_methods
class Student
  def study
    puts "Studying"
  end

  def write
    puts "Writing"
  end
end

p Student.instance_methods(false)
#Returns instance methods defined in the class.

#public_instance_methods
p Student.public_instance_methods(false)
#Returns public instance methods.

#Object BasicObject Kernel Hierarchy
puts BasicObject.superclass.inspect
puts Object.superclass
puts Object.ancestors
puts Kernel.instance_of?(Module)
#Shows Ruby's object hierarchy.