
class Board {
  int lives = 3;
  int rows, cols, cellSize;
  Cell[][] grid;

  boolean gameOver = false; // Game Status
  boolean GameOver_SoundPlayed = false;

  int currentScore = 0;
  int pointsPerCell = 20; // Points for opening a safe cell

  int totalSeconds = 60;
  int remainingTime;
  int startTime;

  Board(int r, int c, int size) {
    rows = r;
    cols = c;
    cellSize = size;

    grid = new Cell[rows][cols]; // Create the grid space
    initialize();
    startTime = millis();
  }

  void initialize() {
    // Fill the grid with empty Cell objects
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        grid[r][c] = new Cell(r, c);
      }
    }

    // Place 30 bombs randomly
    for (int i = 0; i < 30; i++) {
      int r = (int)random(rows);
      int c = (int)random(cols);
      grid[r][c].value = -1; // -1 Represents a bomb ( -1 = Bomb )
    }

    //Assign random numbers to non-bomb cells
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c].value != -1) {
          grid[r][c].value = (int)random(1, 8); // Displayed value 1 to 8
        }
      }
    }
  }

  void updateTimer() {
    int passed = (millis() - startTime) / 1000; // Time passed in seconds
    remainingTime = totalSeconds - passed; 

    if (remainingTime <= 0) {
      remainingTime = 0;
      gameOver = true; // Ends game if time runs out
    }
  }

  void handleClick(int mousex, int mousey, int headerHeight) {
    int c = mousex / cellSize; //Identify Column
    int r = (mousey - headerHeight) / cellSize; //Identify Row

    if (r >= 0 && r < rows && c >= 0 && c < cols) {  // Check if the click is inside grid boundaries
      Cell cell = grid[r][c];
      
      // Execute only if the cell is not already opened
      if (!cell.revealed) {
        cell.revealed = true; // Open the cell

        if (cell.value == -1) { // Hit a bomb
          lives--;
          Bomb_Sound.play();

          if (lives <= 0) {
            gameOver = true;
            revealBombs(); // Show all hidden bombs
          }
        } else {
          currentScore += pointsPerCell; //// Add score
        }
      }
    }
  }


  // Shows all bombs when the game ends
  void revealBombs() {
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c].value == -1) {
          grid[r][c].revealed = true; // Open Bomb Cell
        }
      }
    }
  }

  void display(int headerHeight) {
    pushMatrix(); // Save current drawing state
    translate(0, headerHeight); // Move grid below header

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        grid[r][c].display(cellSize); // Call Cell's display
      }
    }

    popMatrix(); // Restore drawing state
  }
  
  // Restarts the game
  void reset() {
    GameOver_SoundPlayed = false;
    gameOver = false;
    currentScore = 0;
    remainingTime = totalSeconds;
    startTime = millis();
    
    lives = 3;

    // Clear the board data
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        grid[r][c].revealed = false;
        grid[r][c].value = 0;
      }
    }

    initialize(); // Regenerate bombs and numbers
  }
}
