String[] data;
int[][] percentages = new int[20][5];
int[] screenTimes = new int[20];
int[] charges = new int[20];
ArrayList<Battery>  batteries = new ArrayList<Battery>();
int currentDay = 1;


//setup() starts here
void setup() {
  size(600, 500);

  data = loadStrings("Dear Data.csv");
  for (int day = 1; day < data.length; day++) {
    readDay(day);
  }


  for (int i = 0; i<5; i++) {
    batteries.add(new Battery(percentages[0][i], 100 + (i * 80)));
  }
  println(batteries.size());
  println(batteries.get(0).percent);
}


//readDay method starts here
void readDay(int day) {
  String[] dayData = split(data[day], ',');


  for (int i = 0; i < 5; i++) {
    percentages[day-1][i] = int(dayData[i + 1].replace("%", ""));
  }


  screenTimes[day - 1] = int(dayData[6]);
  charges[day - 1] = int(dayData[7]);

  //println(percentages[day - 1]);
  //println(screenTimes);
  //println(charges);
}


//Draw() stars here
void draw() {
  background(250, 240, 220);

  textAlign(CENTER);
  textSize(50);
  text("Day " + currentDay, width/2, 60);

  textSize(30);
  text("Screen Time:" + screenTimes[currentDay-1] + "  Charges:" + charges[currentDay-1], width/2, 110);

  for (int i=0; i<5; i++) {
    text(percentages[currentDay-1][i], 100 +(i*80), 130);
  }

  for (int i = 0; i<batteries.size(); i++) {
    batteries.get(i).move();
    batteries.get(i).display();
  }
}
