//--------------------------------------------------------------------//
// File name: Triangulum              //
// Date: 2014-12-07                                                   //
// Programmers: Semyon Zhzhenykh                 //
// Description: Galaxy game, //
//--------------------------------------------------------------------//
import processing.sound.*;

//background variable
PImage[] picBack=new PImage[4];
PImage[] back1=new PImage[4];
PImage[] back=new PImage[4];
int[] backX=new int[4];
int[] backY=new int[4];
int[] backH=new int[4];
int[] back1X=new int[4];
int[] back1Y=new int[4];
int[] back1H=new int[4];
int bgdSpeed=3;

//other pictures
PImage[] picShip=new PImage[4];
PImage[] bul=new PImage[100];
PImage[] picHeart=new PImage[3];
PImage[] explos=new PImage[7];
PImage[] ast=new PImage[100];

//font
PFont latinf;

// sounds
SoundFile explosion;
SoundFile click;
SoundFile spaceBack;

// ship variables
int shipW = 15;
int shipH = 40;
int shipX = 300;                             
int shipY = 400-shipH;                    
int shipSpeed = 5;
int ship=0;
int shiplc=185;

// ball variables
int[] ballD = new int[100];                           
float ballSpeed = 1;
float ballSpeedj =0;
float[] ballY = new float[100];
float[] ballX = new float[100];
boolean[] ballVisible=new boolean[100];
boolean[] ballDestroyed=new boolean[100];
int counti=0;
// bullet variables
int bulletW = 8;                             
int bulletH = 16;                             
int bulletSpeed = 14;
int currentBullet =0; 
int bulletn=0;
int [] bulletY = new int [100];
int [] bulletX = new int[100];
boolean [] bulletVisible=new boolean[100];               

// distance between the current bullet and ball
float dist;                                  

//keys array and trigger
boolean[] keys;   
boolean triggerReleased=false;
boolean[] triggerEx=new boolean [100];
boolean immunity=false;
int immunTime=120;
//system variables
int picc=290;
int picn=0;
int shipn=0;
int heart=2;
int hearTime=0;
int counth=0;
int score=0;
int tutor=0;
int state=0;
boolean en=true;
boolean fr=false;
boolean boat=false;
//explosion variables
int[] expln=new int[100];
float[] explX=new float[100];
float[] explY=new float [100];
int ex=0;
int expl=0;
///////////////////////////////////////////////
// Main Program                             //
/////////////////////////////////////////////

void setup() {
  size(600, 400);
  background(0);
  smooth();
  noStroke();
  colorMode(HSB,360,100,100,100);
  rectMode(CORNERS);
  //images
  for(int i=0; i<picBack.length; i++){
    String picBackNam="pur"+nf(i,3)+".png";
    picBack[i]=loadImage(picBackNam);
    picBack[i].resize(width,height);
  }
  for(int i=0; i<picShip.length; i++){
    String picShipNam="ship"+nf(i,2)+".png";
    picShip[i]=loadImage(picShipNam);
    picShip[i].resize(80,100);
  }
  for(int i=0; i<back.length; i++){
    String backNam="nebula"+nf(i,3)+".png";
  back[i]=loadImage(backNam);
  back[i].resize(width,1200);
  backH[i]=back[i].height;
  }
  for(int i=0; i<back1.length; i++){
    String back1Nam="nebula"+nf(i,2)+".png";
  back1[i]=loadImage(back1Nam);
  back1[i].resize(width,1200);
  back1Y[i]= -backH[i];
  back1H[i]= back1[i].height;
  }
    for(int i=0; i<explos.length; i++){
    String explosNam="ex"+nf(i,2)+".png";
    explos[i]=loadImage(explosNam);
    explos[i].resize(60,60);
  }
  for(int i=0; i<picHeart.length; i++){
    String picHeartNam="heart"+nf(i,2)+".png";
    picHeart[i]=loadImage(picHeartNam);
    picHeart[i].resize(100,40);
  }
  for(int i=0;i<ast.length; i++){
    ast[i]=loadImage("asteroid.png");
    ast[i].resize(40,40);
  }
  for(int i=0;i<100;i++){
    bul[i]=loadImage("bulletH.png");
    bul[i].resize(bulletW,bulletH);
  }
  //font
  latinf = createFont("group.ttf", 10);
  textFont(latinf);
  //sounds
  explosion=new SoundFile(this,"explosion.wav");
  explosion.amp(0.8);
  click=new SoundFile(this,"click.wav");
  click.amp(0.8);
  spaceBack =new SoundFile(this,"space.mp3");
  //keys
  keys=new boolean[6];                     
  keys[0]=false;                           
  keys[1]=false;
  keys[2]=false;
  keys[3]=false;
  keys[4]=false;
  keys[5]=false;

  generateBalls();//ball.pde - line 1
  generateBullets();//bullets.pde - line 1
  spaceBack.loop();
}

