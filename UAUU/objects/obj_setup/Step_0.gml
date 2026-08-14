if(keyboard_check(vk_alt) && keyboard_check(vk_f4))
    game_end();
    
if(keyboard_check(vk_tab))
{
    var mx = display_mouse_get_x() - 640;
    var my = display_mouse_get_y() - 360;
    window_set_position(mx,my);
}

//global.gs = max(1,GUIH div 720);
 
/*if(keyboard_check_pressed(vk_space))
{
    show_debug_message(string(random_get_seed()));
}*/

if(mouse_wheel_down())
{
    if(global.eventRadius > 10)
        global.eventRadius -= 5;
}
if(mouse_wheel_up())
{
    if(global.eventRadius < 500)
        global.eventRadius += 5;
}

/* */
///Achievements

if(global.FIGHTER_COUNT > 99)
    if(!steam_get_achievement("ACH_FIGHTER_100"))
        steam_set_achievement("ACH_FIGHTER_100");
        
if(global.FIGHTER_COUNT > 199)
    if(!steam_get_achievement("ACH_FIGHTER_200"))
        steam_set_achievement("ACH_FIGHTER_200");
        
if(global.FIGHTER_COUNT > 499)
    if(!steam_get_achievement("ACH_FIGHTER_500"))
        steam_set_achievement("ACH_FIGHTER_500");
        
if(global.FIGHTER_COUNT > 999)
    if(!steam_get_achievement("ACH_FIGHTER_1000"))
        steam_set_achievement("ACH_FIGHTER_1000");
        
if(global.EVENT_COUNT > 9)
    if(!steam_get_achievement("ACH_EVENT_10"))
        steam_set_achievement("ACH_EVENT_10");

if(global.EVENT_COUNT > 29)
    if(!steam_get_achievement("ACH_EVENT_30"))
        steam_set_achievement("ACH_EVENT_30");
        
if(global.LANDMINE_KILLS > 99)
    if(!steam_get_achievement("ACH_LAND_50"))
        steam_set_achievement("ACH_LAND_50");
        
if(global.LANDMINE_KILLS > 199)
    if(!steam_get_achievement("ACH_LAND_90"))
        steam_set_achievement("ACH_LAND_90");
        
if(global.update_count > 499)
    if(!steam_get_achievement("ACH_UPDATE_500"))
        steam_set_achievement("ACH_UPDATE_500");
        
if(global.update_count > 999)
    if(!steam_get_achievement("ACH_UPDATE_1000"))
        steam_set_achievement("ACH_UPDATE_1000");
        
if(global.kill_count > 199)
    if(!steam_get_achievement("ACH_KILL_60"))
        steam_set_achievement("ACH_KILL_60");
        
if(global.kill_count > 229)
    if(!steam_get_achievement("ACH_KILL_80"))
        steam_set_achievement("ACH_KILL_80");
        
if(global.WILD_RIDE)
    if(!steam_get_achievement("ACH_WILD_RIDE"))
        steam_set_achievement("ACH_WILD_RIDE");
        
if(global.TIME_DAYS > 6)
    if(!steam_get_achievement("ACH_DAYS_7"))
        steam_set_achievement("ACH_DAYS_7");
        
if(global.TIME_DAYS > 9)
    if(!steam_get_achievement("ACH_DAYS_10"))
        steam_set_achievement("ACH_DAYS_10");
        
if(global.TWITTER)
    if(!steam_get_achievement("ACH_TWITTER"))
        steam_set_achievement("ACH_TWITTER");
        
if(global.FACEBOOK)
    if(!steam_get_achievement("ACH_FACEBOOK"))
        steam_set_achievement("ACH_FACEBOOK");
        
if(global.CREDITS)
    if(!steam_get_achievement("ACH_CREDITS"))
        steam_set_achievement("ACH_CREDITS");
        
if(global.GITHUB)
    if(!steam_get_achievement("ACH_GITHUB"))
        steam_set_achievement("ACH_GITHUB");
        
if(global.INSANE)
    if(!steam_get_achievement("ACH_SANITY"))
        steam_set_achievement("ACH_SANITY");

/* */
///Music

if(totalMusic > 0)
{

    if(!audio_is_playing(music))
    {
        audio_destroy_stream(music);
        var rnd = irandom(totalMusic)
        while(totalMusic > 1 && rnd != currentTrack)
            rnd = irandom(totalMusic);
        currentTrack = rnd;
        music = audio_create_stream(global.soundtrack[totalMusic]);
        audio_play_sound(music,0,0);
        ypG = true;
    }
    
    if(ypG)
    {
        yp = smooth_approach(yp,60,.05);
        if(yp > 59.5)
        {
            yp = 60;
            ypG = false;
            ypWait = 60;
        }
    }
    else
    {
        if(ypWait > .5)
        {
            ypWait--;
        }
        else
        {
            yp = smooth_approach(yp,0,.1);
            if(yp < .5)
            {
                yp = 0;
            }
        }
    }
}

/* */
/*  */
