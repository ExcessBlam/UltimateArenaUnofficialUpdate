/// @description Create Map
global.event_count = 0;
global.fighter_place[global.fighters] = 0;
global.deadUpdates = 1;
global.otherUpdates = 1;
global.update_count = 0;
global.kill_count = 0;
global.event_kills = 0;
global.LANDMINE_KILLS = 0;
global.DEADLOC[global.fighters,0] = 0;
global.DEADLOC[global.fighters,1] = 0;
global.newsLook = false;
global.mapwindow = noone;

mapColor = noone;

if(global.mapSelected != -1)
{
    if(global.mapOVERLAY[global.mapSelected] != noone)
    {
        mapColor = sprite_add(global.mapOVERLAY[global.mapSelected],0,0,0,0,0);
        surface_set_target(global.mapsurf);
        draw_sprite(mapColor,0,0,0);
        surface_reset_target();
        background_assign(global.bck_minimap,background_create_from_surface(global.mapsurf,0,0,512,512,0,0));

    }
}

tt[0] = "Opens the map window.";
tt[1] = "Opens the stats window.";
tt[2] = "Opens the sponsor window.";
tt[3] = "Opens the fighter list window.";
tt[4] = "Opens the updates window;";
tt[5] = "Toggles whether or not teams are shown on the map.";
tt[6] = "Change shrinking arena border settings.";
tt[7] = "View latest Newspaper headline.";
tt[8] = "Opens the 3D map window.";


sanityleader = -1;
xpleader = -1;
killleader = -1;
updateScroll = 0;

news = -1;
newsHeadline = string(global.fighters) + " FIGHTERS ENTER THE ULTIMATE ARENA!";
newsIssue = 0;
newsFightersDead = ds_list_create();
newsPrev = 12;

global.log[0] = "";
global.logi = 0;

skullx = 0;
skully = 0;

instance_create(0,0,obj_hoverStats);
instance_create(256,256,obj_arenaShrink);
draw_set_valign(fa_top);

//show_debug_overlay(true);
global.GAME_SPEED = global.SAVE_SPEED;
global.extraFrames = 0;
global.fighters_remaining = global.fighters;
tile_size = 32;
instance_create(0,0,obj_deathSign);
instance_create(0,0,obj_sideMenu);
map = surface_create(512,512);
realmap = surface_create(662,662);
updates = surface_create(390,74*50);
global.boxColor = 0;
audio_play_sound(snd_outdoor_ambient,0,1);
audio_play_sound(snd_outdoor_ambient2,0,1);
mapSize = 512;
global.mapSize = mapSize;

//check if loading or new
if(global.loadingGame == 1)
{
    global.loadingGame = 0;
    load_game_finish();
}
else
{
    if(global.arena_events)
        event_timer = irandom(20000);
    else
        event_timer = 0;
        
    for(var i = 0;i<global.fighters+2;i++)
        global.deadday[i] = "";
    
    for(var i = 0;i < global.trees; i++)
    {
        var c = instance_create(global.treeloc[i,0],global.treeloc[i,1],obj_tree);
        c.foodcount = ceil(random(3));
    }
    
    for(var i = 0;i < global.wood; i++)
        instance_create(global.woodloc[i,0],global.woodloc[i,1],obj_wood);
        
    for(var i = 0;i < global.rope; i++)
        instance_create(global.ropeloc[i,0],global.ropeloc[i,1],obj_rope);
        
    for(var i = 0;i < global.stone; i++)
        instance_create(global.stoneloc[i,0],global.stoneloc[i,1],obj_stone);
        
    for(var i = 0;i < 6;i++)
        regGroup[i] = -1;
    for(var i = 1;i < global.fighters+1; i++)
    { 
        global.deathCause[i] = "Death by ???";
        var c = instance_create(0,0,obj_fighter);
        c.fighterID = i;
        global.IDLIST[i] = c;
        c.color = global.COLORS[i];
        c.NAME = global.NAMES[i];
        c.STRENGTH = global.STATS[i,0];
        c.AGILITY = global.STATS[i,1];
        c.ENDURANCE = global.STATS[i,2];
        c.SKILL = global.STATS[i,3];
        c.LUCK = global.STATS[i,4];
        team_set(i,c);
    }    
    global.NAMES[global.fighters+1] = "";
    groups[0,0] = -1;
    groups[0,1] = c_white;
    totalGroups = 0;
    showGroups = 0;
    if(global.landmines)
    {
        for(var i = 0;i < 12; i++) 
            instance_create(floor(random(472))+20,floor(random(472))+20,obj_landmine);
    }
}
with(zui_main())
{
    alarm[0] = 2;
}
alarm[0] = global.GAME_SPEED;

ni = 0;

