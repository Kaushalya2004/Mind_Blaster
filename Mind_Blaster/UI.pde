class UI {

  void drawBackground() {
    for (int y = 0; y < height; y++) {
      float inter = map(y, 0, height, 0, 1);
      color c = lerpColor(color(25, 25, 35), color(70, 80, 110), inter);
      stroke(c);
      line(0, y, width, y);
      
    }
  }

  void drawHeader(int time, int score, int lives) {
    fill(255, 255, 255, 20);
    noStroke();
    rect(20, 15, width - 40, 60, 15);

    fill(255);
    textSize(22);
    textFont(boldFont);
    text("Mind Blaster", width/2, 40);

    fill(255, 120, 120);
    textSize(16);
    textAlign(LEFT);
    text("Remaining Time : 00." + nf(time, 2), 35, 65);

    fill(180, 255, 200);
    textAlign(RIGHT);
    text("Score: " + score, width - 35, 65);

    fill(255, 255, 0);
    textAlign(CENTER);
    textSize(17);
    text("Lives: " + lives, 533, 40);

    textAlign(CENTER);

}

void drawGameOver(int time, int score) {
  fill(0, 180);
  rect(0, 0, width, height);

  fill(255);
  rect(width/2 - 140, height/2 - 50, 280, 100, 20);

  fill(0);
  textSize(22);
  String msg = (time <= 0) ? "Time Out" : "Game Over";
  text(msg, width/2, height/2 - 10);

  textSize(14);
  text("Final Score: " + score, width/2, height/2 + 20);

  textSize(14);
  text("Press R to Restart ", width/2, height/2 + 40);
}
}
