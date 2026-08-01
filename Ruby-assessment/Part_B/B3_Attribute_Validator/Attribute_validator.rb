# frozen_string_literal: true

module AttributeValidator
  def self.included(base)
    base.extend(ClassMethods)
    base.include(InstanceMethods)
  end

  module ClassMethods
    def validations
      @_validations ||= {}
    end

    def validates_attribute(name, **rules)
      validations[name] = rules

      define_method(name) do
        @_attrs ||= {}
        @_attrs[name]
      end

      define_method("#{name}=") do |value|
        @_attrs ||= {}
        @_attrs[name] = value
      end
    end

    def inherited(subclass)
      super
      subclass.instance_variable_set(
        :@_validations,
        validations.transform_values(&:dup)
      )
    end
  end

  module InstanceMethods
    def errors
      @_errors ||= []
    end

    def valid?
      @_errors = []

      self.class.validations.each do |attr, rules|
        value = send(attr)

        if rules[:presence]
          if value.nil? || (value.respond_to?(:empty?) && value.empty?)
            errors << "#{attr}: can't be blank"
            next
          end
        end

        if rules[:type] && !value.nil?
          unless value.is_a?(rules[:type])
            errors << "#{attr}: must be a #{rules[:type]}"
            next
          end
        end

        if rules[:length] && !value.nil?
          unless rules[:length].include?(value.length)
            errors << "#{attr}: length must be within #{rules[:length]}"
          end
        end

        if rules[:range] && !value.nil?
          unless rules[:range].include?(value)
            errors << "#{attr}: must be within range #{rules[:range]}"
          end
        end

        if rules[:format] && !value.nil?
          unless value =~ rules[:format]
            errors << "#{attr}: format is invalid"
          end
        end

        if rules[:inclusion] && !value.nil?
          unless rules[:inclusion].include?(value)
            errors << "#{attr}: must be one of #{rules[:inclusion]}"
          end
        end
      end

      errors.empty?
    end
  end
end

class User
  include AttributeValidator

  validates_attribute :name,
                      type: String,
                      presence: true,
                      length: 2..50

  validates_attribute :age,
                      type: Integer,
                      range: 0..150

  validates_attribute :email,
                      type: String,
                      presence: true,
                      format: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i

  validates_attribute :role,
                      type: Symbol,
                      inclusion: [:admin, :user, :guest]
end

u = User.new
u.name = "Yogitha"
u.age = 25
u.email = "yogitha@gmail.com"
u.role = :admin

puts u.valid?
p u.errors

bad = User.new
bad.name = "A"
bad.age = 200
bad.email = "wrong-email"
bad.role = :manager

puts bad.valid?
bad.errors.each do |error|
  puts error
end