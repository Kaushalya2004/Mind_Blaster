# Mind Blaster

A grid-based bomb-avoidance puzzle game built with **Processing** (`processing.sound`), featuring a 10x10 board, 60-second countdown, 3 lives, scoring, and sound effects.

## Features
- **10x10 Grid Gameplay:** Randomized bomb placement, colored number tiles, and tile reveal shadows.
- **Timer & Lives:** 60-second timer, 3 lives, score tracking (`+20` per safe cell), and `R` key restart.
- **Audio Feedback:** Background music loop, click sound, bomb explosion sound, and game-over sound.
- **Custom UI:** Gradient background, HUD header, and game-over/time-out overlay.

## Project Structure
- `Mind_Blasters.pde` — Main entry point, sound setup, and input handling
- `Board.pde` — Board state, timer, collision/click handling, and reset logic
- `Cell.pde` — Individual cell rendering and number color mapping
- `UI.pde` — Background gradient, header HUD, and end screen
- `data/` — Audio assets (`.mp3`)
- `docs/MindBlaster_Presentation.pdf` — Project presentation deck

## How to Run
1. Install **Processing** and the **Sound** library (`processing.sound`).
2. Open `Mind_Blasters.pde` in the Processing IDE.
3. Press **Run**.

## Controls
- **Left Click:** Reveal a tile
- **R:** Restart the game

## Team
- M.A.K.M.K. Dayananda
- V.K.W. Kodithuwakku
- H.W.S. Diwyanjana