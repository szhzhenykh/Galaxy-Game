void redrawGameField() {
  imageMode(CORNER);
  image(back[picn],backX[picn],backY[picn]);
  image(back1[picn],back1X[picn],back1Y[picn]);
  for(int i=0; i<100;i++){
    if (bulletVisible[i]==true){
      imageMode(CENTER);
      image(bul[i],bulletX[i],bulletY[i]);
  }
}
  for(int i=0;i<100;i++){
    if(ballVisible[i]==true){
      fill(360);
      imageMode(CENTER);
      image(ast[i],ballX[i],ballY[i]);
    }
  }
    imageMode(CENTER);
    image(picShip[shipn],shipX,shipY);
}
int distance (float x1, float y1, int x2, int y2) {
  return round(sqrt(pow((x1 - x2),2) + pow((y1 - y2),2)));
}
void checkCollision() {
    for (int i = 0; i<100; i++) {
      for (int j = 0; j<100; j++) {
        dist = distance(ballX[i], ballY[i], bulletX[j], bulletY[j]);
        if (ballVisible[i]==true && bulletVisible[j]==true && dist < ballD[i]/2) {
          ballDestroyed[i]=true;
          ballVisible[i] = false;
          bulletVisible[j] = false;
          score++;
          explX[i]=ballX[i];
          explY[i]=ballY[i];
          triggerEx[i]=true;
        }
      }
    }
  }
void explosing(){
  for(int i=0;i<100;i++){
    if(triggerEx[i]){
          explosion.play();
      image(explos[expln[i]],explX[i],explY[i]);
      expl++;
      if(expl==5){
        expln[i]+=1;
        expl=0;
      }
      if(expln[i]==6){
        expln[i]=0;
        expl=0;
        triggerEx[i]=false;
      }
    }
  }
}
void moveBackground() {
  backY[picn] = backY[picn] + bgdSpeed;
  if (backY[picn]+bgdSpeed > backH[picn]) backY[picn] = -back1H[picn] ;
  back1Y[picn] = back1Y[picn] + bgdSpeed;
  if (back1Y[picn]+bgdSpeed > back1H[picn]) back1Y[picn] = -backH[picn];  
}
void checkship(){
  if(immunity==false){
  for (int i = 0; i<100; i++) {
        if (ballVisible[i]==true && ballX[i]<shipX+40 && ballX[i]>shipX-40 && ballY[i]<shipY+50 && ballY[i]>shipY-50) {
          ballVisible[i] = false;
          heart--;
          immunity=true;
          explX[i]=ballX[i];
          explY[i]=ballY[i];
          triggerEx[i]=true;
        }
      }
    }
  if(heart<=-1){
    hearTime++;
    heart=-1;
    for(int i=0; i<100; i++){
      bulletVisible[i]=false;
    }
    if(hearTime==50){
      state=7;
      hearTime=0;
    }
  } 
  if(immunity){
    counth++;
    if(counth==120){
      counth=0;
      immunity=false;
    }
  }
}