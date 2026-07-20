# Functional Patterns and Modern Ruby


# tap

user = {
  name: "John",
  age: 25
}


user.tap do |data|

  puts "Inside tap"

  puts data

end



# tap for modifying objects

numbers = [1,2,3]


numbers.tap do |array|

  array << 4

end


p numbers



# then

result = "ruby"

        .then { |value| value.upcase }

        .then { |value| value.reverse }


puts result



# Difference between tap and then

value = "Ruby"


value.tap do |data|

  puts data

end


value.then do |data|

  puts data.length

end



# Method Chaining with then

number = 5

answer = number

         .then { |n| n * 2 }

         .then { |n| n + 10 }


puts answer



# Pattern Matching (Ruby 3+)

data = [1, 2]


case data

in [a, b]

  puts "Values are #{a} and #{b}"

else

  puts "No Match"

end



# Pattern Matching with Hash

person = {
  name: "Alice",
  age: 25
}


case person

in {name:, age:}

  puts name

  puts age

else

  puts "No Match"

end



# Pattern Matching with Conditions

number = 10


case number

in Integer => value if value > 5

  puts "Number is greater than 5"

else

  puts "No Match"

end



# Struct

Student = Struct.new(
  :name,
  :age,
  :course
)


student = Student.new(
  "John",
  22,
  "Ruby"
)


puts student.name

puts student.age

puts student.course



# Struct with Methods

Employee = Struct.new(
  :name,
  :salary
) do

  def display

    puts "#{name} earns #{salary}"

  end

end


employee = Employee.new(
  "Alice",
  50000
)


employee.display



# Struct Access

puts employee[:name]



# Data Class (Ruby 3.2+)

# Data provides immutable objects

# Uncomment if Ruby version supports Data

# User = Data.define(:name, :age)

# user = User.new(
#   name: "Ruby",
#   age: 10
# )

# puts user.name



# Immutable Example using Struct

Config = Struct.new(
  :environment,
  keyword_init: true
)


config = Config.new(
  environment: "Development"
)


puts config.environment



# Frozen Objects

message = "Ruby"


message.freeze


puts message.frozen?



# Functional Style Transformation

numbers = [1,2,3,4,5]


result = numbers

         .select(&:even?)

         .map { |n| n * 2 }


p result



# Symbol to Proc

names = [
  "ruby",
  "rails",
  "git"
]


result = names.map(&:upcase)


p result



# Chaining Enumerable Methods

values = [1,2,3,4,5]


sum = values

      .select(&:odd?)

      .map { |n| n * 10 }

      .sum


puts sum