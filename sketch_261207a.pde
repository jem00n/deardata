void setup() {
  size(800, 600);
}
  
void draw() {
  fill(#6B007C);
  noStroke();
  ellipse(300, 255, 180, 180);
  
  stroke(#DD08FF);
  strokeWeight(4);
  
  for (int i = 0; i < 360; i += 5) {
    float x = 300 + cos(radians(i)) * 85;
    float y = 250 + sin(radians(i)) * 85;
    line(x, y, x + 5, y + 5);
  }
}
    
  
