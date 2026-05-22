require_relative 'player'
require_relative 'board'

class Game
  def initialize
    puts '欢迎来到井字棋 (Tic-Tac-Toe)!'
    print '请输入玩家1的名字: '
    name1 = gets&.strip
    print '请输入玩家2的名字: '
    name2 = gets&.strip
    sym1 = choose_symbol(name1)
    sym2 = sym1 == 'X' ? 'O' : 'X'
    @players = [Player.new(name1, sym1), Player.new(name2, sym2)]
    @board = Board.new
    @current = 0
  end

  def choose_symbol(name)
    loop do
      print "#{name}, 请选择你的棋子（X 或 O）: "
      input = gets&.strip&.upcase
      return 'X' if input == 'X'
      return 'O' if input == 'O'
      puts '无效输入，请输入 X 或 O。'
    end
  end

  def play
    loop do
      @board.display
      player = @players[@current]
      pos = nil
      loop do
        print "#{player.name}(#{player.symbol}) 请选择落子位置 (1-9): "
        pos = gets&.strip
        if pos =~ /^[1-9]$/ && @board.update(pos.to_i, player.symbol)
          break
        else
          puts '无效的位置，请重新输入！'
        end
      end
      if @board.winner?
        @board.display
        puts "恭喜，#{player.name}(#{player.symbol}) 获胜！"
        break
      elsif @board.full?
        @board.display
        puts '棋盘已满，平局！'
        break
      end
      @current = 1 - @current
    end
    puts '游戏结束！'
  end
end
