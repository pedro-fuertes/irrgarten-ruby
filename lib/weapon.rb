require_relative 'combat_element'

module Irrgarten

  # Offensive combat element.
  class Weapon < CombatElement

    def attack
      produce_effect
    end

    def to_s
      "W[#{@effect},#{@uses}]"
    end

  end
end
