bg_x+= .5;
bg_y+= .5;
hue+= .2;

draw_set_alpha(1)

if(bg_x == background_get_width(image))
{ 
    bg_x = 0;
    bg_y = 0;
}


if(room != rm_splashscreen)
{
    draw_set_alpha(1)
    draw_background_tiled(image,bg_x,bg_y);
    draw_set_color(make_color_hsv(30*sin(hue*.01)+(hue),255,80+sin(hue+.12351231)*4));
    part_type_color1(particle1,make_color_hsv(hue+irandom_range(2,8),255,255));
    //draw_set_color(c_black);
    draw_set_alpha(.1)
    draw_rectangle(0,0,SW,SH,0);
    draw_set_alpha(1)
    
    part_system_drawit(Sname);
}


