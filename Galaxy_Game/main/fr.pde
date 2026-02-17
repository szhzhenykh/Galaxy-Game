void frmain(){
  frmainHigh();//fr.pde - line 10
  fill(360);
  textAlign(CENTER, TOP);
  textSize(45);
  text("Turoriel", width/2, 130);
  text("Jouer", width/2, 190);
  text("ParamÉtres", width/2,250);
}
void frmainHigh(){
  fill(picc,50,100);
  if(mouseX>170 && mouseX<430 && mouseY>130 && mouseY<180){
    rect(170,130,430,180);
    if (mousePressed) state=1;
  }
  else if(mouseX>215 && mouseX<385 && mouseY>190 && mouseY<240){
    rect(215,190,385,240);
    if(mousePressed){
      state=2;
    delay(300);
  }
  }
  else if(mouseX>135 && mouseX<465 && mouseY>250 && mouseY<300){
    rect(135,250,465,300);
    if(mousePressed){
      state=3;
      delay(300);
  }
}
}
void frset(){
  frsetHigh();//fr.pde - line 43
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("ParamÉtres",width/2,5);
  textSize(45);
  text("Langue",width/2,130);
  text("Coleur",width/2,190);
  text("Vaisseau",width/2,250);
  text("Revenir",width/2,310);
}
void frsetHigh(){
  fill(picc,50,100);
  if(mouseX>195 && mouseX<405 && mouseY>130 && mouseY<180){
    rect(195,130,405,180);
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
  }else if(mouseX>175 && mouseX<425 && mouseY>250 && mouseY<300){
    rect(175,250,425,300);
    if(mousePressed){
      state=6;
      delay(300);
    }
  }
  else if(mouseX>190 && mouseX<410 && mouseY>310 && mouseY<360){
    rect(190,310,410,360);
    if(mousePressed){
      state=0;
      delay(300);
  }
}
}
void frcol(){
  frcolHigh();//fr.pde - line 85
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Coleur",width/2,5);
  textSize(45);
  text("Rouge",width/2,100);
  text("Orange",width/2,160);
  text("Bleu",width/2,220);
  text("Violet",width/2,280);
}
void frcolHigh(){
  fill(picc,50,100);
  if(mouseX>210 && mouseX<390 && mouseY>100 && mouseY<150){
    rect(210,100,390,150);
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
  else if(mouseX>205 && mouseX<395 && mouseY>280 && mouseY<330){
    rect(205,280,395,330);
    if(mousePressed){
      picn=0;
      picc=290;
      state=0;
      delay(300);
  }
}
}
void frship(){
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Vaisseau",width/2,5);
}

void frgameOT(){
  frgameOTHigh();
  fill(360);
  textSize(45);
  text("Recommencer", width/2, 190);
  text("Menu Principal", width/2,250);
  textSize(30);
  text("Ton Score:"+score,width/2,130);
}
void frgameOTHigh(){
  fill(picc,50,100);
  if(mouseX>110 && mouseX<490 && mouseY>190 && mouseY<240){
    rect(110,190,490,240);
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
  if(mouseX>90 && mouseX<510 && mouseY>250 && mouseY<300){
    rect(90,250,510,300);
    if (mousePressed){
      state=0;
      score=0;
      immunity=false;
      counth=0;
      ballSpeed=1;
      ballSpeedj=0;
      shipX=300;
      shipY=350;
      generateBalls();
      heart=2;
      delay(300);
    }
  }
}