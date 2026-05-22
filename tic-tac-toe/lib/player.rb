class Player
  attr_reader :name, :symbol
  def initialize(name, symbol)
    @name = name.to_s.strip.empty? ? '玩家' : name
    @symbol = symbol
  end
end
