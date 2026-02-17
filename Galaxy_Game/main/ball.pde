void generateBalls() {
  for(int i=0;i<100;i++){
    ballD[i]=round(random(30,60));
    ballX[i]=random(ballD[i],width-ballD[i]);
    ballY[i]=random(-12*height,-50);
    ballVisible[i]=true;
    ballDestroyed[i]=false;
    bul[i].resize(bulletW,bulletH);
    ast[i].resize(ballD[i],ballD[i]);
    explos[expln[i]].resize(ballD[i]+20,ballD[i]+20);
  }
}
void moveBalls() {
  for(int i=0;i<100;i++){
    ballY[i]+=ballSpeed;
    ballSpeedj++;
    if(ballY[i]>=height+100){
      ballY[i]=-11*height;
      ballDestroyed[i]=false;
    }
    if(ballDestroyed[i]==true){
      ballY[i]=-11*height;
      ballDestroyed[i]=false;
      ballVisible[i]=true;
    }
    if(ballSpeedj==10000){
      ballSpeedj=0;
      ballSpeed=ballSpeed+0.1;
    }
  }
}