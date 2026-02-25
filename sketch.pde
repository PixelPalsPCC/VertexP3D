int counter = 1;

void setup(){
 size(500,500,P3D);
}

void draw(){
  
  if (keyPressed) {
    if (key == 'a' || key == 'A') {
      counter--;
    }
    if (key == 'd' || key == 'D') {
      counter++;
    }
  } 
  
  PVector vertex1 = new PVector(0, 0, 0);
  PVector vertex2 = new PVector(mouseX, 0, 0);
  PVector vertex3 = new PVector(0, mouseY, 0);
  PVector vertex4 = new PVector(300, 300, counter);
  
  beginShape(QUADS);
  vertex(vertex1.x, vertex1.y, vertex1.z);
  vertex(vertex2.x, vertex2.y, vertex2.z);
  vertex(vertex4.x, vertex4.y, vertex4.z);
  vertex(vertex3.x, vertex3.y, vertex3.z);
  endShape();
}
