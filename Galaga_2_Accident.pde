//purple circle
float x = 100;
float y = 0;
int dia1 = 100;

//orange circle
float a = 80;
float b = 500;
int dia2 = 80;

void setup() {
  size(800, 600);
}

void draw() {
  background(255);


  //purple circle
  fill (180, 140, 260);
  circle (x, y, dia1);
  y = y + 2;
  if (y > height + 50) {
    y = -50;
    x = random(100, width-100);
  }
  //orange circle
  fill (255, 100, 0);
  circle (a, b, dia2);
  if (a > width + 50) {
  a = -50;
  }
  if (a < -50) {
  a = width + 50;
  }
}

 
void keyPressed() {
  if (key == 'd') {
      a += 10;
    }
  if (key == 'a') {
      a -= 10;
    }
  }
