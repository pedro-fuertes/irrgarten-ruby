require_relative 'player'
require_relative 'monster'
require_relative 'dice'
require_relative 'labyrinth'
require_relative 'game_state'
require_relative 'orientation'
require_relative 'game_character'
require_relative 'fuzzy_player'

module Irrgarten
  # Coordinates turns, combat, rewards and the state of the labyrinth.
  class Game

    MAX_ROUNDS = 10

    MAX_MONSTERS = 5

    NUM_BLOCKS = 4

    ROWS = 7
    COLS = 7

    attr_accessor :log, :players, :monsters, :labyrinth, :current_player_index, :current_player

    def initialize(nplayers)

      @players = []
      @monsters = []
      @labyrinth = Labyrinth.new(ROWS, COLS, 5, 3)

      nplayers.times do |i|

        @players << Player.new(i.to_s, Dice.random_intelligence, Dice.random_strength)
      end

      @current_player_index = Dice.who_starts(nplayers)
      @current_player = @players[@current_player_index]

      @log = "INICIANDO LABERINTO\n"

      configure_labyrinth

      labyrinth.spread_players(@players)
    end

    def finished?
      @labyrinth.have_a_winner?
    end

    # Process one turn, then advance unless the game has ended.
    def next_step(preferred_direction)
      @log = ""

      unless @current_player.dead?

        direction = actual_direction(preferred_direction)

        if direction != preferred_direction

          log_player_no_orders
        end

        monster = @labyrinth.put_player(direction, @current_player)

        if monster.nil?
          log_no_monster
        else

          winner = combat(monster)
          manage_reward(winner)
        end

      else

        manage_resurrection
      end

      end_game = finished?

      next_player unless end_game

      end_game
    end

    def game_state

      players_string = @players.map { |player| "- #{player}" }.join("\n")
      monsters_string = @monsters.map { |monster| "- #{monster}" }.join("\n")

      GameState.new(@labyrinth.to_s, players_string, monsters_string, @current_player_index, finished?, @log)
    end

    private

    # Place monsters and obstacles at randomly selected positions.
    def configure_labyrinth

      MAX_MONSTERS.times do |i|
        monster = Monster.new("Monster #{i}", Dice.random_intelligence, Dice.random_strength)
        if @labyrinth.add_monster(Dice.random_pos(ROWS), Dice.random_pos(COLS), monster)
          @monsters << monster
        end
      end

      NUM_BLOCKS.times do

        orientation = [Orientation::VERTICAL, Orientation::HORIZONTAL].sample

        @labyrinth.add_block(orientation, Dice.random_pos(ROWS), Dice.random_pos(COLS), rand(3))
      end
    end

    def next_player

      @current_player_index = (@current_player_index + 1) % @players.size

      @current_player = @players[@current_player_index]
    end

    # Resolve the preferred direction against the available moves.
    def actual_direction(preferred_direction)

      current_row = @current_player.row
      current_col = @current_player.col

      valid_moves = @labyrinth.valid_moves(current_row, current_col)

      @current_player.move(preferred_direction, valid_moves)
    end

    # Alternate attacks until a character loses or the round limit is reached.
    def combat(monster)
      rounds=0

      player_attack = @current_player.attack
      lose = monster.defend(player_attack)
      winner= GameCharacter::PLAYER

      while !lose && rounds < MAX_ROUNDS
        winner = GameCharacter::MONSTER
        rounds+=1

        monster_attack=monster.attack
        lose = @current_player.defend(monster_attack)

        unless lose

          player_attack = @current_player.attack
          winner = GameCharacter::PLAYER
          lose = monster.defend(player_attack)
        end
      end

      log_rounds(rounds, MAX_ROUNDS)
      winner
    end

    def manage_reward(winner)

      if winner == GameCharacter::PLAYER
        @current_player.receive_reward
        log_player_won
      else
        log_monster_won
      end
    end

    # Replace a resurrected player with a FuzzyPlayer at the same position.
    def manage_resurrection
      resurrect = Dice.resurrect_player?

      if resurrect
        @current_player.resurrect
        log_resurrected

        fuzzy = FuzzyPlayer.new(@current_player)

        @players[@current_player_index] = fuzzy

        @labyrinth.put_fuzzy(fuzzy)

      else
        log_player_skip_turn
      end
    end

    def log_player_won
      @log += "Player #{@current_player_index} ha ganado el combate\n"
    end

    def log_monster_won
      @log += "El monstruo ha ganado el combate\n"
    end

    def log_resurrected
      @log += "El jugador #{@current_player_index} ha resucitado como un Fuzzy player \n"
    end

    def log_player_skip_turn
      @log += "El jugador #{@current_player_index} ha perdido el turno por estar muerto\n"
    end

    def log_player_no_orders
      @log += "El jugador #{@current_player_index} no ha seguido las instrucciones, no ha sido posible\n"
    end

    def log_no_monster
      @log += "El jugador #{@current_player_index} se ha movido a una celda vacía o no le ha sido posible moverse\n"
    end

    def log_rounds(rounds, max)
      @log += "Se han producido #{rounds}/#{max} rondas de combate\n"
    end
  end
end
