module Control

  # Runs the game loop and connects the model to the view.
  class Controller
    def initialize(game,view)
      @game = game
      @view = view
    end

    # Display state, read a direction and advance until the game ends.
    def play
      end_of_game = false
      while (!end_of_game)
        @view.show_game(@game.game_state)
        direction = @view.next_move
        end_of_game = @game.next_step(direction)
      end
      @view.show_game(@game.game_state)
    end
  end
end
