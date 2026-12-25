require_relative 'weapon'
require_relative 'shield'
require_relative 'dice'
require_relative 'game_state'
require_relative 'irrgarten'
require_relative 'directions'
require_relative 'game_character'
require_relative 'orientation'
require_relative 'monster'
require_relative 'player'
require_relative 'labyrinth'
require_relative 'game'

module Irrgarten
  # Original practice 2 demonstration of characters and game state.
  class TestP2
    def self.main

      puts "Pruebas de la clase Monster:"
      monster = Monster.new("Goblin", 2.5, 3.5)
      puts "Monstruo inicial: #{monster}"
      puts "Ataque del monstruo: #{monster.attack}"
      puts "¿Monstruo muerto? #{monster.dead?}"
      monster.set_pos(3, 3)
      puts "Posición actualizada del monstruo: #{monster}"

      puts "\nPruebas de la clase Player:"
      player = Player.new('1', 4.0, 5.0)
      puts "Jugador inicial: #{player}"
      player.set_pos(2, 2)
      puts "Posición actualizada del jugador: #{player}"
      puts "¿Jugador muerto? #{player.dead?}"
      puts "Ataque del jugador: #{player.attack}"
      player.resurrect
      puts "Jugador después de resucitar: #{player}"
      puts "Columna donde se encuentra el jugador #{player.col}"
      puts "Fila donde se encuentra el jugador #{player.row}"

      puts "\nPruebas de la clase Labyrinth:"
      labyrinth = Labyrinth.new(7, 7, 5, 3)
      puts "Laberinto inicial:\n#{labyrinth}"
      labyrinth.add_monster(4, 4, monster)
      puts "Laberinto después de añadir un monstruo:\n#{labyrinth}"

      puts "¿Hay un ganador en el laberinto? #{labyrinth.have_a_winner?}"

      puts "\nPruebas de la clase Game:"
      game = Game.new(3)
      state = game.game_state
      puts "Estado del juego después de configurar el laberinto:"
      puts state.labyrinth
      puts state.players
      puts state.monsters
      puts state.log
      puts "Jugador actual: #{state.current_player}"
      puts "¿Hay un ganador? #{state.winner}"

      puts "¡La demostración ha terminado!"
    end
  end
end

Irrgarten::TestP2.main
