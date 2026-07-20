# String Manipulation and Regular Expressions

# String Creation

name = "Ruby Programming"

puts name


# String Length

puts name.length


# String Case Conversion

puts name.upcase

puts name.downcase


# Capitalize

text = "ruby"

puts text.capitalize



# String Concatenation

first_name = "John"

last_name = "Doe"


puts first_name + " " + last_name


# Interpolation

language = "Ruby"

version = 3


puts "#{language} version #{version}"



# Accessing Characters

word = "Ruby"


puts word[0]

puts word[-1]



# Substring

message = "Hello Ruby"


puts message[0,5]



# Reverse String

puts message.reverse



# Strip Spaces

text = "   Ruby   "

puts text.strip



# Replace String

sentence = "I love Java"


puts sentence.sub("Java","Ruby")



# gsub - Replace All Matches

text = "ruby ruby ruby"


puts text.gsub("ruby","Ruby")



# gsub with Regular Expression

phone = "123-456-7890"


puts phone.gsub(/-/, "")



# scan

sentence = "Ruby Java Python Ruby"


languages = sentence.scan(/Ruby/)


p languages



# scan with Regular Expression

numbers = "10 20 30 40"


p numbers.scan(/\d+/)



# match

text = "My age is 25"


result = text.match(/\d+/)


puts result



# Match Object

match = "Ruby123".match(/[0-9]+/)


puts match[0]



# Regular Expression Basics

puts "Email found" if "test@gmail.com".match?(/@/)



# Capturing Groups

date = "2026-07-20"


match = date.match(/(\d{4})-(\d{2})-(\d{2})/)


puts match[0]

puts match[1]

puts match[2]

puts match[3]



# Named Captures

employee = "John Developer"


result = employee.match(
  /(?<name>\w+) (?<role>\w+)/
)


puts result[:name]

puts result[:role]



# Email Validation Example

email = "user@example.com"


if email.match?(/\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i)

  puts "Valid Email"

else

  puts "Invalid Email"

end



# Extract Words

sentence = "Ruby is a powerful programming language"


words = sentence.scan(/\w+/)


p words



# Replace Numbers

text = "Order number 12345"


puts text.gsub(/\d+/, "XXXXX")



# Splitting String

data = "Ruby,Java,Python"


p data.split(",")



# Joining Array into String

languages = ["Ruby","Rails","SQL"]


puts languages.join(" | ")



# Check String Content

puts "Ruby Programming".include?("Ruby")

puts "Ruby".start_with?("R")

puts "Ruby".end_with?("y")