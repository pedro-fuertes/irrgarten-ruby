require_relative 'combat_element'

module Irrgarten
  # Defensive combat element.
  class Shield < CombatElement

    def protect
      produce_effect
    end

    def to_s
      "S[#{@effect}, #{@uses}]"
    end

  end
end
