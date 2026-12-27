# frozen_string_literal: true

# Shared scenario helper for plain `rails runner` integration tests.
# Usage in a smoke/test script:
#   require_relative 'support/scenario'
#   Scenario.run do
#     step "create something" do
#       Something.create!(name: "test")
#     end
#     check("something exists") { Something.where(name: "test").exists? }
#   end

module ScenarioHelper
  class << self
    def run(&block)
      abort_error! "ABORT: current database is #{db_name.inspect}. " \
                   "Integration scenarios must run against a _test database." unless db_name.to_s.end_with?('_test')

      puts "\n[scenario] DB = #{db_name}"
      puts "[scenario] KEEP=#{keep_value.inspect} — wrapping in transaction"

      @results = []
      if keep_value == '1'
        ActiveRecord::Base.transaction(requires_new: true) do
          instance_exec(&block)
        end
        puts "[scenario] data committed (KEEP=1)"
      else
        ActiveRecord::Base.transaction(requires_new: true) do
          instance_exec(&block)
          raise ActiveRecord::Rollback  # always roll back after the block
        end
        puts "[scenario] data rolled back"
      end

      print_summary(@results)
      exit(1) if @results.any? { |_name, status| status == false }
    end

    def step(name)
      puts "\n[step] #{name}"
      yield
    end

    def check(name, &block)
      result = !!yield
      @results << [name, result]
      puts "[check] #{name} — #{result ? 'PASS' : 'FAIL'}"
    end

    private

    def db_name
      ActiveRecord::Base.connection.current_database rescue 'unknown'
    end

    def keep_value
      ENV['KEEP']
    end

    def abort_error!(msg)
      puts "\n[abort] #{msg}"
      exit(1)
    end

    def print_summary(results)
      pass = results.count { |_, s| s == true }
      fail = results.count { |_, s| s == false }
      total = results.size
      puts "\n[summary] #{pass} PASS, #{fail} FAIL (#{total} checked)"
    end
  end
end

Scenario = ScenarioHelper
