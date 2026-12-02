class SolutionParent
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
    puts "<Solution 1 not yet implemented>"
  end

  def print2(sol)
    puts "<Solution 2 not yet implemented>"
  end

  def print_solutions(input_path)
    parsed_input = parse_input(input_path)

    sol1 = solution1(parsed_input)
    puts "Solution 1:"
    print1(sol1)

    puts "__________________________________________\n\n"

    sol2 = solution2(parsed_input)
    puts "Solution 2:"
    print2(sol2)
  end
end

