if (instance_exists(par))
{

x = round(par.x) +20;

if (x < 100)
    x += (100-x)*2;
else if (x+157 > 600)
    x -= (x+157-(600)) *2;

if(par.y > 250)
{
    y = round(par.y) - 100;
    draw_line_colour(x,y+sprite_height-1,par.x+100,par.y-5,c_0,c_0);
    draw_line_colour(x+sprite_width-1,y+sprite_height-1,par.x+100,par.y-5,c_0,c_0);
}
else
{
    y = round(par.y) + 38;
    draw_line_colour(x,y,par.x+100,par.y-5,c_0,c_0);
    draw_line_colour(x+sprite_width-1,y,par.x+100,par.y-5,c_0,c_0);
}

draw_self();
draw_statbars(HP,HUNGER,THIRST,SANITY,1);
draw_set_color(c_white);
draw_set_font(font0); 
draw_text(x+63,y+1,string_hash_to_newline(NAME));

texture_set_interpolation(1);
draw_sprite_stretched(global.IMAGES[par.fighterID],time,x+2,y+2,58,58);
time += global.IMAGESP[par.fighterID]
texture_set_interpolation(0);
}
else
    instance_destroy();

