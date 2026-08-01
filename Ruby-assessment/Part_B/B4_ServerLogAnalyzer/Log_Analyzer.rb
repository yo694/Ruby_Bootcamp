# frozen_string_literal: true
require "json"
require "time"
require "fileutils"

class Log_Analyzer

  Log_Regex = /\A
    (?<timestamp>\S+)\s+
    \[(?<level>\w+)\]\s+
    \[(?<component>[^\]]+)\]\s+
    (?<message>.*)
  \z/x

  def parse_entry(line)
    match = line.match(Log_Regex)
    return nil unless match

    timestamp = match[:timestamp]
    level = match[:level]
    component = match[:component]
    message = match[:message]

    timestamp = Time.parse(timestamp)
    level = level.downcase.to_sym
    attrs = message.scan(/(\w+)=(\S+)/).to_h

    {
      timestamp: timestamp,
      level: level,
      component: component,
      message: message,
      attrs: attrs
    }
  end

  def analyze_file(path, slow_threshold_ms: 100)

    total_entries = 0
    by_level = Hash.new(0)
    error_messages = []
    slow_requests = []
    components = Hash.new(0)

    File.foreach(path) do |line|
      entry = parse_entry(line)
      next unless entry

      total_entries += 1
      by_level[entry[:level]] += 1
      components[entry[:component]] += 1

      if entry[:level] == :error
        error_messages << entry[:message]
      end

      duration = entry[:message].match(/(\d+)ms/)

      if duration
        duration_ms = duration[1].to_i
        if duration_ms > slow_threshold_ms
          slow_requests << entry
        end
      end
    end

    {
      total_entries: total_entries,
      by_level: by_level,
      error_messages: error_messages,
      slow_requests: slow_requests,
      components: components
    }

  rescue Errno::ENOENT
    "Error: File not found."
  rescue Errno::EACCES
    "Error: Permission denied."
  end

  def generate_report(analysis)

    total = analysis[:total_entries]
    levels = analysis[:by_level]
    errors = analysis[:error_messages]
    slow = analysis[:slow_requests]
    components = analysis[:components]

    <<~REPORT
      Log Analysis Report

      Total Entries = #{total}
      By Level = #{levels}
      Error Messages = #{errors.count}
      Slow Requests = #{slow.count}
      Components = #{components}
    REPORT
  end
end

# Test Code

analyzer = Log_Analyzer.new

analysis = analyzer.analyze_file("server.log")
File.write("output.json", JSON.pretty_generate(analysis))

puts analysis

puts "\n-------------------------\n"

puts analyzer.generate_report(analysis)
