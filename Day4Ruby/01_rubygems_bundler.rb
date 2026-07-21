# RubyGems & Bundler

# RubyGems Version

puts Gem::VERSION


# Ruby Version

puts RUBY_VERSION


# Gem Information

puts Gem.loaded_specs.keys



# Gemfile Concept

# A Gemfile is used to define project dependencies.

# Example Gemfile:

=begin

source "https://rubygems.org"

gem "rspec"
gem "pry"
gem "rubocop"

=end



# Gemfile.lock Concept

# Gemfile.lock stores:
# - Exact gem versions
# - Dependencies
# - Platform information

puts "Gemfile.lock keeps fixed dependency versions"



# Version Constraints

# Exact Version

# gem "rails", "7.1.0"


# Minimum Version

# gem "rails", ">= 7.1.0"


# Compatible Version

# gem "rails", "~> 7.1"


# Less Than Version

# gem "rails", "< 8.0"



# Bundle Commands

=begin

Install dependencies:

bundle install


Update gems:

bundle update


Check installed gems:

bundle list


Execute command using bundle:

bundle exec rspec


=end


# Using Bundler in Ruby File

require "bundler"

puts "Bundler is managing dependencies"