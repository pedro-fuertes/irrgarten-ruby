require_relative 'weapon'
require_relative 'shield'
require_relative 'dice'
require_relative 'labyrinth_character'

module Irrgarten
  # Player movement, equipment, health and combat behavior.
  class Player  < LabyrinthCharacter

    MAX_WEAPONS = 2
    MAX_SHIELDS = 3
    INITIAL_HEALTH = 10
    HITS2LOSE = 3

    def initialize(number, intelligence, strength)
      super("Player##{number}", intelligence, strength, INITIAL_HEALTH)
      @number = number
      @consecutive_hits = 0
      @weapons = Array.new
      @shields = Array.new
    end

    def copy(other)
      super
      @number = other.number
      @weapons = other.weapons
      @shields = other.shields
      @consecutive_hits = other.consecutive_hits
    end

    # Reset equipment, health and consecutive hits.
    def resurrect
      @weapons.clear
      @shields.clear
      set_health(INITIAL_HEALTH)
      reset_hits
    end

    def number
      @number
    end

    # Use the preferred direction when valid; otherwise choose the first valid move.
    def move(direction, valid_moves)
    	size = valid_moves.size

    	contained = valid_moves.include?(direction)

    	if size>0 && !contained
        valid_moves[0]
    	else
    	  direction
    	end
    end

    def attack
      @strength + sum_weapons
    end

    def defend(received_attack)
      manage_hit(received_attack)
    end

    # Generate weapon, shield and health rewards.
    def receive_reward

      w_reward = Dice.weapons_reward
      s_reward = Dice.shields_reward

      w_reward.times do
        wnew = new_weapon
        receive_weapon(wnew)
      end

      s_reward.times do
      	snew = new_shield
      	receive_shield(snew)
      end

      extra_health = Dice.health_reward
      @health += extra_health
    end

    def to_s
      return super + " Consecutive hits = #{@consecutive_hits}, Weapons = #{@weapons.size()}, Shields = #{@shields.size()}}"
    end

    private

    # Discard equipment according to its remaining uses before adding a weapon.
    def receive_weapon(w)

      @weapons.delete_if do |wi|
      	wi.discard
      end

      @weapons << w if @weapons.size < MAX_WEAPONS
    end

    # Discard equipment according to its remaining uses before adding a shield.
    def receive_shield(s)

      @shields.delete_if do |si|
      	si.discard
      end

      @shields << s if @shields.size < MAX_SHIELDS
    end

    def new_weapon
      Weapon.new(Dice.weapon_power, Dice.uses_left)
    end

    def new_shield
      Shield.new(Dice.shield_power, Dice.uses_left)
    end

    protected

    attr_reader :weapons

    attr_reader :shields

    attr_reader :consecutive_hits

    def sum_weapons
      @weapons.reduce(0) { |total, weapon| total + weapon.attack }
    end

    def sum_shields
      @shields.reduce(0) { |total, shield| total + shield.protect }
    end

    def defensive_energy
      @intelligence + sum_shields
    end

    private

    # Update health and consecutive hits; a hit limit or death ends combat.
    def manage_hit(received_attack)
      defense = defensive_energy
      if defense < received_attack
      	got_wounded
      	inc_consecutive_hits
      else
      	reset_hits
      end

      @consecutive_hits >= HITS2LOSE || dead?
    end

    def reset_hits
      @consecutive_hits = 0
    end

    def inc_consecutive_hits
      @consecutive_hits += 1
    end
  end
end
