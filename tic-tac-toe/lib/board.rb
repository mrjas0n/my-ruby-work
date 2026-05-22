class Board
  def initialize
    @cells = Array.new(3) { Array.new(3, ' ') }
  end

  def display
    puts
    3.times do |r|
      row = @cells[r].map.with_index { |cell, c| cell == ' ' ? (3*r + c + 1).to_s : cell }
      puts row.join(' | ')
      puts '---------'
    end
  end

  def update(position, symbol)
    r, c = (position - 1) / 3, (position - 1) % 3
    return false unless @cells[r][c] == ' '
    @cells[r][c] = symbol
    true
  end

  def full?
    @cells.flatten.none? { |cell| cell == ' ' }
  end

  def winner?
    lines = @cells + @cells.transpose + [[@cells[0][0], @cells[1][1], @cells[2][2]], [@cells[0][2], @cells[1][1], @cells[2][0]]]
    lines.any? { |line| line.all? { |cell| cell != ' ' && cell == line[0] } }
  end
end
