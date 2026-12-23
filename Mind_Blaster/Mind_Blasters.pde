import processing.sound.*;

Board board; 
UI ui;
PFont boldFont;
int headerHeight = 80;

SoundFile Click_Sound;
SoundFile Bomb_Sound;
SoundFile GameOver_Sound;
SoundFile Bg_Sound; 

void setup() {
  size(600, 680);
  textAlign(CENTER, CENTER);
  boldFont = createFont("SansSerif.bold", 25); 

  board = new Board(10, 10, 60); // (Rows , Cloumns , Cell Size)
  ui = new UI(); // Initialize UI ( Start UI )

  Click_Sound = new SoundFile(this, "Mouse Click.mp3");
  Bomb_Sound = new SoundFile(this, "Bomb Ex.mp3");
  GameOver_Sound = new SoundFile(this, "Game Over.mp3");
  Bg_Sound = new SoundFile(this, "Bg Music.mp3");
  
  Bg_Sound.loop();
  Bg_Sound.amp(0.5);
  
}

void draw() {
  ui.drawBackground();

  if (!board.gameOver) {   // Update timer if not game over
    board.updateTimer();
  }

  ui.drawHeader(board.remainingTime, board.currentScore, board.lives); // Show the data in the Header
  board.display(headerHeight); // Show Grid

  if (board.gameOver) {  // Show end screen if game over
    if (!board.GameOver_SoundPlayed) {
      GameOver_Sound.play();
      board.GameOver_SoundPlayed = true;
    }
    ui.drawGameOver(board.remainingTime, board.currentScore); // Show the data in the Game Over Section
  }
}

void mousePressed() {
  if (!board.gameOver) {
    board.handleClick(mouseX, mouseY, headerHeight);
    Click_Sound.play(); // Click sound
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    board.reset();
  }
}
