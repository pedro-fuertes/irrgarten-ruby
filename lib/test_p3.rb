require_relative 'Controller/controller'
require_relative 'UI/textUI'
require_relative 'game'

module Irrgarten
  # Original practice 3 interactive console demonstration.
  class TestP3
    def self.main

      vista=UI::TextUI.new
      juego=Game.new(4)

      controller=Control::Controller.new(juego,vista)
      controller.play
      end
    end
end

Irrgarten::TestP3.main
