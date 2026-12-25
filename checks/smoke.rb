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

directions = [Directions::UP, Directions::DOWN, Directions::LEFT, Directions::RIGHT]
random = Random.new(24025)
completed = 0
100.times do
  game = Game.new(4)
  1000.times do
    break if game.finished?
    game.next_step(directions[random.rand(directions.size)])
    raise 'Winner mismatch' unless game.game_state.winner == game.finished?
  end
  completed += 1 if game.finished?
end
puts "100 simulations: #{completed} completed, #{100 - completed} reached the turn cap."
