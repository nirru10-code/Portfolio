class Battery {
  int percent;
  PVector velocity;
  PVector position;


  Battery(int percentage)
  {
    position = new PVector(width/2, height/2);
    percent=percentage;
    velocity = new PVector(random(-3, 3), random(-3, 3));
  }

  void display() {
    rect(position.x, position.y, 30, 15);
  }


}
