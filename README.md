# 2026-advent-of-code

tis the season for ruby practice 🎄

Solutions for [Advent of Code 2026](https://adventofcode.com/2026), in Ruby.

## Structure

```
days/
  01/
    solution.rb   # Day01.part1(input) / Day01.part2(input)
    cases.yml     # example input(s) + expected answers, used by the specs
    input.txt     # your personal puzzle input (gitignored)
lib/aoc/runner.rb  # shared loading/benchmarking glue
spec/days_spec.rb  # auto-discovers days/*/cases.yml and runs them
bin/new_day        # scaffold a new day
bin/fetch_input    # download your puzzle input from adventofcode.com
```

## Setup

```
bundle install
```

## Adding a new day

```
bin/new_day 1
```

This creates `days/01/` with a blank `solution.rb`, `cases.yml`, and `input.txt`. Nothing else needs wiring up -- the spec suite and `rake solve` both discover days automatically by directory name.

## Populating test cases

Open `days/NN/cases.yml` and paste the puzzle's example input straight into the `input:` block, then fill in the expected answer(s):

```yaml
- input: |
    3   4
    4   3
    2   5
  part1: 11
  part2:
```

Leave an answer blank until you know it (e.g. before reading part 2) -- blank answers are reported as *pending*, not failing. Add as many entries to the list as you want; some days give a different example for part 2 or add a second example partway through, so just append another `- input: |` block.

## Populating your real input

Either paste it by hand into `days/NN/input.txt`, or fetch it automatically:

```
bin/fetch_input 1
```

This needs your adventofcode.com session cookie. Either:

- set `AOC_SESSION=<cookie value>`, or
- save the cookie value alone into a `.session` file at the repo root (gitignored)

Grab the cookie from your browser's devtools (Application/Storage → Cookies → adventofcode.com → `session`) after logging in.

`input.txt` files are gitignored repo-wide -- per [AoC's request](https://adventofcode.com/2026/about), don't commit or share your personal puzzle input.

## Running

```
rake            # run every day's cases.yml via rspec
rake solve[1]   # run day 1's solution against your real input.txt, with timing
```

or directly with `rspec` / `bundle exec rspec`.
