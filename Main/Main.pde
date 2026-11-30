String[] data;
  int[] percentages = new int[5];

void setup(){
  size(600,500);
  
  data = loadStrings("Dear Data.csv");
  println(data[1]);
  
  String[] dayData = split(data[1], ',');

  for (int i = 0; i < 5; i++) {
    percentages[i] = int(dayData[i + 1].replace("%", ""));
  }
  println(percentages);
}


void draw(){
  background(250, 240, 220);
  
  //for (float xPos=0; xPos<width; xPos=xPos+10)
  //{
    //float yPos=random(height);
    //ellipse(xPos, yPos, 2, 2);
  //}
}
