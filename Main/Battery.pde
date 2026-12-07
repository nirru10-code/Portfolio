class Battery {
  int percent;
  PVector velocity;
  PVector position;


  Battery(int percentage, float x)
  {
    position = new PVector(x, 50);
    percent=percentage;
    velocity = new PVector(random(-2, 4), 2);
  }


  void display() {
    stroke(70);
    if (percent <= 20) {
      fill(185, 60, 60);
    } else if (percent <= 40 && percent >=21) {
      fill(230, 130, 60);
    } else if (percent <= 60) {
      fill(230, 195, 65);
    } else if (percent <= 80) {
      fill(150, 195, 105);
    }
    else{
      fill(65,135,85);
    }
    rect(position.x, position.y, 30, 15, 4);
    rect(position.x + 30, position.y + 4, 5, 7, 2);
  }


  void move() {
    position.add(velocity);

    if (position.x + 15 > width && velocity.x > 0) {
      velocity.x = -velocity.x;//bounces off the right
    }

    if (position.x - 15 < 0 && velocity.x <0) {
      velocity.x = -velocity.x;
    }

    if (position.y + 7.5 > height && velocity.y >0) {
      velocity.y=-velocity.y;
    } else if (position.y - 7.5 < 0 && velocity.y < 0) {
      velocity.y = -velocity.y;
    }
  }
}
