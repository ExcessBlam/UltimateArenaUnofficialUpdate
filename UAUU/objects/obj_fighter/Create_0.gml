sprite_index = spr_fighter;
x = floor(random((global.mapSize)-20)+10);
y = floor(random((global.mapSize)-20)+10);

color = c_white;

kills = 0;
fight = 0;
water = 0;
tree  = 0;
wood = 0;
rope = 0;
stone = 0;
wspear = 0;
sspear = 0;
wbow = 0;
sbow = 0;
wanderAngle = random(360);
wanderChange = 130;
time = 0;
bathetime = 0;
otherFighter = 0;
frames = 0;

// Fighter Variables
XP     = 0; // Experience
HP     = 100; // Health        
THIRST = 100;
HUNGER = 100;
TIRED = 100;
SANITY = 100;
SANMAX = 100;
INSANE = 0;
STRENGTH = 5;
AGILITY = 5;
ENDURANCE = 5;
SKILL = 5;
LUCK = 5;
DELAY  = 0; // The amount of cycles of waiting from one command to another
QUICK  = .5;// The max movement in a cycle (in pixels)
SIGHT  = 5+SKILL; // How far a fighter can "see".
STATE  = "WANDER";
CONTINUE = 1; // How much more likely will the current action be on the next cycle?
PANIC = irandom(50) == 4;

caption = "Wandering";

DIR = floor(random(360));
alarm[0] = global.GAME_SPEED;
enemyNear = 0;
delay = 3;

foodloc[0] = 0;
foodloc[1] = 0;
waterloc[0] = 0;
waterloc[1] = 0;
commands = 0;
commandArray[0,0]="";

ai_command(STATE);


escape = false;

group = -1;
for(var i=1; i<global.fighters+1; i++){
    opinion[i] = 5;
}

//INVENTORY
/*
0.  Land Mine(3)
1.  Booby Trap(3)
2.  Food(3)
3.  (Water)(can't hold unless supplied)
4.  Wooden Spear(1)
5.  Steel Spear(1)
6.  Wooden Bow(1)
7.  Steel Bow(1)
8.  Medkit(3)
9.  Wood(3)
10. Rope(3)
11. Stone(3)
12. 
13. 
14. 
15. 
16. 
17.
18.
19.
*/
for(i=0;i<20;i++)
{
    INV[i] = 0;
}
wspearid = 0;
sspearid = 0;
wbowid = 0;
sbowid = 0;

/* */
///3D Stuff

bufferReady = false;
alarm[2] = 2;
z = 0;
ang = 0;
cameraFollow = false;
fighterSurf = surface_create(32,32);

/* */
/*  */
