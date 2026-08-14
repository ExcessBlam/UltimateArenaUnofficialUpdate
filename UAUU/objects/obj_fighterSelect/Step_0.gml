var fcount = 0;
for(var i = 0; i < global.select_list.length; i++)
{
    if (global.select_list.selected[i] == 0)
        fcount++;
}

global.fighters = fcount;


if (regen == 1)
{
    randomize();
    global.seed = random_get_seed();
    tile_size = 32;  // the size of your tiles
    show_minimap = true;
    
    var WS = global.WSCALE;
    var HS = global.HSCALE;
    
	show_debug_message("Quick Match: map generation starting");
	scr_generate_map(256, 64, -.65, 0.3, 0.08, false);
	show_debug_message("Quick Match: map generation complete");
	
    regen = 0;
    with(obj_uiWindow)
    {
        if (wID == "Map Window")
        {
            zui_destroy();
        }
    }
    with (zui_main()) 
    {
        create_window_mapeditor();
    }
}
if (regen == 2)
{
    random_set_seed(global.seed);
    tile_size = 32;  // the size of your tiles
    show_minimap = true;
    
    var WS = global.WSCALE;
    var HS = global.HSCALE;
    
    //scr_load_map("MapTest2.png");
    scr_generate_map(256, 64, -.65, 0.3, 0.08, false);
    regen = 0;
    with(obj_uiWindow)
    {
        if (wID == "Map Window")
        {
            zui_destroy();
        }
    }
    with (zui_main()) 
    {
        create_window_mapeditor();
    }
}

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
        c.gotoroom = rm_game;
    }
    
    startgame = 0;
}

