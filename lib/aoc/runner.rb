require "benchmark"

module Aoc
  # Shared glue for loading a day's solution and its input, used by both
  # `rake solve[N]` (real input) and the spec suite (example cases).
  module Runner
    DAYS_DIR = File.expand_path("../../days", __dir__)

    def self.pad(day)
      format("%02d", day.to_i)
    end

    def self.day_dir(day)
      File.join(DAYS_DIR, pad(day))
    end

    # Loads days/NN/solution.rb and returns the DayNN module it defines.
    def self.load_solution(day)
      padded = pad(day)
      solution_file = File.join(day_dir(day), "solution.rb")

      unless File.exist?(solution_file)
        abort "No solution found at #{solution_file}. Run `bin/new_day #{day.to_i}` first."
      end

      require solution_file
      Object.const_get("Day#{padded}")
    end

    def self.solve(day)
      input_path = File.join(day_dir(day), "input.txt")

      if !File.exist?(input_path) || File.read(input_path).strip.empty?
        abort "No input found at #{input_path}.\n" \
              "Run `bin/fetch_input #{day.to_i}` or paste it in by hand."
      end

      input = File.read(input_path)
      solution = load_solution(day)

      part1 = part2 = nil
      part1_time = Benchmark.realtime { part1 = solution.part1(input) }
      part2_time = Benchmark.realtime { part2 = solution.part2(input) }

      puts "Day #{pad(day)}"
      puts "  Part 1: #{part1}  (#{part1_time.round(3)}s)"
      puts "  Part 2: #{part2}  (#{part2_time.round(3)}s)"
    end
  end
end
