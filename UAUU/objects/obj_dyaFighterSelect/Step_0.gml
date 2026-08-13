var fcount = 0;
for(var i = 0; i < global.select_list.length; i++)
{
    if (global.select_list.selected[i] == 0)
        fcount++;
}

global.fighters = fcount;

var charcount = 0;
if (startgame == 1)
{
    with (global.select_list)
    {
        for(i =0;i < length;i++)
        {
            if(selected[i] == 0)
            {   
                charcount++;
                file = global.fNAME[i]
                ini_open(file);
                global.NAMES[charcount] = ini_read_string("character","name","NAMING ERROR");
                global.GENDER[charcount] = ini_read_real("character","gender",0);
                global.SOUNDS[charcount] = ini_read_string("character","deathsound","");
                global.FILES[charcount] = file;
                global.TEAM[charcount] = global.menuTeams[i];
                
                var r = ini_read_real("character","colorr",255);
                var g = ini_read_real("character","colorg",255);
                var b = ini_read_real("character","colorb",255);
                global.COLORS[charcount] = make_color_rgb(r,g,b);
                
                global.STATS[charcount,0] = max(min(10,ini_read_real("character","strength",5)),1);
                global.STATS[charcount,1] = max(min(10,ini_read_real("character","agility",5)),1);
                global.STATS[charcount,2] = max(min(10,ini_read_real("character","endurance",5)),1);
                global.STATS[charcount,3] = max(min(10,ini_read_real("character","skill",5)),1);
                global.STATS[charcount,4] = max(min(10,ini_read_real("character","luck",5)),1);
                global.IMAGES[charcount] = global.cIMAGES[i];
                global.IMAGESP[charcount] = global.cIMAGESP[i];
                
                for(var c = 0;c < global.SPRITE_COUNT;c++)
                    global.SPRITES[charcount,c] = global.cSPRITES[i,c];
                
                ini_close();
            }
        }
    }
    global.IMAGES[0] = spr_defaultFighterImage;
    global.fighters = charcount;
    if (charcount < 4)
        ui_show_popup("You need at least 4 characters#to begin the match.");
    else if (charcount > 250)
        ui_show_popup("Only 250 can participate in a match.");
    else
    {
        combine_texts();
        var c = instance_create(0,0,obj_roomTransition);
        c.gotoroom = rm_dya;
    }
    
    startgame = 0;
}

