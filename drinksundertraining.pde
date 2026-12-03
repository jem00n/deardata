void setup() {
  size(1000, 1000);
  background(248, 243, 232);
  smooth();

  for (int i = 0; i < 100; i++) {
    int col = i % 10;
    int row = i / 10;

    float x = 50 + col * 100;
    float y = 65 + row * 100;

    drawDrink(x, y, i);
  }
}

void drawDrink(float x, float y, int type) {
  pushMatrix();
  translate(x, y);

  color[] drinks = {
    color(110, 60, 30),
    color(240, 170, 40),
    color(240, 100, 130),
    color(100, 180, 100),
    color(150, 100, 190),
    color(245, 210, 150),
    color(90, 150, 210),
    color(200, 80, 50),
    color(130, 80, 50),
    color(230, 120, 170)
  };

  color drinkColor = drinks[type % 10];

  // Shadow
  noStroke();
  fill(220, 210, 195);
  ellipse(0, 35, 65, 10);

  // Straw
  stroke(80, 65, 55);
  strokeWeight(3);
  line(10, -30, 19, -58);

  // Cup
  noStroke();
  fill(255, 255, 255, 210);
  quad(-23, -25, 23, -25, 18, 30, -18, 30);

  // Drink inside
  fill(drinkColor);
  quad(-20, -8, 20, -8, 17, 27, -17, 27);

  // Cup top
  fill(255);
  ellipse(0, -25, 48, 12);

  fill(drinkColor);
  ellipse(0, -25, 40, 8);

  // Ice cubes
  fill(255, 255, 255, 170);
  rect(-12, -18, 9, 8, 2);
  rect(3, -16, 9, 8, 2);

  // Fruit decoration
  fill(255, 210, 70);
  ellipse(-18, -36, 15, 15);

  fill(255, 100, 120);
  ellipse(-18, -36, 7, 7);

  // Bubbles
  noStroke();
  fill(255, 255, 255, 180);
  ellipse(-7, 5, 4, 4);
  ellipse(8, 15, 5, 5);
  ellipse(2, -3, 3, 3);

  // Cup outline
  noFill();
  stroke(170, 155, 135);
  strokeWeight(1.5);
  quad(-23, -25, 23, -25, 18, 30, -18, 30);

  popMatrix();
}
