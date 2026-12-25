module Irrgarten
  # Random values for movement, combat, rewards and resurrection.
  class Dice

    MAX_USES = 5
    MAX_INTELLIGENCE = 10.0
    MAX_STRENGTH = 10.0
    RESURRECT_PROB = 0.3
    WEAPONS_REWARD = 2
    SHIELDS_REWARD = 3
    HEALTH_REWARD = 5
    MAX_ATTACK = 3
    MAX_SHIELD = 2

    @@generator = Random.new

    def self.random_pos(max)
      @@generator.rand(max)
    end

    def self.who_starts(nplayers)
      @@generator.rand(nplayers)
    end

    def self.random_intelligence
      @@generator.rand(MAX_INTELLIGENCE)
    end

    def self.random_strength
      @@generator.rand(MAX_STRENGTH)
    end

    # Determine resurrection using the configured probability.
    def self.resurrect_player?
      @@generator.rand < RESURRECT_PROB
    end

    def self.weapons_reward
      @@generator.rand(WEAPONS_REWARD+1)
    end

    def self.shields_reward
      @@generator.rand(SHIELDS_REWARD+1)
    end

    def self.health_reward
      @@generator.rand(HEALTH_REWARD+1)
    end

    def self.weapon_power
      @@generator.rand(MAX_ATTACK)
    end

    def self.shield_power
      @@generator.rand(MAX_SHIELD)
    end

    def self.uses_left
      @@generator.rand(MAX_USES+1)
    end

    def self.intensity(competence)
      @@generator.rand(competence)
    end

    # Items with fewer remaining uses are more likely to be discarded.
    def self.discard_element?(usesLeft)
      @@generator.rand < (MAX_USES-usesLeft).to_f/MAX_USES

    end

    # Use intelligence to decide between the preferred direction and a random valid move.
    def self.next_step(preference, valid_moves, intelligence)
      to_return = preference

      if !valid_moves.empty? && (self.random_intelligence>intelligence)
        random_index=@@generator.rand(valid_moves.size)
        to_return = valid_moves[random_index]
      end
        return to_return
    end
  end
end
