void title(){
  textAlign(CENTER,TOP);
  textSize(60);
  text("Triangulum",width/2,5);
}
void main(){
  if(en){
    engmain();//en.pde - line 1
  } else if(fr){
    frmain();//fr.pde - line 1
  } else if(boat){
    boatmain();//boat.pde - line 1
  }
}
void lang(){
  langHigh();//text.pde - line 24
  fill(360);
 textAlign(CENTER,TOP);
  textSize(45);
  text("English",width/2,90);
  text("Français",width/2,150);
  text("Boat",width/2,210);
}
void langHigh(){
  fill(picc,50,100);
  if(mouseX>190 && mouseX<410 && mouseY>90 && mouseY<140){
    rect(190,90,410,140);
    if(mousePressed){
      en=true;
      fr=false;
      boat=false;
      state=0;
      delay(300);
    }
  } else if(mouseX>170 && mouseX<430 && mouseY>150 && mouseY<200){
    rect(170,150,430,200);
    if(mousePressed){
      en=false;
      fr=true;
      boat=false;
      state=0;
      delay(300);
    }
  }else if(mouseX>235 && mouseX<365 && mouseY>210 && mouseY<260){
    rect(235,210,365,260);
    if(mousePressed){
      en=false;
      fr=false;
      boat=true;
      state=0;
      delay(300);
    }
  }
}
void set(){
  if(en){
    engset();//en.pde - line 33
  }else if(fr){
    frset();//fr.pde - lime 31
  }else if(boat){
    boatset();//boat.pde - line 31
  }
}
void col(){
  if(en){
    engcol();//en.pde - line 77
  } else if(fr){
    frcol();//fr.pde - line 73
  }else if(boat){
    boatcol();//boat.pde - line 73
  }
}
void ship(){
  shipHigh();//text.pde - line 87
  if(en) engship();//en.pde - line 128
  if(fr) frship();//fr.pde - line 124
  if(boat) boatship();//boat.pde - line 124
  fill(360);
  textAlign(CENTER,TOP);
  textSize(45);
  text("Hunter",width/2,130);
  text("Sparta",width/2,190);
  text("Raven",width/2,250);
  text("Titan",width/2,310);
  shipInfo();//text.pde - line 148
}
void shipHigh(){
  fill(picc,50,100);
  if(mouseX>200 && mouseX<400 && mouseY>130 && mouseY<180){
    rect(200,130,400,180);
    if(mousePressed){
      state=0;
      ship=0;
      shiplc=185;
      shipSpeed=5;
      bulletSpeed=14;
      immunTime=120;
      bulletH=16;
      bulletW=8;
      shipn=0;
      for(int i=0; i<100;i++){
        bul[i].resize(bulletW,bulletH);
      }
      delay(300);
    }
  } else if(mouseX>205 && mouseX<395 && mouseY>190 && mouseY<240){
    rect(205,190,395,240);
    if(mousePressed){
      ship=1;
      shiplc=100;
      shipSpeed=6;
      bulletSpeed=10;
      immunTime=120;
      bulletH=18;
      bulletW=8;
      state=0;
      shipn=1;
      for(int i=0; i<100;i++){
        bul[i].resize(bulletW,bulletH);
      }
      delay(300);
    }
  } else if(mouseX>215 && mouseX<385 && mouseY>250 && mouseY<300){
    rect(215,250,385,300);
    if(mousePressed){
      ship=2;
      shiplc=300;
      shipSpeed=5;
      bulletSpeed=8;
      immunTime=180;
      bulletH=20;
      bulletW=28;
      state=0;
      shipn=2;
      for(int i=0; i<100;i++){
        bul[i].resize(bulletW,bulletH);
      }
      delay(300);
    }
  } else if(mouseX>225 && mouseX<375 && mouseY>310 && mouseY<360){
    rect(225,310,375,360);
    if(mousePressed){
      ship=3;
      shiplc=0;
      shipSpeed=4;
      bulletSpeed=6;
      immunTime=150;
      bulletH=22;
      bulletW=16;
      state=0;
      shipn=3;
      for(int i=0; i<100;i++){
        bul[i].resize(bulletW,bulletH);
      }
      delay(300);
    }
  }
}
void shipInfo(){
  textAlign(CENTER,TOP);
  textSize(25);
  if(mouseX>200 && mouseX<400 && mouseY>130 && mouseY<180){
    fill(picc,90,10,95);
    rect(width,250,0,height);
    fill(360);
    if(en){
      text("# of guns: 2",width/2,255);
      text("Speed: Mid",width/2,280);
      text("Bullet size: Small",width/2,305);
      text("Bullet speed: High",width/2,330);
      text("Shield: Low",width/2,355);
    }
    else if(fr){
      text("# de canons: 2",width/2,255);
      text("Vitesse: Milieu",width/2,280);
      text("Taille de balle: Petit",width/2,305);
      text("Vitesse de balle: Rapide",width/2,330);
      text("Bouclier: Bas",width/2,355);
    }
    else if(boat){
      text("Arg arrr #: 2",width/2,255);
      text("Yar: Yarrg",width/2,280);
      text("Ar arrr: Arr",width/2,305);
      text("Yar arrr: Yarg",width/2,330);
      text("Ye Yarrrg: Arr",width/2,355);
    }
  }else if(mouseX>205 && mouseX<395 && mouseY>190 && mouseY<240){
    fill(picc,90,10,95);
    rect(width,250,0,height);
    fill(360);
    if(en){
      text("# of guns: 1",width/2,255);
      text("Speed: Fast",width/2,280);
      text("Bullet size: Small",width/2,305);
      text("Bullet speed: Mid-High",width/2,330);
      text("Shield: Low",width/2,355);
    }
    else if(fr){
      text("# de canons: 1",width/2,255);
      text("Vitesse: Rapide",width/2,280);
      text("Taille de balle: Petit",width/2,305);
      text("Vitesse de balle: Mi-rapide",width/2,330);
      text("Bouclier: Bas",width/2,355);
    }
    else if(boat){
      text("Arg arrr #: 1",width/2,255);
      text("Yar: Yarg",width/2,280);
      text("Ar arrr: Arr",width/2,305);
      text("Yar arrr: ye arg",width/2,330);
      text("Ye Yarrrg: Arr",width/2,355);
    }
  }else if(mouseX>215 && mouseX<385 && mouseY>250 && mouseY<300){
    fill(picc,90,10,95);
    rect(width,185,0,0);
    fill(360);
    if(en){
      text("# of guns: 1",width/2,50);
      text("Speed: Mid",width/2,75);
      text("Bullet size: Big",width/2,100);
      text("Bullet speed: Mid-Low",width/2,125);
      text("Shield: High",width/2,150);
    }
    else if(fr){
      text("# de canons: 1",width/2,50);
      text("Vitesse: Milieu",width/2,75);
      text("Taille de balle: Grand",width/2,100);
      text("Vitesse de balle: Mi-lent",width/2,125);
      text("Bouclier: Haut",width/2,150);
    }
    else if(boat){
      text("Arg arrr #: 1",width/2,50);
      text("Yar: Yarrg",width/2,75);
      text("Ar arrr: Yarg",width/2,100);
      text("Yar arrr: Ye arr",width/2,125);
      text("Ye Yarrrg: Yarg",width/2,150);
    }
  }else if(mouseX>225 && mouseX<375 && mouseY>310 && mouseY<360){
    fill(picc,90,10,95);
    rect(width,185,0,0);
    fill(360);
    if(en){
      text("# of guns: 2",width/2,50);
      text("Speed: Slow",width/2,75);
      text("Bullet size: Mid",width/2,100);
      text("Bullet speed: Low",width/2,125);
      text("Shield: Mid",width/2,150);
    }
    else if(fr){
      text("# de canons: 2",width/2,50);
      text("Vitesse: Lent",width/2,75);
      text("Taille de balle: Milieu",width/2,100);
      text("Vitesse de balle: Faible",width/2,125);
      text("Bouclier: Milieu",width/2,150);
    }
    else if(boat){
      text("Arg arrr #: 2",width/2,50);
      text("Yar: Arr",width/2,75);
      text("Ar arrr: Yarrg",width/2,100);
      text("Yar arrr: Arr",width/2,125);
      text("Ye Yarrrg: Yarrg",width/2,150);
    }
  }
}
void playT(){
  fill(360);
  textAlign(LEFT, TOP);
  textSize(45);
  text(score,5,5);
  if(heart>=0)image(picHeart[heart],550,20);
  textAlign(RIGHT,BOTTOM);
  textSize(30);
  text(nfc(ballSpeed,1),595,height-5);
}
void gameOverT(){
  fill(360);
  textAlign(CENTER,TOP);
  textSize(60);
  text("Game Over",width/2,5);
  if(en)engameOT();//en.pde - line 134
  if(fr)frgameOT();//fr.de - line 131
  if(boat)boatgameOT();//boat.pde - line 130
}
void tutorial(){
  fill(picc,50,90,50);
  rect(0,0,width,100);
  textAlign(RIGHT,TOP);
  textSize(10);
  fill(360);
  if(en)text("Press ENTER to continue",width-5,85);
  if(fr)text("Appuyer sur ENTER pour continuer",width-5,85);
  if(boat)text("Ye yar arrg arg",width-5,85);
    textAlign(CENTER,TOP);
    textSize(20);
  if(tutor==0){
    if(en)text("Hello Traveller",width/2,35);
    else if(fr)text("Bonjour voyageur",width/2,35);
    else if(boat)text("Arrg boat", width/2,35);
    if(keys[3]){
      tutor=1;
      delay(300);
    }
  }
  else if(tutor==1){
    if(en){
      text("My name is Boat Arg",width/2,30);
      text("and I'm A.I. of this ship",width/2,50);
    }
    else if(fr){
      text("Je m'appelle Boat Arg",width/2,30);
      text("et je suis I.A. sur ce vaisseau",width/2,50);
    }
    else if(boat){
      text("Boat arg Boat Arg",width/2,30);
      text("ye boat arg yarr arr",width/2,50);
    }
    if(keys[3]){
      tutor=2;
      delay(300);
    }
  } else if(tutor==2){
    if(en)text("**the System detected asteroid field**",width/2,35);
    else if(fr){
      text("**Le SYSTÈME A DÉTECTÉ",width/2,30);
      text("LA CEINTURE DES ASTÉROÏDES**",width/2,50);
    }
    else if(boat)text("**BOAT YARR ARG AR YE**",width/2,35);
    if(keys[3]){
      tutor=3;
      delay(300);
    }
  } else if(tutor==3){
    if(en)text("**ENTERING IN 3 MINUTES**",width/2,35);
    else if(fr)text("**Entrer dans 3 minutes**",width/2,35);
    else if(boat)text("**ARRG AR 3 YARRG**",width/2,35);
    if(keys[3]){
      tutor=4;
      delay(300);
    }
  }else if(tutor==4){
    if(en || fr)text("Wow!",width/2,35);
    else if(boat)text("Yarr!",width/2,35);
    if(keys[3]){
      tutor=5;
      delay(300);
    }
  }else if(tutor==5){
      if(en)text("Sounds dangerous",width/2,35);
      else if(fr)text("Ce semble dangereux",width/2,35);
      else if(boat)text("Arg yarr arrr",width/2,35);
      if(keys[3]){
        tutor=6;
        delay(300);
      }
    }else if(tutor==6){
      if(en){
        text("Let's check the ship's control",width/2,30);
        text("system before entering the belt",width/2,50);
      }else if(fr){
        text("Allons vérifier le système de commande",width/2,15);
        text("de vaisseau avant entrer la ceinture",width/2,35);
        text("des astéroïdes",width/2,55);
      }else if(boat)text("Ye yar boat arg arrr ye arrg ye",width/2,35);
    if(keys[3]){
      tutor=7;
      delay(300);
    }
  }else if(tutor==7){
    if(en)text("**Entering in 2 minutes**",width/2,35);
    else if(fr)text("**Entrer dans 2 minutes**",width/2,35);
    else if(boat)text("**ARRG ar 2 yarrg**",width/2,35);
    if(keys[3]){
      tutor=8;
      delay(300);
    }
  }else if(tutor==8){
    if(en)text("Press left to move the ship to the left",width/2,35);
    else if(fr){
      text("Appuyer sur left",width/2,30);
      text("pour avancer le vaisseau à gauche",width/2,50);
    }else if(boat)text("Ye left yarrr boat yar",width/2,35);
    if(keys[3]){
      tutor=9;
      delay(300);
    }
  }else if(tutor==9){
    if(en)text("Press right to move the ship to the right",width/2,35);
    else if(fr){
      text("Appuyer sur right",width/2,30);
      text("pour avancer le vaisseau à droite",width/2,50);
    }else if(boat)text("Ye right yarrr boat arg",width/2,35);
    if(keys[3]){
      tutor=10;
      delay(300);
    }
  }else if(tutor==10){
    if(en)text("Press up to move the ship up",width/2,35);
    else if(fr){
      text("Appuyer sur up",width/2,30);
      text("pour avancer le vaisseau en haut",width/2,50);
    }else if(boat)text("Ye up yarrr boat ye",width/2,35);
    if(keys[3]){
      tutor=11;
      delay(300);
    }
  }else if(tutor==11){
    if(en)text("Press down to move the ship down",width/2,35);
    else if(fr){
      text("Appuyer sur down",width/2,30);
      text("pour avancer le vaisseau en bas",width/2,50);
    }else if(boat)text("Ye down yarrr boat ar",width/2,35);
    if(keys[3]){
      tutor=12;
      delay(300);
    }
  }else if(tutor==12){
    if(en)text("Press SPACEBAR to shoot from the laser",width/2,35);
    else if(fr){
      text("Appuyer sur la BARRE D'ESPACEMENT",width/2,30);
      text("pour tirer le canon laser",width/2,50);
    }else if(boat)text("Ye ARGYARRR boat arr",width/2,35);
    if(keys[3]){
      tutor=13;
      delay(300);
    }
  }else if(tutor==13){
    if(en)text("Everything seems to be fine",width/2,35);
    else if(fr)text("On dirait que le système est bien",width/2,35);
    else if(boat)text("Boat yarrr yarg",width/2,35);
    if(keys[3]){
      tutor=14;
      delay(300);
    }
  }else if(tutor==14){
    if(en)text("**ENTERING IN 1 minute**",width/2,35);
    else if(fr)text("**ENTER DANS 1 MINUTE**",width/2,35);
    else if(boat)text("**ARRG AR 1 YARRG**",width/2,35);
    if(keys[3]){
      tutor=15;
      delay(300);
    }
  }else if(tutor==15){
    if(en)text("Well, we run out of time",width/2,35);
    else if(fr)text("Ça alors, nous n’avons plus de temps",width/2,35);
    else if(boat)text("Ye, ye yarr arrg",width/2,35);
    if(keys[3]){
      tutor=16;
      delay(300);
    }
  }else if(tutor==16){
    if(en){
      text("Remember that if you hit an asteroid,",width/2,30);
      text("you lose a heart",width/2,50);
    }else if(fr){
      text("Souvenez-vous que si vous frappez",width/2,30);
      text("un astéroïde, vous perdez un cœur",width/2,50);
    }else if(boat)text("Yarrg yarg boat yarr arg, yarrg",width/2,35);
    if(keys[3]){
      tutor=17;
      delay(300);
    }
  }else if(tutor==17){
    if(en)text("If you lose all of your hearts, you die.",width/2,35);
    else if(fr)text("Si vous perdez tout vos cœurs, vous mourez",width/2,35);
    else if(boat)text("Yarrg arg boat arr, yarg",width/2,35);
    if(keys[3]){
      tutor=18;
      delay(300);
    }
  }else if(tutor==18){
    if(en){
      text("To prevent this you need to shoot",width/2,30);
      text("and dodge the asteroids",width/2,50);
    }else if(fr){
      text("Pour empêcher, il fait tirer le pistolet",width/2,30);
      text("laser et éviter les astéroïdes",width/2,50);
    }else if(boat)text("Yarrg boat arr ye arrg ar",width/2,35);
    if(keys[3]){
      tutor=19;
      delay(300);
    }
  }else if(tutor==19){
    if(en){
      text("For every destroyed asteroid,",width/2,30);
      text("you earn a point",width/2,50);
    }else if(fr){
      text("Pour chaque astéroïde que vous",width/2,30);
      text("avez détruit, vous gagnez un point",width/2,50);
    }else if(boat)text("Ar arrg ar, boat ye boat",width/2,35);
    if(keys[3]){
      tutor=20;
      delay(300);
    }
  }else if(tutor==20){
    if(en)text("**ENTERING IN 30 SECONDS**",width/2,35);
    else if(fr)text("**ENTRER DANS 30 SECONDS**",width/2,35);
    else if(boat)text("**ARRG AR 30 ARRRG**",width/2,35);
    if(keys[3]){
      tutor=21;
      delay(300);
    }
  }else if(tutor==21){
    if(en)text("Good luck!",width/2,35);
    else if(fr)text("Bonne chance!",width/2,35);
    else if(boat)text("Yarr!",width/2,35);
    if(keys[3]){
      tutor=22;
      delay(300);
    }
  }else if(tutor==22){
    if(en)text("**ENTERING THE BELT**",width/2,35);
    else if(fr)text("**ENTONS LA CEINTURE DES ASTÉROÏDES**",width/2,35);
    else if(boat)text("**ARRG YE**",width/2,35);
    if(keys[3]){
      tutor=0;
      state=2;
      delay(300);
    }
  }
}