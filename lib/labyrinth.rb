require_relative 'dice'
require_relative 'monster'
require_relative 'player'
require_relative 'orientation'
require_relative 'directions'

module Irrgarten
  # Grid containing obstacles, monsters, players and the exit.
  class Labyrinth

    @@BLOCK_CHAR = 'X'
    @@EMPTY_CHAR = '-'
    @@MONSTER_CHAR = 'M'
    @@COMBAT_CHAR = 'C'
    @@EXIT_CHAR = 'E'
    @@ROW = 0
    @@COL = 1

    def initialize(n_rows, n_cols, exit_row, exit_col)
      @n_rows = n_rows.to_i
      @n_cols = n_cols.to_i
      @exit_row = exit_row.to_i
      @exit_col = exit_col.to_i

      @monsters = Array.new(@n_rows) { Array.new(@n_cols) }
      @players = Array.new(@n_rows) { Array.new(@n_cols) }
      @labyrinth = Array.new(@n_rows) { Array.new(@n_cols, @@EMPTY_CHAR) }

      @labyrinth[@exit_row][@exit_col] = @@EXIT_CHAR
    end

    # Place each player in a random empty cell.
    def spread_players(players)

      players.each do |p|
      	pos = random_empty_pos
      	put_player_2d(-1,-1,pos[@@ROW],pos[@@COL], p)
      end
    end

    def have_a_winner?
      !@players[@exit_row][@exit_col].nil?
    end

    def to_s
      result = ""
      @n_rows.times do |i|
        @n_cols.times do |j|
          result += "#{@labyrinth[i][j]} "
        end
        result += "\n"
      end
      result
    end

    # Report whether the monster was placed in an empty cell.
    def add_monster(row, col, monster)
      if pos_ok?(row, col) && empty_pos?(row,col)
        @labyrinth[row][col] = @@MONSTER_CHAR
        @monsters[row][col] = monster
        monster.set_pos(row, col)
        true
      else
        false
      end
    end

    # Move the player and return the monster in the destination cell, if any.
    def put_player(direction, player)
      old_row = player.row
      old_col = player.col

      new_pos = dir_2_pos(old_row, old_col, direction)
      monster = put_player_2d(old_row, old_col, new_pos[@@ROW],new_pos[@@COL],player)

      monster
    end

    # Extend an obstacle until its length is reached or a cell is blocked.
    def add_block(orientation, start_row, start_col, length)

      inc_row= 0
      inc_col= 0

      if orientation == Orientation::VERTICAL
      	inc_row += 1
      else
      	inc_col += 1
      end

      row = start_row
      col = start_col

      while pos_ok?(row,col) && empty_pos?(row,col) && length>0
      	@labyrinth[row][col] = @@BLOCK_CHAR
      	length-=1
      	row+= inc_row
      	col+= inc_col
      end
    end

    # Collect adjacent cells that may be entered.
    def valid_moves(row, col)
      output = []

      if can_step_on?(row+1,col)
      	output << Directions::DOWN
      end

      if can_step_on?(row-1,col)
      	output << Directions::UP
      end

      if can_step_on?(row,col+1)
      	output << Directions::RIGHT
      end

      if can_step_on?(row,col-1)
      	output << Directions::LEFT
      end

      output
    end

    def put_fuzzy(fuzzy)
       @players[fuzzy.row][fuzzy.col] = fuzzy
    end

    private

    def pos_ok?(row, col)

      (row >= 0 && row < @n_rows) && (col >= 0 && col < @n_cols)
    end

    def empty_pos?(row, col)
      pos_ok?(row, col) && @labyrinth[row][col] == @@EMPTY_CHAR
    end

    def monster_pos?(row, col)
      pos_ok?(row, col) && @labyrinth[row][col] == @@MONSTER_CHAR
    end

    def exit_pos?(row, col)
      pos_ok?(row, col) && @labyrinth[row][col] == @@EXIT_CHAR
    end

    def combat_pos?(row, col)
      pos_ok?(row, col) && @labyrinth[row][col] == @@COMBAT_CHAR
    end

    def can_step_on?(row, col)
      pos_ok?(row, col) && (empty_pos?(row, col) || monster_pos?(row, col) || exit_pos?(row, col))
    end

    # Restore the monster marker when leaving a combat cell.
    def update_old_pos(row, col)
      if pos_ok?(row, col)
        if (combat_pos?(row,col))
          @labyrinth[row][col] = @@MONSTER_CHAR
        else
          @labyrinth[row][col] = @@EMPTY_CHAR
        end
      end
    end

    def dir_2_pos(row, col, direction)
      new_pos = Array.new
      new_pos[@@ROW]= row
      new_pos[@@COL] = col
      case direction
      when Directions::UP
        new_pos[@@ROW] -=1
      when Directions::DOWN
        new_pos[@@ROW] += 1
      when Directions::LEFT
        new_pos[@@COL] -= 1
      when Directions::RIGHT
        new_pos[@@COL] += 1
      end
      new_pos
    end

    def random_empty_pos
      loop do
        row = Dice.random_pos(@n_rows)
        col = Dice.random_pos(@n_cols)
        return [row, col] if empty_pos?(row, col)
      end
    end

    # Update the old and new cells and synchronize the player position.
    def put_player_2d(old_row, old_col, row, col, player)
      to_return = nil

      if can_step_on?(row,col)

      	if pos_ok?(old_row,old_col)
      	  p = @players[old_row][old_col]

      	  if p==player
      	    update_old_pos(old_row,old_col)
      	    @players[old_row][old_col] = nil
      	  end
      	end

        if monster_pos?(row,col)
          @labyrinth[row][col] = @@COMBAT_CHAR
          to_return = @monsters[row][col]
        else

     	    @labyrinth[row][col] = player.number
        end

        @players[row][col] = player
        player.set_pos(row,col)
      end
      to_return
    end
  end
end
