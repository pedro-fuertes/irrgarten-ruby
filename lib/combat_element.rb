require_relative 'dice'

module Irrgarten

  # Shared behavior for weapons and shields with limited uses.
  class CombatElement

    def initialize (effect, uses)
      @effect=effect
      @uses=uses
    end

    protected

    # Consume one use if available; otherwise return zero.
    def produce_effect
      if(@uses>0)
        @uses -=1;
        @effect
      else
        return 0
      end
    end

    public

    def discard
      return Dice.discard_element?(@uses)
    end

    def to_s
      return "[#{@effect}, #{@uses}]"
    end

  end
end
