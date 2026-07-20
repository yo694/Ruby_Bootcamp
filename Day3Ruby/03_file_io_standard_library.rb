# File I/O and Standard Library

# File Write

File.write("sample.txt", "Hello Ruby")


# File Read

content = File.read("sample.txt")

puts content



# File Open - Read Mode

File.open("sample.txt", "r") do |file|

  puts file.read

end



# File Open - Write Mode

File.open("output.txt", "w") do |file|

  file.write("Writing data using File.open")

end



# File Append

File.open("sample.txt", "a") do |file|

  file.write("\nAppending new line")

end



# File Exists

puts File.exist?("sample.txt")



# File Size

puts File.size("sample.txt")



# File Information

file = File.new("sample.txt")

puts file.path

puts file.size



# Directory Operations

puts Dir.pwd


files = Dir.entries(".")

puts files



# Creating Directory

# Dir.mkdir("ruby_folder")


# Checking Directory

puts Dir.exist?(".")



# JSON Handling

require "json"


user = {

  name: "John",

  age: 25,

  role: "Developer"

}


json_string = user.to_json


puts json_string



# JSON Parse

parsed_data = JSON.parse(json_string)


puts parsed_data["name"]

puts parsed_data["role"]



# Writing JSON File

File.write(
  "user.json",
  user.to_json
)


# Reading JSON File

json_file = File.read("user.json")


user_data = JSON.parse(json_file)


puts user_data["age"]



# CSV Handling

require "csv"


CSV.open("employees.csv", "w") do |csv|

  csv << ["Name", "Role"]

  csv << ["Alice", "Developer"]

  csv << ["Bob", "Tester"]

end



# Reading CSV File

CSV.foreach("employees.csv") do |row|

  puts row

end



# CSV with Headers

CSV.foreach(
  "employees.csv",
  headers: true
) do |row|

  puts row["Name"]

end



# Require Standard Library

require "date"


today = Date.today


puts today


# Time Standard Library

require "time"


current_time = Time.now


puts current_time