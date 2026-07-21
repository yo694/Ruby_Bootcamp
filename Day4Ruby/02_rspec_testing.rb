# Testing with RSpec


class Calculator

  def add(a,b)

    a + b

  end


  def divide(a,b)

    a / b

  end

end



calculator = Calculator.new


puts calculator.add(10,20)

puts calculator.divide(20,5)



# describe

=begin

describe Calculator do

end

=end



# context

=begin

describe "#divide" do

  context "when divisor is positive" do

  end

end

=end



# it

=begin

it "returns division result" do

end

=end



# Matchers Examples

value = 10


puts value == 10

puts value > 5


array = [1,2,3]


puts array.include?(2)



# let Concept

=begin

describe User do

  let(:user) { User.new }

end

=end



# subject Concept

=begin

describe User do

  subject { User.new }

end

=end



# Hooks

=begin

before do

  # runs before each test

end


after do

  # runs after each test

end

=end



# Doubles (Mock Objects)

payment_service = double(
  "PaymentService"
)


puts payment_service