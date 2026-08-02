# typed: false
# frozen_string_literal: true

require 'rake'
require 'rspec/core/rake_task'
require 'rubocop/rake_task'

puts '==== Running rspec ===='
RSpec::Core::RakeTask.new(:spec)
puts '==== Running rubocop ===='
RuboCop::RakeTask.new(:rubocop)

namespace :types do
  desc 'Run the Sorbet type checker'
  task :check do
    puts '==== running srb tc'
    sh 'bundle exec srb tc'
  end

  desc 'Verify generated gem RBIs'
  task :verify_rbis do
    puts '==== running tapioca gem --verify'
    sh 'bundle exec tapioca gem --verify'
  end

  desc 'Regenerate gem RBIs'
  task :generate_rbis do
    puts 'running tapioca gem'
    sh 'bundle exec tapioca gem'
  end
end

task check: [
  :spec,
  :rubocop,
  'types:check',
  'types:verify_rbis'
]

task default: :check
