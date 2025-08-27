float q;
float o;
int dir = 0;

void setup() {
  size(800, 600);
  q = width/2;
  o = height/2;
}

void drawquboid1(float q, float o) {
  fill(255);
  rect(q, o, 80, 80);
  fill(0);
  rect(q + 20, o + 20, 10, 20);
  fill(0);
  rect(q + 50, o + 20, 10, 20);
}

void drawquboid2(float q, float o) {
  fill(255);
  rect(q, o, 80, 80);
  fill(0);
  rect(q + 5, o + 20, 10, 20);
  fill(0);
  rect(q + 35, o + 20, 10, 20);
}

void drawquboid3(float q, float o) {
  fill(255);
  rect(q, o, 80, 80);
  fill(0);
  rect(q + 35, o + 20, 10, 20);
  fill(0);
  rect(q + 65, o + 20, 10, 20);
}

void draw() {
  if (!keyPressed) {
    dir=0;
  }
  background(0);
// to change which way they are facing
  if (dir == 0) {
    drawquboid1(q, o);
  } else if (dir == 1) {
    drawquboid2(q, o);
  } else if (dir == 2) {
    drawquboid3(q, o);
  }


  // to go from the top to bottom and vice versa
  if (o < -50) {
    o = height + 50;
  }
  if (o > height + 50) {
    o = -50;
  }
  // to go from side to side
  if (q < -50) {
    q = width + 50;
  }
  if (q > width + 50) {
    q = -50;
  }
}



void keyPressed() {
  if (key == 'w') {
    o -= 5;
    dir = 0;
  } else if (key == 's') {
    o += 5;
    dir = 0;
  } else if (key == 'd') {
    q += 5;
    dir = 2;
  } else if (key == 'a') {
    q -= 5;
    dir = 1;
  }
}
