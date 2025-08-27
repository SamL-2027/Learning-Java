//death star drawing
void setup() {
size(800, 800);
background(0);
//big grey circle
fill(190, 190, 190);
circle(400, 400, 220);
//dark grey circle
strokeWeight(2);
fill(170, 170, 170);
circle(366, 366, 60);
//smallest grey circle
strokeWeight(1);
fill(170, 170, 170);
circle(366, 366, 30);
//line for minimal detailing
strokeWeight(0.2);
fill(170, 170, 170);
line(535, 400, 220, 400);
//grey rectangle
//fill(196, 196, 196);
//rect(120, 200, 200, 200);
}
