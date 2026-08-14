/// @description Create Map
global.event_count = 0;
global.fighter_place[global.fighters] = 0;
global.deadUpdates = 1;
global.otherUpdates = 1;
global.update_count = 0;
global.kill_count = 0;
global.event_kills = 0;
global.LANDMINE_KILLS = 0;
global.TIME_STRING = "NOT READY";
global.TIME_DAYS = 1;
global.GAME_SPEED = 1;

waitLength = 60*5;
waitTimer = 0;

arenaHealth = 400;
arenaHealthMax = 400;

day = 60*60;
dayTimer = day;

instance_create(0,0,obj_dya_hoverStats);

sanityleader = -1;
xpleader = -1;
killleader = -1;
updateScroll = 0;
fighterGrabbed = noone;

global.log[0] = "";
global.logi = 0;

skullx = 0;
skully = 0;

draw_set_valign(fa_top);

map = surface_create(720,440);
updates = surface_create(390,74*50);
global.boxColor = 0;
audio_play_sound(snd_outdoor_ambient,0,1);
audio_play_sound(snd_outdoor_ambient2,0,1);
mapSize = 512;
global.mapSize = mapSize;

global.kill_count = 0;
timer = 0;
timerMax = 90;
sidemenu = -1;

with(zui_main())
{
    create_window_dya_map();
    create_window_dya_updates();
    
    
    with(zui_create(75,global.HSCALE/2,obj_uiWindow,-1))
    {
        wID = "Stats";
        callback = dya_ui;
        zui_set_size(140,200);
        with(zui_create(0,0,obj_uiWindowCaption))
        {
            caption = "Stats";
            draggable = 1;
        }
        zui_create(0,0,obj_uiExitButton,-1);
    }
    
    with(zui_create(0,0,obj_uiWindow,-100))
    {
        wID = "DYA UI";
        callback = dya_ui;
        zui_set_size(global.WSCALE,55);
        zui_set_anchor(0,0);
        
        for(var i=1;i<3;i++)
        {
            with (zui_create(120+20*i,35,obj_uiImageButton))
            {
                type = i;
                bID = i;
                callback = dya_ui;
                image = spr_gameSpeedButtons;
                zui_set_size(18,18);
            }
        } 

        with (zui_create(240+44*0,28,obj_uiImageButton))
        {
            type = 0;
            bID = 4;
            callback = dya_ui;
            image = spr_gameButtons;
            zui_set_size(42,42);
        }
        with (zui_create(240+44*1,28,obj_uiImageButton))
        {
            type = 1;
            bID = 5;
            callback = dya_ui;
            image = spr_gameButtons;
            zui_set_size(42,42);
        }
        with (zui_create(240+44*2,28,obj_uiImageButton))
        {
            type = 4;
            bID = 8;
            callback = dya_ui;
            image = spr_gameButtons;
            zui_set_size(42,42);
        }
    }
    
}

