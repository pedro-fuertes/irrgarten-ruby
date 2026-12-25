require_relative 'weapon'
require_relative 'shield'
require_relative 'dice'
require_relative 'game_state'
require_relative 'irrgarten'
require_relative 'directions'
require_relative 'game_character'
require_relative 'orientation'

module Irrgarten
  # Original practice 1 demonstration of combat elements, dice and enums.
  class TestP1
    def self.main
      puts "Probando clase Weapon"
      weapon = Weapon.new(3.0,0)
      puts "poder del arma: #{weapon.attack}"
      puts weapon.to_s
      puts "Ha sido descartada el arma? #{weapon.discard}"

      puts  ""
      puts "Probando clase Shield"
      shield = Shield.new(2.0,2)
      puts "poder del escudo: #{shield.protect}"
      puts shield.to_s
      puts "Ha sido descartada el arma? #{shield.discard}"

      puts  ""
      puts "Probando clase GameState"
      game_state = GameState.new("labyrinth", "player1, player2", "monster", 0, true, "start")
      puts game_state.labyrinth
      puts game_state.players
      puts game_state.monsters
      puts game_state.current_player
      puts game_state.winner
      puts game_state.log

      puts  ""
      puts "Probando enumerado Directions"

      puts "Direcciones disponibles:"
      puts Directions::LEFT
      puts Directions::RIGHT
      puts Directions::UP
      puts Directions::DOWN

      current_direction = Directions::UP
      puts "\nLa dirección actual es: #{current_direction}"

      new_direction = Directions::LEFT
      puts "Cambiando dirección a: #{new_direction}"

      puts  ""
      puts "Probando enumerado Orientation"
      puts "Orientaciones disponibles:"
      puts Orientation::VERTICAL
      puts Orientation::HORIZONTAL

      current_orientation = Orientation::VERTICAL
      puts "\nLa orientación actual es: #{current_orientation}"

      new_orientation = Orientation::HORIZONTAL
      puts "Cambiando orientación a: #{new_orientation}"

      puts  ""
      puts "Probando enumerado Game Character"

      puts "Tipos de personajes disponibles:"
      puts GameCharacter::PLAYER
      puts GameCharacter::MONSTER

      current_character = GameCharacter::PLAYER
      puts "\nEl personaje actual es: #{current_character}"

      new_character = GameCharacter::MONSTER
      puts "Cambiando personaje a: #{new_character}"

      puts  ""
      puts "Probando clase Dice"
      100.times do
          puts "Posición aleatoria: #{Dice.random_pos(6)}"
          puts "Jugador que comienza: #{Dice.who_starts(2)}"
          puts "Inteligencia aleatoria: #{Dice.random_intelligence}"
          puts "Fuerza aleatoria: #{Dice.random_strength}"
          puts "Resurrección exitosa: #{Dice.resurrect_player?}"
          puts "Recompensa de armas: #{Dice.weapons_reward}"
          puts "Recompensa de escudos: #{Dice.shields_reward}"
          puts "Recompensa de salud: #{Dice.health_reward}"
          puts "Poder de arma: #{Dice.weapon_power}"
          puts "Poder de escudo: #{Dice.shield_power}"
          puts "Usos restantes: #{Dice.uses_left}"
          puts "Intensidad: #{Dice.intensity(5.0)}"
          puts "Descartar elemento: #{Dice.discard_element?(3)}"
          puts ""
      end
    end
  end
end
Irrgarten::TestP1.main
