# Modules & Mixins

# Namespace

module Payment

  class CreditCard

    def process
      puts "Processing Credit Card Payment"
    end

  end

end


module Shipping

  class CreditCard

    def process
      puts "Processing Shipping"
    end

  end

end


payment = Payment::CreditCard.new

payment.process



# Module Methods

module Greeting

  def self.hello
    puts "Hello from Greeting Module"
  end

end


Greeting.hello



# include - Adding Module Methods as Instance Methods

module Logger

  def log
    puts "Logging information"
  end

end


class Application

  include Logger

end


application = Application.new

application.log



# extend - Adding Module Methods as Class Methods

module Helper

  def help
    puts "Helper method called"
  end

end


class User

  extend Helper

end


User.help



# prepend - Module Method gets priority over Class Method

module Message

  def display
    puts "Module Display Method"
    super
  end

end


class Notification

  prepend Message


  def display
    puts "Class Display Method"
  end

end


notification = Notification.new

notification.display



# Module with Reusable Functionality

module Tracking

  def track
    puts "Tracking #{self.class}"
  end

end


class Order

  include Tracking

end


order = Order.new

order.track



# Comparable Module

class Student

  include Comparable

  attr_accessor :marks


  def initialize(marks)
    @marks = marks
  end


  def <=>(other)
    marks <=> other.marks
  end

end


student1 = Student.new(80)

student2 = Student.new(90)


puts student1 < student2

puts student2 > student1



# Enumerable Module

class MyCollection

  include Enumerable


  def initialize(items)
    @items = items
  end


  def each
    @items.each do |item|
      yield item
    end
  end

end


collection = MyCollection.new([1,2,3,4,5])


p collection.map { |number| number * 2 }

p collection.select { |number| number.even? }

p collection.find { |number| number > 3 }