int x = 50;
int y = 50;
int xspeed = 4;
int yspeed = 4;
int dia = 100;

// you can use width to just say the size of the whole screen
// this || means or
// this && means and
// dia refers to the diameter of the circle and dia/2 is the radius of the circle, that way it doesn't clip into the screen

void setup() {
  size(1000,700);
}

void draw() {
  background(50);
  circle (x,y, dia);
  x = x + xspeed;
  y = y + yspeed;
  //translation of below line "if x is more than the width - the diameter/2, or x is less than 0 (the left side of screen) + diameter/2, then xspeed = xspeed * -1
  if (x > width - (dia/2) || x < 0 + (dia/2)) {
    xspeed = xspeed * -1;
  }
  if (y > height - (dia/2) || y < 0 + (dia/2)) {
    yspeed = yspeed * -1;
  }
}
