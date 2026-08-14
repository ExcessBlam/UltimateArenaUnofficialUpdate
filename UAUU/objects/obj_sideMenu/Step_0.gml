draw_set_valign(fa_top);
draw_set_halign(fa_left);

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
}
    
if(!surface_exists(sidemenu))
{
    sidemenu = surface_create(100,500);
}
surface_set_target(sidemenu);
draw_rectangle_colour(0,0,100,500,c_1,c_1,c_1,c_1,0);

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
draw_set_halign(fa_center);
draw_set_font(font0);
draw_set_color(c_white);


draw_text(50,5,string_hash_to_newline("FIGHTERS LEFT"));
draw_text(50,20,string_hash_to_newline(string(global.fighters_remaining) + " / " + string(global.fighters)));

draw_text(50,40,string_hash_to_newline("EVENT TOTAL"));
draw_text(50,55,string_hash_to_newline(string(global.event_count)));

draw_text(50,75,string_hash_to_newline("UPDATE TOTAL"));
draw_text(50,90,string_hash_to_newline(string(global.update_count)));

draw_text(50,110,string_hash_to_newline("HOMICIDES"));
draw_text(50,125,string_hash_to_newline(string(global.kill_count)));

draw_text(50,145,string_hash_to_newline("EVENT KILLS"));
draw_text(50,160,string_hash_to_newline(string(global.event_kills)));

draw_text(50,196,string_hash_to_newline("KILL LEADER"));

texture_set_interpolation(1);
draw_sprite_stretched(global.IMAGES[killleader],ind1,26,212,48,48);
texture_set_interpolation(0);

if(update[0] > 0)
{
    draw_sprite_stretched(spr_breakingUpdate,update[0],26,212,48,48);
    update[0]--;
}
draw_text(50,260,string_hash_to_newline(global.NAMES[killleader]));
draw_text(50,274,string_hash_to_newline("KILLS: " + string(killleaderkills)));

draw_text(50,300,string_hash_to_newline("CPU'S CHOICE"));

texture_set_interpolation(1);
draw_sprite_stretched(global.IMAGES[xpleader],ind2,26,316,48,48);
global.cpuchoice = xpleader;
texture_set_interpolation(0);

if(update[1] > 0)
{
    draw_sprite_stretched(spr_breakingUpdate,update[1],26,316,48,48);
    update[1]--;
}
draw_text(50,364,string_hash_to_newline(global.NAMES[xpleader]));
draw_text(50,378,string_hash_to_newline("KILLS: " + string(global.killArray[xpleader])));

draw_text(50,404,string_hash_to_newline("LEAST SANE"));

texture_set_interpolation(1);
draw_sprite_stretched(global.IMAGES[sanityleader],ind3,26,420,48,48);
texture_set_interpolation(0);

if(update[2] > 0)
{
    draw_sprite_stretched(spr_breakingUpdate,update[2],26,420,48,48);
    update[2]--;
}
draw_text(50,468,string_hash_to_newline(global.NAMES[sanityleader]));
draw_text(50,482,string_hash_to_newline("SANITY: " + string(sanityleaders) + "%"));

draw_set_halign(fa_left);
surface_reset_target();
    
if (alarm[0] == -1 && global.GAME_SPEED > 0)
{

    alarm[0] = global.GAME_SPEED;

}

ind1 += global.IMAGESP[killleader];
ind2 += global.IMAGESP[xpleader];
ind3 += global.IMAGESP[sanityleader];
sanityleaderprev = sanityleader;
xpleaderprev = xpleader;
killleaderprev = killleader;

