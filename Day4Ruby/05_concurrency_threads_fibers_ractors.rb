# Concurrency - Threads, Fibers & Ractors

# Thread

thread1 = Thread.new do

  3.times do

    puts "Thread 1"

    sleep(1)

  end

end


thread2 = Thread.new do

  3.times do

    puts "Thread 2"

    sleep(1)

  end

end


thread1.join

thread2.join



# GIL Information

puts "Ruby MRI uses Global Interpreter Lock (GIL)."

puts "Only one thread executes Ruby code at a time."



# Mutex

mutex = Mutex.new

counter = 0


threads = []


5.times do

  threads << Thread.new do

    mutex.synchronize do

      counter += 1

    end

  end

end


threads.each(&:join)

puts counter



# Fiber

fiber = Fiber.new do

  puts "Step 1"

  Fiber.yield

  puts "Step 2"

end


fiber.resume

fiber.resume



# Multiple Fiber Yields

numbers = Fiber.new do

  Fiber.yield 10

  Fiber.yield 20

  30

end


puts numbers.resume

puts numbers.resume

puts numbers.resume



# Ractor (Ruby 3+)

if defined?(Ractor)

  ractor = Ractor.new do

    "Hello from Ractor"

  end


  puts ractor.take

else

  puts "Ractor is not supported."

end