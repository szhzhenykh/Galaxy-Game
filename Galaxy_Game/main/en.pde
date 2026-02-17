void engmain(){
  engmainHigh();//en.pde - line 10
  fill(360);
  textAlign(CENTER, TOP);
  textSize(45);
  text("Turorial", width/2, 130);
  text("Start", width/2, 190);
  text("Setting", width/2,250);
}
void engmainHigh(){
  fill(picc,50,100);
  if(mouseX>170 && mouseX<430 && mouseY>130 && mouseY<180){
    rect(170,130,430,180);
    if (mousePressed){
      state=1;
      delay(300);
  }
  }
  else if(mouseX>220 && mouseX<380 && mouseY>190 && mouseY<240){
    rect(220,190,380,240);
    if(mousePressed){
      state=2;
      delay(300);
  }
  }
  else if(mouseX>195 && mouseX<405 && mouseY>250 && mouseY<300){
    rect(195,250,405,300);
    if(mousePressed){
      state=3;
      delay(300);
  }
}
}
void engset(){
  engsetHigh();//en.pde - line 45
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Settings",width/2,5);
  textSize(45);
  text("Language",width/2,130);
  text("Colour",width/2,190);
  text("Starship",width/2,250);
  text("Back",width/2,310);
}
void engsetHigh(){
  fill(picc,50,100);
  if(mouseX>165 && mouseX<435 && mouseY>130 && mouseY<180){
    rect(165,130,435,180);
    if (mousePressed){
      state=4;
      delay(300);
  }
  }
  else if(mouseX>195 && mouseX<405 && mouseY>190 && mouseY<240){
    rect(195,190,405,240);
    if(mousePressed){
      state=5;
      delay(300);
  }
  }
  else if(mouseX>165 && mouseX<435 && mouseY>250 && mouseY<300){
    rect(165,250,435,300);
    if(mousePressed){
      state=6;
      delay(300);
    }
  }
  else if(mouseX>235 && mouseX<365 && mouseY>310 && mouseY<360){
    rect(235,310,365,360);
    if(mousePressed){
      state=0;
      delay(300);
  }
}
}
void engcol(){
  engcolHigh();//en.pde - line 89
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Colour",width/2,5);
  textSize(45);
  text("Red",width/2,100);
  text("Orange",width/2,160);
  text("Blue",width/2,220);
  text("Purple",width/2,280);
}
void engcolHigh(){
  fill(picc,50,100);
  if(mouseX>250 && mouseX<350 && mouseY>100 && mouseY<150){
    rect(250,100,350,150);
    if (mousePressed){
      picn=1;
      picc=10;
      state=0;
      delay(300);
    }
  }
  else if(mouseX>195 && mouseX<405 && mouseY>160 && mouseY<210){
    rect(195,160,405,210);
    if(mousePressed){
      picn=3;
      picc=45;
      state=0;
      delay(300);
  }
  }
  else if(mouseX>235 && mouseX<365 && mouseY>220 && mouseY<270){
    rect(235,220,365,270);
    if(mousePressed){
      picn=2;
      picc=180;
      state=0;
      delay(300);
  }
}
  else if(mouseX>195 && mouseX<405 && mouseY>280 && mouseY<330){
    rect(195,280,405,330);
    if(mousePressed){
      picn=0;
      picc=290;
      state=0;
      delay(300);
  }
}
}
void engship(){
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Startship",width/2,5);
}
void engameOT(){
  engameOTHigh();
  fill(360);
  textSize(45);
  text("Restart", width/2, 190);
  text("Main Menu", width/2,250);
  textSize(30);
  text("Your Score:"+score,width/2,130);
}
void engameOTHigh(){
  fill(picc,50,100);
  if(mouseX>185 && mouseX<415 && mouseY>190 && mouseY<240){
    rect(185,190,415,240);
    if (mousePressed){
      state=2;
      score=0;
      ballSpeed=1;
      ballSpeedj=0;
      shipX=300;
      shipY=350;
      generateBalls();
      heart=2;
      counth=0;
      immunity=false;
      delay(300);
    }
  }
  if(mouseX>160 && mouseX<440 && mouseY>250 && mouseY<300){
    rect(160,250,440,300);
    if (mousePressed){
      state=0;
      score=0;
      ballSpeed=1;
      ballSpeedj=0;
      shipX=300;
      shipY=350;
      generateBalls();
      heart=2;
      counth=0;
      immunity=false;
      delay(300);
    }
  }
}