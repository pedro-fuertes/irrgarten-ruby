module Irrgarten
  # Shared attributes and operations of players and monsters.
  class LabyrinthCharacter

  def initialize( name, intelligence, strength, health)
     @name = name
     @intelligence = intelligence
     @strength = strength
     @health = health
     @row = -1;
     @col = -1
  end

  # Copy the attributes and position of another character.
  def copy(other)
     @name = other.name
     @intelligence = other.intelligence
     @strength = other.strength
     @health = other.health
     set_pos(other.row, other.col)
  end

  def dead?
     return @health <= 0
  end

  attr_reader :row

  attr_reader :col

  protected

  attr_reader :intelligence

  attr_reader :strength

  attr_reader :health

  attr_reader :name

  def set_health(health)
     @health = health
  end

  public

  def set_pos(row, col)
     @row = row
     @col = col
  end

  def to_s
     "LabyrinthCharacter { Name = #{@name}, Intelligence = #{intelligence}, Strength = #{strength}, Health = #{health}, Row = #{row}, Col = #{col}"
  end

  protected

  def got_wounded
     @health -=1
     if @health < 0
     	@health = 0
     end
  end

    def attack
      raise NotImplementedError, "Subclases deben implementar el método 'attack'"
    end

    def defend(attack)
      raise NotImplementedError, "Subclases deben implementar el método 'defend'"
    end
  end
end
