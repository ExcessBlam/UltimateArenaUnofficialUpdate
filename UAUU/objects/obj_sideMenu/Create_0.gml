global.TIME_SECONDS = 0;
global.TIME_MINUTES = 0;
global.TIME_HOURS = 12;
global.TIME_DAYS = 1;
global.TIME_STRING = "00:12:00";
global.NAMES[0] = " ";
global.KILL_STRING = "KILL LEADERS:  ";
global.DEATH_STRING = "DEATHS:  ";
killleader = 0;
killleaderprev = 0;
killleaderkills = 0;
xpleader = 0;
xpleaderprev = 0;
xpleaderxp = 0;
sanityleader = 0;
sanityleaderprev = 0;
sanityleaders = 0;
ind1 = 0;
ind2 = 0;
ind3 = 0;

update[3] = 0;

alarm[0] = global.GAME_SPEED;
sidemenu = surface_create(100,500);
for(i = 0;i < global.fighters+1;i++)
{
    global.killArray[i] = 0;
    global.DEATH_ARRAY[i] = 0;
    xpArray[i] = 0;
    sanityArray[i] = 0;
}





