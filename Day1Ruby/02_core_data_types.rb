# Integer
integer = 10
puts integer
puts integer.class

# Float
float = 10.5
puts float
puts float.class

# String
string = "Ruby"
puts string
puts string.class

# Symbol
symbol = :ruby
puts symbol
puts symbol.class

# Boolean
is_active = true
is_admin = false

puts is_active
puts is_admin

# Nil
nothing = nil
p nothing
puts nothing.class

puts "\nObject Identity"

a = "Ruby"
b = "Ruby"

puts "a.object_id: #{a.object_id}"
puts "b.object_id: #{b.object_id}"

sym1 = :ruby
sym2 = :ruby

puts "sym1.object_id: #{sym1.object_id}"
puts "sym2.object_id: #{sym2.object_id}"