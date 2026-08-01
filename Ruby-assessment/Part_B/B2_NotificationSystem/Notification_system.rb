# frozen_string_literal: true
class NotificationError< StandardError
end

class DeliveryFailedError<NotificationError
end

class InvalidChannelError<NotificationError
end

class RateLimitError<NotificationError
  attr_reader :retry_after

  def initialize(message,retry_after:)
    super(message)
    @retry_after=retry_after
  end
end

module ChannelSupport
  def supported_channels
    %w[plain html markdown]
  end
end

module Formattable
  extend ChannelSupport

  def format_for_channel(channel)
    case channel
    when "plain"
      body
    when "html"
      "<p>#{body}</p>"
    when "markdown"
      "**#{body}**"
    else
      raise InvalidChannelError, "Unsupported channel"
    end
  end
end

module Auditable
  @audit_log =[]

  class << self
    attr_reader :audit_log
  end

  def deliver!
    Auditable.audit_log <<"#{self.class}->#{recipient}"
    super
  end
end

class Notification
  include Comparable
  include Formattable
  prepend Auditable

  attr_reader :recipient, :body, :priority

  def initialize(recipient, body, priority = 1)
    @recipient=recipient.freeze
    @body= body
    @priority=priority

    validate
  end

  def <=>(other)
    priority <=> other.priority
  end

  def deliver!
    raise NotImplementedError, "Subclasses must implement deliver!"
  end

  private

  def validate
    raise NotificationError, "Recipient cannot be empty" if recipient.empty?
    raise NotificationError, "Body cannot be empty" if body.empty?
  end
end

class EmailNotification<Notification
  prepend Auditable

  attr_reader :from_address

  def initialize(recipient, body, priority=1, from_address="admin@test.com")
    super(recipient,body,priority)
    @from_address=from_address
  end

  def deliver!
    if recipient.include?("invalid")
      raise DeliveryFailedError,"Invalid email address"
    end

    puts "Email sent to #{recipient}"
  end
end

class SlackNotification<Notification
  prepend Auditable

  @@timestamps =[]

  attr_reader :channel

  def initialize(recipient, body, priority =1, channel ="#general")
    super(recipient, body, priority)
    @channel =channel
  end

  def deliver!
    raise InvalidChannelError, "Channel should start with #" unless channel.start_with?("#")

    current_time =Time.now

    @@timestamps.reject!{ |time| current_time - time > 1 }

    if @@timestamps.size>=3
      raise RateLimitError.new("Rate limit exceeded", retry_after: 1)
    end

    @@timestamps<< current_time

    puts "Slack message sent to #{channel}"
  end
end
#Demo
notifications = [
  EmailNotification.new("yogithakilari@gmail.com","Welcome Yogitha", 2),
  SlackNotification.new("team", "Daily Meeting", 1, "#general"),
  EmailNotification.new("invalid@mail.com", "Test Mail", 3),
  SlackNotification.new("developers", "Deployment Done", 2, "#dev")
]

puts "\nNotifications Before Sorting"
notifications.each do |n|
  puts "#{n.class} - Priority #{n.priority}"
end

puts "\nNotifications After Sorting"
notifications.sort.each do |n|
  puts "#{n.class} - Priority #{n.priority}"
end

puts "\nDelivering Notifications"

notifications.each do |notification|
  begin
    notification.deliver!
    puts notification.format_for_channel("plain")
  rescue DeliveryFailedError => e
    puts "Delivery Error: #{e.message}"
  rescue InvalidChannelError => e
    puts "Channel Error: #{e.message}"
  rescue RateLimitError => e
    puts "Rate Limit: #{e.message}"
    puts "Retry After: #{e.retry_after} seconds"
  rescue NotificationError => e
    puts e.message
  end
end

puts "\nAudit Log"
puts Auditable.audit_log

puts "\nSupported Channels"
puts Formattable.supported_channels.inspect