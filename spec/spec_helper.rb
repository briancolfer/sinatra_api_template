# typed: false
# frozen_string_literal: true

require 'rack/test'
require 'rspec'
require_relative '../lib/sinatra_api_template'

RSpec.configure do |config|
  config.disable_monkey_patching!
  config.example_status_persistence_file_path = 'tmp/rspec_examples.txt'
  config.order = :random
end
