 /*
  Assignment: Semester Project
  Student: Zoe Gerst
  Pasadena City College, Fall 2023
  Course Name: DMA60 Creative Coding
  Prof. Mark Harvey
  Project Description: Pendulums that move in a Fibonacci pattern. 
  The user can choose what color the pendulum squares can be, and each color has a different sound. 
  The user can also decide on the amount of pendulums
  Last Modified: Month 12, 2023
  */

//Start by pressing 1 or 2
//click different colors to get different sounds
//press w for more pendulums
//press s for less pendulums

import processing.sound.*;
SoundFile fire;
SoundFile sea;
SoundFile woods;
SoundFile rain;
SoundFile treat;
boolean mousePressedPreviously = false;
boolean keyPressedPreviously = false;
boolean modeOne;
boolean modeTwo;
boolean mouseRed;
boolean mouseGreen;
boolean mouseBlue;
boolean mouseBlack;
boolean mouseTreat;
int pendulumCount = 80;
color penColor = color(255);
color[] colors = {color(0), color(255)};


//create pendulum
class Pendulum {
  float angle;
  float angleSpeed;
  float radius;
  
  Pendulum(float n){
    this.angle = 0; //angle each pendulum is in correlation with 0
    
    this.angleSpeed = 0.01 + n * 0.0002; //speed of each pendulum
    
    this.radius = 30 + n * 6; //how far the ellipse of the pendulum is from 0,0
       
  }
  
  //updates speed of each pendulum, making it faster the farther is is from 0,0
  //causes constant spin
  void update() {
 
    this.angle += this.angleSpeed;
    
  }
  
  void display(){
    float x = this.radius * cos(this.angle);
    float y = this.radius * sin(this.angle);
    
    //interactive part with mouse
    //changes sound depending on where the user clicks
    if(mousePressed){
      if(mouseX < 448 && mouseY < 448){
        
        fire.loop();
        if (woods.isPlaying()) {
          woods.stop();
        }
        else if(sea.isPlaying()){
          
          sea.stop();
        }
        else if(rain.isPlaying()){
          
          rain.stop();
        }
        else if(treat.isPlaying()){
          
          treat.stop();
        }
      }
      else if(mouseX < 448 && mouseY > 452){
        
        woods.loop();
        if (fire.isPlaying()) {
          fire.stop();
        }
        else if(sea.isPlaying()){
          
          sea.stop();
        }
        else if(rain.isPlaying()){
          
          rain.stop();
        }
        else if(treat.isPlaying()){
          
          treat.stop();
        }
      }
      else if(mouseX > 452 && mouseY > 452){
        
        sea.loop();
        if (woods.isPlaying()) {
          woods.stop();
        }
        else if(fire.isPlaying()){
          
          fire.stop();
        }
        else if(rain.isPlaying()){
          
          rain.stop();
        }
        else if(treat.isPlaying()){
          
          treat.stop();
        }
      }
      else if(mouseX > 452 && mouseY < 448){

        rain.loop();
        if (woods.isPlaying()) {
          woods.stop();
        }
        else if(sea.isPlaying()){
          
          sea.stop();
        }
        else if(fire.isPlaying()){
          
          fire.stop();
        }
        else if(treat.isPlaying()){
          
          treat.stop();
        }
      }
      else if((mouseX >= 448 && mouseX <= 452) && (mouseY >= 449 && mouseY <= 452)){

        treat.loop();
        if (woods.isPlaying()) {
          woods.stop();
        }
        else if(sea.isPlaying()){
          
          sea.stop();
        }
        else if(rain.isPlaying()){
          
          rain.stop();
        }
        else if(fire.isPlaying()){
          
          fire.stop();
        }
      }
     
    }
    
    //changes color depending on where the user clicks
    fill(255);
    if(mousePressed){
      if(225 < mouseX && mouseX < 448 && mouseY < 448){
        penColor = color(random(100, 255), 0, 0); //red
        
      }
      else if(225 < mouseX && mouseX < 448 && mouseY > 452){
        
        penColor = color(0, random(100, 255), 0); //green
        
      }
      else if(mouseX > 452 && mouseX < 675 && mouseY > 452){
        
        penColor = color(0, 0, random(100, 255)); //blue
        
      }
      else if(mouseX > 452 && mouseX < 675 && mouseY < 448){
        
        penColor = colors[(int)random(2)]; //black or white
        
      }
      
     
    }
    //if user wants flashing colors
    if(mouseRed){
      
      penColor = color(random(100, 255), 0, 0);
      
    }
    else if(mouseGreen){
      
      penColor = color(0, random(100, 255), 0);
      
    }
    
    else if(mouseBlue){
      
      penColor = color(0, 0, random(100, 255));
      
    }
    else if(mouseBlack){
      
       penColor = colors[(int)random(2)];
      
    }
    else if(mouseTreat){
      
      penColor = color(random(255), random(255), random(255));
      
    }
     
    fill(penColor);
    //rectangles below each pendulum (gives fibonacci effects)
    rect(0, 0, x, y);
    //draw pendulums
    if(penColor == color(0, 0, 0)){ //if squares are black
      
      //make pendulums white
      stroke(255,100);
      line(0, 0, x, y);
      fill(255);
      ellipse(x, y, 5, 5);
    }
    else{
      //black pendulums
      stroke(0,100);
      line(0, 0, x, y);
      fill(0);
      ellipse(x, y, 5, 5);
    }
  }
}
Pendulum pendulums[] = new Pendulum[pendulumCount];

