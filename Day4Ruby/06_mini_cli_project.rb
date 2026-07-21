# Student Management CLI

class Student

  attr_accessor :id, :name, :course


  def initialize(id, name, course)

    @id = id

    @name = name

    @course = course

  end

end


students = []


loop do

  puts
  puts "===== Student Management System ====="
  puts "1. Add Student"
  puts "2. View Students"
  puts "3. Search Student"
  puts "4. Delete Student"
  puts "5. Exit"

  print "Enter choice: "

  choice = gets.to_i


  case choice

  when 1

    print "Enter ID: "
    id = gets.chomp

    print "Enter Name: "
    name = gets.chomp

    print "Enter Course: "
    course = gets.chomp

    students << Student.new(id, name, course)

    puts "Student Added Successfully."


  when 2

    if students.empty?

      puts "No Students Found."

    else

      students.each do |student|

        puts "ID: #{student.id}, Name: #{student.name}, Course: #{student.course}"

      end

    end


  when 3

    print "Enter Student ID: "

    id = gets.chomp

    student = students.find { |s| s.id == id }

    if student

      puts "ID: #{student.id}"
      puts "Name: #{student.name}"
      puts "Course: #{student.course}"

    else

      puts "Student Not Found."

    end


  when 4

    print "Enter Student ID: "

    id = gets.chomp

    students.reject! { |student| student.id == id }

    puts "Student Deleted Successfully."


  when 5

    puts "Exiting..."

    break


  else

    puts "Invalid Choice"

  end

end