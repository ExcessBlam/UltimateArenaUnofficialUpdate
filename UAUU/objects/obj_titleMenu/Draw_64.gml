draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_color(c_white);

with(obj_backgroundAnimation)
{
    other.hue = hue;
}

var c = make_color_hsv(hue,255,200);
var c2 = make_color_hsv(hue-30,255,200);
var c3 = make_color_hsv(hue,150,40);
var c4 = make_color_hsv(hue-30,150,40);


var sw = sprite_get_width(spr_ultimateArenaLogo);
var sh = sprite_get_height(spr_ultimateArenaLogo);

draw_sprite_general(spr_ultimateArenaLogo,0,0,0,sw,sh,WW/2 - sw/2-10,(WH/3) - sh/2+10,1,1,0,c3,c3,c4,c4,1);
draw_sprite_general(spr_ultimateArenaLogo,0,0,0,sw,sh,WW/2 - sw/2,(WH/3) - sh/2,1,1,0,c,c,c2,c2,1);

var gw = display_get_gui_width();
var gh = display_get_gui_height();

if(logo_xv)
{
    logo_x++;
    if(logo_x > gw-350)
    {
        logo_xv = false;
        logo_col = make_color_hsv(random(255),255,255);
    }
}
else
{ 
    logo_x--;
    if(logo_x < 0)
    {
        logo_xv = true;
        logo_col = make_color_hsv(random(255),255,255);
    }
}

if(logo_yv)
{
    logo_y++;
    if(logo_y > gh-176)
    {
        logo_yv = false;
        logo_col = make_color_hsv(random(255),255,255);
    }
}
else
{
    logo_y--;
    if(logo_y < 0)
    {
        logo_yv = true;
        logo_col = make_color_hsv(random(255),255,255);
    }
}
logo_timer++;
if(logo_timer > 1800)
{
    depth = -50;
    draw_rectangle_color(0,0,GUIW,GUIH,c_black,c_black,c_black,c_black,0);
    draw_sprite_ext(spr_ultimateArenaLogo,0,logo_x+350/2,logo_y+176/2,.5,.5,0,logo_col,1);
}


with(obj_setup)
{
    if(totalMusic > 0)
    {
        draw_set_font(font3);
        draw_set_valign(fa_top);
        draw_set_halign(fa_right);
        draw_text_colour(1270,-50 + yp,string_hash_to_newline("Now Playing: " + global.soundtracknames[currentTrack]),c_white,c_white,c_gray,c_gray,.8);
    }
}

