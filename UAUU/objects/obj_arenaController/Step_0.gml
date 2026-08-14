draw_map();

var scr = false;
with(obj_uiWindow)
    if(wID == "Updates")
        if(__hover)
            scr = true;
            
if(scr)
{
    if(mouse_wheel_up())
        updateScroll -= 34;
    else if(mouse_wheel_down())
        updateScroll += 34;
}

updateScroll = clamp(updateScroll,0,7400);

draw_updates();

if (alarm[0] == -1 && global.GAME_SPEED > 0)
    alarm[0] = global.GAME_SPEED;

//Pause on Space 
if(keyboard_check_pressed(vk_space))
{
    if (global.GAME_SPEED == 0)
    {
        global.GAME_SPEED = global.SAVE_SPEED;
    }
    else if (global.GAME_SPEED != 0)
    {
        global.SAVE_SPEED = global.GAME_SPEED;
        global.GAME_SPEED = 0;
    }
    surface_free(news);
}

if(!surface_exists(news))
{
    generate_news();
    
}


if(global.TIME_HOURS mod 6 == 0 && global.TIME_MINUTES == 0 && newsPrev != global.TIME_HOURS)
{
    generate_news();
    newsPrev = global.TIME_HOURS;
}


if (keyboard_check_pressed(vk_subtract))
{
    if(global.extraFrames > 0)
        global.extraFrames--;
    else if(global.GAME_SPEED != 0 && global.GAME_SPEED < 40)
        global.GAME_SPEED++;
    audio_play_sound(snd_blip,0,0);
}
if (keyboard_check_pressed(vk_add))
{
    if (global.GAME_SPEED != 0 && global.GAME_SPEED > 1)
        global.GAME_SPEED--;
    else if(global.GAME_SPEED == 1)
    {
        if(global.extraFrames < 3)
            global.extraFrames++;
    }
    audio_play_sound(snd_blip,0,0);
}
ni += .3;

