# if Statement
age = 20

if age >= 18
  puts "Eligible to Vote"
end

# if...else
marks = 65

if marks >= 35
  puts "Pass"
else
  puts "Fail"
end

# if...elsif...else
score = 82

if score >= 90
  puts "Grade A"
elsif score >= 75
  puts "Grade B"
elsif score >= 60
  puts "Grade C"
else
  puts "Grade D"
end

# unless
logged_in = false

unless logged_in
  puts "Please Login"
end

# unless...else
is_admin = true

unless is_admin
  puts "Access Denied"
else
  puts "Welcome Admin"
end

# Postfix if
temperature = 35

puts "It's Hot Today" if temperature > 30

# Postfix unless
battery = 80

puts "Charge the Battery" unless battery > 20

# Ternary Operator
number = 15

result = number.even? ? "Even Number" : "Odd Number"
puts result

# Another Ternary Example
age = 16

status = age >= 18 ? "Adult" : "Minor"
puts status

# Nested if
username = "admin"
password = "1234"

if username == "admin"
  if password == "1234"
    puts "Login Successful"
  else
    puts "Incorrect Password"
  end
else
  puts "Invalid Username"
end

# case...when
day = "Wednesday"

case day
when "Monday"
  puts "Start of the Week"
when "Tuesday"
  puts "Second Day"
when "Wednesday"
  puts "Mid Week"
when "Thursday"
  puts "Almost Friday"
when "Friday"
  puts "Weekend is Near"
else
  puts "Weekend"
end

# case with Integer
rating = 5

case rating
when 5
  puts "Excellent"
when 4
  puts "Very Good"
when 3
  puts "Good"
else
  puts "Needs Improvement"
end

# Multiple Values in case
fruit = "Apple"

case fruit
when "Apple", "Mango"
  puts "Fruit Available"
when "Orange"
  puts "Orange Available"
else
  puts "Fruit Not Available"
end

# Case without an expression
marks = 72

case
when marks >= 90
  puts "Outstanding"
when marks >= 75
  puts "Very Good"
when marks >= 50
  puts "Pass"
else
  puts "Fail"
end