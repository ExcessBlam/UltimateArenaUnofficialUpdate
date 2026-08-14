
surface_set_target(map);
draw_sprite(spr_dya_arena,0,0,0);

with(obj_dya_fighter)
    draw_sprite(spr_fighter,0,x,y);
    
with (obj_explosion)
    draw_self();

surface_reset_target();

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
}

if(global.GAME_SPEED > 0)
{
    if(waitTimer > 0)
    {
        waitTimer--;
        if(waitTimer == 0)
        {
            dayTimer = day
            arenaHealth = arenaHealthMax;
            
        }
    }
    else
    {
        dayTimer--;
        if(dayTimer == 0)
        {
            with(obj_dya_fighter)
            {
                bypass = 1;
                instance_destroy();
            }
            waitTimer = waitLength;
            global.TIME_DAYS++;
        }
        else
        {
            timer--;
            if(timer < 0)
            {
                timer = max(irandom(40-irandom(global.TIME_DAYS*4)),0) + irandom(45); 
                instance_create(-30,irandom_range(300,420),obj_dya_fighter);
            
            }
        }
    }
    if(arenaHealth <= 0)
    {
        ui_show_dya_gameover();
    }
}

///Side Menu
draw_set_valign(fa_top);
draw_set_halign(fa_left);
/*

if (global.TIME_SECONDS == 60)
{
    global.TIME_SECONDS = 0;
    global.TIME_MINUTES += 1;
    if (global.TIME_MINUTES == 60)
    {
        global.TIME_MINUTES = 0;
        global.TIME_HOURS += 1;
        if (global.TIME_HOURS == 24)
        {
            global.TIME_HOURS = 0;
            global.TIME_DAYS += 1;
        }
    }
}

if(killleaderprev != killleader)
    update[0] = 120;

if(xpleaderprev != xpleader)
    update[1] = 120;
    
if(sanityleaderprev != sanityleader)
    update[2] = 120;
    
with(obj_arenaController)
{
    sanityleader = other.sanityleader;
    xpleader = other.xpleader;
    killleader = other.killleader;
} */
    
if(!surface_exists(sidemenu))
    sidemenu = surface_create(100,170);

surface_set_target(sidemenu);
draw_rectangle_colour(0,0,100,170,c_1,c_1,c_1,c_1,0);
/*
var timeh = "";
var timem = "";
var times = "";

if (global.TIME_SECONDS < 10)
    times = "0"+string(global.TIME_SECONDS);
else
    times = string(global.TIME_SECONDS);
    
if (global.TIME_MINUTES < 10)
    timem = "0"+string(global.TIME_MINUTES);
else
    timem = string(global.TIME_MINUTES);

if (global.TIME_HOURS < 10)
    timeh = "0"+string(global.TIME_HOURS);
else
    timeh = string(global.TIME_HOURS);

global.TIME_STRING = timeh + ":" + timem + ":" + times
*/
draw_set_halign(fa_center);
draw_set_font(font0);
draw_set_color(c_white);


draw_text(50,5,string_hash_to_newline("TIME LEFT"));
draw_text(50,20,string_hash_to_newline(string(ceil(dayTimer / 60))));

draw_text(50,40,string_hash_to_newline("ARENA HEALTH"));
draw_text(50,55,string_hash_to_newline(string(arenaHealth) + " / " + string(arenaHealthMax)));

draw_text(50,75,string_hash_to_newline("UPDATE TOTAL"));
draw_text(50,90,string_hash_to_newline(string(global.update_count)));

draw_text(50,110,string_hash_to_newline("KILL COUNT"));
draw_text(50,125,string_hash_to_newline(string(global.kill_count)));

draw_set_halign(fa_left);
surface_reset_target();

/* */
/*  */
