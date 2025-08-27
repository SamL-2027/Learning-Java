//purple circle
int x = 100;
int y = 600;
int xspeed = 10;
int yspeed = 1;
int dia1 = 100;

//green circle
int a = 100;
int b = 160;
int aspeed = 10;
int bspeed = 10;
int dia2 = 100;

//pink circle
int e = 280;
int g = 220;
int espeed = 10;
int gspeed = 10;
int dia3 = 100;



// you can use width to just say the size of the whole screen
// this || means or
// this && means and
// dia refers to the diameter of the circle and dia/2 is the radius of the circle, that way it doesn't clip into the screen

void setup() {
  size(1000, 700);
}

void draw() {
  background(255);


  //purple circle
  fill (180, 140, 260);
  circle (x, y, dia1);
  x = x + xspeed;
  y = y + yspeed;
  //translation of below line "if x is more than the width - the diameter/2, or x is less than 0 (the left side of screen) + diameter/2, then xspeed = xspeed * -1
  if (x > width - ((dia1)/2) || x < 0 + ((dia1)/2)) {
    dia1 = dia1 - 10;
    xspeed = xspeed * -1;
  }
  if (y > height - ((dia1)/2) || y < 0 + ((dia1)/2)) {
    dia1 = dia1 - 10;
    yspeed = yspeed * -1;
  }
  if ((a - e) - 25 > x) {
    dia1 = dia1 + 5;
  }


  //green circle
  fill (70, 140, 70);
  circle (a, b, dia2);
  a = a + aspeed;
  b = b + bspeed;
  if (a > width - ((dia2)/2) || a < 0 + ((dia2)/2)) {
    dia2 = dia2 - 10;
    aspeed = aspeed * -1;
  }
  if (b > height - ((dia2)/2) || b < 0 + ((dia2)/2)) {
    dia2 = dia2 - 10;
    bspeed = bspeed * -1;
  }
  if ((x - e) - 25 > a) {
    dia2 = dia2 + 10;
  }


  //pink circle
  fill (230, 130, 260);
  circle (e, g, dia3);
  e = e + espeed;
  g = g + gspeed;

  if (e > width - ((dia3)/2) || e < 0 + ((dia3)/2)) {
    dia3 = dia3 - 10;
    espeed = espeed * -1;
  }
  if (g > height - ((dia3)/2) || g < 0 + ((dia3)/2)) {
    dia3 = dia3 - 10;
    gspeed = gspeed * -1;
  }
  if ((x - a) - 25 > e) {
    dia3 = dia3 + 10;
  }


  //size checker
  //if (a == e || b == g) {
    //if (random(1) < 0.5) {
      //dia2 = dia2/2;
    //} else {
      //dia3 = dia3/2;
    //}
  //}
  if (a < 25 || e < 25 || b < 25 || g < 25) {
    dia2 = dia2 + dia3;
    dia3 = dia3 + dia2;
  }
  //disable this if you want cool thing
  //if (dia2 > height+width || dia3 > height+width) {
    //dia2 = dia2 -width;
    //dia3 = dia3 -height;
  //}
}