void setup() {
  size(900, 900);
  
  fire = new SoundFile(this, "fireplace.wav");
  sea = new SoundFile(this, "sea.wav");
  woods = new SoundFile(this, "woods.wav");
  rain = new SoundFile(this, "rain.mp3");
  treat = new SoundFile(this, "treat.mp3");
    
  //creates multiple pendulums depending on amount stated above
  for(int i = 0; i < pendulumCount; i++){

    pendulums[i] = new Pendulum(i);
    
  }
  for(int j = pendulumCount - 1; j > 0; j--){

    pendulums[j] = new Pendulum(j);
    
  }
}

void draw() {
  background(255 );
  //background colors
  translate(width / 2, height / 2);
  noStroke();
  //red
  fill(189, 4, 10);
  rect(-450, -450, 225, 450);
  fill(140, 4, 10);
  rect(-225, -450, 225, 450);
  
  //green
  fill(53, 120, 29);
  rect(-225, 0, 225, 450);
  fill(53, 100, 29);
  rect(-450, 0, 225, 450);
  
  //blue
  fill(17, 48, 183);
  rect(225, 0, 225, 450);
  fill(17, 28, 123);
  rect(0, 0, 225, 450);
  
  //black
  fill(0, 0, 0);
  rect(225, -450, 225, 450);
  
  

  //allows the user to view the pendulums with the bigger squares on top
  if(modeOne){
  
    //updates pendulums and their speed
    for(int i = 0; i < pendulumCount; i++){
      pendulums[i].display();//displays the number of pendulums from the for loop
      pendulums[i].update();// updates speed of each pendulum
      
    
      //gives user the option to add or substract the amount of pendulums
      if(pendulumCount > 1 && pendulumCount < 80 && keyPressed && !mousePressedPreviously){
      
        if(key == 's' || key == 'S'){
         pendulumCount--;
        }
        else if(key == 'w' || key == 'W'){
         pendulumCount++;
        }
      }
      else if(pendulumCount == 80 && keyPressed && !mousePressedPreviously){
      
        if(key == 's' || key == 'S'){
         pendulumCount--;
        }
      }
      else if(pendulumCount == 1 && keyPressed && !mousePressedPreviously){
      
        if(key == 'w' || key == 'W'){
         pendulumCount++;
        }
      }
      mousePressedPreviously = keyPressed;
    }
  
  
  }
  //allows user to view the pendulums with the smallest squares on top
  else if(modeTwo){
    
    //updates pendulums and their speed
    for(int j = pendulumCount - 1; j > 0; j--){
      pendulums[j].display(); //displays the number of pendulums from the for loop
      pendulums[j].update(); // updates speed of each pendulum
        
      //gives user the option to add or substract the amount of pendulums
      if(pendulumCount > 2 && pendulumCount < 80 && keyPressed && !mousePressedPreviously){
      
        if(key == 's' || key == 'S'){
         pendulumCount--;
        }
        else if(key == 'w' || key == 'W'){
         pendulumCount++;
        }
      }
      else if(pendulumCount == 80 && keyPressed && !mousePressedPreviously){
      
        if(key == 's' || key == 'S'){
         pendulumCount--;
        }
      }
      else if(pendulumCount == 2 && keyPressed && !mousePressedPreviously){
      
        if(key == 'w' || key == 'W'){
         pendulumCount++;
        }
      }
      
      mousePressedPreviously = keyPressed;
    }
      
  }
  
}

//user uses keys to decide their choice of mode
void keyPressed(){
  
  //bigger squares on top
 if(key == '1'){
   
  modeOne = true;
  modeTwo = false;
   
 }
 //smaller squares on top
 else if(key == '2'){
   
  modeTwo = true; 
  modeOne = false;
 }
  
}

//makes flashing colors permanent
void mousePressed(){
  
 if(mouseX < 250 && mouseY < 448){
   
  mouseRed = true; 
  mouseGreen = false;
  mouseBlue = false;
  mouseBlack = false;
  mouseTreat = false;
 }
 
 else if(mouseX < 250 && mouseY > 450){
   
   mouseRed = false; 
  mouseGreen = true;
  mouseBlue = false;
  mouseBlack = false;
  mouseTreat = false;
   
 }
 else if(mouseX > 675 && mouseY > 450){
   
   mouseRed = false; 
  mouseGreen = false;
  mouseBlue = true;
  mouseBlack = false;
  mouseTreat = false;
   
 }
 else if(mouseX > 675 && mouseY < 450){
   
   mouseBlack = true;
   mouseRed = false; 
  mouseGreen = false;
  mouseBlue = false;
  mouseTreat = false;
   
 }
 else if((mouseX >= 448 && mouseX <= 452) && (mouseY >= 449 && mouseY <= 452)){
   
   mouseTreat = true;
   mouseRed = false; 
  mouseGreen = false;
  mouseBlue = false; 
  mouseBlack = false;
   
 }
 else{
   
  mouseRed = false; 
  mouseGreen = false;
  mouseBlue = false; 
  mouseTreat = false;
  mouseBlack = false;
   
 }
  
}
