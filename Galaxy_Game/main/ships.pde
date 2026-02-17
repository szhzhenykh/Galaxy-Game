void hunterShoot(){
  counti+=1;
    if(counti%2==0){
      bulletX[currentBullet] = shipX+17;
    }
  else{
  bulletX[currentBullet]=shipX-17;
  }
    if(counti==100){
      counti=0;
    }
  bulletY[currentBullet] = shipY-25;
}
void spartaShoot(){
  bulletX[currentBullet] = shipX;        
  bulletY[currentBullet] = shipY+40;
}
void ravenShoot(){
  bulletX[currentBullet] = shipX;        
  bulletY[currentBullet] = shipY;
}
void titanShoot(){
  counti+=1;
    if(counti%2==0){
      bulletX[currentBullet] = shipX+30;
    }
    else{
      bulletX[currentBullet] = shipX-30;
    }
    if(counti==100){
      counti=0;
    }
  bulletY[currentBullet] = shipY+30;
}