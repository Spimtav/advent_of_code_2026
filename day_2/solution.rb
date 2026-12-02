class Solution < SolutionParent
  PATTERN = "roygbv"

  def initialize(input_path)
    super

    @program = parse_program()
  end

  def parse_program()
    char_to_num = {}

    PATTERN.each_char.with_index do |c, i|
      char_to_num[c] = i
    end

    program = []
    @parsed_input.first.each_char do |c|
      program.push(char_to_num[c])
    end

    program
  end

  def dist_next(pos1, pos2)
    diff = pos2 - pos1
    diff += PATTERN.length if diff <= 0

    diff
  end

  def dist_from_start(dist, pos_new)
    dist_next(dist % PATTERN.length, pos_new)
  end

  def dist_program(program)
    program.reduce(0) { |dist, pos| dist + dist_from_start(dist, pos) }
  end

  def solution1()
    dist_program(@program)
  end

  def solution2()
    ordered = @program.sort_by { |pos| -1 * (pos.zero? ? PATTERN.length : pos) }

    dist_program(ordered)
  end
end
