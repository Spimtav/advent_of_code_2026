# Assumes all solution files are wrapped in a class named Solution
require_relative "solution_parent.rb"

SUBDIR_PATH = "day_"
SOLUTION_FILENAME = "solution.rb"
INPUT_FILENAME = "input.txt"


def solution_path(day)
  "#{SUBDIR_PATH}#{day}"
end

def solution_file_path(path)
  "#{path}/#{SOLUTION_FILENAME}"
end

def input_file_path(path)
  "#{path}/#{INPUT_FILENAME}"
end

def import_class_and_input(day)
  path = solution_path(day)
  require_relative(solution_file_path(path))

  input_file_path(path)
end


def main()
  input_file_path = import_class_and_input(ARGV[0])

  Solution.new(input_file_path).print_solutions(input_file_path)
end



if File.identical?(__FILE__, $0)
  main()
end

