NUM_ROW = 15
NUM_COL = 15

seed = Array.new(NUM_ROW) { Array.new(NUM_COL) { rand < 0.2 ? 1 : 0 } }

def draw(grid)
  grid.each do |row|
    row.each do |col|
      print col.zero? ? '💀' : '🤡'
    end
    print "\n"
  end
end

def cout_neighbors(grid, crow, ccol)
  (-1..1).sum do |drow|
    (-1..1).sum do |dcol|
      next 0 if drow.zero? && dcol.zero?

      nrow = crow + drow
      ncol = ccol + dcol
      nrow %= NUM_ROW
      ncol %= NUM_COL

      grid[nrow][ncol]
    end
  end
end

def next_generation(grid)
  Array.new(NUM_ROW) do |row|
    Array.new(NUM_COL) do |col|
      neighbors = cout_neighbors(grid, row, col)
      if grid[row][col].zero?
        # 💀
        neighbors == 3 ? 1 : 0
      else
        # 🤡
        (2..3).include?(neighbors) ? 1 : 0
      end
    end
  end
end

grid = seed
loop do
  system('clear')
  draw(grid)
  grid = next_generation(grid)
  sleep 0.3
end
