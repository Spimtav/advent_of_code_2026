class Solution < SolutionParent
  SYM_FULL = '#'

  def initialize(input_path)
    super

    @grid = to_grid(@parsed_input)
    @max_col = @grid[0].length - 1
    @max_row = @grid.length - 1
  end

  def to_grid(parsed_input)
    grid = []
    parsed_input.each do |row|
      grid.push(row.split("").map { |sym| sym == SYM_FULL ? 1 : 0 })
    end

    grid
  end

  def num_subsquares(col, row)
    min_dist_edge = [@max_col - col, @max_row - row].min

    [min_dist_edge, 0].max
  end

  def square_coords(col, row, dist)
    coords = []

    coords.push([col       , row      ])
    coords.push([col + dist, row      ])
    coords.push([col       , row + dist])
    coords.push([col + dist, row + dist])

    coords
  end

  def all_subsquare_coords(col, row, square_lens)
    subsquare_coords = []
    (1..square_lens).to_a.each do |dist|
      subsquare_coords.push(square_coords(col, row, dist))
    end

    subsquare_coords
  end

  def in_grid?(col, row)
    valid_col = (col >= 0 and col <= @max_col)
    valid_row = (row >= 0 and row <= @max_row)

    valid_col and valid_row
  end

  def filled?(edge_coords)
    edge_coords.each do |col, row|
      return false unless in_grid?(col, row) and not @grid[row][col].zero?()
    end

    true
  end

  def num_filled_edges(edge_coords)
    edge_coords.reduce(0) { |accum, coords| filled?(coords) ? accum + 1 : accum }
  end

  def offset_coord(coord, offset_row, offset_col)
    [coord[0] + offset_row, coord[1] + offset_col]
  end

  def rotate_clockwise(square_coords, dist)
    top_left  = square_coords[0]
    top_right = offset_coord(square_coords[1], -1 * dist,      dist)
    bot_left  = offset_coord(square_coords[2], -1 * dist, -1 * dist)
    bot_right = offset_coord(square_coords[3], -2 * dist,         0)


    [top_left, top_right, bot_left, bot_right]
  end

  def all_rot_edges(col, row, rot_dist)
    base_coords = square_coords(col, row, rot_dist)

    rots = []
    (0..rot_dist - 1).to_a.each do |dist|
      rot_coords = rotate_clockwise(base_coords, dist)
      rots.push(rot_coords)
    end

    rots
  end

  # TODO: don't check rots that are obs OOB to save time
  def num_filled_rots(col, row)
    return 0 if @grid[row][col].zero?()

    max_square_len = @max_row - row
    num_rots = 0
    (1..max_square_len).to_a.each do |sq_len|
      rot_edges = all_rot_edges(col, row, sq_len)
      num_rots += num_filled_edges(rot_edges)
    end

    num_rots
  end


  def solution1()
    num_filled = 0

    (0..@max_row).to_a.each do |row|
      (0..@max_col).to_a.each do |col|
        square_lens = num_subsquares(col, row)
        all_coords = all_subsquare_coords(col, row, square_lens)

        num_filled += num_filled_edges(all_coords)
      end
    end

    num_filled
  end

  def solution2()
    num_filled = 0

    (0..@max_row).to_a.each do |row|
      (0..@max_col).to_a.each do |col|
        num_filled += num_filled_rots(col, row)
      end
    end

    num_filled
  end
end
