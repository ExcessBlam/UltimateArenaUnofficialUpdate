xspeed = random_range(.3,.5 + .05*global.TIME_DAYS);
yspeed = 0;
grabbed = false;
touched = false;
bypass = false;
falling = false;
ySave = y;

yArray[4] = 0;
xArray[4] = 0;

fID = irandom(global.fighters-1) + 1;
fighterID = fID;
NAME = global.NAMES[fID];

