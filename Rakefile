require "rspec/core/rake_task"
require_relative "lib/aoc/runner"

RSpec::Core::RakeTask.new(:spec)

task default: :spec

desc "Run a day's solution against your real input, e.g. `rake solve[1]`"
task :solve, [:day] do |_task, args|
  abort "Usage: rake solve[DAY]  (e.g. rake solve[1])" unless args[:day]

  Aoc::Runner.solve(args[:day])
end
