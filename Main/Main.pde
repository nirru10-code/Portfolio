//Stores all the rows of data from the CSV file
String[] data;

// Stores five battery percentages for each of the 20 days
int[][] percentages = new int[20][5];

//Stores the daily screen time and number of charges
int[] screenTimes = new int[20];
int[] charges = new int[20];

// Stores all the battery objects displayed in the sketch
ArrayList<Battery>  batteries = new ArrayList<Battery>();

//keeps track of the currently selected day
int currentDay = 1;

//Stores the time associated with each battery reading
String[] times = {"10 AM", "1 PM", "4 PM", "7 PM", "10 PM"};

//Stores the battery currently being dragged
Battery selectedBattery = null;

// Controls the final page display
boolean showFinalPage = false;



//setup() starts here
void setup() {
  //Sets canvas size
  size(600, 500);
  
  //Loads the csv file containing the data
  data = loadStrings("Dear Data.csv");
  
  //Reads the data for each day, skipping the header row
  for (int day = 1; day < data.length; day++) {
    readDay(day);
  }

  //Creates the first five battery objects for Day 1
  for (int i = 0; i<5; i++) {
    batteries.add(new Battery(percentages[0][i], 100 + (i * 80), 1, i));
  }


}


//readDay method starts here
void readDay(int day) {
  // Reads and separates the data for the selected day
  String[] dayData = split(data[day], ',');

  // Stores the five battery percentages for that day
  for (int i = 0; i < 5; i++) {
    // Removes the % symbol before converting each value into an integer
    percentages[day-1][i] = int(dayData[i + 1].replace("%", ""));
  }

  // Stores the screen time and number of charges for that day
  screenTimes[day - 1] = int(dayData[6]);
  charges[day - 1] = int(dayData[7]);
}


//Draw() stars here
void draw() {
  background(250, 240, 220);
  fill(0);
  
  // Displays the current day and statistics unless the final page is showing
  if (!showFinalPage){
    textAlign(CENTER);
    textSize(42);
    text("Day " + currentDay, width/2, 60);
    
    textSize(30);
    text("Screen Time:" + screenTimes[currentDay-1] + "  Charges:" + charges[currentDay-1], width/2, 110);
  }
  //Updates and displays every object
  for (int i = 0; i<batteries.size(); i++) {
    if (batteries.get(i) != selectedBattery) {
      batteries.get(i).move();
    }
    batteries.get(i).display();
    
    //Displays the selected battery percentage, day and reading time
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
    //Checks whether the user lick the battery in the specific area
    if (mouseX > b.position.x - 5 && mouseX < b.position.x + 35 && mouseY > b.position.y-5 && mouseY < b.position.y + 20) {
      //Selects battery so it can be moved
      selectedBattery = b;
      break;
    }
  }
}


// Allows the selected battery to follow the mouse while dragging
void mouseDragged() {
  if (selectedBattery != null) {
    selectedBattery.position.x = mouseX;
    selectedBattery.position.y = mouseY;
  }
}


// Stops selecting the battery when the mouse button is released
void mouseReleased() {
  selectedBattery=null;
}


void keyPressed() {
  //Checks whetther the right arrow has been pressed
  if (keyCode == RIGHT) {
    // Moves to the next day if Day 20 has not been reached
    if (currentDay < 20) {
      currentDay += 1;
      // Creates five new batteries using the next day's data
      for (int i = 0; i < 5; i++) {
        batteries.add(new Battery(percentages[currentDay - 1][i], random(50, width - 50), currentDay, i));
      }
    }
    // Displays the final page when moving past Day 20
    else
    {
      showFinalPage=true;
    }
  
  }
}