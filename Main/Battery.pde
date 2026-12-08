class Battery {
  int percent;
  int day;
  int readingIndex;
  PVector velocity;
  PVector position;


  Battery(int percentage, float x, int day, int readingIndex)
  {
    position = new PVector(x, 50);
    this.day = day;
    this.readingIndex = readingIndex;
    percent=percentage;
    velocity = new PVector(random(-0.5, 0.5), 2);
    
  }


  void display() {
    stroke(70);
    fill(250, 240, 220);

    // Battery body and terminal
    rect(position.x, position.y, 30, 15, 4);
    rect(position.x + 30, position.y + 4, 5, 7, 2);

    // Calculate charge width
    float fillWidth = percent / 100.0 * 26;

    // Remove outline from inner fill
    noStroke();

    // Choose charge colour
    if (percent <= 20) {
      fill(185, 60, 60);
    } else if (percent <= 40) {
      fill(230, 130, 60);
    } else if (percent <= 60) {
      fill(230, 195, 65);
    } else if (percent <= 80) {
      fill(150, 195, 105);
    } else {
      fill(65, 135, 85);
    }

    // Draw charge indicator
    rect(position.x + 2, position.y + 2, fillWidth, 11);
  }
  


  void move() {
    position.add(velocity);

    if (position.x + 30 > width && velocity.x > 0) {
      velocity.x = -velocity.x;//bounces off the right
    }

    if (position.x < 0 && velocity.x <0) {
      velocity.x = -velocity.x;
    }

    if (position.y + 15 > height && velocity.y >0) {
      velocity.y=-velocity.y;
    } 
    else if (position.y < 0 && velocity.y < 0) {
      velocity.y = -velocity.y;
    }
  }
}
