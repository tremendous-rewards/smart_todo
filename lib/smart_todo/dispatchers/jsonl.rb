# frozen_string_literal: true

require "json"

module SmartTodo
  module Dispatchers
    class Jsonl < Base
      class << self
        def validate_options!(_); end
      end

      def dispatch
        line = JSON.generate(payload)

        if @options[:output_file]
          File.open(@options[:output_file], "a") { |f| f.puts(line) }
        else
          puts line
        end
      end

      private

      def payload
        {
          "file" => @file,
          "assignees" => @assignees,
          "comment" => @todo_node.comment.strip,
          "event_message" => @event_message,
          "events" => @todo_node.events.map { |e| { "type" => e.method_name.to_s, "arguments" => e.arguments } },
        }
      end
    end
  end
end
