# Portfolio regression checks, added during repository preparation.
require_relative '../lib/game'

include Irrgarten

raise 'Empty valid moves' unless Dice.next_step(Directions::UP, [], 0) == Directions::UP

weapon = Weapon.new(3, 1)
raise 'Weapon uses' unless weapon.attack == 3 && weapon.attack == 0
raise 'Weapon display' unless weapon.to_s == 'W[3,0]'

shield = Shield.new(2, 1)
raise 'Shield uses' unless shield.protect == 2 && shield.protect == 0
raise 'Shield display' unless shield.to_s == 'S[2, 0]'

# A player remains defeated after reaching the consecutive-hit limit.
player = Player.new('0', 1, 1)
raise 'First hit' if player.defend(2)
raise 'Second hit' if player.defend(2)
raise 'Hit limit' unless player.defend(2)
raise 'Exceeded hit limit' unless player.defend(2)
raise 'Successful defense resets hits' if player.defend(0)
raise 'First hit after reset' if player.defend(2)
raise 'Player display' unless player.to_s.end_with?('}')

# Reject an occupied cell and the exit without changing the existing monster.
labyrinth = Labyrinth.new(3, 3, 2, 2)
monster = Monster.new('Placed', 1, 1)
rejected = Monster.new('Rejected', 1, 1)
raise 'Monster placement' unless labyrinth.add_monster(0, 0, monster)
raise 'Occupied cell accepted' if labyrinth.add_monster(0, 0, rejected)
raise 'Exit accepted' if labyrinth.add_monster(2, 2, rejected)
raise 'Rejected monster moved' unless [rejected.row, rejected.col] == [-1, -1]
raise 'Placed monster changed' unless [monster.row, monster.col] == [0, 0]

# Seed all random sources used by the simulations.
Dice.class_variable_set(:@@generator, Random.new(24025))
srand(24025)
directions = [Directions::UP, Directions::DOWN, Directions::LEFT, Directions::RIGHT]
random = Random.new(24025)
completed = 0
100.times do
  game = Game.new(4)
  grid = game.labyrinth.to_s.lines.map(&:split)
  positions = game.monsters.map { |monster| [monster.row, monster.col] }
  raise 'Duplicate monster positions' unless positions.uniq == positions
  positions.each do |row, col|
    raise 'Unplaced monster' unless row.between?(0, Game::ROWS - 1) && col.between?(0, Game::COLS - 1)
    raise 'Monster missing from grid' unless grid[row][col] == 'M'
  end
  raise 'Monster count mismatch' unless grid.flatten.count('M') == positions.size
  1000.times do
    break if game.finished?
    game.next_step(directions[random.rand(directions.size)])
    raise 'Winner mismatch' unless game.game_state.winner == game.finished?
  end
  completed += 1 if game.finished?
end
puts "100 simulations: #{completed} completed, #{100 - completed} reached the turn cap."
