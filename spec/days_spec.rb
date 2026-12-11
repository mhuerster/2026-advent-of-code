require "yaml"
require_relative "../lib/aoc/runner"

# Auto-discovers every days/NN/ directory and runs its cases.yml against its
# solution.rb. Add a new day with `bin/new_day N` -- no wiring needed here.
Dir.glob(File.join(Aoc::Runner::DAYS_DIR, "*")).sort.each do |day_dir|
  day = File.basename(day_dir)
  cases_path = File.join(day_dir, "cases.yml")
  next unless File.exist?(cases_path)

  cases = YAML.load_file(cases_path) || []
  next if cases.empty?

  RSpec.describe "Day #{day}" do
    let(:solution) { Aoc::Runner.load_solution(day) }

    cases.each_with_index do |test_case, index|
      input = test_case["input"].to_s
      expected_part1 = test_case["part1"]
      expected_part2 = test_case["part2"]

      context "example #{index + 1}" do
        it "solves part 1" do
          skip "no expected answer in cases.yml yet" if expected_part1.nil?
          expect(solution.part1(input).to_s).to eq(expected_part1.to_s)
        end

        it "solves part 2" do
          skip "no expected answer in cases.yml yet" if expected_part2.nil?
          expect(solution.part2(input).to_s).to eq(expected_part2.to_s)
        end
      end
    end
  end
end
