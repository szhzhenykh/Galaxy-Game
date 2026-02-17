void generateBullets() {
  for (int i=0; i<100; i++){
    bulletX[i]=-50;
    bulletY[i]=-50;
    bulletVisible[i]=false;
  }
}
void moveBullets() {
  for(int i=0;i<100; i++){
     if(bulletVisible[i]){  
    bulletY[i]-=bulletSpeed;
    if(bulletY[i]<=0) bulletVisible[i]=false;
  }
  }
}