void draw() {
  if(state==0 || state==3 || state==4 || state==5 || state==6 || state==7){
  imageMode(CORNER);
  image(picBack[picn], 0,0);
  }
  if(state==0){//main menu
    title();//text.pde - line 1
    main();// text.pde - line 6
  }
  else if(state==1){//tutorial
    moveBackground();//functions.pde - line 58
    redrawGameField();//functions.pde - line 1
    tutorial();// text.pde - line 272
  if (keys[0] && shipX<=width-40) {
    shipX = shipX + shipSpeed;
  }
  else if (keys[1] && shipX>=40) {
    shipX = shipX - shipSpeed;
  }
    if(keys[4] && shipY<=height-50){
      shipY=shipY+shipSpeed;
    }
    else if(keys[5] && shipY>=100){
      shipY=shipY-shipSpeed;
    }
  
  if (keys[2] && triggerReleased) {
    triggerReleased = false;
    if(ship==0)hunterShoot();//ships.pde - line 1
    else if(ship==1)spartaShoot();//ships.pde - line 14
    else if(ship==2)ravenShoot();//ships.pde - line 18
    else if(ship==3)titanShoot();//ships.pde - line 22         
    bulletVisible[currentBullet] = true;   
    currentBullet++;
    if (currentBullet == 100) {
      currentBullet = 0;
    }
  } else if (keys[2]==false) {
    triggerReleased = true;
  }
    moveBullets();//bullets.pde - line 8
  }
  else if(state==3) set();//text.pde - line 55
  else if(state==4) lang();//text.pde - line 15
  else if(state==5) col();// text.pde - line 64
  else if(state==6) ship();// text.pde - line 73
  else if(state==2){
  moveBackground();// functions.pde - line 58
  redrawGameField();// functions.pde - line 1
  playT();//text.pde - line 253
  if (keys[0] && shipX<=width-40) {
    shipX = shipX + shipSpeed;
  }
  if (keys[1] && shipX>=40) {
    shipX = shipX - shipSpeed;
  }
    if(keys[4] && shipY<=height-50){
      shipY=shipY+shipSpeed;
    }
    if(keys[5] && shipY>=100){
      shipY=shipY-shipSpeed;
    }
  if (keys[2] && triggerReleased) {
    triggerReleased = false; 
    if(ship==0)hunterShoot();//ships.pde - line 1
    else if(ship==1)spartaShoot();//ships.pde - line 14
    else if(ship==2)ravenShoot();//ships.pde - line 18
    else if(ship==3)titanShoot();//ships.pde - line 22        
    bulletVisible[currentBullet] = true;   
    currentBullet++;
    if (currentBullet == 100) {
      currentBullet = 0;
    }
  } else if (keys[2]==false) {
    triggerReleased = true;
  }
  moveBalls();//ball.pde - line 13
  moveBullets();//bullets.pde - line 8
  checkCollision();//functions.pde - line 24
    explosing();//functions.pde - line 40
    checkship();//functions.pde - line 64
  }
  if(state==7){
    gameOverT();//text.pde - line 263
  }
}


void keyPressed() {
  if (key==CODED && keyCode==RIGHT) keys[0]=true;
  if (key==CODED && keyCode==LEFT)  keys[1]=true;
  if (key==' ') keys[2]=true;
  if (keyCode==ENTER) keys[3]=true;
  if (keyCode==DOWN) keys[4]=true;
  if (keyCode==UP) keys[5]=true;
}

void keyReleased() {
  if (key==CODED && keyCode==RIGHT) keys[0]=false;
  if (key==CODED && keyCode==LEFT) keys[1]=false;
  if (key==' ') keys[2]=false;
  if (keyCode==ENTER) keys[3]=false;
  if (keyCode==DOWN) keys[4]=false;
  if (keyCode==UP) keys[5]=false;
}
void mousePressed(){
  click.play();
}