String[] data;
int[][] percentages = new int[20][5];
int[] screenTimes = new int[20];
int[] charges = new int[20];
ArrayList<Battery>  batteries = new ArrayList<Battery>();
int currentDay = 1;
String[] times = {"10 AM", "1 PM", "4 PM", "7 PM", "10 PM"};
Battery selectedBattery = null;


//setup() starts here
void setup() {
  size(600, 500);

  data = loadStrings("Dear Data.csv");
  for (int day = 1; day < data.length; day++) {
    readDay(day);
  }


  for (int i = 0; i<5; i++) {
    batteries.add(new Battery(percentages[0][i], 100 + (i * 80), 1, i));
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
}


//Draw() stars here
void draw() {
  background(250, 240, 220);

  textAlign(CENTER);
  textSize(50);
  text("Day " + currentDay, width/2, 60);

  textSize(30);
  text("Screen Time:" + screenTimes[currentDay-1] + "  Charges:" + charges[currentDay-1], width/2, 110);


  for (int i = 0; i<batteries.size(); i++) {
    if (batteries.get(i) != selectedBattery) {
      batteries.get(i).move();
    }
    batteries.get(i).display();
    if (selectedBattery != null) {
      fill(75, 55, 40);
      textSize(16);
      textAlign(CENTER);
      text(selectedBattery.percent + "% | Day " + selectedBattery.day + " | " + times[selectedBattery.readingIndex],
        selectedBattery.position.x + 15, selectedBattery.position.y - 12);
    }
  }
}


void mousePressed() {
  for (int i = 0; i < batteries.size(); i++) {
    Battery b = batteries.get(i);
    if (mouseX > b.position.x && mouseX < b.position.x + 30 && mouseY > b.position.y && mouseY < b.position.y + 15) {
      selectedBattery = b;
      break;
    }
  }
}

void mouseDragged() {
  if (selectedBattery != null) {
    selectedBattery.position.x = mouseX;
    selectedBattery.position.y = mouseY;
  }
}

void mouseReleased() {
  selectedBattery=null;
}


void keyPressed() {
  if (keyCode == RIGHT) {
    if (currentDay < 20) {
      currentDay += 1;
      for (int i = 0; i < 5; i++) {
        batteries.add(new Battery(percentages[currentDay - 1][i], random(50, width - 50), currentDay, i));
      }
    }
  }
}
