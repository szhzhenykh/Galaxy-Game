void boatmain(){
  boatmainHigh();//boat.pde - line 10
  fill(360);
  textAlign(CENTER, TOP);
  textSize(45);
  text("Boat ye", width/2, 130);
  text("Arrr boat", width/2, 190);
  text("Ye arr", width/2,250);
}
void boatmainHigh(){
  fill(picc,50,100);
  if(mouseX>190 && mouseX<410 && mouseY>130 && mouseY<180){
    rect(190,130,410,180);
    if (mousePressed) state=1;
  }
  else if(mouseX>160 && mouseX<440 && mouseY>190 && mouseY<240){
    rect(160,190,440,240);
    if(mousePressed){
      state=2;
      delay(300);
    }
  }
  else if(mouseX>205 && mouseX<395 && mouseY>250 && mouseY<300){
    rect(205,250,395,300);
    if(mousePressed){
      state=3;
      delay(300);
  }
}
}
void boatset(){
  boatsetHigh();//boat.pde - line 43
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  textSize(45);
  text("Ye arr",width/2,5);
  text("Boat arg",width/2,130);
  text("Yarg",width/2,190);
  text("Boat",width/2,250);
  text("Yarrg",width/2,310);
}
void boatsetHigh(){
  fill(picc,50,100);
  if(mouseX>175 && mouseX<435 && mouseY>130 && mouseY<180){
    rect(175,130,435,180);
    if (mousePressed){
      state=4;
      delay(300);
  }
  }
  else if(mouseX>235 && mouseX<365 && mouseY>190 && mouseY<240){
    rect(235,190,365,240);
    if(mousePressed){
      state=5;
      delay(300);
  }
  }else if(mouseX>235 && mouseX<365 && mouseY>250 && mouseY<300){
    rect(235,250,365,300);
    if(mousePressed){
      state=6;
      delay(300);
    }
  }
  else if(mouseX>220 && mouseX<380 && mouseY>310 && mouseY<360){
    rect(220,310,380,360);
    if(mousePressed){
      state=0;
      delay(300);
  }
}
}
void boatcol(){
  boatcolHigh();//boat.pde - line 85
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Yarg",width/2,5);
  textSize(45);
  text("Arr",width/2,100);
  text("Yarrg",width/2,160);
  text("Arrg",width/2,220);
  text("Yarr",width/2,280);
}
void boatcolHigh(){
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
  else if(mouseX>215 && mouseX<385 && mouseY>160 && mouseY<210){
    rect(215,160,385,210);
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
  else if(mouseX>235 && mouseX<365 && mouseY>280 && mouseY<330){
    rect(235,280,365,330);
    if(mousePressed){
      picn=0;
      picc=290;
      state=0;
      delay(300);
  }
}
}
void boatship(){
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Boat",width/2,5);
}
void boatgameOT(){
  boatgameOTHigh();
  fill(360);
  textSize(45);
  text("Ye Arg", width/2, 190);
  text("Arg Yarr", width/2,250);
  textSize(30);
  text("Arrr yarr ye:"+score,width/2,130);
}
void boatgameOTHigh(){
  fill(picc,50,100);
  if(mouseX>205 && mouseX<395 && mouseY>190 && mouseY<240){
    rect(205,190,395,240);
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
  if(mouseX>175 && mouseX<425 && mouseY>250 && mouseY<300){
    rect(175,250,425,300);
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