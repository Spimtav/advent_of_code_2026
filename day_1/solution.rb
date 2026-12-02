class Solution < SolutionParent
  NUM_MAXES = 3
  NUM_MINS = 3

  def initialize(input_path)
    super

    @counts = count_ids(@parsed_input)
  end


  def count_ids(parsed_input)
    counts = Hash.new { |h,k| h[k] = 0 }

    parsed_input.each do |line|
      counts[line.to_i] += 1
    end

    counts
  end

  def solution1()
    popular_ids = (@counts.max_by(NUM_MAXES) { |k,v| v }).map(&:first)
    popular_ids.reduce(:*)
  end

  def solution2()
    unpopular_ids = (@counts.min_by(NUM_MINS) { |k,v| v }).map(&:first)
    unpopular_ids.reduce(:*)
  end
end

