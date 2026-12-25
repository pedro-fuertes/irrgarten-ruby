# Irrgarten — Ruby

A terminal-based implementation of the turn-based labyrinth game developed for the Object-Oriented Programming and Design course at the University of Granada. Players explore a grid, fight monsters, collect equipment and race to the exit.

**Portfolio maintainer:** Pedro Fuertes Chacón  
**Original development:** 2024

## Related implementation

[Irrgarten — Java](https://github.com/pedro-fuertes/irrgarten-java) implements the same academic project in Java.

## Features

- Turn-based multiplayer gameplay on a randomly populated 7 × 7 grid.
- Obstacles, monsters, weapons, shields and combat rewards.
- Probabilistic resurrection as a FuzzyPlayer.
- Object-oriented design using inheritance, method overriding and modules.
- Model–View–Controller architecture with a text interface.

## Run locally

Requires Ruby (tested with Ruby 4.0.10 on Linux; the exact original version is unknown). No external gems are required. The console uses Ruby's standard `io/console` library.

From the repository root, in an interactive terminal:

```bash
ruby main.rb
```

Use the arrow keys to select a direction. The terminal UI recognizes Ctrl+C to exit. The game starts the original four-player practice demonstration.

## Architecture

| Layer | Key files |
| --- | --- |
| Model | `game.rb`, `labyrinth.rb`, `game_state.rb`, `player.rb`, `monster.rb`, `fuzzy_player.rb` |
| Shared behavior | `labyrinth_character.rb`, `combat_element.rb`, `dice.rb` |
| View | `lib/UI/textUI.rb` |
| Controller | `lib/Controller/controller.rb` |
| Entry point | `main.rb` (launches the original `lib/test_p3.rb` demo) |

## Verification

Check syntax and run the original non-interactive practice demonstrations:

```bash
find . -name '*.rb' -exec ruby -c {} \;
ruby lib/test_p1.rb
ruby lib/test_p2.rb
```

An additional regression check created during portfolio preparation is available:

```bash
ruby checks/smoke.rb
```

It checks empty movement lists, equipment usage and display, the consecutive-hit limit and reset behavior, and monster placement. It also runs 100 seeded random-movement simulations with a limit of 1,000 turns each.

Validation on Ruby 4.0.10 (Linux, x86-64) on December 26, 2026:

- All 22 Ruby files passed syntax checks.
- Both non-interactive practice demonstrations ran successfully.
- All regression assertions passed; 100 of 100 simulated games reached the exit within the turn limit.
- Both interactive entry points (`main.rb` and `lib/test_p3.rb`) were checked in a pseudo-terminal, including all four arrow keys, turn updates and Ctrl+C exit.

## Project history

My original development work on this academic project was carried out without AI-assisted coding. This portfolio edition preserves the original architecture, gameplay and console interface; AI assistance was used later for documentation, repository cleanup, a few narrow fixes and regression checks.

The original coursework was submitted as a paired project. This is my portfolio snapshot, not a claim that every historical contribution was exclusively mine. The original academic repository history is retained separately.

The original code credits [this raw terminal input reference](https://gist.github.com/acook/4190379). See [CHANGELOG.md](CHANGELOG.md) for subsequent changes.
