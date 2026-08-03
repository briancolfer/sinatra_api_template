# typed: false
# frozen_string_literal: true

require 'openapi_first'
require 'rack/test'
require 'rspec'
require_relative '../lib/sinatra_api_template'

OpenapiFirst::Test.setup do |test|
  test.register(File.expand_path('../openapi/v1.yaml', __dir__))
  test.coverage_reporter = OpenapiFirst::Test::Coverage::TerminalReporter
end

RSpec.configure do |config|
  config.disable_monkey_patching!
  config.example_status_persistence_file_path = 'tmp/rspec_examples.txt'
  config.order = :random
end
