# This file is copied to spec/ when you run 'rails generate rspec:install'
require 'spec_helper'

# Set JSON data path for test environment BEFORE loading Rails
# In Docker, ./data/json-data is mounted to /home/galaxy_game/app/data
# This ensures MaterialLookupService can find material JSON files during tests
ENV['GALAXY_JSON_DATA_PATH'] ||= File.expand_path('../../app/data', __FILE__)
ENV["RAILS_ENV"] ||= 'test'

require File.expand_path('../../config/environment', __FILE__)

# Database guard: refuse to run specs against a non-test database
db_name = ActiveRecord::Base.connection_db_config.database
abort("Refusing to run specs against '#{db_name}': the database name must end in _test") unless db_name.to_s.end_with?('_test')

# RUN RAILS
abort("The Rails environment is running in production mode!") if Rails.env.production?
require 'rspec/rails'

# Add additional requires below this line. Rails is not loaded until this point!

# require shoulda-matchers
require 'shoulda/matchers'

# require support files
Dir[Rails.root.join('spec', 'support', '**', '*.rb')].each { |f| require f }
Dir[Rails.root.join('spec', 'shared', '*.rb')].each { |f| require f }

# Checks for pending migrations and applies them before tests are run.
# If you are not using ActiveRecord, you can remove these lines.
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  puts e.to_s.strip
  exit 1
end

RSpec.configure do |config|
  # configure rspec
  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!

  config.include ActiveJob::TestHelper

  # Shoulda Matchers
  Shoulda::Matchers.configure do |config|
    config.integrate do |with|
      with.test_framework :rspec
      with.library :rails
    end
  end
  config.before(:each, sidekiq: :inline) do
    require 'sidekiq/testing'
    Sidekiq::Testing.inline!
  end

  config.after(:each, sidekiq: :inline) do
    Sidekiq::Testing.fake!
  end
end

RSpec.configure do |config|
  config.before(:suite) do
    # Ensure database connection is established before cleaning
    ActiveRecord::Base.connection_pool.with_connection do |conn|
      conn.verify!
    end

    # Create system currencies needed for tests
    Financial::Currency.find_or_create_by!(symbol: 'GCC') do |c|
      c.name = 'Galactic Crypto Currency'
      c.is_system_currency = true
      c.precision = 8
    end

    Financial::Currency.find_or_create_by!(symbol: 'USD') do |c|
      c.name = 'US Dollar'
      c.is_system_currency = true
      c.precision = 2
    end
  end

  config.before(:each) do
    Lookup::BaseLookupService.descendants.each(&:reset_cache!)
    Lookup::BaseLookupService.reset_cache!
  end
end