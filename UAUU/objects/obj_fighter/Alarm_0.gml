with (other) {
time++;
direction = DIR;
commands = 0;
DELAY--;
frames--;
alarm[0] = global.GAME_SPEED;
alarm[1] = 2;
speed = random(QUICK) * (global.extraFrames+1);

ai_submit_command(STATE,CONTINUE); 

var shrink = 0;
with(obj_arenaShrink)
{
    if(!point_in_circle(other.x,other.y,x,y,radius))
    {
        other.HP -= random(.1);
        shrink = 1;
    }
}

if(HP < 0)
{
    if(shrink)
    {
        global.deathCause[fighterID] = "Death by Shrinking Arena";
        update_create(update_get_text("shrink",fighterID),fighterID,1);
    }
    else
    {
        update_create(global.NAMES[fighterID]  + " was killed by the guardians.",fighterID,1);
    }
    
    instance_destroy();
    
}

//Determine time based stats
if(STATE == "SLEEP")
{
    if(time%(40+ENDURANCE*5) == 0)
    {
        THIRST-=floor(random(3));
    }
    if(time%floor(17500/HUNGER) == 0)
    {
        HUNGER-=floor(random(3));
    }    
    if(time%(34-ENDURANCE) == 0 && TIRED < 100)
        TIRED+=floor(random(3))
    if(time%(53-ENDURANCE*2) == 0 && HP < 100)
        HP+=floor(random(3));
    if (SANITY < SANMAX && time%360 == 0)
        SANITY = clamp(SANITY + 2,-99,SANMAX);
}
else{
    if(time%(170+ENDURANCE*18) == 0)
        THIRST-=floor(random(3));
    if(time%floor((50000/(HUNGER+2))-130) == 0)
        {
            HUNGER-=floor(random(3));
        }
    if(time%(48+ENDURANCE*2) == 0)
        TIRED-=floor(random(3));
    if (HUNGER < 30 || THIRST < 30)
    {
        if(time%(35+ENDURANCE*2) == 0)
        {
            SANITY-=floor(random(2));
        }
        if(time%(235+ENDURANCE*5) == 0)
            HP-=floor(random(3));
    }
    else if (HUNGER < 50 || THIRST < 50)
    {
        if(time%(235+ENDURANCE*5) == 0)
            HP-=floor(random(3));
    }
    else if(time%(96-ENDURANCE*2) == 0 && HP < 100)
        HP+=floor(random(3));
}

//check stats for negative values
if(PANIC && irandom(30) == 4)
    SANITY -= floor(irandom(4))

if(irandom(100) == 4)
    SANITY -= floor(irandom(4))

if (SANITY < 0)
    INSANE = 1;
else
    INSANE = 0;
    
if(SANITY < -50)
    global.INSANE = 1;
    
if (HUNGER < 1)
{
    drop_items();
    global.deathCause[fighterID] = "Death by starvation";
    instance_destroy();
    update_create(update_get_text("die_hunger",fighterID),fighterID,1);
}
else if (THIRST < 1)
{
    drop_items();
    global.deathCause[fighterID] = "Death by dehydration";
    instance_destroy();
    update_create(update_get_text("die_thirst",fighterID),fighterID,1);
}
//check if group still exists
if(global.fighterGroups && group != -1)
{
    if(group == id)
    {
        var c = 0;
        with(obj_fighter)
            if(group == other.group && id != other.id)
                c = 1;
                
        if(c==0)
            group = -1;
    }
    else
    {
        if(!instance_exists(group))
        {
            with(obj_fighter)
                if(group == other.group && id != other.id)
                    group = other.id;
            
            group = id;
        }
    }
}
//check if only group left
if(global.fighterGroups && group == id)
{
    var c = 0;
    with(obj_fighter)
    {
        if(group != other.group)
            c = 1;
    }
    if(c==0)
    {
        ai_submit_command("END GROUP",5);
    }
}
//Send Commands
ai_submit_command("WANDER",1);
ai_submit_command("HEAD TO CENTER",1);
ai_submit_command("WAIT",1);

if(irandom(100) == 1)
    ai_submit_command("THINK",1);
if(irandom(10000) == 1)
    ai_submit_command("THINK RARE",1);
    
if (TIRED < 30)
    ai_submit_command("SLEEP",30);
if (TIRED < 0)
    ai_submit_command("SLEEP",60);
    
if(HUNGER < 50 && INV[2] > 0)
    ai_submit_command("EAT",20);
else if(HUNGER < 70 && INV[2] > 0)
    ai_submit_command("EAT",5);
    
if(INV[3] > 0)
{
    if(THIRST < 10)
        ai_submit_command("DRINK SUPPLY",100);
    else if(THIRST < 50)
        ai_submit_command("DRINK SUPPLY",20);
    else if(THIRST < 70)
        ai_submit_command("DRINK SUPPLY",5);
}

if(HP < 25 && INV[8] > 0)
    ai_submit_command("USE MEDKIT", 30);
else if(HP < 50 && INV[8] > 0)
    ai_submit_command("USE MEDKIT", 10);
    
if(INV[2] > 0 && INV[10] > 0 && INV[8] < 3)
    ai_submit_command("MAKE MEDKIT", 15);
if(INV[2] > 0 && INV[10] > 0 && INV[8] < 3 && HP < 50)
    ai_submit_command("MAKE MEDKIT", 15);
if(INV[9] > 0 && INV[11] > 0 && INV[4] < 1)
    ai_submit_command("MAKE SPEAR", 30);
if(INV[9] > 0 && INV[10] > 0 && INV[6] < 1)
    ai_submit_command("MAKE BOW", 30);
if(INV[10] > 0 && INV[11] > 0 && INV[1] < 3)
    ai_submit_command("MAKE TRAP", 30);
    
if(INV[0] > 0)
    if(irandom(20) == 0)
        ai_submit_command("PLACE MINE", 1);
        
if(INV[1] > 0)
    if(irandom(20) == 0)
        ai_submit_command("SET TRAP", 1);
    
instance_deactivate_object(self);
var c = instance_nearest(x,y-5,obj_fighter);
instance_activate_object(self);
var d = distance_to_object(c);
otherFighter = c;

if(instance_exists(c))
{
if(global.fighterGroups && d<SIGHT && c.group==-1 && opinion[c.fighterID]>0 && c.opinion[fighterID]>0 && !(INSANE^c.INSANE))
{
    if(irandom(LUCK)!=0)
    {
        ai_submit_command("GROUP UP",20);
    }
}
if(!global.fighterGroups || (group!=c.group || (group==-1 || INSANE && irandom(10)==0)))
{
    if(d < SIGHT)
    {
        ai_submit_command("OBSERVE",20);
    
        if(INV[4] > 0)
            ai_submit_command("ATTACK WSPEAR",150);
        if(INV[5] > 0)
            ai_submit_command("ATTACK SSPEAR",200);
        
        if(HP > 20 - (100 - SANITY) / 5)
            ai_submit_command("CHASE",50);
        else if(group!=c.group)
            ai_submit_command("RUN",45);
    }
    if(d < 2*SIGHT)
    {
        if(INV[6] > 0)
            ai_submit_command("ATTACK WBOW",LUCK*30);
    }
    if(d < 3*SIGHT)
    {
        if(INV[7] > 0)
            ai_submit_command("ATTACK SBOW",LUCK*40);
    }
    if (fight)
    {     
        if(INV[4] == 0 && INV[5] == 0 && INV[6] == 0 && INV[7] == 0)
            ai_submit_command("ATTACK UNARMED",100);
        if (water)
            ai_submit_command("ATTACK DROWN",5 + (5*LUCK));
    }
}
}

if(INSANE)
{
    if(irandom(8) == 2)
        ai_submit_command("SUICIDE",1);
        
    if(SKILL > 4)
    {
        if(instance_exists(c))
            ai_submit_command("HUNT", 50);
    }
}
   
if(water)
{
    if(THIRST < 10)
        ai_submit_command("DRINK",100);
    else if(THIRST < 50)
        ai_submit_command("DRINK",20);
    else if(THIRST < 70)
        ai_submit_command("DRINK",5);
    if(time > bathetime+360)
        ai_submit_command("BATHE",1);
}
if (tree)
{
    if(INV[2]<3)
        ai_submit_command("GET FOOD",30);
}
if (wood)
{
    if(INV[9]<3)
        ai_submit_command("GET WOOD",30);
}
if (rope)
{
    if(INV[10]<3)
        ai_submit_command("GET ROPE",30);
}
if (stone)
{
    if(INV[11]<3)
        ai_submit_command("GET STONE",30);
}
/*if (wspear)
{
    if(INV[4]<1)
        ai_submit_command("GET WSPEAR", 50);
}
if (sspear)
{
    if(INV[5]<1)
        ai_submit_command("GET SSPEAR", 50);
}
if (wbow)
{
    if(INV[6]<1)
        ai_submit_command("GET WBOW", 50);
}
if (sbow)
{
    if(INV[7]<1)
        ai_submit_command("GET SBOW", 50);
}*/

var waterNear0 = 0;
var waterNear1 = 0;
for(var i=max(round((x-SIGHT)/2),0); i<min(round((x+SIGHT)/2),256); i++){
    for(var j=max(round((y-SIGHT)/2),0); j<min(round((y+SIGHT)/2),256); j++){
        if(global.grid[i,j] == 0 && abs(round(x/2)-i)+abs(round(y/2)-j)<abs(round(x/2)-waterNear0)+abs(round(y/2)-waterNear1)){
            waterNear0 = i;
            waterNear1 = j;
        }
    }
}
if(!(waterNear0==0 && waterNear1==0) && SKILL > 2)
{
    waterloc[0] = waterNear0*2;
    waterloc[1] = waterNear1*2;
}
var foodNear = instance_nearest(x,y-5,obj_tree);
if(foodNear != noone && point_distance(x,y-5,foodNear.x,foodNear.y) < SIGHT && foodNear.foodcount > 0 && SKILL > 2)
{
    foodloc[0] = foodNear.x;
    foodloc[1] = foodNear.y;
}

else if(THIRST < 50 && INV[3] < 1 && !(waterloc[0]==0 && waterloc[1]==0))
    ai_submit_command("WATER SEARCH",67);
else if(HUNGER < 50 && INV[2] < 1 && !(foodloc[0]==0 && foodloc[1]==0))
    ai_submit_command("FOOD SEARCH",67);

//Check for escape
var esc = irandom(100000)
var outsideArena = x > 490 || x < 10  || y > 490 || y < 10;
if(outsideArena) //Make sure fighter doesn't leave arena
{
    ai_submit_command("HEAD TO CENTER",4);

    if (esc < 480)
    {
        global.deathCause[fighterID] = "Death by failed escape attempt";
        instance_destroy();
        update_create(update_get_text("arena_escape_fail",fighterID),fighterID,1);
    }
    else if (esc < 490)
    {
        global.deathCause[fighterID] = "Death by failed escape attempt";
        instance_destroy();
        update_create(global.NAMES[fighterID]  + " was killed by the guardians.",fighterID,1);
    }
    else if (esc < 492)
    {
        global.WILD_RIDE = 1;
        global.deathCause[fighterID] = "Death by failed escape attempt";
        instance_destroy();
        update_create(global.NAMES[fighterID]  + " died trying to get off Mr. Troy's Wild Ride!",fighterID,1);
    }
}

//reset position checks
fight = 0;
water = 0;
tree = 0;
wood = 0;
rope = 0;
stone = 0;
wspear = 0;
sspear = 0;
wbow = 0;
sbow = 0;


//pick command
if (DELAY < 1)
    ai_command(ai_get_command());


var inc = 0;
while(true)
{
    if(inc > 10) //can't find path
    {
        speed = 0;
        var nx = round(clamp(x,0,511));
        var ny = round(clamp(y,0,511));
        z = buffer_get_height(obj_maptest.hBuff,nx,ny) * 128 / 255;
        break;
    }
    var nx = round(clamp(x+lengthdir_x(speed,DIR),0,511));
    var ny = round(clamp(y+lengthdir_y(speed,DIR),0,511));
    
    var nz = buffer_get_height(obj_maptest.hBuff,nx,ny) * 128 / 255;

    if(abs(z-nz) < 5.1)
    {
        z = nz;
        speed -= clamp(abs(z-nz)*4,0,speed*.8)
        break;
    }
    else
        DIR = random(360);
    inc++;
}
    
if(frames > 0)
    event_perform(ev_alarm,0);

/* */
}
/*  */
