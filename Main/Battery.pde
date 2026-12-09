class Battery {
  // Stores the battery percentage, day and reading time
  int percent;
  int day;
  int readingIndex;
  
  // Stores the battery's movement speed and direction
  PVector velocity;
  // Stores the battery's position on the canvas
  PVector position;

  // Creates a battery object with its percentage, starting position, day and reading index
  Battery(int percentage, float x, int day, int readingIndex)
  {
    // Sets the battery's starting position
    position = new PVector(x, 160);
    
    // Stores the day and reading index
    this.day = day;
    this.readingIndex = readingIndex;
    
    // Stores the battery percentage
    percent=percentage;
    // Gives the battery its initial movement speed and direction
    velocity = new PVector(random(-0.5, 0.5), 2);
    
  }

// Draws the battery and displays its charge using different colours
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
  

//Updates the battery's position using its velocity
  void move() {
    position.add(velocity);
    // Reverses horizontal movement when the battery reaches the right edge
    if (position.x + 30 > width && velocity.x > 0) {
      velocity.x = -velocity.x;
    }
    // Reverses horizontal movement when the battery reaches the left edge
    if (position.x < 0 && velocity.x <0) {
      velocity.x = -velocity.x;
    }
     // Reverses vertical movement when the battery reaches the bottom
    if (position.y + 15 > height && velocity.y >0) {
      velocity.y=-velocity.y;
    } 
    
    // Allows batteries to reach the top of the canvas on the final page
    if (showFinalPage==true) {
      if(position.y < 0 && velocity.y < 0){
        velocity.y = -velocity.y;
      }
    }
    // Keeps batteries below the heading during the daily pages
    else{
      if (position.y < 160 && velocity.y < 0) {
          velocity.y = -velocity.y;
      }
    }
  }
}
