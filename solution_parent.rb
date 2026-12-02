class SolutionParent
  def initialize(input_path)
    @parsed_input = parse_input(input_path)
  end

  def parse_input(input_path)
    parsed_input = []

    File.open(input_path, 'r').each do |line|
      parsed_input.push(line.strip())
    end

    return parsed_input
  end

  def solution1(parsed_input)
  end

  def solution2(parsed_input)
  end

  def print1(sol)
    puts sol
  end

  def print2(sol)
    puts sol
  end

  def print_solutions(input_path)
    sol1 = solution1()
    puts "Solution 1:"
    print1(sol1)

    puts "__________________________________________\n\n"

    sol2 = solution2()
    puts "Solution 2:"
    print2(sol2)
  end
end

