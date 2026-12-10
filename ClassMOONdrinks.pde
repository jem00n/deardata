int total = 100;

color[] palette = {
  #426F4C,
  #B9D17A,
  #96604F,
  #984553,
  #EB806B,
  #D5BFAF,
  #777361
};

String[] names = {
  "Matcha", "Energy drink", "Coffee",
  "Tea", "Juice", "Milk", "Chocolate"
};

int[] drinkTypes = {
  3,0,2,2,2,2,2,6,3,3,
  3,4,4,4,4,3,3,4,1,1,
  4,2,4,3,1,4,6,3,4,4,
  3,6,5,4,4,3,3,5,4,2,
  1,4,4,4,1,1,1,4,4,5,
  5,1,4,1,4,4,4,1,0,1,
  4,4,4,2,4,3,1,4,5,5,
  4,5,3,4,4,1,3,4,3,5,
  4,4,4,4,4,2,3,5,3,5,
  4,3,4,4,4,3,3,3,4,4
};

Drink[] cups = new Drink[100];

boolean raceFinished = false;
float finishLine = 1020;


void setup() {
  size(1100, 1300);
  smooth();

  randomSeed(12);

  for (int i = 0; i < total; i++) {

    int col = i % 10;
    int row = i / 10;

    float x = 65 + col * 85;
    float y = 115 + row * 70;

    cups[i] = new Drink(
      drinkTypes[i],
      x,
      y,
      int(random(4))
    );
  }
}


void draw() {

  background(#F5F1E9);

  if (raceFinished) {
    drawTeaWinners();
    return;
  }

  fill(#493B37);
  textAlign(CENTER);
  textSize(35);
  text("Jemoon's FAV DRINKs", width/2, 45);

  stroke(#493B37);
  strokeWeight(4);
  line(finishLine, 75, finishLine, 830);

  fill(#984553);
  noStroke();
  textSize(20);
  text("FINISH", finishLine, 65);


  for (int i = 0; i < total; i++) {
    cups[i].move();
    cups[i].display();
  }


  boolean allTeaWon = true;

  for (int i = 0; i < total; i++) {

    if (cups[i].type == 3 &&
        cups[i].x < finishLine) {

      allTeaWon = false;
    }
  }

  if (allTeaWon) {
    raceFinished = true;
  }

  drawLegend();
}


void drawCup(float x, float y,
             color cupColor, int symbol,
             float cupSize) {

  pushMatrix();

  translate(x, y);
  scale(cupSize);

  stroke(#493B37);
  strokeWeight(2);
  fill(cupColor);

  beginShape();

  vertex(-15, 24);
  vertex(-15, -10);

  bezierVertex(
    -15, -23,
    -10, -27,
    0, -27
  );

  bezierVertex(
    10, -27,
    15, -23,
    15, -10
  );

  vertex(15, 24);

  bezierVertex(
    15, 28,
    -15, 28,
    -15, 24
  );

  endShape(CLOSE);

  line(-9, -12, 9, -12);

  drawSymbol(symbol);

  popMatrix();
}


void drawSymbol(int type) {

  stroke(#211F1D);
  strokeWeight(2.5);
  noFill();

  if (type == 0) {

    triangle(-7, 10, 0, -5, 7, 10);

  } else if (type == 1) {

    rect(-7, -3, 14, 10, 1);

  } else if (type == 2) {

    ellipse(0, 2, 13, 13);
    line(-5, 2, 5, 2);
    line(0, -3, 0, 7);

  } else if (type == 3) {

    arc(0, 5, 15, 16, PI, TWO_PI);
    line(-7, 5, -7, 10);
    line(7, 5, 7, 10);
    line(-7, 10, 7, 10);
  }
}


void drawTeaWinners() {

  background(#F5F1E9);

  fill(#984553);
  textAlign(CENTER);

  textSize(55);
  text("Jemoon's FAV DRINKs", width/2, 100);

  fill(#493B37);
  textSize(25);
  text("TEAs",
       width/2, 150);

  int teaCount = 0;

  for (int i = 0; i < total; i++) {

    if (cups[i].type == 3) {

      int col = teaCount % 6;
      int row = teaCount / 6;

      float x = 140 + col * 165;
      float y = 270 + row * 155;

      drawCup(
        x, y,
        palette[3],
        cups[i].symbol,
        2.2
      );

      teaCount++;
    }
  }

  fill(#984553);
  textSize(32);

  text("THE TEA CHAMPIONS!",
       width/2, 1120);

  fill(#493B37);
  textSize(20);

  text("Every tea deserves the victory!",
       width/2, 1165);
}


void drawLegend() {

  textAlign(LEFT);
  fill(#37312E);
  textSize(25);

  text("DRINKS", 100, 930);
  text("LOCATION", 560, 930);

  for (int i = 0; i < 7; i++) {

    float y = 980 + i * 38;

    fill(#37312E);
    textSize(20);

    text(names[i], 100, y + 7);

    noStroke();
    fill(palette[i]);

    rect(290, y - 15, 48, 24, 5);
  }

  String[] locationNames = {
    "Home",
    "Car",
    "Class",
    "Restaurant"
  };

  for (int i = 0; i < 4; i++) {

    float y = 990 + i * 55;

    fill(#37312E);
    textSize(21);

    text(locationNames[i], 610, y + 5);

    pushMatrix();
    translate(790, y);

    drawSymbol(i);

    popMatrix();
  }
}


class Drink {

  int type;
  float x;
  float y;
  float speed;
  int symbol;

  float jitterX;
  float jitterY;

  Drink(int drinkType, float startX,
        float startY, int location) {

    type = drinkType;

    x = startX;
    y = startY;

    symbol = location;

    if (type == 3) {
      speed = 8;
    } else {
      speed = 1.2;
    }

    jitterX = random(-3, 3);
    jitterY = random(-3, 3);
  }


  void move() {
    x += speed;
  }


  void display() {

    drawCup(
      x + jitterX,
      y + jitterY,
      palette[type],
      symbol,
      1
    );
  }
}
