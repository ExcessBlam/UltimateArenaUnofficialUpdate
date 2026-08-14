//global.DEATH_STRING = global.DEATH_STRING + string_upper(NAME) + "  ";
global.DEATH_ARRAY[fighterID] = 1;
global.fighters_remaining--;
obj_sideMenu.xpArray[fighterID]=0;
obj_sideMenu.sanityArray[fighterID]=101;
global.fighter_place[global.fighters_remaining+1] = fighterID;
show_debug_message(global.NAMES[fighterID] + " gets place " + string(global.fighters_remaining+1));
playDeathSound(fighterID);

global.deadday[fighterID] = "Died Day " + string(global.TIME_DAYS);

with(obj_arenaController)
{
    ds_list_add(newsFightersDead,other.fighterID);
}

with(obj_fighter)
{  
    if(distance_to_object(other) < SIGHT)
        SANITY-= (floor(random(10)));
}
    
if(global.fighters_remaining == 1)
    instance_create(0,0,obj_winScreen);
    
instance_create(x,y,obj_deadLocation);

global.DEADLOC[fighterID,0] = x;
global.DEADLOC[fighterID,1] = y;
    


