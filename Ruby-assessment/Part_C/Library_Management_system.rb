# frozen_string_literal: true

require "json"
require "date"
require "thread"
require "fileutils"

class LibraryError < StandardError
end

class InvalidISBNError < LibraryError
end

class InvalidEmailError < LibraryError
end

class BookNotFoundError < LibraryError
  attr_reader :lookup_key

  def initialize(lookup_key)
    @lookup_key = lookup_key
    super("Book not found: #{lookup_key}")
  end
end

class MemberNotFoundError < LibraryError
  attr_reader :lookup_key

  def initialize(lookup_key)
    @lookup_key = lookup_key
    super("Member not found: #{lookup_key}")
  end
end

class BookUnavailableError < LibraryError
end
class Book
  include Comparable

ISBN_REGEX = /\A97[89](-\d+){3,4}\z/
  attr_reader :isbn,
              :title,
              :author,
              :genre,
              :copies_total

  attr_accessor :copies_available

  def initialize(isbn, title, author, genre, copies_total)
    raise InvalidISBNError, "Invalid ISBN" unless isbn.match?(ISBN_REGEX)

    @isbn = isbn
    @title = title
    @author = author
    @genre = genre
    @copies_total = copies_total
    @copies_available = copies_total
  end

  def <=>(other)
    title.downcase <=> other.title.downcase
  end

  def available?
    copies_available > 0
  end
end
class Member
  EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i

  @@next_id = 1

  attr_reader :id,
              :name,
              :email,
              :borrowing_history

  def initialize(name, email)
    raise InvalidEmailError, "Invalid Email" unless email.match?(EMAIL_REGEX)

    @id = @@next_id
    @@next_id += 1

    @name = name
    @email = email
    @borrowing_history = []
  end

  def active_loans
    borrowing_history.select do |record|
      record.returned_at.nil?
    end
  end

  def overdue_loans(as_of: Date.today)
    active_loans.select do |record|
      record.due_at < as_of
    end
  end
end

BorrowRecord = Struct.new(
  :isbn,
  :member_id,
  :borrowed_at,
  :due_at,
  :returned_at,
  keyword_init: true
)
module Searchable
  def search_books(query)
    @books.values.lazy.select do |book|
      book.title.downcase.include?(query.downcase) ||
      book.author.downcase.include?(query.downcase)
    end.to_a
  end

  def books_by_genre(genre)
    @books.values.select do |book|
      book.genre.downcase == genre.downcase
    end
  end

  def top_borrowed(n)
    @books.values
          .sort_by { |book| book.copies_available }
          .first(n)
  end
end
module Persistable
  def save(path)
    FileUtils.mkdir_p(File.dirname(path))

    data = {
      books: @books,
      members: @members,
      borrow_records: @borrow_records
    }

    File.write(path, JSON.pretty_generate(data))
  end

  module ClassMethods
    def load(path)
      JSON.parse(File.read(path), symbolize_names: true)
    rescue Errno::ENOENT
      puts "File not found"
      nil
    rescue Errno::EACCES
      puts "Permission denied"
      nil
    end
  end

  def self.included(base)
    base.extend(ClassMethods)
  end
end

module Auditable
  def audit(action)
    timestamp = Time.now.strftime("%Y-%m-%d %H:%M:%S")
    puts "[#{timestamp}] #{action}"
  end
end

class Library
  include Searchable
  include Persistable
  include Auditable

  attr_reader :books,
              :members,
              :borrow_records

  def initialize
    @books = {}
    @members = {}
    @borrow_records = []
    @mutex = Mutex.new
  end
  def add_book(book)
    @books[book.isbn] = book
    audit("Book added: #{book.title}")
    book
  end

  def register_member(member)
    @members[member.id] = member
    audit("Member registered: #{member.name}")
    member
  end

  def find_book(isbn)
    @books.fetch(isbn) do
      raise BookNotFoundError, isbn
    end
  end

  def find_member(member_id)
    @members.fetch(member_id) do
      raise MemberNotFoundError, member_id
    end
  end

   def borrow_book(isbn, member_id)
    @mutex.synchronize do
      book = find_book(isbn)
      member = find_member(member_id)

      raise BookUnavailableError, "Book is not available" unless book.available?

      book.copies_available -= 1

      record = BorrowRecord.new(
        isbn: isbn,
        member_id: member_id,
        borrowed_at: Date.today,
        due_at: Date.today + 14,
        returned_at: nil
      )

      @borrow_records << record
      member.borrowing_history << record

      audit("#{member.name} borrowed '#{book.title}'")

      record
    end
  end

  def return_book(isbn, member_id)
    @mutex.synchronize do
      book = find_book(isbn)
      member = find_member(member_id)

      record = member.active_loans.find do |loan|
        loan.isbn == isbn
      end

      return nil unless record

      record.returned_at = Date.today
      book.copies_available += 1

      audit("#{member.name} returned '#{book.title}'")

      record
    end
  end

  def inventory_report
    @books.values.map do |book|
      {
        isbn: book.isbn,
        title: book.title,
        author: book.author,
        available: book.copies_available,
        total: book.copies_total
      }
    end
  end

  def member_report(member_id)
    member = find_member(member_id)

    {
      id: member.id,
      name: member.name,
      email: member.email,
      active_loans: member.active_loans.size,
      total_borrowed: member.borrowing_history.size
    }
  end

  def overdue_report(as_of: Date.today)
    @members.values.flat_map do |member|
      member.overdue_loans(as_of: as_of)
    end
  end
end
library = Library.new

book = Book.new(
  "978-12345-123456-1",
  "Ruby Basics",
  "John Doe",
  "Programming",
  3
)

member = Member.new("Vijay", "vijay@gmail.com")

library.add_book(book)
library.register_member(member)

threads = 5.times.map do
  Thread.new do
    begin
      library.borrow_book(book.isbn, member.id)
      puts "Borrow successful"
    rescue BookUnavailableError => e
      puts e.message
    end
  end
end

threads.each(&:join)

puts "Copies Available: #{book.copies_available}"
puts "Borrow Records: #{library.borrow_records.size}"