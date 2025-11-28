import g4p_controls.*;

boolean isMoving = false;
boolean paused = false;

float catX = 400;
float catY= 300;

float catVX= 0;
float catVY =0;
float speedMultiplier=0.05;

PImage oiiaStill;
PImage oiiaMoveL;
PImage oiiaMoveR;


void setup(){
 size(1920,1080); 
 oiiaStill = loadImage("still.png");
 oiiaStill.resize(100,0);

 oiiaMoveL = loadImage("l.jpg");
 oiiaMoveR = loadImage("r.jpg");
oiiaMoveL.resize(100,0);
oiiaMoveR.resize(100,0);
createGUI();
}

void draw(){
  background(255);
  if(abs(mouseX-catX)<=10) isMoving=false;
  if(!(abs(mouseX-catX)<=50)) isMoving=true;
  if(isMoving&&catVX<0) image(oiiaMoveL,catX,catY);
  else if(isMoving&&catVX>0) image(oiiaMoveR, catX,catY);
  else image(oiiaStill, catX,catY);
  
  catVX = speedMultiplier*(mouseX-catX);
  catVY= speedMultiplier*(mouseY-catY);
  
  catX+=catVX;
  catY+=catVY;
  fill(255,0,0);
  circle(mouseX,mouseY,5);
  println(paused);
}
  
