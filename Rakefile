# frozen_string_literal: true

# Add your own tasks in files placed in lib/tasks ending in .rake,
# for example lib/tasks/capistrano.rake, and they will automatically be available to Rake.

require_relative 'config/application'

Rails.application.load_tasks

# Legacy test namespace (preserve for backward compatibility)
namespace :test do
  require 'rspec/core/rake_task'
  desc 'Run all examples'
  RSpec::Core::RakeTask.new(:spec) do |t|
    t.rspec_opts = %w[--color]
    t.pattern = 'spec/**/*_spec.rb'
  end
rescue LoadError
end

namespace :db do
  desc 'drop collections'
  task :drop do
    print 'dropping collections :'
    Mongo::Connection.new['cg_dev'].collections.each do |c|
      c.drop
      print ' .'
    end
    puts ' done ;)'
  rescue StandardError => e
    p e
  end
  desc 'drop actions collection'
  task :drop_actions do
    Mongo::Connection.new['cg_dev']['actions'].drop
    puts 'actions cleared'
  rescue StandardError => e
    p e
  end
end

desc 'Run all test suites'
task test: ['test:spec']

task actions: ['db:drop_actions']

task default: [:test]

# Enhance assets:precompile to build React frontend first
if Rake::Task.task_defined?('assets:precompile')
  Rake::Task['assets:precompile'].enhance ['frontend:build']
end

namespace :frontend do
  desc 'Build React frontend'
  task :build do
    puts '--- Building React frontend ---'
    puts "Node version: #{`node -v`}"
    puts "NPM version: #{`npm -v`}"
    # Run the build command from the root package.json
    # We use sh to ensure output is streamed to the build log
    # NOTE: the script is deliberately not named `build`/`heroku-postbuild`,
    # so the Heroku Node buildpack does not run webpack a second time before
    # `assets:precompile`.
    sh 'npm run build:frontend'
    puts '--- Frontend build completed ---'
  end
end
