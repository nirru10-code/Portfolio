class Battery {
  int percent;
  PVector velocity;
  PVector position;


  Battery(int percentage, float x)
  {
    position = new PVector(x, 50);
    percent=percentage;
    velocity = new PVector(random(-2,4),2);
  }


  void display() {
    rect(position.x, position.y, 30, 15);
  }


  void move(){
    position.add(velocity);
    
    if (position.x + 15 > width && velocity.x > 0) {
    velocity.x = -velocity.x;//bounces off the right
    }
    
    if (position.x - 15 < 0 && velocity.x <0){
      velocity.x = -velocity.x;
    }
    
    if (position.y + 7.5 > height && velocity.y >0){
      velocity.y=-velocity.y;
    }
    
    else if (position.y - 7.5 < 0 && velocity.y < 0){
      velocity.y = -velocity.y;
    }
  }
