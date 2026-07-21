# Debugging and Profiling


# puts debugging

name = "Ruby"

puts name



# p debugging

data = {
  language: "Ruby",
  version: 3
}

p data



# pp Pretty Print

require "pp"

pp data



# Pry Example

# Install:
# gem install pry


=begin

require "pry"


value = 100


binding.pry


puts value

=end



# Byebug Example

=begin

require "byebug"


number = 10


byebug


puts number

=end



# Benchmark


require "benchmark"


time = Benchmark.measure do

  result = 0


  100000.times do

    result += 1

  end

end


puts time



# Benchmark Compare


Benchmark.bm do |x|

  x.report("loop") do

    100000.times {}

  end


  x.report("each") do

    Array.new(100000).each {}

  end

end



# ObjectSpace


class User

end


users = []


10.times do

  users << User.new

end


puts ObjectSpace.each_object(User).count