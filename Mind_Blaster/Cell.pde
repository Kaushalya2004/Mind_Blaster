class Cell {
  int r, c;
  int value = 0; // -1 bomb
  boolean revealed = false;

  Cell(int r, int c) {
    this.r = r;
    this.c = c;
  }

  void display(int size) {
    int x = c * size;
    int y = r * size;

    // shadow
    fill(0, 50);
    noStroke();
    rect(x+3, y+3, size-6, size-6, 8);

    // tile
    if (revealed) fill(240);
    else fill(200, 210, 230);

    rect(x, y, size-4, size-4, 8);

    if (revealed) {
      if (value == -1) {
        fill(255,0,0);
        ellipse(x + size/2, y + size/2, 25, 25);
      } else if (value > 0) {
        setColor(value);
        textSize(30);
        text(value, x + size/2, y + size/2);
      }
    }
  }

  void setColor(int n) {
    if (n == 1) 
    fill(52, 152, 219); //Blue
    else if (n == 2) 
    fill(46, 204, 113); //Green
    else if (n == 3) 
    fill(231, 76, 60); //Light Orange
    else if (n == 4 || n == 5) 
    fill(155, 89, 182); //Light Purple
    else 
    fill(241, 196, 15); //Yellow
  }
}
