float scaleFactor;
 
void setup () {
  size(500,500);
  background(250);
   
  stroke(64,64);
   
  scaleFactor = 0.01;  // <-- vary this!
}
 
void draw() {
   
  scaleFactor = map(mouseX, 0,width, 0.005,0.05);
   
  float nX = noise(frameCount*scaleFactor, 0);
  float nY = noise(0, frameCount*scaleFactor);
   
  float x = width  * nX;
  float y = height * nY;
   
  fill(nX*255,nY*255,200,128);
   
  circle(x,y,25); 
}
