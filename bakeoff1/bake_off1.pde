import java.awt.AWTException;
import java.awt.Rectangle;
import java.awt.Robot;
import java.util.ArrayList;
import java.util.Collections;

int margin = 200; // set the margin around the squares
final int padding = 50; // padding between buttons and also their width/height
final int buttonSize = 40; // padding between buttons and also their width/height
ArrayList<Integer> trials = new ArrayList<Integer>(); // contains the order of buttons that activate in the test
int trialNum = 0; // the current trial number (indexes into trials array above)
int startTime = 0; // time starts when the first click is captured
int finishTime = 0; // records the time of the final click
int hits = 0; // number of successful clicks
int misses = 0; // number of missed clicks
Robot robot; // initialized in setup

int numRepeats = 1; // sets the number of times each button repeats in the test

void settings() {
  size(700, 700);
}

void setup() {
  // noCursor(); // hides the system cursor if you want
  noStroke(); // turn off all strokes, we're just using fills here
  textFont(createFont("Arial", 16)); // sets the font to Arial size 16
  textAlign(CENTER);
  frameRate(60); // normally you can't go much higher than 60 FPS.
  ellipseMode(CENTER); // ellipses are drawn from the center

  try {
    robot = new Robot(); // create a Java Robot class that can move the system cursor
  } catch (AWTException e) {
    e.printStackTrace();
  }

  // ===DON'T MODIFY MY RANDOM ORDERING CODE==
  for (int i = 0; i < 16; i++)
    for (int k = 0; k < numRepeats; k++)
      trials.add(i);

  Collections.shuffle(trials);
  println("trial order: " + trials);

  surface.setLocation(0, 0);
}

void draw() {
  background(0);

  if (trialNum >= trials.size()) {
    float timeTaken = (finishTime - startTime) / 1000f;
    float penalty = constrain(((95f - ((float) hits * 100f / (float) (hits + misses))) * .2f), 0, 100);
    fill(255);
    text("Finished!", width / 2, height / 2);
    text("Hits: " + hits, width / 2, height / 2 + 20);
    text("Misses: " + misses, width / 2, height / 2 + 40);
    text("Accuracy: " + (float) hits * 100f / (float) (hits + misses) + "%", width / 2, height / 2 + 60);
    text("Total time taken: " + timeTaken + " sec", width / 2, height / 2 + 80);
    text("Average time for each button: " + nf((timeTaken) / (float) (hits + misses), 0, 3) + " sec",
         width / 2, height / 2 + 100);
    text("Average time for each button + penalty: "
         + nf(((timeTaken) / (float) (hits + misses) + penalty), 0, 3) + " sec",
         width / 2, height / 2 + 140);
    return;
  }

  fill(255);
  text((trialNum + 1) + " of " + trials.size(), 40, 20);

  for (int i = 0; i < 16; i++)
    drawButton(i);

  fill(255, 0, 0, 200);
  ellipse(mouseX, mouseY, 20, 20);
}

void mousePressed() {
  if (trialNum >= trials.size())
    return;

  if (trialNum == 0)
    startTime = millis();

  if (trialNum == trials.size() - 1) {
    finishTime = millis();
    println("we're all done!");
  }

  Rectangle bounds = getButtonLocation(trials.get(trialNum));

  if ((mouseX > bounds.x && mouseX < bounds.x + bounds.width)
      && (mouseY > bounds.y && mouseY < bounds.y + bounds.height)) {
    println("HIT! " + trialNum + " " + (millis() - startTime));
    hits++;
  } else {
    println("MISSED! " + trialNum + " " + (millis() - startTime));
    misses++;
  }

  trialNum++;
}

Rectangle getButtonLocation(int i) {
  int x = (i % 4) * (padding + buttonSize) + margin;
  int y = (i / 4) * (padding + buttonSize) + margin;
  return new Rectangle(x, y, buttonSize, buttonSize);
}

void drawButton(int i) {
  Rectangle bounds = getButtonLocation(i);

  if (trials.get(trialNum) == i)
    fill(0, 255, 255);
  else
    fill(200);

  rect(bounds.x, bounds.y, bounds.width, bounds.height);
}

void mouseMoved() {}
void mouseDragged() {}
void keyPressed() {}
