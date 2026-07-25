#Gemfile Structure
gemfile=<<~GEMFILE
source "https://rubygems.org"

gem "json"

group :development do
  gem "rubocop"
end

group :test do
  gem "rspec"
end
GEMFILE

puts gemfile
#Shows a basic Gemfile with development and test groups.

#Gemspec Structure
gemspec=<<~GEMSPEC
my_gem/
├── lib/
├── bin/
├── spec/
└── my_gem.gemspec
GEMSPEC

puts gemspec
#Shows a typical gem project structure.

#Git Source
gemfile=<<~GEMFILE
gem "my_gem", git: "https://github.com/user/my_gem.git"
GEMFILE

puts gemfile

gemfile=<<~GEMFILE
gem "my_gem", path: "./my_gem"
GEMFILE

puts gemfile
#Loads gems from Git or a local path.

#Bundler Commands
commands=[
  "bundle install",
  "bundle update json",
  "bundle exec ruby app.rb",
  "bundle outdated",
  "bundle add colorize"
]

commands.each do |command|
  puts command
end
#Common Bundler commands.

#Version Constraints
puts "~> 2.0"
puts ">= 2.0"
puts "< 3.0"
puts "= 2.5"
#Shows common gem version constraints.

#Gem Commands
commands=[
  "gem search rails",
  "gem list",
  "gem uninstall colorize"
]

commands.each do |command|
  puts command
end
#Common RubyGems commands.

#RSpec Autorun
begin
  require "rspec/autorun"
  puts "RSpec Loaded"
rescue LoadError
  puts "RSpec gem not installed"
end
#Loads RSpec automatically if available.

#RSpec Matchers
begin
  require "rspec/autorun"

  RSpec.describe "Calculator" do
    it "checks equality" do
      expect(10+10).to eq(20)
    end
  end

rescue LoadError
  puts "RSpec gem not installed"
end
#Shows a basic RSpec matcher example.

#let and let!
begin
  require "rspec/autorun"

  RSpec.describe "let vs let!" do
    let(:name) do
      puts "let executed"
      "Ruby"
    end

    let!(:language) do
      puts "let! executed"
      "Rails"
    end

    it "demonstrates lazy and eager evaluation" do
      puts language
      puts name
    end
  end

rescue LoadError
  puts "RSpec gem not installed"
end
#Shows the difference between let and let!.

#Shared Examples
begin
  require "rspec/autorun"

  RSpec.shared_examples "a greeting" do
    it "returns hello" do
      expect(subject.greet).to eq("Hello")
    end
  end

  class Person
    def greet
      "Hello"
    end
  end

  RSpec.describe Person do
    subject { Person.new }
    it_behaves_like "a greeting"
  end

rescue LoadError
  puts "RSpec gem not installed"
end
#Reuses common test examples.

#instance_double
begin
  require "rspec/autorun"

  class PaymentService
    def process
      "Success"
    end
  end

  service=instance_double(PaymentService)
  allow(service).to receive(:process).and_return("Success")

  puts service.process

rescue LoadError
  puts "RSpec gem not installed"
end
#Creates a verifying test double.

#pending
begin
  require "rspec/autorun"

  RSpec.describe "Pending Example" do
    it "is not implemented" do
      pending("Implementation remaining")
      expect(true).to eq(false)
    end
  end

rescue LoadError
  puts "RSpec gem not installed"
end
#Marks a test as pending.

#skip
begin
  require "rspec/autorun"

  RSpec.describe "Skip Example" do
    it "skips this example" do
      skip("Skipping this test")
    end
  end

rescue LoadError
  puts "RSpec gem not installed"
end
#Skips execution of a test.

#RSpec Structure
puts ".rspec"
puts "spec/spec_helper.rb"
puts "spec/models/user_spec.rb"
#Shows the standard RSpec project structure.

#GC.stat
stats=GC.stat

puts stats[:count]
puts stats[:heap_live_slots]
puts stats[:heap_free_slots]
#Displays Ruby garbage collector statistics.

#Benchmark.ips
begin
  require "benchmark/ips"

  Benchmark.ips do |x|
    x.report("Addition") do
      100+200
    end
  end

rescue LoadError
  puts "benchmark-ips gem not installed"
end
#Measures iterations per second.

#Ruby Warnings Flag
puts "Run the following command:"
puts "ruby -w Day4_Ruby_Advanced.rb"
#Enables Ruby warning messages.

#Pry Commands
commands=[
  "ls",
  "cd object",
  "show-source method_name",
  "whereami",
  "step",
  "next"
]

commands.each do |command|
  puts command
end
#Common Pry debugging commands.

#Debug Gem
begin
  require "debug"
  puts "Debug gem loaded"
rescue LoadError
  puts "Debug gem not available"
end
#Loads Ruby's built-in debugger.

#RuboCop Commands
commands=[
  "gem install rubocop",
  "rubocop",
  "rubocop -A"
]

commands.each do |command|
  puts command
end
#Common RuboCop commands.

#.rubocop.yml
config=<<~YAML
AllCops:
  NewCops: enable

Layout/LineLength:
  Max: 100
YAML

puts config
#Shows a basic RuboCop configuration.

