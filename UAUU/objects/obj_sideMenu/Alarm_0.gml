global.TIME_SECONDS+=30;
alarm[0] = global.GAME_SPEED;
global.KILL_STRING = "KILL LEADERS:  ";
global.DEATH_STRING = "DEATHS:  ";
killleader = 0;
killleaderkills = 0;
xpleader = 0;
xpleaderxp = 0;
sanityleader = 0;
sanityleaders = 101;
with(obj_fighter)
{
    global.killArray[fighterID] = kills;
    other.xpArray[fighterID] = XP;
    other.sanityArray[fighterID] = SANITY;
}

for(i = 1;i < global.fighters+1;i++)
{
    if (global.killArray[i] > 0)
    {
        //global.KILL_STRING = global.KILL_STRING + string_upper(global.NAMES[i]) + ": "+ string(global.killArray[i]) + "  ";
        global.KILL_STRING = global.KILL_STRING + global.NAMES[i] + ": "+ string(global.killArray[i]) + "  ";
        
        if (killleaderkills < global.killArray[i])
        {
            killleader = i;
            killleaderkills = global.killArray[i]
        }
    }
    
    if (xpleaderxp < xpArray[i])
    {
        xpleader = i;
        xpleaderxp = xpArray[i]
    }
    
    if (sanityleaders > sanityArray[i])
    {
        sanityleader = i;
        sanityleaders = sanityArray[i]
    }
}
global.KILL_STRING = string_upper(global.KILL_STRING);

for(i = 1;i < global.fighters;i++)
{
    if (global.DEATH_ARRAY[i] > 0)
    {
        //global.DEATH_STRING = global.DEATH_STRING + string_upper(global.NAMES[i])+"  ";
        global.DEATH_STRING = global.DEATH_STRING + string(global.NAMES[i])+"  ";
    }
}
global.DEATH_STRING = string_upper(global.DEATH_STRING);

