# Creative coding: Dear Data 100
A Processing sketch that visualises my phone's battery percentages over a period of 20 days as individual battery objects. The project features an interactive animation where batteries appear on the screen and can be dragged around by the user to explore the data.

# The Data
- Source: my battery percentages on the phone stored in an excel csv file
- Period of over 20 days from 26/10/26 to 14/11/26
- size: 100 percentages, 20 days of sreen time records, 20 days of number of charges records. Total: 140 data items.
- One cell=1 data item
- Fields used: Day, 10am, 1pm, 4pm, 7pm and 10pm, Screen time, Number of charges

# Sketch
Each battery is an object of the Battery class.
- Day 1 is displayed with 5 objects falling down slowly which represents the battery percentages for that day.
- User cicks the right arrow button to move on the nexts day revealing another set of batteries to fall down slowly.
- Day number, Screen time ad ,Charges are displayed at the top as the anumation happens.
- user can drag the bateries wheneer they like and as that happens more data about the time it was recorded will pop up util the object is let go of.
- The battery percetage is also included if the user wanted to know its percentage.
- battry objecs are also colour coded in terms of how much battery there was, mor red is low and more green is high.
- Final page after revealing day 20, removes the everything but the objects and forms an animations of all the batteries floating arund like bubbles.
- Each cell in the excel file is equal to one data item. 1 day has 7 data items.

# How to run
- Install Processing
- Open the Main sketch inside the main folder( Main.pde, with Battery.pde beside it)
- Make sure Dear Data.csv is in the data folder so the setch can run it inside of main folder
- Press Run

# Files
- Portfolio
  - README.md
  - Main
    - Main.pde
    - Battery.pde
    - data 
      - Dear Data.csv