#RuboCop Extensions
extensions=[
  "rubocop-rails",
  "rubocop-rspec",
  "rubocop-performance"
]

extensions.each do |extension|
  puts extension
end
#Popular RuboCop extensions.

#Service Object Pattern
class UserRegistration
  def call(name)
    puts "#{name} registered successfully"
  end
end

service=UserRegistration.new
service.call("Rahul")
#Encapsulates one business operation in a single class.

#Decorator Pattern
require "delegate"

class Coffee
  def price
    100
  end
end

class MilkDecorator < SimpleDelegator
  def price
    super+20
  end
end

coffee=Coffee.new
milk=MilkDecorator.new(coffee)

puts milk.price
#Adds functionality without modifying the original class.

#Value Object
Person=Struct.new(:name,:age)

person=Person.new("Ruby",30)

puts person.name
puts person.age
#Represents immutable-style data using Struct.



#Method Chaining
numbers=[1,2,3,4,5,6]

result=numbers.select(&:even?)
              .map { |n| n * 10 }
              .sort

p result
#Chains multiple methods together.



#Thread.current
Thread.current[:name]="Main Thread"

puts Thread.current[:name]
puts Thread.current.object_id
#Returns the current thread.

#Thread.list
t1=Thread.new { sleep 1 }
t2=Thread.new { sleep 1 }

Thread.list.each do |thread|
  puts thread.object_id
end

t1.join
t2.join
#Lists all active threads.

#Race Condition
counter=0
threads=[]

5.times do
  threads << Thread.new do
    1000.times do
      counter+=1
    end
  end
end

threads.each(&:join)

puts counter
#Multiple threads update the same variable.

#Deadlock
mutex1=Mutex.new
mutex2=Mutex.new

thread1=Thread.new do
  mutex1.synchronize do
    puts "Thread 1 locked Mutex 1"
  end
end

thread2=Thread.new do
  mutex2.synchronize do
    puts "Thread 2 locked Mutex 2"
  end
end

thread1.join
thread2.join
#Uses multiple mutexes safely.

#Monitor
require "monitor"

monitor=Monitor.new

monitor.synchronize do
  puts "Monitor acquired"
end
#Monitor works like a reentrant mutex.

#Queue
queue=Queue.new

producer=Thread.new do
  3.times do |i|
    queue << i
  end
end

consumer=Thread.new do
  3.times do
    puts queue.pop
  end
end

producer.join
consumer.join
#Queue safely shares data between threads.

#SizedQueue
queue=SizedQueue.new(2)

queue << "Ruby"
queue << "Rails"

puts queue.pop
puts queue.pop
#Queue with fixed capacity.

#Thread Local Variables
thread=Thread.new do
  Thread.current[:language]="Ruby"
  puts Thread.current[:language]
end

thread.join
#Stores data specific to one thread.

#Ractor Message Passing
if defined?(Ractor)
  ractor=Ractor.new do
    message=Ractor.receive
    Ractor.yield "Received #{message}"
  end

  ractor.send("Hello")
  puts ractor.take
else
  puts "Ractor not supported"
end
#Communicates using message passing.

#Ractor Shareable Objects
if defined?(Ractor)
  text="Ruby".freeze
  puts Ractor.shareable?(text)
else
  puts "Ractor not supported"
end
#Checks whether an object can be shared across Ractors.

#Project Structure
project=<<~TEXT
my_cli_project/
├── Gemfile
├── bin/
│   └── app.rb
├── lib/
│   └── task.rb
└── spec/
    └── task_spec.rb
TEXT

puts project
#Shows a basic Ruby project structure.

#OptionParser
require "optparse"

options={}

OptionParser.new do |opts|
  opts.on("-n NAME","--name NAME","Enter your name") do |name|
    options[:name]=name
  end
end.parse!(ARGV) rescue nil

p options
#Parses command-line arguments.

#STDERR
STDERR.puts "This is an error message."
#Prints messages to the standard error stream.

#Exit Status
puts "Program completed."
status=0
puts "Exit Status: #{status}"
#Represents a successful program exit without stopping execution.

#ANSI Colors
puts "\e[32mSuccess\e[0m"
puts "\e[31mError\e[0m"
puts "\e[33mWarning\e[0m"
#Prints colored text in the terminal.

#JSON Persistence
require "json"

tasks=[
  {id:1,name:"Learn Ruby"},
  {id:2,name:"Practice RSpec"}
]

File.write("tasks.json",JSON.pretty_generate(tasks))

data=JSON.parse(File.read("tasks.json"))

p data
#Stores and reads data from a JSON file.

#RSpec CLI Test
begin
  require "rspec/autorun"

  class Calculator
    def add(a,b)
      a+b
    end
  end

  RSpec.describe Calculator do
    it "adds two numbers" do
      expect(Calculator.new.add(2,3)).to eq(5)
    end
  end
rescue LoadError
  puts "RSpec not installed."
end
#Tests a simple CLI class.

#Missing File Exception
begin
  File.read("missing.json")
rescue Errno::ENOENT
  puts "File not found."
end
#Handles missing file errors.

#Corrupt JSON Exception
begin
  JSON.parse("{invalid json}")
rescue JSON::ParserError
  puts "Invalid JSON."
end
#Handles invalid JSON data.


