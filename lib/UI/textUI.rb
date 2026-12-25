require 'io/console'
require_relative '../directions'

module UI

  # Console view and directional input.
  class TextUI

    # Original raw-input reference: https://gist.github.com/acook/4190379
    # Read raw terminal input for arrow keys.
    def read_char
      STDIN.echo = false
      STDIN.raw!

      input = STDIN.getc.chr
      if input == "\e"
        input << STDIN.read_nonblock(3) rescue nil
        input << STDIN.read_nonblock(2) rescue nil
      end
    ensure
      STDIN.echo = true
      STDIN.cooked!

      return input
    end

    def next_move
      print "Where? "
      got_input = false
      while (!got_input)
        c = read_char
        case c
          when "\e[A"
            puts "UP ARROW"
            output = Irrgarten::Directions::UP
            got_input = true
          when "\e[B"
            puts "DOWN ARROW"
            output = Irrgarten::Directions::DOWN
            got_input = true
          when "\e[C"
            puts "RIGHT ARROW"
            output = Irrgarten::Directions::RIGHT
            got_input = true
          when "\e[D"
            puts "LEFT ARROW"
            output = Irrgarten::Directions::LEFT
            got_input = true
          when "\u0003"
            puts "CONTROL-C"
            got_input = true
            exit(1)
          else

        end
      end
      output
    end

    def show_game(game_state)
     puts game_state.labyrinth
     puts ""
     puts game_state.players
     puts ""
     puts game_state.monsters
     puts ""
     puts game_state.log
     puts ""

     if game_state.winner
     	puts "El jugador #{game_state.current_player} es el ganador del juego. "
     	puts ""
     else
     	puts "El jugador actual es #{game_state.current_player}"
     	puts ""
     end
    end

  end

end
