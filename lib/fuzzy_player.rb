require_relative 'player'
require_relative 'dice'

module Irrgarten

  # Resurrected player with probabilistic movement and combat.
  class FuzzyPlayer < Player

    def initialize (other_player)
      copy(other_player)
    end

    # Reuse normal movement, then apply the probabilistic direction choice.
    def move(direction, valid_moves)
      Dice.next_step(super, valid_moves, intelligence)
    end

    def attack
      sum_weapons + Dice.intensity(@strength)
    end

    def to_s
      return "(Fuzzy) " + super
    end

    protected
    def defensive_energy
      sum_shields + Dice.intensity(@intelligence)
    end

  end
end
