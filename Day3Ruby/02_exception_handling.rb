# Exception Handling

# begin and rescue

begin

  number = 10 / 0

rescue

  puts "Cannot divide by zero"

end



# Rescue Specific Exception

begin

  number = Integer("Ruby")

rescue ArgumentError => error

  puts error.message

end



# Multiple Rescue Blocks

begin

  array = nil

  puts array.length

rescue NoMethodError

  puts "Method cannot be called on nil object"

rescue StandardError

  puts "Some error occurred"

end



# else Block

begin

  number = 10 / 2

rescue

  puts "Division failed"

else

  puts "Division successful"

end



# ensure Block

begin

  puts "Opening resource"

  number = 10 / 2

rescue

  puts "Error occurred"

ensure

  puts "Closing resource"

end



# Custom Exception

class InvalidAgeError < StandardError

end


def check_age(age)

  if age < 18
    raise InvalidAgeError, "Age should be greater than 18"
  end

  puts "Eligible"

end


begin

  check_age(15)

rescue InvalidAgeError => error

  puts error.message

end



# Another Custom Exception Example

class InsufficientBalanceError < StandardError

end


def withdraw(balance, amount)

  if amount > balance
    raise InsufficientBalanceError, "Insufficient Balance"
  end

  puts "Withdrawal successful"

end


begin

  withdraw(1000, 1500)

rescue InsufficientBalanceError => error

  puts error.message

end



# retry Example

attempt = 0


begin

  attempt += 1

  puts "Attempt #{attempt}"

  raise "Connection Failed"

rescue

  retry if attempt < 3

  puts "Failed after multiple attempts"

end



# Exception Object Information

begin

  puts unknown_variable

rescue NameError => error

  puts error.class

  puts error.message

end